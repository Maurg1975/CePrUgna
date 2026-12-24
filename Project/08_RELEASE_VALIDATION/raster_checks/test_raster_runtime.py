#!/usr/bin/env python3
"""Execute RASTER module code on the unchanged OS in its functional ISA model.
Usage: python test_raster_runtime.py COMPLETE_ROOT PROBE_DIR RESULT_JSON
"""
from pathlib import Path
import json, sys, struct, hashlib

complete, probes, result = map(Path, sys.argv[1:4])
sys.path.insert(0, str(complete.resolve()/'03_OS/CURRENT_EVENTS/04_TESTS'))
import harness as h
assert hashlib.sha256(h.IMAGE).hexdigest() == 'fa7e11116b1b1845f7cef8ee9a28dc6fd13908b33d8ccf016bc371b5042aa6a0'
expected=json.loads(next((h.ROOT/'07_MANAGED_MODULES').glob('RASTERLAB*_expected.json')).read_text())
expected=[{k:v for k,v in x.items() if k!='function'} for x in expected]
results=[];traces=[]

def load(c,m,name,lane='uart',link=True):
    old=h.module
    try:
        h.module=lambda n:(probes/(n+'.bin')).read_bytes()
        h.load(c,m,name,lane,link)
    finally:h.module=old

def setup(lane,names):
    c,m=h.boot();h.enter(c,m,lane)
    for name in names:load(c,m,name,lane)
    return c,m

def cap(w=640,height=480,mask=7):
    return h.lp.encode_frame(6,8,struct.pack('<HHH',w,height,mask))

def frame(op,p):return {'endpoint':6,'opcode':op,'payload':list(p)}
def words(*values):return struct.pack('<'+'H'*len(values),*values)

def invoke(c,m,line,lane,wire=b''):
    m.clear();before=sum(e[0]=='release' for e in m.events)
    m.feed(h.command(line,True)+wire,lane);h.wait_prompt(c,m,lane,True)
    raw=m.bytes(lane);frames=h.frames(raw)
    assert not any(f.endpoint==0 for f in frames),'Unexpected session traffic'
    assert h.word(m,'console_backend_link')==1 and m.active==lane
    assert sum(e[0]=='release' for e in m.events)==before
    return h.text(raw),[frame(f.opcode,f.payload) for f in frames if f.endpoint==6],raw

def query(c,m,lane,wire= None,want='0\n640\n480\n7\n'):
    text,frames,raw=invoke(c,m,'RASPROBE Q',lane,cap() if wire is None else wire)
    assert text.endswith(want+'> '),text
    assert frames==[frame(7,[])],frames

def record(name,**extra):
    results.append({'test':name,'result':'PASS',**extra});print('PASS',name,flush=True)

def trace(lane,phase,raw,w=640,height=480,mask=7,**extra):
    traces.append({'lane':lane,'phase':phase,'width':w,'height':height,'format_mask':mask,'wire':raw.hex(),**extra})

