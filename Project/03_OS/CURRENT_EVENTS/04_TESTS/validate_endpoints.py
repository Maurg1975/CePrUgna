#!/usr/bin/env python3
"""Execute managed modules and fixed gateways, verify wire ownership and payloads."""
import json,struct,time
import harness as h
from harness import *
M=ROOT/'07_MANAGED_MODULES';RESULTS=[];TRACES=[]
def case(name,fn):
    start=time.monotonic();fn();RESULTS.append({'test':name,'result':'PASS','seconds':round(time.monotonic()-start,3)});print('PASS',name,flush=True)
def managed(name):return next(M.glob(name+'_*.bin')).read_bytes()
def load_new(c,m,name,lane='uart',link=True):
    old=h.module
    try:h.module=managed;h.load(c,m,name,lane,link)
    finally:h.module=old
def cap(ep):return {3:CAP,5:lp.encode_frame(5,10,bytes.fromhex('0008040003000300')),6:lp.encode_frame(6,8,struct.pack('<HHBB',640,480,7,0))}[ep]
def direct(c,m,service,ep,op,payload=b'',capacity=None,wire=b'',col=0):
    address=0x1F100
    for i in range(260):m[address+i]=0xA5
    for i,b in enumerate(payload):m[address+i]=b
    put16(m,SYMS['link_cursor_col'],col)
    c.pc=SYMS[service];c.r[:]=[ep,op,len(payload) if capacity is None else capacity,0]
    c.a[0]=address;c.a[2]=0x1F000;c.a[3]=0x1FE00
    m.clear();m.feed(wire)
    run(c,lambda:c.pc==0x1F000,1_000_000)
    assert c.a[2]==0x1F000 and c.a[3]==0x1FE00
    return c.r[0],c.r[2],bytes(m[address+i] for i in range(260))
def flows(lane):
    c,m=boot();enter(c,m,lane)
    for name in ['VECTORLAB','TERMLAB','RASTERLAB']:load_new(c,m,name,lane)
    releases=sum(e[0]=='release' for e in m.events)
    for name,ep in [('VECTORLAB',5),('RASTERLAB',6),('TERMLAB',3),('VECTORLAB',5)]:
        m.clear();m.feed(command(name+' RUN',True)+cap(ep),lane);wait_prompt(c,m,lane,True)
        fs=frames(m.bytes(lane));ops=[(f.endpoint,f.opcode) for f in fs]
        assert not any(f.endpoint==0 for f in fs),ops
        assert word(m,'console_backend_link')==1
        assert sum(e[0]=='release' for e in m.events)==releases
        get=(ep,{3:10,5:9,6:7}[ep]);start=ops.index(get)
        expected=json.loads(next(M.glob(name+'*_expected.json')).read_text())
        actual=[{'endpoint':f.endpoint,'opcode':f.opcode,'payload':list(f.payload)} for f in fs[start:start+len(expected)]]
        assert actual==[{k:v for k,v in x.items() if k!='function'} for x in expected],(name,actual)
        assert [(f.endpoint,f.opcode,f.payload) for f in fs[start+len(expected):]]==([(3,1,b'\n')] if name=='TERMLAB' else [])+[(3,1,b'> ')]
        TRACES.append({'lane':lane,'module':name,'wire':m.bytes(lane).hex()})
        m.clear();m.feed(command('ECHO SESSION ALIVE',True),lane);wait_prompt(c,m,lane,True)
        assert 'SESSION ALIVE\n> ' in text(m.bytes(lane))
    other='tcp' if lane=='uart' else 'uart';m.clear();m.feed(b'ECHO WAITING\r',other)
    m.feed(command('VECTORLAB RUN',True)+cap(5),lane);wait_prompt(c,m,lane,True)
    assert m.rx[other] and not m.bytes(other)
    m.clear();m.feed(command('RAW',True)+ACK,lane)
    run(c,lambda:b'WAITING\r\n> ' in m.bytes(other))
    assert b'> ' in m.bytes(lane)
