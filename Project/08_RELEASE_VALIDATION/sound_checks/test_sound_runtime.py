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
cap=lambda major=0,minor=1,waves=15,voices=8,features=7,lo=20000,hi=20000000,duration=60000:struct.pack('<BBHBBIIH',major,minor,waves,voices,features,lo,hi,duration)
play=lambda voice,wave,freq,volume,duration:struct.pack('<HHIHH',voice,wave,freq,volume,duration)
play_wire=lambda voice,wave,freq,volume,duration:struct.pack('<BBIBH',voice,wave,freq,volume,duration)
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
names=['io','st','ready','major','minor','waves','voices','features','minfreq','maxfreq','duration','kind','voice','event','status','s0','s1','s7','s254','s255','s65535']
class Probe:
 def __init__(self,lane):self.lane=lane;self.c,self.m=setup(lane,'SNDPROBE');self.snapshot=None
 def step(self,ep,op,p=b'',want=None,atomic=False,frames=None):
  global checked
  text,fs,_=invoke(self.c,self.m,'SNDPROBE STEP',self.lane,wire(ep,op,p))
  lines=text.split('STATE\n',1)[1].split('ENDSTATE\n',1)[0].splitlines();s=dict(zip(names,map(int,lines)))
  assert len(lines)==len(names) and s['io']==0,(text,s)
  if want:
   for k,v in want.items():assert s[k]==v,(ep,op,k,v,s)
  if atomic:assert {k:v for k,v in s.items() if k not in ('st','io')}=={k:v for k,v in self.snapshot.items() if k not in ('st','io')},(self.snapshot,s)
  sounds=[f for f in fs if f.endpoint==7]
  if frames is not None:assert [(f.opcode,f.payload) for f in sounds]==frames,(sounds,frames)
  self.snapshot=s;checked+=1;return s,sounds
 def ctrl(self,op,p=b'',**kw):return self.step(250,op,p,**kw)
 def caps(self,payload=None,**kw):return self.step(7,33,cap() if payload is None else payload,**kw)
 def status(self,voice,event,status=0,reserved=0,**kw):return self.step(7,35,bytes([voice,event,status,reserved]),**kw)
 def reset(self):
  want={k:0 for k in names};want.update(s255=65535,s65535=65535)
  return self.ctrl(1,want=want,frames=[])
 def feedback(self,r):
  for data in r['responses']:
   for f in h.frames(bytes.fromhex(data)):self.step(f.endpoint,f.opcode,f.payload,want=dict(st=0))
class Demo:
 def __init__(self,lane):self.lane=lane;self.c,self.m=setup(lane,'SOUNDDEMO')
 def pump(self,incoming):
  self.m.clear();before=releases(self.m);self.m.feed(incoming,self.lane)
  waits={h.SYMS['uart_getc_raw_wait'],h.SYMS['link_recv_capture_wait']}
  h.run(self.c,lambda:not self.m.pending() and self.c.pc in waits)
  raw=self.m.bytes(self.lane);fs=h.frames(raw)
  assert h.word(self.m,'console_backend_link')==1 and self.m.active==self.lane and releases(self.m)==before
  assert all(f.endpoint!=0 for f in fs)
  return raw,fs
 def echo(self,pending=b''):
  text,_,_=invoke(self.c,self.m,'ECHO SOUND ALIVE',self.lane,pending);assert text.endswith('SOUND ALIVE\n> ')
