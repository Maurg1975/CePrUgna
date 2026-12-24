#!/usr/bin/env python3
"""Real OS/CePr binaries in functional ISA, coupled to the integrated JS receiver.
UART/TCP and Web Audio nodes/clock are simulated; no physical timing or audible output.
"""
from pathlib import Path
import sys,json,struct,hashlib,subprocess
complete,probes,result=map(Path,sys.argv[1:4]);complete=complete.resolve()
sys.path.insert(0,str(complete/'03_OS/CURRENT_EVENTS/04_TESTS'))
import harness as h
HERE=Path(__file__).resolve().parent
assert hashlib.sha256(h.IMAGE).hexdigest()=='fa7e11116b1b1845f7cef8ee9a28dc6fd13908b33d8ccf016bc371b5042aa6a0'
wire=h.lp.encode_frame
u16=lambda *v:struct.pack('<'+'H'*len(v),*v)
cap=lambda major=0,minor=1,sources=31,voices=8,features=31,lo=20000,hi=20000000,envelope=10000,bend=2400,ramp=5000:struct.pack('<BBHBBIIHHH',major,minor,sources,voices,features,lo,hi,envelope,bend,ramp)
config=lambda voice=0,source=4,pan=0,a=80,d=120,s=160,r=250:u16(voice,source,pan&65535,a,d,s,r)
config_wire=lambda voice=0,source=4,pan=0,a=80,d=120,s=160,r=250:struct.pack('<BBHHBHb',voice,source,a,d,s,r,pan)
note=lambda voice=0,freq=440000,velocity=224:struct.pack('<HIH',voice,freq,velocity)
note_wire=lambda voice=0,freq=440000,velocity=224:struct.pack('<BIB',voice,freq,velocity)
results=[];traces=[];checked=0
def record(name,**kw):results.append(dict(test=name,result='PASS',**kw));print('PASS',name,flush=True)
def setup(lane,name,link=True):
 c,m=h.boot()
 if link:h.enter(c,m,lane)
 old=h.module
 try:h.module=lambda n:(probes/(n+'.bin')).read_bytes();h.load(c,m,name,lane,link)
 finally:h.module=old
 return c,m
def releases(m):return sum(e[0]=='release' for e in m.events)
def invoke(c,m,line,lane,extra=b''):
 m.clear();before=releases(m);m.feed(h.command(line,True)+extra,lane);h.wait_prompt(c,m,lane,True)
 raw=m.bytes(lane);fs=h.frames(raw)
 assert h.word(m,'console_backend_link')==1 and m.active==lane and releases(m)==before
 assert all(f.endpoint!=0 for f in fs)
 return h.text(raw),fs,raw
class Host:
 def __init__(self):
  self.p=subprocess.Popen(['node',str(HERE/'host_receiver.js'),str(complete)],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True)
  self.hashes=self.call(reset=True)['hashes']
 def call(self,frames=(),**kw):
  self.p.stdin.write(json.dumps(dict(frames=[dict(endpoint=f.endpoint,opcode=f.opcode,payload=f.payload.hex()) for f in frames],**kw))+'\n');self.p.stdin.flush()
  r=json.loads(self.p.stdout.readline());assert not r.get('error') and not r['errors'],r;return r
 def stop(self):self.p.stdin.close();assert self.p.wait(timeout=5)==0
host=Host()
names=['io','st','ready','major','minor','sources','voices','features','minfreq','maxfreq','envelope','bend','ramp','kind','voice','event','status','s0','s1','s7','s254','s255','s65535','a','d','s','r']
class Probe:
 def __init__(self,lane):self.lane=lane;self.c,self.m=setup(lane,'SYNPROBE');self.snapshot=None
 def step(self,ep,op,p=b'',want=None,atomic=False,frames=None):
  global checked
  text,fs,_=invoke(self.c,self.m,'SYNPROBE STEP',self.lane,wire(ep,op,p))
  lines=text.split('STATE\n',1)[1].split('ENDSTATE\n',1)[0].splitlines();s=dict(zip(names,map(int,lines)))
  assert len(lines)==len(names) and s['io']==0,(text,s)
  if want:
   for k,v in want.items():assert s[k]==v,(ep,op,k,v,s)
  if atomic:assert {k:v for k,v in s.items() if k not in ('st','io','a','d','s','r')}=={k:v for k,v in self.snapshot.items() if k not in ('st','io','a','d','s','r')},(self.snapshot,s)
  sounds=[f for f in fs if f.endpoint==7]
  if frames is not None:assert [(f.opcode,f.payload) for f in sounds]==frames,(sounds,frames)
  self.snapshot=s;checked+=1;return s,sounds
 def ctrl(self,op,p=b'',**kw):return self.step(250,op,p,**kw)
 def caps(self,payload=None,**kw):return self.step(7,49,cap() if payload is None else payload,**kw)
 def status(self,voice,event,status=0,reserved=0,**kw):return self.step(7,54,bytes([voice,event,status,reserved]),**kw)
 def reset(self):
  want={k:0 for k in names};want.update(s255=65535,s65535=65535)
  return self.ctrl(1,want=want,frames=[])
 def feedback(self,r):
  for data in r['responses']:
   for f in h.frames(bytes.fromhex(data)):self.step(f.endpoint,f.opcode,f.payload,want=dict(st=0))
