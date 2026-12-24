#!/usr/bin/env python3
"""Run VECTOR and typed STORE probes on the real OS in its functional ISA model.

Usage: python test_vector_runtime.py COMPLETE_ROOT PROBE_DIR RESULT_JSON
"""
from pathlib import Path
import json,sys,struct,time,hashlib

complete,probes,result=map(Path,sys.argv[1:4])
sys.path.insert(0,str(complete.resolve()/'03_OS/CURRENT_EVENTS/04_TESTS'))
import harness as h

assert hashlib.sha256(h.IMAGE).hexdigest()=='fa7e11116b1b1845f7cef8ee9a28dc6fd13908b33d8ccf016bc371b5042aa6a0'
expected=json.loads(next((h.ROOT/'07_MANAGED_MODULES').glob('VECTORLAB*_expected.json')).read_text())
expected=[{k:v for k,v in x.items() if k!='function'} for x in expected]
results=[];traces=[]

def load(c,m,name,lane='uart',link=True):
    old=h.module
    try:
        h.module=lambda n:(probes/(n+'.bin')).read_bytes()
        h.load(c,m,name,lane,link)
    finally:h.module=old

def cap(items=2048,x=4,y=3,flags=3):
    return h.lp.encode_frame(5,10,struct.pack('<HHHH',items,x,y,flags))

def invoke(c,m,line,lane,wire=b''):
    m.clear();before=sum(e[0]=='release' for e in m.events)
    m.feed(h.command(line,True)+wire,lane);h.wait_prompt(c,m,lane,True)
    raw=m.bytes(lane);frames=h.frames(raw)
    assert not any(f.endpoint==0 for f in frames)
    assert h.word(m,'console_backend_link')==1 and m.active==lane
    assert sum(e[0]=='release' for e in m.events)==before
    return h.text(raw),[{'endpoint':f.endpoint,'opcode':f.opcode,'payload':list(f.payload)} for f in frames if f.endpoint==5],raw

def record(name,**extra):
    results.append({'test':name,'result':'PASS',**extra});print('PASS',name,flush=True)

for lane in ['uart','tcp']:
    c,m=h.boot();h.enter(c,m,lane)
    for name in ['STORETST','VECPROBE','VECDEMO']:load(c,m,name,lane)
    text,frames,raw=invoke(c,m,'STORETST RUN',lane)
    assert 'STORETST PASS\n' in text and not frames,text
    record('Typed raw STORE widths and BYTE adjacent sentinels '+lane)
    text,frames,raw=invoke(c,m,'VECPROBE DRAW',lane)
    assert 'VECPROBE PASS\n' in text,text
    assert frames==[{'endpoint':5,'opcode':op,'payload':p} for op,p in
                    [(11,[]),(4,[1,2,3]),(5,[0,0,255,255]),(6,[255,255,0,0]),(4,[255,255,255]),(12,[])]],frames
    traces.append({'lane':lane,'phase':'BOUNDS','wire':raw.hex()})
    record('RGB byte order, coordinate extrema and invalid color rejection '+lane)
    for wire,want in [(cap(),'0\n2048\n4\n3\n3\n'),
                      (cap(256,16,9,0),'0\n256\n16\n9\n0\n'),
                      (h.lp.encode_frame(5,10,b'bad'),'257\n0\n0\n0\n0\n'),
                      (cap(255),'257\n0\n0\n0\n0\n'),
                      (cap(x=0),'257\n0\n0\n0\n0\n'),
                      (cap(y=0),'257\n0\n0\n0\n0\n'),
                      (h.lp.encode_frame(5,10,b'123456789'),'2\n0\n0\n0\n0\n')]:
        text,frames,raw=invoke(c,m,'VECPROBE Q',lane,wire)
        assert text.endswith(want+'> '),text
        assert frames==[{'endpoint':5,'opcode':9,'payload':[]}]
    record('Seven capabilities/cache/gateway status cases '+lane)
    for repeat in range(2):
        text,frames,raw=invoke(c,m,'VECDEMO RUN',lane,cap())
        assert 'VECDEMO OK\n' in text and frames==expected,(text,frames)
        traces.append({'lane':lane,'phase':'VECDEMO','repeat':repeat,'wire':raw.hex()})
        text,frames,raw=invoke(c,m,'ECHO VECTOR ALIVE',lane)
        assert 'VECTOR ALIVE\n> ' in text and not frames
        traces.append({'lane':lane,'phase':'ECHO','wire':raw.hex()})
    record('Two demo runs match accepted VECTORLAB payloads; session retained '+lane)
    m.clear();m.feed(h.command('VECDEMO RUN',True),lane)
    h.run(c,lambda:m.bytes(lane).endswith(h.lp.encode_frame(5,9,b'')))
    m.clear();m.feed(h.CLOSE,lane);h.wait_prompt(c,m,lane,False)
    assert m.bytes(lane)==h.ACK+b'> '
    record('OS handles explicit CLOSE during QUERY '+lane)

c,m=h.boot();load(c,m,'VECDEMO',link=False)
m.feed(h.command('VECDEMO RUN'));h.wait_prompt(c,m)
assert b'ERR ENDPOINT REQUIRES LINKTERM\r\n> ' in m.bytes() and b'\xCE\x50' not in m.bytes()
record('Loader dispatch rejects managed demo from RAW')

report={'result':'PASS','scope':'Real OS/module machine code in functional ISA model; MMIO FIFO and UART/TCP contexts simulated; no physical timing or browser UI',
        'os_sha256':hashlib.sha256(h.IMAGE).hexdigest(),'results':results,'traces':traces}
result.parent.mkdir(parents=True,exist_ok=True);result.write_text(json.dumps(report,indent=2)+'\n')
