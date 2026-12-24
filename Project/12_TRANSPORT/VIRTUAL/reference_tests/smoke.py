#!/usr/bin/env python3
"""Standard-library TCP and WebSocket end-to-end smoke against running virtual.py."""
import argparse, base64, hashlib, os, socket, struct, time, zlib
from pathlib import Path
import link_protocol as lp

ROOT=Path(__file__).resolve().parents[1]
PROMPT=lp.encode_frame(3,1,b'> ')
CAP=lp.encode_frame(3,11,struct.pack('<HHBHHHBHBBHB',80,30,1,16,1,1,1,1,8,8,256,1))

def take(s,n):
    out=bytearray()
    while len(out)<n:
        b=s.recv(n-len(out))
        if not b: raise EOFError('socket closed')
        out.extend(b)
    return bytes(out)

class WS:
    def __init__(self, port):
        self.s=socket.create_connection(('127.0.0.1',port),timeout=30)
        key=base64.b64encode(os.urandom(16)).decode()
        self.s.sendall((f'GET /ws HTTP/1.1\r\nHost: 127.0.0.1:{port}\r\nOrigin: http://127.0.0.1:{port}\r\nUpgrade: websocket\r\nConnection: Upgrade\r\nSec-WebSocket-Key: {key}\r\nSec-WebSocket-Version: 13\r\n\r\n').encode())
        h=b''
        while not h.endswith(b'\r\n\r\n'): h+=take(self.s,1)
        expected=base64.b64encode(hashlib.sha1((key+'258EAFA5-E914-47DA-95CA-C5AB0DC85B11').encode()).digest())
        assert b' 101 ' in h and expected in h,h
    def sendall(self,b):
        n=len(b); key=os.urandom(4)
        hdr=bytes([0x82,0x80|n]) if n<126 else b'\x82\xfe'+struct.pack('!H',n) if n<65536 else b'\x82\xff'+struct.pack('!Q',n)
        self.s.sendall(hdr+key+bytes(x^key[i%4] for i,x in enumerate(b)))
    def recv(self,n):
        a,b=take(self.s,2); size=b&127
        assert not b&128
        if size==126: size=struct.unpack('!H',take(self.s,2))[0]
        if size==127: size=struct.unpack('!Q',take(self.s,8))[0]
        data=take(self.s,size)
        assert a==0x82,(a,data)
        return data
    def close(self): self.s.close()

def until(s,marker):
    out=bytearray()
    while not out.endswith(marker):
        b=s.recv(8192)
        if not b: raise EOFError(repr(out[-300:]))
        out.extend(b)
        assert len(out)<2_000_000
    return bytes(out)

def frames(b):
    p=lp.LinkParser(); f=p.feed(b)
    assert p.buffered_bytes==0 and p.rejected_checksums==0 and p.rejected_headers==0
    assert b''.join(x.encode() for x in f)==b
    return f

def text(b): return b''.join(f.payload for f in frames(b) if (f.endpoint,f.opcode)==(3,1))
def cmd(s,c): s.sendall(lp.utf8_fragment(c.encode())+lp.key_down(0x28)+lp.key_up(0x28))
def load(s,name,tid):
    return load_bytes(s,name,tid,(ROOT/'modules'/f'{name}.bin').read_bytes())
def load_bytes(s,name,tid,obj):
    start=time.monotonic()
    cmd(s,f'LOAD {len(obj)} 0x{sum(obj)&65535:04X}')
    assert b'SEND DATA\n' in text(until(s,lp.encode_frame(3,1,b'SEND DATA\n')))
    s.sendall(lp.encode_frame(4,1,struct.pack('<HI',tid,len(obj))))
    begin=lp.encode_frame(4,5,struct.pack('<HBI',tid,0,0)); assert until(s,begin)==begin
    for i in range(0,len(obj),160): s.sendall(lp.encode_frame(4,2,struct.pack('<HI',tid,i)+obj[i:i+160]))
    s.sendall(lp.encode_frame(4,3,struct.pack('<HI',tid,zlib.crc32(obj))))
    out=until(s,PROMPT); fs=frames(out)
    assert any((f.endpoint,f.opcode)==(4,5) and f.payload==struct.pack('<HBI',tid,1,len(obj)) for f in fs)
    assert b'LOADED '+name.encode() in text(out)
    print(f'PASS LOAD {name} {len(obj)} B ({time.monotonic()-start:.2f} s, unpaced test)',flush=True)

def exercise(s,large):
    assert b'CePrUgna OS 0.16.0' in until(s,b'> '); print('PASS firmware + OS boot',flush=True)
    s.sendall(b'HELP\r'); assert b'Commands:' in until(s,b'> '); print('PASS RAW HELP',flush=True)
    s.sendall(b'ECHO VIRTUAL\r'); assert b'VIRTUAL' in until(s,b'> '); print('PASS RAW ECHO',flush=True)
    s.sendall(b'LINKTERM\r'+CAP); out=until(s,PROMPT); a,b=out.split(b'OK LINK TERMINAL 1\r\n',1)
    assert any((f.endpoint,f.opcode)==(3,10) for f in frames(b)); print('PASS LINK entry + capabilities + checksums',flush=True)
    load(s,'HELLO',0x1256); cmd(s,'HELLO RUN'); out=text(until(s,PROMPT)); assert b'Ciao da CePr!' in out and b'Passo 2' in out; print('PASS HELLO RUN',flush=True)
    if large:
        for tid,name in enumerate(('FILES','EDITOR','DEV'),0x1257): load(s,name,tid)
    s.sendall(lp.system_close()); out=until(s,b'> '); assert out==lp.system_close_ack()+b'> '; print('PASS LINK CLOSE/ACK',flush=True)
    s.sendall(b'LINKTERM\r'+CAP); out=until(s,PROMPT); assert b'OK LINK TERMINAL 1' in out; print('PASS LINK reentry',flush=True)
    cmd(s,'HELLO RUN'); assert b'Ciao da CePr!' in text(until(s,PROMPT)); print('PASS loaded module survives LINK close',flush=True)
    s.close()

def main():
    p=argparse.ArgumentParser();p.add_argument('--port',type=int,default=8766);p.add_argument('--tcp-port',type=int,default=5053);p.add_argument('--large',action='store_true'); a=p.parse_args()
    print('TCP',flush=True); exercise(socket.create_connection(('127.0.0.1',a.tcp_port),timeout=30),a.large)
    print('WebSocket bridge',flush=True); exercise(WS(a.port),False)
    print('ALL PASS',flush=True)
if __name__=='__main__': main()
