#!/usr/bin/env python3
"""Real OS/module code in functional ISA; UART/TCP are simulated, no hardware."""
from pathlib import Path
import json,sys,struct,hashlib
complete,probes,result=map(Path,sys.argv[1:4])
sys.path.insert(0,str(complete.resolve()/'03_OS/CURRENT_EVENTS/04_TESTS'))
import harness as h
assert hashlib.sha256(h.IMAGE).hexdigest()=='fa7e11116b1b1845f7cef8ee9a28dc6fd13908b33d8ccf016bc371b5042aa6a0'
expected=json.loads(next((h.ROOT/'07_MANAGED_MODULES').glob('TERMLAB*_expected.json')).read_text())
expected=[{k:v for k,v in x.items() if k!='function'} for x in expected]
results=[];traces=[]
def frame(op,p):return {'endpoint':3,'opcode':op,'payload':list(p)}
def words(*values):return struct.pack('<'+'H'*len(values),*values)
def caps(cols=80,rows=60,model=1,colors=16,palette=1,active=1,descs=None):
 if descs is None:descs=[(1,8,8,256,1)]
 return struct.pack('<HHBHHHB',cols,rows,model,colors,palette,active,len(descs))+b''.join(struct.pack('<HBBHB',*d) for d in descs)
def load(c,m,name,lane='uart',link=True,filename=None):
 old=h.module
 try:
  h.module=lambda n:(probes/((filename or n)+'.bin')).read_bytes();h.load(c,m,name,lane,link)
 finally:h.module=old
def setup(lane,name):
 c,m=h.boot();h.enter(c,m,lane);load(c,m,name,lane);return c,m
def invoke(c,m,line,lane,wire=b''):
 m.clear();before=sum(e[0]=='release' for e in m.events)
 m.feed(h.command(line,True)+wire,lane);h.wait_prompt(c,m,lane,True)
 raw=m.bytes(lane);fs=h.frames(raw)
 assert not any(f.endpoint==0 for f in fs)
 assert h.word(m,'console_backend_link')==1 and m.active==lane
 assert sum(e[0]=='release' for e in m.events)==before
 return h.text(raw),[frame(f.opcode,f.payload) for f in fs if f.endpoint==3],raw
def record(name,**extra):
 results.append({'test':name,'result':'PASS',**extra});print('PASS',name,flush=True)
def query(c,m,lane,payload=None,status=0,fields=(80,60,1,16,1,1,1)):
 payload=caps() if payload is None else payload
 text,fs,raw=invoke(c,m,'TERMPROBE Q',lane,h.lp.encode_frame(3,11,payload))
 want=''.join(str(x)+'\n' for x in (status,*fields))
 assert text.endswith(want+'> '),(text,want)
 assert [f for f in fs if f['opcode']!=1]==[frame(10,[])]
def probe(c,m,lane,name,no_output=False):
 text,fs,raw=invoke(c,m,'TERMPROBE '+name,lane)
 assert 'TERMPROBE PASS\n' in text and 'FAIL' not in text,text
 if no_output:
  assert text=='TERMPROBE '+name+'\nTERMPROBE PASS\n> ',text
  assert all(f['opcode']==1 for f in fs),fs
 return text,fs,raw