def preflight():
    c,m=boot();load_new(c,m,'VECTORLAB',link=False)
    m.feed(command('VECTORLAB RUN'));wait_prompt(c,m)
    assert b'ERR ENDPOINT REQUIRES LINKTERM\r\n> ' in m.bytes() and b'\xCE\x50' not in m.bytes()
    enter(c,m);m.feed(command('VECTORLAB RUN 1',True));wait_prompt(c,m,link=True)
    assert not any(f.endpoint==0 or f.endpoint==5 for f in frames(m.bytes()))
    # Corrupt feature flags deliberately: no raw/managed mixed execution.
    # The loader accepts supported feature subsets; dispatcher rejects I/O conflict.
    # CPM6-era registry caches the flags at registration; corrupt its actual input.
    put16(m,SYMS['module_table']+12,0x21F)
    m.clear();m.feed(command('VECTORLAB RUN',True));wait_prompt(c,m,link=True)
    assert 'ERR STREAM/ENDPOINT CONFLICT' in text(m.bytes())
def arguments():
    c,m=boot()
    assert direct(c,m,'abi_ep_send',5,9)[1]==4 and not m.bytes()
    put16(m,SYMS['console_backend_link'],1);put16(m,SYMS['link_term_cols'],80)
    for ep,op,n in [(0,1,0),(1,1,0),(2,1,0),(4,1,0),(256,1,0),(5,256,0),(5,1,256),(65535,1,0)]:
        assert direct(c,m,'abi_ep_send',ep,op,capacity=n)[1]==1 and not m.bytes(),(ep,op,n)
    for n in [0,1,254,255]:
        payload=bytes(range(n));assert direct(c,m,'abi_ep_send',255,255,payload)[1]==0
        assert m.bytes()==lp.encode_frame(255,255,payload)
    for n in [0,1,254,255]:
        payload=bytes(range(n));got,st,buf=direct(c,m,'abi_ep_recv',255,255,capacity=n,wire=lp.encode_frame(255,255,payload))
        assert (got,st)==(n,0) and buf[:n]==payload and buf[n:]==b'\xA5'*(260-n)
    got,st,buf=direct(c,m,'abi_ep_recv',5,10,capacity=2,wire=cap(5))
    assert (got,st)==(8,2) and buf==b'\xA5'*260
    bad=bytearray(cap(5));bad[-1]^=1
    got,st,buf=direct(c,m,'abi_ep_recv',5,10,capacity=64,wire=lp.encode_frame(6,8,b'wrong')+bytes(bad)+cap(5))
    assert (got,st)==(8,0) and buf[:8]==cap(5)[8:-2]
def cursor():
    c,m=boot();put16(m,SYMS['console_backend_link'],1);put16(m,SYMS['link_term_cols'],80)
    checks=[(2,struct.pack('<HH',65535,65535),0,79),(5,struct.pack('<H',65535),20,0),
            (6,struct.pack('<H',65535),20,79),(6,struct.pack('<H',60),20,79),
            (6,struct.pack('<H',4),20,24),(5,struct.pack('<H',4),20,16),
            (1,'aé€😀'.encode(),78,2),(1,'abc\né'.encode(),60,1),
            (14,bytes([0,10,255]),79,2),(8,b'',25,25)]
    for op,p,col,want in checks:
        got,st,buf=direct(c,m,'abi_ep_send',3,op,p,col=col)
        assert st==0 and word(m,'link_cursor_col')==want,(op,col,want,word(m,'link_cursor_col'),st)
        assert m.bytes()==lp.encode_frame(3,op,p)
    for p in [b'good\x00',b'good\x7f',b'good\xc2\x80',b'good\x80',b'good\xed\xa0\x80',b'good\xf4\x90\x80\x80',b'good\xe2\x82',b'good\t']:
        assert direct(c,m,'abi_ep_send',3,1,p,col=17)[1]==1
        assert not m.bytes() and word(m,'link_cursor_col')==17,p
    assert direct(c,m,'abi_ep_send',3,2,b'bad',col=17)[1]==1 and not m.bytes()