def response_bytes(r):return b''.join(bytes.fromhex(x) for x in r['responses'])
def remember(lane,name,raw,responses):traces.append(dict(lane=lane,scenario=name,wire=bytes(raw).hex(),responses=responses))
try:
 for lane in ['uart','tcp']:
  p=Probe(lane);p.reset()
  p.ctrl(3,play(0,1,440000,64,400),want=dict(st=258),atomic=True,frames=[])
  p.ctrl(2,want=dict(st=0),atomic=True,frames=[(32,b'')])
  p.ctrl(4,u16(0),want=dict(st=0),atomic=True,frames=[(36,b'\0')])
  p.ctrl(4,u16(255),want=dict(st=0),atomic=True,frames=[(36,b'\xff')])
  p.ctrl(4,u16(256),want=dict(st=262),atomic=True,frames=[])
  p.ctrl(5,want=dict(st=0),atomic=True,frames=[(37,b'')])
  p.status(254,1,want=dict(st=0,kind=2,voice=254,event=1,s254=1))
  p.status(255,0,1,want=dict(st=0,voice=255,event=0,status=1,s254=1))
  p.status(255,1,want=dict(st=262),atomic=True,frames=[])
  p.reset();p.caps(want=dict(st=0,ready=1,major=0,minor=1,waves=15,voices=8,features=7,minfreq=20000,maxfreq=20000000,duration=60000,kind=1,s254=65535))
  p.ctrl(2,want=dict(st=0),atomic=True,frames=[(32,b'')])
  for n in [0,1,15,17,255]:p.caps(b'X'*n,want=dict(st=257),atomic=True,frames=[])
  for data,code in [(cap(major=1),259),(cap(minor=0),259),(cap(waves=0),261),(cap(waves=0x8000),261),(cap(voices=0),261),(cap(lo=20000001),261)]:p.caps(data,want=dict(st=code),atomic=True,frames=[])
  for op,n in [(33,16),(35,4)]:p.ctrl(6,u16(op,n),want=dict(st=260),atomic=True,frames=[])
  p.ctrl(6,u16(255,4),want=dict(st=256),atomic=True,frames=[])
  for ep,op,payload in [(4,5,b'\x01\0\0\0\0\0\0'),(7,2,b'pcm'),(7,49,b'synth'),(1,1,u16(41)),(7,32,b''),(7,34,b'play'),(7,255,b'future')]:p.step(ep,op,payload,want=dict(st=256),atomic=True,frames=[])
  record('RESET, asynchronous request, emergency stops, pre-cap STATUS and atomic capability validation '+lane)
  for args,code in [((8,1,440000,64,400),262),((65535,1,440000,64,400),262),((0,0,440000,64,400),263),((0,5,440000,64,400),263),((0,1,19999,64,400),264),((0,1,20000001,64,400),264),((0,1,440000,256,400),265),((0,1,440000,65535,400),265),((0,1,440000,64,60001),266)]:p.ctrl(3,play(*args),want=dict(st=code),atomic=True,frames=[])
  for args in [(0,1,20000,0,0),(7,4,20000000,255,60000),(1,2,65535,128,1),(1,3,65536,80,400)]:p.ctrl(3,play(*args),want=dict(st=0),atomic=True,frames=[(34,play_wire(*args))])
  p.ctrl(4,u16(8),want=dict(st=262),atomic=True,frames=[])
  p.caps(cap(waves=8,features=6),want=dict(st=0,waves=8,features=6))
  p.ctrl(3,play(0,1,440000,64,0),want=dict(st=263),atomic=True,frames=[])
  p.ctrl(3,play(0,4,440000,64,1),want=dict(st=267),atomic=True,frames=[])
  p.ctrl(3,play(0,4,440000,64,0),want=dict(st=0),atomic=True,frames=[(34,play_wire(0,4,440000,64,0))])
  p.caps(cap(minor=255,waves=0x800f,features=0x87,voices=255,lo=0,hi=0xffffffff,duration=65535),want=dict(st=0,minor=255,waves=0x800f,features=0x87,voices=255,maxfreq=0xffffffff,duration=65535,s254=0))
  for i,frequency in enumerate([0,65535,65536,0x7fffffff,0x80000000,0xffffffff]):
   for voice in [0,1,7,128,254]:
    args=(voice,1+i%4,frequency,255 if i%2 else 0,65535 if i%2 else 0)
    p.ctrl(3,play(*args),want=dict(st=0),atomic=True,frames=[(34,play_wire(*args))])
  p.status(254,1,want=dict(st=0,s254=1));p.ctrl(4,u16(254),want=dict(st=0),atomic=True,frames=[(36,b'\xfe')]);p.status(254,3,want=dict(st=0,s254=3))
  record('All PLAY guards; exact 9-byte packing, U32 frequencies and 255-voice capability range '+lane)
  p.reset();p.caps();p.status(0,1,want=dict(st=0,s0=1,kind=2,voice=0,event=1,status=0))
  p.status(0,0,2,want=dict(st=0,s0=1,event=0,status=2))
  p.status(255,0,250,want=dict(st=0,voice=255,event=0,status=250,s0=1))
  for n in [0,1,3,5,255]:p.step(7,35,b'X'*n,want=dict(st=257),atomic=True,frames=[])
  for args in [(0,1,0,1),(0,4,0,0),(0,0,0,0),(0,1,1,0),(0,2,3,0),(0,3,5,0)]:p.status(*args,want=dict(st=268),atomic=True,frames=[])
  p.status(8,1,want=dict(st=262),atomic=True,frames=[])
  for event in [1,1,2,2,3,3]:p.status(0,event,want=dict(st=0,s0=event,event=event,status=0))
  p.status(0,1,want=dict(st=0,s0=1));p.ctrl(5,want=dict(st=0),atomic=True,frames=[(37,b'')]);p.status(0,3,want=dict(st=0,s0=3));p.reset()
  record('STATUS atomicity, rejection preserves older voice, duplicate events and observed-only state '+lane)
  host.call(reset=True,enabled=True);p.reset();_,fs=p.ctrl(2);r=host.call(fs);assert len(r['responses'])==1;p.feedback(r)
  args=(0,4,440000,64,400);_,fs=p.ctrl(3,play(*args));r=host.call(fs);assert len(r['snapshot']['voices'])==1;p.feedback(r);assert p.snapshot['s0']==1
  r=host.call(advance_ms=399);assert not r['responses'];r=host.call(advance_ms=2);p.feedback(r);assert p.snapshot['s0']==2 and not r['snapshot']['voices']
  for args in [(0,1,261626,64,0),(1,4,523251,32,0)]:_,fs=p.ctrl(3,play(*args));p.feedback(host.call(fs))
  _,fs=p.ctrl(3,play(0,2,329628,128,0));r=host.call(fs);assert len(r['responses'])==2;p.feedback(r);assert p.snapshot['s0']==1 and p.snapshot['s1']==1
  _,fs=p.ctrl(4,u16(0));p.feedback(host.call(fs));assert p.snapshot['s0']==3
  _,fs=p.ctrl(4,u16(0));p.feedback(host.call(fs));assert p.snapshot['s0']==3
  _,fs=p.ctrl(5);r=host.call(fs);p.feedback(r);assert not r['snapshot']['voices'] and p.snapshot['s1']==3
  host.call(enabled=False);_,fs=p.ctrl(3,play(0,4,440000,64,0));p.feedback(host.call(fs));assert p.snapshot['event']==0 and p.snapshot['status']==2 and p.snapshot['s0']==3
  record('Compiled library against actual receiver: finite/end, overlapping voices, replacement, stop and disabled audio '+lane)

  d=Demo(lane);host.call(reset=True,enabled=True)
  def normal(name,enabled=True,stale=False):
   r=host.call(enabled=enabled)
   if stale:host.call(h.frames(wire(7,34,play_wire(7,4,440000,32,0))))
   raw,fs=d.pump(h.command('SOUNDDEMO RUN',True));allwire=bytearray(raw);responses=[];r=host.call(fs);injected=False
   for turn in range(40):
    responses.extend(r['responses']);incoming=response_bytes(r)
    if stale and not injected and any(f.opcode==35 and f.payload[1]==1 for f in h.frames(incoming)):
     incoming=wire(7,35,b'\0\2\0\0')+incoming;injected=True
    if not incoming:
     assert r['snapshot']['voices'],(name,turn)
     r=host.call(advance_ms=401);responses.extend(r['responses']);incoming=response_bytes(r);assert incoming
    raw,fs=d.pump(incoming);allwire.extend(raw);r=host.call(fs)
    if raw.endswith(h.FRAME_PROMPT):break
   else:raise AssertionError('SOUNDDEMO did not finish')
   text=h.text(bytes(allwire));plays=[f.payload for f in h.frames(bytes(allwire)) if (f.endpoint,f.opcode)==(7,34)]
   if enabled:
    assert text.endswith('SOUNDDEMO OK\n> '),text
    if stale:assert injected
    assert plays==[play_wire(0,w,f,64,400) for w,f in enumerate([261626,329628,391995,523251],1)]
   else:assert 'SOUNDDEMO ERROR 302 REMOTE 2\nCHECK ABILITA AUDIO' in text and len(plays)==1,text
   assert not r['snapshot']['voices'];d.echo();remember(lane,name,allwire,responses);record(name+' and ECHO in same LINK '+lane)
  normal('RUN-1',stale=True);normal('RUN-2');normal('audio-disabled',enabled=False);normal('RUN-after-enable')
  def holding():
   host.call(reset=True,enabled=True);allwire=bytearray();responses=[]
   raw,fs=d.pump(h.command('SOUNDDEMO HOLD',True));allwire.extend(raw);r=host.call(fs)
   for _ in range(3):
    if not r['responses']:break
    responses.extend(r['responses']);raw,fs=d.pump(response_bytes(r));allwire.extend(raw);r=host.call(fs)
   assert len(r['snapshot']['voices'])==1 and r['snapshot']['voices'][0]['endAt'] is None
   assert r['snapshot']['voices'][0]['freq']==440
   assert abs(r['snapshot']['voices'][0]['gain']-192/255*.2)<1e-12
   assert [f.payload for f in h.frames(bytes(allwire)) if (f.endpoint,f.opcode)==(7,34)]==[play_wire(0,4,440000,192,0)]
   assert 'SOUNDDEMO HOLD - 440 HZ; VOLUME 192; ESC STOPS' in h.text(bytes(allwire))
   return allwire,responses
  for name in ['HOLD-Escape','HOLD-malformed-status','HOLD-system-error','HOLD-stopped-by-peer','HOLD-rejected-replacement']:
   allwire,responses=holding()
   if name=='HOLD-Escape':
    r=host.call(advance_ms=120000);assert len(r['snapshot']['voices'])==1 and not r['responses']
    unrelated=wire(4,5,b'\x01\0\0\0\0\0\0')+wire(7,2,b'pcm')+wire(7,49,b'synth')+wire(1,1,u16(0x0129))+wire(1,2,u16(41))
    raw,fs=d.pump(unrelated);allwire.extend(raw);assert not fs and not raw.endswith(h.FRAME_PROMPT)
    incoming=wire(1,1,u16(41));ending='SOUNDDEMO CANCELLED\n> '
   elif name=='HOLD-malformed-status':incoming=wire(7,35,b'\0\1\0\1');ending='SOUNDDEMO ERROR 268 REMOTE 0\n> '
   elif name=='HOLD-system-error':incoming=wire(0,3,b'\x07\x22\x03\0\0\0');ending='SOUNDDEMO ERROR 301 REMOTE 0\n> '
   elif name=='HOLD-stopped-by-peer':
    r=host.call(h.frames(wire(7,36,b'\0')));responses.extend(r['responses']);incoming=response_bytes(r);ending='SOUNDDEMO ERROR 303 REMOTE 0\n> '
   else:
    r=host.call(h.frames(wire(7,34,play_wire(0,9,440000,64,0))));assert len(r['snapshot']['voices'])==1
    responses.extend(r['responses']);incoming=response_bytes(r);ending='CHECK ABILITA AUDIO IN CLIENT AND WAVEFORM SUPPORT\n> '
   raw,fs=d.pump(incoming);allwire.extend(raw);r=host.call(fs);assert h.text(raw).endswith(ending),(name,h.text(raw));assert not r['snapshot']['voices']
   d.echo(response_bytes(r));remember(lane,name,allwire,responses);record(name+' cleanup and LINK retained '+lane)
  for name,incoming,ending in [
   ('missing-cap-Escape',wire(1,1,u16(41)),'SOUNDDEMO CANCELLED\n> '),
   ('malformed-cap',wire(7,33,b'bad'),'SOUNDDEMO ERROR 257 REMOTE 0\n> '),
   ('insufficient-cap',wire(7,33,cap(features=3)),'SOUNDDEMO ERROR 300 REMOTE 0\n> '),
   ('system-error-before-cap',wire(0,3,b'\x07\x20\x03\0\0\0'),'SOUNDDEMO ERROR 301 REMOTE 0\n> ')]:
   host.call(reset=True,enabled=True);raw,fs=d.pump(h.command('SOUNDDEMO RUN',True));allwire=bytearray(raw);host.call(fs)
   raw,fs=d.pump(incoming);allwire.extend(raw);r=host.call(fs);assert h.text(raw).endswith(ending),h.text(raw)
   assert not r['snapshot']['voices'] and all(f.opcode!=34 for f in fs if f.endpoint==7)
   d.echo();remember(lane,name,allwire,[]);record(name+' cleanup and LINK retained '+lane)
  holding();d.m.clear();d.m.feed(h.CLOSE,lane);h.wait_prompt(d.c,d.m,lane,False);assert d.m.bytes(lane)==h.ACK+b'> '
  assert not host.call(reset=True)['snapshot']['voices']
  record('Explicit CLOSE during HOLD is OS-owned; client session reset silences audio '+lane)
 c,m=setup('uart','SOUNDDEMO',False)
 for cmd in ['SOUNDDEMO RUN','SOUNDDEMO HOLD']:
  m.clear();m.feed(h.command(cmd));h.wait_prompt(c,m);assert b'ERR ENDPOINT REQUIRES LINKTERM\r\n> ' in m.bytes()
 record('RAW rejects RUN and HOLD before entry')
 report=dict(result='PASS',scope=__doc__,demo_settings={'module_version':'0.1.1','run_volume':64,'hold_volume':192,'hold_frequency_hz':440,'hold_gain':192/255*.2},os_sha256=hashlib.sha256(h.IMAGE).hexdigest(),receiver_sha256=host.hashes,checked_probe_calls=checked,results=results,traces=traces)
 result.parent.mkdir(parents=True,exist_ok=True);result.write_text(json.dumps(report,indent=2)+'\n')
finally:host.stop()