def trace(lane,phase,raw):traces.append({'lane':lane,'phase':phase,'wire':raw.hex()})
for lane in ['uart','tcp']:
 c,m=setup(lane,'TERMPROBE');probe(c,m,lane,'INIT',True)
 record('Every operation requires QUERY and getters begin empty '+lane)
 query(c,m,lane)
 text,fs,raw=probe(c,m,lane,'GOOD')
 assert frame(1,'Aé€😀'.encode()) in fs
 assert frame(14,[0,127,128,255]) in fs
 assert frame(15,[1,0,255,1]+[255]*8) in fs
 assert sum(f==frame(1,[]) for f in fs)==2
 trace(lane,'GOOD',raw)
 record('UTF-8 string parameter, cursor, colors, descriptors and native bytes '+lane)
 text,fs,raw=probe(c,m,lane,'BAD',True);trace(lane,'BAD',raw)
 record('Invalid arguments and 21 malformed/control UTF-8 fragments send no operation '+lane)
 text,fs,raw=probe(c,m,lane,'MAX');trace(lane,'MAX',raw)
 assert frame(1,[65]*255) in fs and frame(1,[84]*255) in fs
 assert frame(1,[65]*251+[240,159,152,128]) in fs
 assert frame(15,[1,0,0,31]+[255]*248) in fs
 record('255-byte UTF8/native/text, final four-byte scalar and 31 glyphs '+lane)
 faults=[b'',b'bad',caps(cols=0),caps(rows=0),caps(model=4),caps(colors=0),caps(colors=15),
         caps(palette=0),caps(palette=2),caps(model=0,colors=0,palette=1),caps(model=0,colors=1,palette=0),
         caps(active=0),caps(active=2),caps(active=1,descs=[]),caps(descs=[(0,8,8,256,1)]),
         caps(descs=[(1,8,8,256,1),(1,8,8,256,1)]),caps(active=2,descs=[(2,0,8,256,0)]),
         caps(active=2,descs=[(2,8,0,256,0)]),caps(active=2,descs=[(2,8,8,0,0)]),
         caps(active=2,descs=[(2,8,8,257,0)]),caps(active=2,descs=[(2,9,8,256,1)]),
         caps(active=2,descs=[(2,8,8,256,2)]),caps(descs=[(1,7,8,256,1)]),
         caps(descs=[(1,8,7,256,1)]),caps(descs=[(1,8,8,255,1)]),caps(descs=[(1,8,8,256,0)]),
         caps()+b'X',caps()[:-1],caps()[:11]+bytes([35])]
 for payload in faults:query(c,m,lane,payload,257)
 probe(c,m,lane,'CLEAR')
 probe(c,m,lane,'FORGET',True);probe(c,m,lane,'INIT',True)
 query(c,m,lane,b'bad',257,(0,0,0,0,0,0,0));probe(c,m,lane,'INIT',True)
 record('29 bad capabilities retain valid cache; FORGET blocks stale state '+lane)
 query(c,m,lane,caps(1,1,0,0,0,0,[]),fields=(1,1,0,0,0,0,0));probe(c,m,lane,'NONE',True)
 record('Monochrome terminal without native charsets '+lane)
 query(c,m,lane,caps(40,25,2,16,256,65535,[(65535,5,1,16,1)]),fields=(40,25,2,16,256,65535,1))
 probe(c,m,lane,'SMALL');record('Native code limits, five-pixel row padding, glyph at last code '+lane)
 query(c,m,lane,caps(active=65535,descs=[(65535,8,1,256,1)]),fields=(80,60,1,16,1,65535,1))
 text,fs,raw=probe(c,m,lane,'FULLGLYPH');assert frame(15,[255,255,5,251]+[128]*251) in fs
 record('Maximum 255-byte programmable-glyph frame '+lane)
 query(c,m,lane,caps(active=256,descs=[(256,8,8,256,0)]),fields=(80,60,1,16,1,256,1));probe(c,m,lane,'FIXED')
 record('Fixed charset selectable; glyph upload rejected '+lane)
 descs=[(i+1000,8,8,256,0) for i in range(34)]
 query(c,m,lane,caps(65535,65535,3,65535,65535,1033,descs),fields=(65535,65535,3,65535,65535,1033,34))
 text,fs,raw=probe(c,m,lane,'DESC');assert '1033\n' in text
 record('Maximum 34 descriptors, 250-byte capabilities and U16 geometry '+lane)
 c,m=setup(lane,'TERMDEMO')
 for repeat in range(2):
  text,fs,raw=invoke(c,m,'TERMDEMO RUN',lane,h.lp.encode_frame(3,11,caps()))
  assert 'TERMDEMO OK\n> ' in text,text
  start=fs.index(frame(10,[]));assert fs[start:start+len(expected)]==expected,fs
  trace(lane,'TERMDEMO',raw)
  text,fs,raw=invoke(c,m,'ECHO TERMINAL ALIVE',lane);assert text.endswith('TERMINAL ALIVE\n> ')
  trace(lane,'ECHO',raw)
 record('Two demo runs match 16 TERMLAB payloads and retain LINKTERM/ECHO '+lane)
 for payload,message in [(caps(cols=31),'requires 32'),(caps(rows=16),'requires 17'),(caps(palette=256),'requires CEPR'),(caps(active=256,descs=[(256,8,8,256,0)]),'requires USER')]:
  text,fs,raw=invoke(c,m,'TERMDEMO RUN',lane,h.lp.encode_frame(3,11,payload))
  assert message in text and [f for f in fs if f['opcode']!=1]==[frame(10,[])]
 record('Demo preflight rejects insufficient geometry/palette/charset before drawing '+lane)
 m.clear();m.feed(h.command('TERMDEMO RUN',True),lane)
 h.run(c,lambda:m.bytes(lane).endswith(h.lp.encode_frame(3,10,b'')))
 m.clear();m.feed(h.CLOSE,lane);h.wait_prompt(c,m,lane,False)
 assert m.bytes(lane)==h.ACK+b'> '
 record('Explicit CLOSE during QUERY is owned by OS '+lane)
 c,m=setup(lane,'TEXTADDR')
 for repeat in range(2):
  text,fs,raw=invoke(c,m,'TEXTADDR RUN',lane);assert text.endswith('TEXTADDR PASS\n> '),text
 text,fs,raw=invoke(c,m,'ECHO TEXT ALIVE',lane);assert text.endswith('TEXT ALIVE\n> ')
 record('TEXTCOPY/COMPARE STR/U32 global/local/parameter regression, truncation and stack return '+lane)
c,m=h.boot();load(c,m,'TERMDEMO',link=False);m.clear();m.feed(h.command('TERMDEMO RUN'));h.wait_prompt(c,m)
assert b'ERR ENDPOINT REQUIRES LINKTERM\r\n> ' in m.bytes() and b'\xCE\x50' not in m.bytes()
record('RAW dispatch rejects managed TERMINAL module')
c,m=h.boot();h.enter(c,m,'uart');load(c,m,'TEXTADDR','uart',filename='TEXTADDR_BEFORE')
text,fs,raw=invoke(c,m,'TEXTADDR RUN','uart');assert 'TEXTADDR FAIL GLOBAL DATA' in text,text
record('Original 0.17.1 reproduces TEXTCOPY failure; same source passes with 0.17.2',baseline_failure='TEXTADDR FAIL GLOBAL DATA')
report={'result':'PASS','scope':__doc__,'os_sha256':hashlib.sha256(h.IMAGE).hexdigest(),'results':results,'traces':traces}
result.parent.mkdir(parents=True,exist_ok=True);result.write_text(json.dumps(report,indent=2)+'\n')
