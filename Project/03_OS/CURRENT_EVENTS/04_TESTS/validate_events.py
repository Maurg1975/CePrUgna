#!/usr/bin/env python3
"""Real OS machine-code tests for ABI 0.9 ordering, retention and ownership."""
import json,time,struct
import harness as h
from harness import *
M=ROOT/'07_MANAGED_MODULES';results=[]
def case(name,fn):
    t=time.monotonic();fn();results.append({'test':name,'result':'PASS','seconds':round(time.monotonic()-t,3)});print('PASS',name,flush=True)
def direct(c,m,service,ep=0,op=0,n=255,data=b'',wire=b''):
    address=0x1F100
    for i in range(260):m[address+i]=0xA5
    for i,b in enumerate(data):m[address+i]=b
    c.pc=SYMS[service];c.r[:]=[ep,op,n,0];c.a[0]=address;c.a[2]=0x1F000;c.a[3]=0x1FE00
    m.clear();m.feed(wire);run(c,lambda:c.pc==0x1F000)
    assert c.a[2]==0x1F000 and c.a[3]==0x1FE00
    return c.r[:],bytes(m[address+i] for i in range(260))
def enabled():
    c,m=boot();put16(m,SYMS['console_backend_link'],1);put16(m,SYMS['link_term_cols'],80);return c,m
def ordering():
    c,m=enabled();seq=[(7,6,b'\xf0\0'),(1,8,b'\0\0\0\0\0\0\0\0'),(4,5,b'1234567'),(7,35,b'\0\2\0\0'),(255,255,b''),(2,1,b'text')]
    seq.append((0,3,b'\x05\x06\x04\x01\0\0'))
    wire=b''.join(lp.encode_frame(*x) for x in seq)
    for index,(ep,op,p) in enumerate(seq):
        r,b=direct(c,m,'abi_event_next',wire=wire if index==0 else b'')
        assert r==[ep,op,0,len(p)] and b[:len(p)]==p and b[len(p):]==b'\xA5'*(260-len(p)),r
    assert not m.pending()
def retention():
    c,m=enabled();p=bytes(range(255));wire=lp.encode_frame(7,99,p)+lp.encode_frame(4,5,b'next')
    r,b=direct(c,m,'abi_event_next',n=254,wire=wire);assert r==[7,99,2,255] and b==b'\xA5'*260
    pending=len(m.rx['uart'])
    r,b=direct(c,m,'abi_event_next',n=0);assert r==[7,99,2,255] and len(m.rx['uart'])==pending
    r,b=direct(c,m,'abi_ep_recv',ep=5,op=10);assert r[2]==5 and len(m.rx['uart'])==pending
    r,b=direct(c,m,'abi_getc');assert r[2]==5 and len(m.rx['uart'])==pending
    r,b=direct(c,m,'abi_event_next');assert r==[7,99,0,255] and b[:255]==p
    r,b=direct(c,m,'abi_event_next');assert r==[4,5,0,4] and b[:4]==b'next'
def console_interop():
    c,m=enabled();r,_=direct(c,m,'abi_ep_recv',ep=5,op=10,wire=lp.encode_frame(2,1,b'abc'));assert r[2]==3
    r,_=direct(c,m,'abi_getc');assert r[0]==ord('a') and r[2]==0
    r,b=direct(c,m,'abi_event_next');assert r==[2,1,0,2] and b[:2]==b'bc'
    r,b=direct(c,m,'abi_event_next',n=0,wire=lp.encode_frame(1,1,b'\x29\0'));assert r==[1,1,2,2]
    direct(c,m,'event_release');r,b=direct(c,m,'abi_getc');assert r[0]==27 and r[2]==0
def validation():
    c,m=boot();r,_=direct(c,m,'abi_event_next');assert r==[0,0,4,0]
    r,_=direct(c,m,'abi_event_interest',ep=1);assert r[2]==4
    c,m=enabled()
    for n in [256,65535]:
        r,_=direct(c,m,'abi_event_next',n=n,wire=b'');assert r==[0,0,1,0]
    for ep in [0,1,2,256,65535]:
        r,_=direct(c,m,'abi_event_send',ep=ep,n=0);assert r[2]==1 and not m.bytes()
    for ep in [3,4,5,7,255]:
        r,_=direct(c,m,'abi_event_send',ep=ep,op=99,n=255,data=bytes(range(255)));assert r[2]==0
        assert m.bytes()==lp.encode_frame(ep,99,bytes(range(255)))
    for mask in [0,1,2,3,4,65535]:
        r,_=direct(c,m,'abi_event_interest',ep=mask)
        assert r[2]==(0 if mask<4 else 1)
        assert m.bytes()==(lp.encode_frame(0,16,struct.pack('<H',mask)) if mask<4 else b'')
def framing():
    c,m=enabled();bad=bytearray(lp.encode_frame(4,2,b'bad'));bad[-1]^=1
    r,b=direct(c,m,'abi_event_next',wire=bytes(bad)+lp.encode_frame(0,16,b'\1\0')+lp.encode_frame(0,1,b'invalid')+lp.encode_frame(7,2,b'good'))
    assert r==[7,2,0,4] and b[:4]==b'good'
def modules(lane):
    c,m=boot();enter(c,m,lane);old=h.module
    try:
        h.module=lambda name:next(M.glob(name+'_*.bin')).read_bytes()
        for name in ['POINTERLAB','GAMEPADLAB']:h.load(c,m,name,lane,True)
    finally:h.module=old
    for name,mask,wire in [('POINTERLAB',1,lp.encode_frame(1,4,b'\0\x80\0\x40')),('GAMEPADLAB',2,lp.encode_frame(1,9,b''))]:
        m.clear();m.feed(command(name+' RUN',True)+lp.encode_frame(5,10,bytes.fromhex('0008040003000300'))+wire+lp.encode_frame(1,1,b'\x29\0'),lane);wait_prompt(c,m,lane,True)
        fs=frames(m.bytes(lane));system=[(f.opcode,f.payload) for f in fs if f.endpoint==0]
        assert system==[(16,struct.pack('<H',mask)),(16,b'\0\0')],system
        assert word(m,'event_interest_mask')==0 and word(m,'console_backend_link')==1
    # CLOSE during AWAIT is handled by the OS and never delivered to the LAB.
    m.clear();m.feed(command('POINTERLAB RUN',True)+CLOSE,lane);wait_prompt(c,m,lane,False)
    assert ACK in m.bytes(lane) and word(m,'event_interest_mask')==0
    enter(c,m,lane);m.feed(command('ECHO AFTER EVENTS',True),lane);wait_prompt(c,m,lane,True)
    assert 'AFTER EVENTS' in text(m.bytes(lane))
if __name__=='__main__':
    for name,fn in [('Interleaved endpoint/opcode ordering',ordering),('Retained maximum frame and mixed-API guards',retention),('CONSOLE partial TEXT and pending key interoperability',console_interop),('Arguments, DATA send and input masks',validation),('Checksum resync and OS-owned SYSTEM',framing),('UART subscribed modules/RET/CLOSE',lambda:modules('uart')),('TCP subscribed modules/RET/CLOSE',lambda:modules('tcp'))]:case(name,fn)
    (ROOT/'04_TESTS/results/events.json').write_text(json.dumps(results,indent=2)+'\n')