class Demo:
 def __init__(self,lane):self.lane=lane;self.c,self.m=setup(lane,'SYNTHDEMO')
 def pump(self,incoming):
  self.m.clear();before=releases(self.m);self.m.feed(incoming,self.lane)
  waits={h.SYMS['uart_getc_raw_wait'],h.SYMS['link_recv_capture_wait']}
  h.run(self.c,lambda:not self.m.pending() and self.c.pc in waits)
  raw=self.m.bytes(self.lane);fs=h.frames(raw)
  assert h.word(self.m,'console_backend_link')==1 and self.m.active==self.lane and releases(self.m)==before
  assert all(f.endpoint!=0 for f in fs)
  return raw,fs
 def echo(self,pending=b''):
  text,_,_=invoke(self.c,self.m,'ECHO SYNTH ALIVE',self.lane,pending);assert text.endswith('SYNTH ALIVE\n> ')
def response_bytes(r):return b''.join(bytes.fromhex(x) for x in r['responses'])
def remember(lane,name,raw,responses):traces.append(dict(lane=lane,scenario=name,wire=bytes(raw).hex(),responses=responses))
try:
 for lane in ['uart','tcp']:
  p=Probe(lane);p.reset()
  for op,payload in [(3,config()),(7,note()),(8,u16(0,700,350))]:p.ctrl(op,payload,want=dict(st=258),atomic=True,frames=[])
  p.ctrl(2,want=dict(st=0),atomic=True,frames=[(48,b'')])
  p.ctrl(4,u16(255),want=dict(st=0),atomic=True,frames=[(52,b'\xff')]);p.ctrl(4,u16(256),want=dict(st=262),atomic=True,frames=[])
  p.ctrl(5,want=dict(st=0),atomic=True,frames=[(55,b'')])
  p.status(254,1,want=dict(st=0,s254=1));p.status(255,0,250,want=dict(st=0,voice=255,event=0,status=250,s254=1));p.status(255,1,want=dict(st=262),atomic=True,frames=[])
  p.reset();p.caps(want=dict(st=0,ready=1,major=0,minor=1,sources=31,voices=8,features=31,minfreq=20000,maxfreq=20000000,envelope=10000,bend=2400,ramp=5000,kind=1,s254=65535))
  for n in [0,1,19,21,255]:p.caps(b'X'*n,want=dict(st=257),atomic=True,frames=[])
  for data,code in [(cap(major=1),259),(cap(minor=0),259),(cap(sources=0),261),(cap(sources=0x8000),261),(cap(voices=0),261),(cap(lo=20000001),261)]:p.caps(data,want=dict(st=code),atomic=True,frames=[])
  for op,n in [(49,20),(54,4)]:p.ctrl(6,u16(op,n),want=dict(st=260),atomic=True,frames=[])
  for ep,op,data in [(4,5,b'data'),(7,2,b'pcm'),(7,33,b'sound'),(1,1,u16(41)),(7,48,b''),(7,50,b'cfg'),(7,255,b'future')]:p.step(ep,op,data,want=dict(st=256),atomic=True,frames=[])
  p.ctrl(9,u16(1,2,3,4),want=dict(st=0,a=1,d=2,s=3,r=4),frames=[])
  p.ctrl(9,u16(10000,10000,256,10000),want=dict(st=265,a=1,d=2,s=3,r=4),frames=[])
  p.ctrl(10,want=dict(st=260,a=1,d=2,s=3,r=4),frames=[]);p.ctrl(11,want=dict(st=260),frames=[])
  record('CAP atomic validation, foreign families, null pointers, pre-CAP state and atomic envelope builder '+lane)
  for kw,code in [({'voice':8},262),({'source':0},263),({'source':6},263),({'a':10001},266),({'d':10001},266),({'r':10001},266),({'s':256},265),({'pan':128},269),({'pan':-128},269),({'pan':32767},269),({'pan':-32768},269)]:p.ctrl(3,config(**kw),want=dict(st=code),atomic=True,frames=[])
  for kw in [dict(voice=7,source=5,pan=-127,a=10000,d=0,s=255,r=10000),dict(pan=127),dict(pan=-1),dict(pan=0),dict(source=1,pan=-64)]:p.ctrl(3,config(**kw),want=dict(st=0),atomic=True,frames=[(50,config_wire(**kw))])
  for kw,code in [({'voice':8},262),({'freq':19999},264),({'freq':20000001},264),({'velocity':256},265)]:p.ctrl(7,note(**kw),want=dict(st=code),atomic=True,frames=[])
  for kw in [dict(freq=0,velocity=0),dict(voice=7,freq=20000000,velocity=255),dict(freq=20000)]:p.ctrl(7,note(**kw),want=dict(st=0),atomic=True,frames=[(51,note_wire(**kw))])
  for args,code in [((8,0,0),262),((0,2401,0),270),((0,(-2401)&65535,0),270),((0,0,5001),271),((0,0x8000,0),270)]:p.ctrl(8,u16(*args),want=dict(st=code),atomic=True,frames=[])
  for cents in [-2400,-700,0,700,2400]:p.ctrl(8,u16(0,cents&65535,5000),want=dict(st=0),atomic=True,frames=[(53,struct.pack('<BhH',0,cents,5000))])
  p.ctrl(4,u16(8),want=dict(st=262),frames=[])
  for features,kw,code in [(30,{},267),(15,{'source':5},267),(29,{'pan':1},267),(29,{},0)]:
   p.caps(cap(features=features));p.ctrl(3,config(**kw),want=dict(st=code),frames=[] if code else [(50,config_wire(**kw))])
  p.caps(cap(sources=8,features=27));p.ctrl(3,config(source=1),want=dict(st=263),frames=[]);p.ctrl(8,u16(0,0,0),want=dict(st=267),frames=[])
  record('CONFIG/NOTEON/BEND limits, feature/source negotiation and exact signed pan/bend wire packing '+lane)
  p.caps(cap(minor=255,sources=0x801f,features=255,voices=255,lo=0,hi=0xffffffff,envelope=65535,bend=32768,ramp=65535),want=dict(st=0,minor=255,sources=0x801f,features=255,voices=255,maxfreq=0xffffffff,envelope=65535,bend=32768,ramp=65535))
  for frequency in [0,65535,65536,0x7fffffff,0x80000000,0xffffffff]:
   for voice in [0,254]:p.ctrl(7,note(voice,frequency,255),want=dict(st=0),atomic=True,frames=[(51,note_wire(voice,frequency,255))])
  p.ctrl(3,config(254,5,-127,65535,65535,255,65535),want=dict(st=0),frames=[(50,config_wire(254,5,-127,65535,65535,255,65535))])
  for cents in [-32768,32767]:p.ctrl(8,u16(254,cents&65535,65535),want=dict(st=0),frames=[(53,struct.pack('<BhH',254,cents,65535))])
  p.status(254,6,want=dict(st=0,s254=6));p.caps(want=dict(st=0,s254=65535));p.caps(cap(voices=255),want=dict(st=0,s254=6))
  record('Future CAP bits, full U32 frequencies, extreme signed bend and 255-voice range '+lane)
  p.reset();p.caps();p.status(0,2,want=dict(st=0,s0=2));p.status(0,0,5,want=dict(st=0,s0=2,status=5))
  for n in [0,1,3,5,255]:p.step(7,54,b'X'*n,want=dict(st=257),atomic=True,frames=[])
  for args in [(0,1,0,1),(0,8,0,0),(0,0,0,0),(0,1,1,0),(0,6,3,0)]:p.status(*args,want=dict(st=268),atomic=True,frames=[])
  p.status(8,1,want=dict(st=262),atomic=True,frames=[])
  for event in range(1,8):p.status(0,event,want=dict(st=0,s0=event,event=event,status=0));p.status(0,event,want=dict(st=0,s0=event))
  p.ctrl(5,want=dict(st=0,s0=7),atomic=True,frames=[(55,b'')]);p.reset()
  record('All observed events, duplicate STATUS, rejection preservation and atomic malformed-status handling '+lane)
  host.call(reset=True,enabled=True);p.reset();_,fs=p.ctrl(2);p.feedback(host.call(fs))
  _,fs=p.ctrl(3,config(pan=-64));p.feedback(host.call(fs));assert p.snapshot['s0']==1
  _,fs=p.ctrl(7,note());p.feedback(host.call(fs));assert p.snapshot['s0']==2
  p.feedback(host.call(advance_ms=201));assert p.snapshot['s0']==3
  _,fs=p.ctrl(8,u16(0,(-700)&65535,350));p.feedback(host.call(fs));p.feedback(host.call(advance_ms=351));assert p.snapshot['s0']==4
  _,fs=p.ctrl(4,u16(0));p.feedback(host.call(fs));assert p.snapshot['s0']==5
  p.feedback(host.call(advance_ms=251));assert p.snapshot['s0']==6
  _,fs=p.ctrl(7,note());p.feedback(host.call(fs));assert p.snapshot['s0']==2
  _,fs=p.ctrl(5);r=host.call(fs);p.feedback(r);assert p.snapshot['s0']==7 and not r['snapshot']['synth'] and not r['snapshot']['configs']
  record('Compiled library complete lifecycle and configuration reuse against actual receiver '+lane)
  d=Demo(lane)
  def normal(name,enabled=True,stale=False):
   host.call(reset=True,enabled=enabled)
   if stale:
    host.call(h.frames(wire(7,50,config_wire())));host.call(h.frames(wire(7,51,note_wire())))
   raw,fs=d.pump(h.command('SYNTHDEMO RUN',True));allwire=bytearray(raw);responses=[];r=host.call(fs);injected=False
   for turn in range(80):
    responses.extend(r['responses']);incoming=response_bytes(r)
    if stale and not injected and any(f.opcode==54 and f.payload[1]==2 for f in h.frames(incoming)):
     incoming=wire(7,54,b'\0\6\0\0')+wire(7,54,b'\0\3\0\0')+incoming;injected=True
    if not incoming:
     assert r['snapshot']['synth'],(name,turn)
     r=host.call(advance_ms=201);responses.extend(r['responses']);incoming=response_bytes(r)
     if not incoming:continue
    raw,fs=d.pump(incoming);allwire.extend(raw);r=host.call(fs)
    if raw.endswith(h.FRAME_PROMPT):break
   else:raise AssertionError('SYNTHDEMO did not finish')
   text=h.text(bytes(allwire));commands=[(f.opcode,f.payload) for f in h.frames(bytes(allwire)) if f.endpoint==7]
   if enabled:
    assert text.endswith('SYNTHDEMO OK\n> '),text
    if stale:assert injected
    assert commands==[(55,b''),(48,b''),(50,config_wire(0,3,-64)),(50,config_wire(1,4,64)),(51,note_wire(0,261626,192)),(51,note_wire(1,391995,192)),(53,struct.pack('<BhH',0,700,350)),(52,b'\0'),(52,b'\1'),(50,config_wire(0,5,0,5,50,70,100)),(51,note_wire(0,0,128)),(52,b'\0'),(55,b'')],commands
   else:assert 'SYNTHDEMO ERROR 302 REMOTE 2\nCHECK ABILITA AUDIO' in text and len(commands)==4,text
   assert not r['snapshot']['synth'] and not r['snapshot']['configs'];d.echo(response_bytes(r));remember(lane,name,allwire,responses);record(name+' and ECHO in same LINK '+lane)
  normal('RUN-1',stale=True);normal('RUN-2');normal('audio-disabled',enabled=False);normal('RUN-after-enable')
  def holding():
   host.call(reset=True,enabled=True);allwire=bytearray();responses=[]
   raw,fs=d.pump(h.command('SYNTHDEMO HOLD',True));allwire.extend(raw);r=host.call(fs)
   for _ in range(5):
    if not r['responses']:break
    responses.extend(r['responses']);raw,fs=d.pump(response_bytes(r));allwire.extend(raw);r=host.call(fs)
   voices=r['snapshot']['synth'];assert len(voices)==1 and voices[0]['endAt'] is None
   assert voices[0]['freq']==440 and abs(voices[0]['gain']-224/255*.18)<1e-12
   assert 'SYNTHDEMO HOLD - 440 HZ; VELOCITY 224; ESC STOPS' in h.text(bytes(allwire))
   return allwire,responses
  for name in ['HOLD-Escape','HOLD-malformed-status','HOLD-system-error','HOLD-stopped-by-peer','HOLD-rejected-command']:
   allwire,responses=holding()
   if name=='HOLD-Escape':
    r=host.call(advance_ms=120000);assert len(r['snapshot']['synth'])==1
    raw,fs=d.pump(response_bytes(r));allwire.extend(raw);assert not fs
    unrelated=wire(4,5,b'\x01\0\0\0\0\0\0')+wire(7,2,b'pcm')+wire(7,33,b'sound')+wire(1,1,u16(0x0129))+wire(1,2,u16(41))
    raw,fs=d.pump(unrelated);allwire.extend(raw);assert not fs and not raw.endswith(h.FRAME_PROMPT)
    incoming=wire(1,1,u16(41));ending='SYNTHDEMO CANCELLED\n> '
   elif name=='HOLD-malformed-status':incoming=wire(7,54,b'\0\2\0\1');ending='SYNTHDEMO ERROR 268 REMOTE 0\n> '
   elif name=='HOLD-system-error':incoming=wire(0,3,b'\x07\x33\x03\0\0\0');ending='SYNTHDEMO ERROR 301 REMOTE 0\n> '
   elif name=='HOLD-stopped-by-peer':
    r=host.call(h.frames(wire(7,55,b'')));responses.extend(r['responses']);incoming=response_bytes(r);ending='SYNTHDEMO ERROR 303 REMOTE 0\n> '
   else:
    r=host.call(h.frames(wire(7,51,note_wire())));assert len(r['snapshot']['synth'])==1
    responses.extend(r['responses']);incoming=response_bytes(r);ending='CHECK ABILITA AUDIO IN CLIENT AND SYNTH SUPPORT\n> '
   raw,fs=d.pump(incoming);allwire.extend(raw);r=host.call(fs);assert h.text(raw).endswith(ending),(name,h.text(raw));assert not r['snapshot']['synth']
   d.echo(response_bytes(r));remember(lane,name,allwire,responses);record(name+' cleanup and LINK retained '+lane)
  for name,incoming,ending in [
   ('missing-cap-Escape',wire(1,1,u16(41)),'SYNTHDEMO CANCELLED\n> '),
   ('malformed-cap',wire(7,49,b'bad'),'SYNTHDEMO ERROR 257 REMOTE 0\n> '),
   ('insufficient-cap',wire(7,49,cap(features=15)),'SYNTHDEMO ERROR 300 REMOTE 0\n> '),
   ('system-error-before-cap',wire(0,3,b'\x07\x30\x03\0\0\0'),'SYNTHDEMO ERROR 301 REMOTE 0\n> ')]:
   host.call(reset=True,enabled=True);raw,fs=d.pump(h.command('SYNTHDEMO RUN',True));allwire=bytearray(raw);host.call(fs)
   raw,fs=d.pump(incoming);allwire.extend(raw);r=host.call(fs);assert h.text(raw).endswith(ending),h.text(raw)
   assert not r['snapshot']['synth'] and all(f.opcode!=51 for f in fs if f.endpoint==7)
   d.echo();remember(lane,name,allwire,[]);record(name+' cleanup and LINK retained '+lane)
  holding();d.m.clear();d.m.feed(h.CLOSE,lane);h.wait_prompt(d.c,d.m,lane,False);assert d.m.bytes(lane)==h.ACK+b'> '
  assert not host.call(reset=True)['snapshot']['synth'];record('Explicit CLOSE during HOLD is OS-owned; client session reset silences audio '+lane)
 c,m=setup('uart','SYNTHDEMO',False)
 for cmd in ['SYNTHDEMO RUN','SYNTHDEMO HOLD']:
  m.clear();m.feed(h.command(cmd));h.wait_prompt(c,m);assert b'ERR ENDPOINT REQUIRES LINKTERM\r\n> ' in m.bytes()
 record('RAW rejects RUN and HOLD before entry')
 report=dict(result='PASS',scope=__doc__,demo_settings={'module_version':'0.1.0','run_velocity':192,'noise_velocity':128,'hold_velocity':224,'hold_frequency_hz':440,'hold_gain':224/255*.18},os_sha256=hashlib.sha256(h.IMAGE).hexdigest(),receiver_sha256=host.hashes,checked_probe_calls=checked,results=results,traces=traces)
 result.parent.mkdir(parents=True,exist_ok=True);result.write_text(json.dumps(report,indent=2)+'\n')
finally:host.stop()