def input_pending():
    c,m=boot();enter(c,m);load_new(c,m,'VECTORLAB')
    for incoming in [lp.utf8_fragment(b'ECHO KEPT\n'),lp.key_down(0x28)]:
        m.clear();m.feed(command('VECTORLAB RUN',True)+incoming+cap(5));wait_prompt(c,m,link=True)
        out=text(m.bytes());assert 'ERR ENDPOINT CAPABILITIES OR INPUT PENDING' in out
        if b'KEPT' in incoming:assert 'KEPT\n> ' in out,out
        assert word(m,'endpoint_input_pending')==0 and word(m,'console_backend_link')==1
    # Repeated RECEIVE reports the same pending event; CONSOLE GETKEY consumes it.
    c,m=boot();put16(m,SYMS['console_backend_link'],1);put16(m,SYMS['link_term_cols'],80)
    assert direct(c,m,'abi_ep_recv',5,10,capacity=64,wire=lp.key_down(0x28))[1]==3
    assert direct(c,m,'abi_ep_recv',5,10,capacity=64,wire=cap(5))[1]==3
    c.pc=SYMS['abi_getkey'];c.a[2]=0x1F000;c.a[3]=0x1FE00;run(c,lambda:c.pc==0x1F000)
    assert c.r[0]==10
    assert direct(c,m,'abi_ep_recv',5,10,capacity=64)[0:2]==(8,0)
def aborts():
    for reason in ['close','overrun','break','badcaps']:
        c,m=boot();enter(c,m);load_new(c,m,'VECTORLAB')
        m.feed(command('VECTORLAB RUN',True));run(c,lambda:m.bytes().endswith(lp.encode_frame(5,9,b'')))
        m.clear()
        if reason=='close':m.feed(CLOSE);wait_prompt(c,m);assert m.bytes()==ACK+b'> '
        elif reason=='overrun':m.overrun=True;wait_prompt(c,m);assert m.bytes()==b'ERR LINK I/O\r\n> '
        elif reason=='break':recover_break(c,m)
        else:
            m.feed(lp.encode_frame(5,10,b'bad'));wait_prompt(c,m,link=True)
            assert 'ERR ENDPOINT CAPABILITIES' in text(m.bytes()) and CLOSE not in m.bytes()
        assert word(m,'module_count')==1
        m.clear();islink=word(m,'console_backend_link')==1;m.feed(command('ECHO RECOVERED',islink));wait_prompt(c,m,link=islink)
        assert ('RECOVERED\n' in text(m.bytes())) if islink else (b'RECOVERED\r\n' in m.bytes())
def compiler_probe():
    c,m=boot();enter(c,m)
    old=h.module
    try:
        h.module=lambda name:(FIX/'EPTEST.bin').read_bytes()
        h.load(c,m,'EPTEST',link=True)
    finally:h.module=old
    m.feed(command('EPTEST RUN',True));wait_prompt(c,m,link=True)
    assert text(m.bytes()).endswith('1\n0\n1\n0\n> '),text(m.bytes())
    assert [(f.endpoint,f.opcode,f.payload) for f in frames(m.bytes()) if f.endpoint!=3]==[(5,9,b'')]
def main():
    for lane in ['uart','tcp']:case('Managed LABs: unchanged payloads, one LINK session, retained lane, subsequent commands '+lane,lambda:flows(lane))
    case('RAW preflight, arity and incompatible I/O features',preflight)
    case('Fixed gateways: reserved endpoints, wire limits, guarded buffers, filters and checksum rejection',arguments)
    case('Terminal cursor: UTF-8, native glyphs, clamp, wrapping and atomic rejection',cursor)
    case('Input retained across endpoint wait and CONSOLE handoff',input_pending)
    case('Managed wait: CLOSE, overrun, BREAK, invalid capabilities and registry preservation',aborts)
    case('Compiled local-array/scalar ABI calls and dynamic buffer guards on CPU',compiler_probe)
    out=ROOT/'04_TESTS/results';out.mkdir(exist_ok=True)
    (out/'managed_endpoints.json').write_text(json.dumps({'tests':RESULTS,'traces':TRACES},indent=2)+'\n')
if __name__=='__main__':main()