for lane in ['uart','tcp']:
    c,m=setup(lane,['RASPROBE','RASDEMO'])
    text,frames,raw=invoke(c,m,'RASPROBE INIT',lane)
    assert 'RASPROBE PASS\n' in text and not frames,text
    record('All drawing calls require QUERY; zero initial cache '+lane)
    query(c,m,lane)
    text,frames,raw=invoke(c,m,'RASPROBE DRAW',lane)
    assert 'RASPROBE PASS\n' in text,text
    assert frames==[
        frame(3,[0x20,0x30,0x40]),frame(5,words(639,479)+bytes([0x12,0x34,0x56])),
        frame(6,words(630,0,10)+bytes([255]*3)),
        frame(9,bytes([3,0xAA,0x55,0xCC])+words(0,479,639,0,0,479)),
        frame(4,words(10,10,2,1)+bytes([1,224,3])),
        frame(4,words(10,12,2,1)+bytes([2,0,248,224,7])),
        frame(4,words(10,14,2,1)+bytes([3,1,2,3,254,253,252]))],frames
    trace(lane,'DRAW',raw)
    record('RGB byte order, coordinate edges, duplicate pixels, three BLIT formats '+lane)
    text,frames,raw=invoke(c,m,'RASPROBE BAD',lane)
    assert 'RASPROBE PASS\n' in text and not frames,text
    trace(lane,'REJECTED',raw)
    record('Invalid colors, bounds, late list point, sizes, pointers and products send no drawing '+lane)
    text,frames,raw=invoke(c,m,'RASPROBE MAX',lane)
    assert 'RASPROBE PASS\n' in text,text
    points=b''.join(words(i,3) for i in range(62))
    assert frames==[frame(9,bytes([62,0x10,0xAA,0x20])+points)]+[
        frame(4,words(0,y,w,1)+bytes([f])+bytes([85]*246)) for f,w,y in [(1,246,5),(2,123,7),(3,82,9)]],frames
    assert [len(f['payload']) for f in frames]==[252,255,255,255]
    trace(lane,'MAX',raw)
    record('Maximum 62-point list and 255-byte BLIT payloads in every format '+lane)
    # Deliberately faulty responses: each follows valid caps to prove cache invalidation.
    faults=[(cap(0),257),(cap(height=0),257),(cap(mask=0),257),(cap(mask=8),257),
            (cap(mask=9),257),(cap(mask=65535),257),(h.lp.encode_frame(6,8,b'bad'),257),
            (h.lp.encode_frame(6,8,b''),257),(h.lp.encode_frame(6,8,b'1234567'),2)]
    for response,status in faults:
        query(c,m,lane)
        query(c,m,lane,response,f'{status}\n0\n0\n0\n')
        text,frames,raw=invoke(c,m,'RASPROBE INIT',lane)
        assert 'RASPROBE PASS\n' in text and not frames,text
    record('Nine faulty capabilities responses clear cache and block drawing '+lane)
    for repeat in range(2):
        text,frames,raw=invoke(c,m,'RASDEMO RUN',lane,cap())
        assert 'RASDEMO OK\n' in text and frames==expected,(text,frames)
        trace(lane,'RASDEMO',raw,repeat=repeat)
        text,frames,raw=invoke(c,m,'ECHO RASTER ALIVE',lane)
        assert 'RASTER ALIVE\n> ' in text and not frames
        trace(lane,'ECHO',raw)
    record('Two demo runs match accepted RASTERLAB payloads; LINKTERM and ECHO retained '+lane)
    m.clear();m.feed(h.command('RASDEMO RUN',True),lane)
    h.run(c,lambda:m.bytes(lane).endswith(h.lp.encode_frame(6,7,b'')))
    m.clear();m.feed(h.CLOSE,lane);h.wait_prompt(c,m,lane,False)
    assert m.bytes(lane)==h.ACK+b'> '
    record('OS handles explicit CLOSE during QUERY '+lane)

    c,m=setup(lane,['RASPROBE'])
    query(c,m,lane,cap(1,1,1),'0\n1\n1\n1\n')
    text,frames,raw=invoke(c,m,'RASPROBE BADFMT',lane)
    assert 'RASPROBE PASS\n' in text and not frames,text
    record('Alternative 1x1 surface and unsupported advertised formats '+lane)
    c,m=setup(lane,['RASPROBE'])
    query(c,m,lane,cap(65535,65535,7),'0\n65535\n65535\n7\n')
    text,frames,raw=invoke(c,m,'RASPROBE HUGE',lane)
    assert 'RASPROBE PASS\n' in text,text
    assert frames==[
        frame(5,words(65534,65534)+bytes([0x12,0x34,0x56])),
        frame(6,words(65534,65534,1)+bytes([255]*3)),
        frame(4,words(65534,65534,1,1)+bytes([1,224])),
        frame(9,bytes([1,0xAA,0x55,0xCC])+words(65534,65534))],frames
    trace(lane,'HUGE',raw,65535,65535)
    record('65535 dimensions: valid last pixel and no U16 coordinate/product wrap '+lane)
    for w,height,mask,message in [(320,480,7,'requires width'),(640,240,7,'requires height'),(640,480,2,'requires RGB332')]:
        c,m=setup(lane,['RASDEMO'])
        text,frames,raw=invoke(c,m,'RASDEMO RUN',lane,cap(w,height,mask))
        assert message in text and frames==[frame(7,[])],(text,frames)
    record('Demo rejects insufficient geometry/format before drawing '+lane)

c,m=h.boot();load(c,m,'RASDEMO',link=False)
m.feed(h.command('RASDEMO RUN'));h.wait_prompt(c,m)
assert b'ERR ENDPOINT REQUIRES LINKTERM\r\n> ' in m.bytes() and b'\xCE\x50' not in m.bytes()
record('RAW dispatch rejects managed raster module before user code')
report={'result':'PASS','scope':'Real OS/module machine code in functional ISA model; UART/TCP MMIO simulated, no physical timing or browser UI',
        'os_sha256':hashlib.sha256(h.IMAGE).hexdigest(),'results':results,'traces':traces}
result.parent.mkdir(parents=True,exist_ok=True);result.write_text(json.dumps(report,indent=2)+'\n')
