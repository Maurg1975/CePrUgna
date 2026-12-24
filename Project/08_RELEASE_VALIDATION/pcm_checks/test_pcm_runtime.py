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
cap=lambda major=0,minor=1,classes=1,formats=1,channels=1,data=240,lo=8000,hi=48000,bps=8000,buffer=4096:struct.pack('<BBHHBBHHHH',major,minor,classes,formats,channels,data,lo,hi,bps,buffer)
config_wire=lambda rate=8000,buffer=960:struct.pack('<BBHHH',1,1,rate,buffer,0)
config_status=lambda code=0,fmt=1,channels=1,reserved=0,rate=8000,buffer=960:struct.pack('<BBBBHH',code,fmt,channels,reserved,rate,buffer)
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
names=['io','st','ready','state','major','minor','classes','formats','channels','maxdata','minrate','maxrate','recommended','maxbuffer','rate','buffer','blockmax','credit','sequence','outstanding','drained','kind','status','delta']
class Probe:
 def __init__(self,lane):self.lane=lane;self.c,self.m=setup(lane,'PCMPROBE');self.snapshot=None;self.base=h.get32(self.m,h.SYMS['load_base_addr'])
 def step(self,ep,op,p=b'',want=None,atomic=False,frames=None):
  global checked
  text,fs,_=invoke(self.c,self.m,'PCMPROBE STEP',self.lane,wire(ep,op,p))
  lines=text.split('STATE\n',1)[1].split('ENDSTATE\n',1)[0].splitlines();s=dict(zip(names,map(int,lines)))
  assert len(lines)==len(names) and s['io']==0,(text,s)
  if want:
   for k,v in want.items():assert s[k]==v,(ep,op,k,v,s)
  if atomic:assert {k:v for k,v in s.items() if k not in ('st','io')}=={k:v for k,v in self.snapshot.items() if k not in ('st','io')},(self.snapshot,s)
  sounds=[f for f in fs if f.endpoint==7]
  if frames is not None:assert [(f.opcode,f.payload) for f in sounds]==frames,(sounds,frames)
  self.snapshot=s;checked+=1;return s,sounds
 def ctrl(self,op,p=b'',**kw):return self.step(250,op,p,**kw)
 def caps(self,payload=None,**kw):return self.step(7,2,cap() if payload is None else payload,**kw)
 def configured(self,payload=None,**kw):return self.step(7,4,config_status() if payload is None else payload,**kw)
 def credit(self,n,**kw):return self.step(7,6,u16(n),**kw)
 def reset(self):return self.ctrl(1,want={k:0 for k in names},frames=[])
 def feedback(self,r):
  for data in r['responses']:
   for f in h.frames(bytes.fromhex(data)):self.step(f.endpoint,f.opcode,f.payload,want=dict(st=0))
class Demo:
 def __init__(self,lane):self.lane=lane;self.c,self.m=setup(lane,'PCMDEMO')
 def pump(self,incoming):
  self.m.clear();before=releases(self.m);self.m.feed(incoming,self.lane)
  waits={h.SYMS['uart_getc_raw_wait'],h.SYMS['link_recv_capture_wait']}
  h.run(self.c,lambda:not self.m.pending() and self.c.pc in waits)
  raw=self.m.bytes(self.lane);fs=h.frames(raw)
  assert h.word(self.m,'console_backend_link')==1 and self.m.active==self.lane and releases(self.m)==before
  assert all(f.endpoint!=0 for f in fs)
  return raw,fs
 def echo(self,pending=b''):
  text,_,_=invoke(self.c,self.m,'ECHO PCM ALIVE',self.lane,pending);assert text.endswith('PCM ALIVE\n> ')
def response_bytes(r):return b''.join(bytes.fromhex(x) for x in r['responses'])
def remember(lane,name,raw,responses):traces.append(dict(lane=lane,scenario=name,wire=bytes(raw).hex(),responses=responses))
try:
 for lane in ['uart','tcp']:
  p=Probe(lane);p.reset()
  p.ctrl(3,u16(8000,960),want=dict(st=258),atomic=True,frames=[])
  p.ctrl(4,u16(1,1),want=dict(st=267),atomic=True,frames=[]);p.ctrl(5,want=dict(st=267),atomic=True,frames=[])
  p.ctrl(2,want=dict(st=0),atomic=True,frames=[(1,b'')]);p.ctrl(6,want=dict(st=0),atomic=True,frames=[(8,b'')]);p.ctrl(7,want=dict(st=0),atomic=True,frames=[(9,b'')])
  p.credit(960,want=dict(st=269),atomic=True,frames=[]);p.configured(want=dict(st=269),atomic=True,frames=[])
  p.caps(want=dict(st=0,ready=1,classes=1,formats=1,channels=1,maxdata=240,minrate=8000,maxrate=48000,recommended=8000,maxbuffer=4096,kind=1))
  for n in [0,1,15,17,255]:p.caps(b'X'*n,want=dict(st=257),atomic=True,frames=[])
  for kw,code in [({'major':1},259),({'minor':0},259),({'classes':2},261),({'formats':2},261),({'channels':2},261),({'data':0},261),({'data':254},261),({'lo':0},261),({'lo':48001},261),({'buffer':0},261)]:p.caps(cap(**kw),want=dict(st=code),atomic=True,frames=[])
  for ep,op,data in [(4,5,b'data'),(7,33,b'sound'),(7,49,b'synth'),(1,1,u16(41)),(7,1,b''),(7,5,b'pcm'),(7,255,b'future')]:p.step(ep,op,data,want=dict(st=256),atomic=True,frames=[])
  for op,n in [(2,16),(4,8),(6,2)]:p.ctrl(9,u16(op,n),want=dict(st=260),atomic=True,frames=[])
  record('RESET, emergency controls, out-of-phase replies, atomic CAP validation, null pointers and foreign families '+lane)
  for rate,buffer,code in [(7999,960,262),(48001,960,262),(8000,0,263),(8000,4097,263)]:p.ctrl(3,u16(rate,buffer),want=dict(st=code),atomic=True,frames=[])
  p.ctrl(3,u16(8000,960),want=dict(st=0,state=1,credit=0,sequence=0,drained=0),frames=[(3,config_wire())]);p.ctrl(3,u16(8000,960),want=dict(st=270),atomic=True,frames=[])
  p.credit(960,want=dict(st=269),atomic=True,frames=[])
  for n in [0,7,9]:p.configured(b'X'*n,want=dict(st=257),atomic=True,frames=[])
  for kw in [dict(reserved=1),dict(fmt=0),dict(channels=2),dict(rate=0),dict(rate=48001),dict(buffer=0),dict(buffer=4097)]:p.configured(config_status(**kw),want=dict(st=268),atomic=True,frames=[])
  p.configured(config_status(code=250,fmt=0,channels=0,rate=0,buffer=0),want=dict(st=0,state=0,status=250,kind=2,rate=0,buffer=0,drained=0))
  p.ctrl(3,u16(8000,960),want=dict(st=0,state=1));p.configured(want=dict(st=0,state=2,rate=8000,buffer=960,blockmax=240,credit=0,sequence=0,status=0))
  p.ctrl(4,u16(1,1),want=dict(st=267),atomic=True,frames=[]);p.ctrl(5,want=dict(st=267),atomic=True,frames=[])
  p.configured(want=dict(st=269),atomic=True,frames=[])
  for n in [0,959,961,65535]:p.credit(n,want=dict(st=271),atomic=True,frames=[])
  for n in [0,1,3,255]:p.step(7,6,b'X'*n,want=dict(st=257),atomic=True,frames=[])
  p.credit(960,want=dict(st=0,state=3,credit=960,outstanding=0,drained=1,kind=3,delta=960))
  record('CONFIG validation, rejected status, initial grant ordering and no sends before full initial credit '+lane)
  for n,capacity,code in [(0,240,264),(241,253,264),(240,239,265)]:p.ctrl(4,u16(n,capacity),want=dict(st=code),atomic=True,frames=[])
  p.ctrl(8,u16(1,1),want=dict(st=260),atomic=True,frames=[])
  for seq in range(4):p.ctrl(4,u16(240,253),want=dict(st=0,state=3,sequence=seq+1,credit=960-240*(seq+1),outstanding=240*(seq+1),drained=0),frames=[(5,u16(seq)+bytes(range(240)))])
  p.ctrl(4,u16(1,1),want=dict(st=266),atomic=True,frames=[])
  p.ctrl(5,want=dict(st=0,state=4),frames=[(7,b'')]);p.ctrl(5,want=dict(st=0,state=4),frames=[(7,b'')])
  p.credit(0,want=dict(st=0,state=4,credit=0,outstanding=960,drained=0,delta=0))
  p.credit(239,want=dict(st=0,credit=239,outstanding=721,drained=0));p.ctrl(4,u16(240,240),want=dict(st=266),atomic=True,frames=[])
  p.credit(1,want=dict(st=0,credit=240));p.ctrl(4,u16(240,240),want=dict(st=0,credit=0,sequence=5),frames=[(5,u16(4)+bytes(range(240)))])
  p.credit(960,want=dict(st=0,credit=960,outstanding=0,drained=1));p.credit(65535,want=dict(st=0,credit=960,outstanding=0,drained=1,delta=65535))
  p.ctrl(6,want=dict(st=0,state=0,ready=1,rate=0,buffer=0,credit=0,sequence=0,drained=0),frames=[(8,b'')])
  p.credit(240,want=dict(st=269),atomic=True,frames=[]);p.ctrl(4,u16(1,1),want=dict(st=267),atomic=True,frames=[])
  p.ctrl(3,u16(8000,960));p.configured();p.credit(960);p.ctrl(4,u16(3,253));p.ctrl(7,want=dict(st=0,state=0,rate=0,buffer=0,credit=0,sequence=0),frames=[(9,b'')]);p.ctrl(5,want=dict(st=267),atomic=True,frames=[])
  record('Exact PCM packing, credit consumption/refill/saturation, no oversend, STOP/FLUSH require renegotiation '+lane)
  p.caps(cap(minor=255,classes=65535,formats=65535,channels=255,data=253,lo=1,hi=65535,bps=0,buffer=65535),want=dict(st=0,minor=255,classes=65535,formats=65535,channels=255,maxdata=253,maxbuffer=65535))
  p.ctrl(3,u16(65535,65535),want=dict(st=0,state=1),frames=[(3,config_wire(65535,65535))]);p.configured(config_status(rate=65535,buffer=65535));p.credit(65535)
  p.ctrl(4,u16(253,253),want=dict(st=0,sequence=1,credit=65282,outstanding=253),frames=[(5,u16(0)+bytes(range(253)))])
  p.credit(65535,want=dict(st=0,credit=65535,outstanding=0,drained=1))
  symbols=json.loads((probes/'probe_symbols.json').read_text());addr=p.base+symbols['sequence_offset'];assert h.get16(p.m,addr)==p.snapshot['sequence']
  # White-box boundary setup only: production library and public SEND stay unchanged.
  h.put16(p.m,addr,65535)
  p.ctrl(4,u16(1,253),want=dict(st=0,sequence=0,credit=65534),frames=[(5,u16(65535)+b'\0')]);p.ctrl(4,u16(1,253),want=dict(st=0,sequence=1,credit=65533),frames=[(5,u16(0)+b'\0')])
  p.ctrl(6);p.caps();p.ctrl(3,u16(8000,960));p.caps(cap(data=1,lo=16000,hi=32000,buffer=1))
  p.configured(want=dict(st=0,state=2,rate=8000,buffer=960,blockmax=240));p.credit(960);p.ctrl(4,u16(2,2),want=dict(st=0,credit=958),frames=[(5,u16(0)+b'\0\1')]);p.ctrl(6)
  record('Full 255-byte payload, U16 window saturation, seeded sequence wrap and configuration capability snapshot '+lane)
  host.call(reset=True,enabled=True);p.reset();_,fs=p.ctrl(2);p.feedback(host.call(fs));_,fs=p.ctrl(3,u16(8000,960));p.feedback(host.call(fs));assert p.snapshot['credit']==960 and p.snapshot['state']==3
  for _ in range(4):_,fs=p.ctrl(4,u16(240,240));p.feedback(host.call(fs))
  assert p.snapshot['credit']==0;_,fs=p.ctrl(5);p.feedback(host.call(fs));r=host.call(advance_ms=54);assert not r['responses'];r=host.call(advance_ms=2);p.feedback(r);assert p.snapshot['credit']==240 and p.snapshot['drained']==0
  r=host.call(advance_ms=90);p.feedback(r);assert p.snapshot['credit']==960 and p.snapshot['drained']==1 and not r['snapshot']['pcm']['active']
  _,fs=p.ctrl(7);r=host.call(fs);assert p.snapshot['state']==0 and r['snapshot']['pcm']['config'] and not r['snapshot']['pcm']['playing']
  _,fs=p.ctrl(3,u16(8000,960));p.feedback(host.call(fs));assert p.snapshot['sequence']==0 and p.snapshot['credit']==960
  _,fs=p.ctrl(6);host.call(fs)
  record('Compiled library against actual receiver: prebuffer, timed credits, drain, FLUSH and fresh configuration '+lane)
  d=Demo(lane)
  def normal(name,enabled=True,stale=False):
   host.call(reset=True,enabled=enabled);raw,fs=d.pump(h.command('PCMDEMO RUN',True));allwire=bytearray(raw);responses=[];r=host.call(fs)
   if stale:r['responses'].insert(0,wire(7,6,u16(240)).hex())
   saw_wait_for_last=False
   for turn in range(140):
    responses.extend(r['responses']);incoming=response_bytes(r)
    if not incoming:
     assert r['snapshot']['pcm']['active'],(name,turn,r)
     sent=[f for f in h.frames(bytes(allwire)) if (f.endpoint,f.opcode)==(7,5)]
     if len(sent)==60:
      assert not bytes(allwire).endswith(h.FRAME_PROMPT);saw_wait_for_last=True
     r=host.call(advance_ms=31);responses.extend(r['responses']);incoming=response_bytes(r)
     if not incoming:continue
    raw,fs=d.pump(incoming);allwire.extend(raw);r=host.call(fs)
    if raw.endswith(h.FRAME_PROMPT):break
   else:raise AssertionError('PCMDEMO did not finish')
   text=h.text(bytes(allwire));commands=[f for f in h.frames(bytes(allwire)) if f.endpoint==7];data=[f.payload for f in commands if f.opcode==5]
   if enabled:
    assert text.endswith('PCMDEMO OK\n> '),text
    assert len(data)==60 and [struct.unpack('<H',p[:2])[0] for p in data]==list(range(60))
    wave=[128,134,140,146,151,155,158,159,160,159,158,155,151,146,140,134,128,122,116,110,105,101,98,97,96,97,98,101,105,110,116,122]
    expected=bytes(wave[(i*step)%32] for step in [1,2,3] for i in range(4800))
    assert b''.join(p[2:] for p in data)==expected and saw_wait_for_last
    assert [f.opcode for f in commands]==[8,1,3]+[5]*16+[7]+[5]*44+[8]
   else:assert 'PCMDEMO ERROR 302 REMOTE 2\nCHECK ABILITA AUDIO' in text and not data,text
   snap=r['snapshot'];assert not snap['pcm']['active'] and snap['pcm']['prebufferBytes']==0 and not snap['pcm']['playing'];assert not snap['voices'] and not snap['synth']
   d.echo(response_bytes(r));remember(lane,name,allwire,responses);record(name+' drain, cleanup and ECHO in same LINK '+lane)
  normal('RUN-1',stale=True);normal('RUN-2');normal('audio-disabled',enabled=False);normal('RUN-after-enable')
  def streaming():
   host.call(reset=True,enabled=True);raw,fs=d.pump(h.command('PCMDEMO RUN',True));allwire=bytearray(raw);responses=[];r=host.call(fs)
   for _ in range(4):
    if not r['responses']:break
    responses.extend(r['responses']);raw,fs=d.pump(response_bytes(r));allwire.extend(raw);r=host.call(fs)
   assert len(r['snapshot']['pcm']['active'])==16 and r['snapshot']['pcm']['credit']==0
   assert len([f for f in h.frames(bytes(allwire)) if (f.endpoint,f.opcode)==(7,5)])==16
   return allwire,responses
  for name,incoming,ending in [
   ('stream-Escape',wire(1,1,u16(41)),'PCMDEMO CANCELLED\n> '),
   ('malformed-credit',wire(7,6,b'\1'),'PCMDEMO ERROR 257 REMOTE 0\n> '),
   ('system-error',wire(0,3,b'\x07\x05\x03\0\0\0'),'PCMDEMO ERROR 301 REMOTE 0\n> '),
   ('unexpected-config-status',wire(7,4,config_status(buffer=3840)),'PCMDEMO ERROR 269 REMOTE 0\n> ')]:
   allwire,responses=streaming()
   if name=='stream-Escape':
    unrelated=wire(7,33,b'sound')+wire(7,49,b'synth')+wire(4,5,b'data')+wire(1,1,u16(0x0129))+wire(1,2,u16(41))
    raw,fs=d.pump(unrelated);allwire.extend(raw);assert not fs and not raw.endswith(h.FRAME_PROMPT)
   raw,fs=d.pump(incoming);allwire.extend(raw);r=host.call(fs);assert h.text(raw).endswith(ending),(name,h.text(raw));assert not r['snapshot']['pcm']['active'] and not r['snapshot']['pcm']['playing']
   assert not host.call(advance_ms=10000)['responses'];d.echo();remember(lane,name,allwire,responses);record(name+' stops queued audio and retains LINK '+lane)
  for name,incoming,ending in [
   ('missing-cap-Escape',wire(1,1,u16(41)),'PCMDEMO CANCELLED\n> '),
   ('malformed-cap',wire(7,2,b'bad'),'PCMDEMO ERROR 257 REMOTE 0\n> '),
   ('insufficient-cap',wire(7,2,cap(data=239)),'PCMDEMO ERROR 300 REMOTE 0\n> '),
   ('system-error-before-cap',wire(0,3,b'\x07\x01\x03\0\0\0'),'PCMDEMO ERROR 301 REMOTE 0\n> ')]:
   host.call(reset=True,enabled=True);raw,fs=d.pump(h.command('PCMDEMO RUN',True));allwire=bytearray(raw);host.call(fs)
   raw,fs=d.pump(incoming);allwire.extend(raw);r=host.call(fs);assert h.text(raw).endswith(ending),h.text(raw)
   assert not r['snapshot']['pcm']['active'] and all(f.opcode!=5 for f in fs if f.endpoint==7)
   d.echo();remember(lane,name,allwire,[]);record(name+' clean return '+lane)
  for name,reply,ending in [
   ('missing-initial-credit-Escape',wire(7,4,config_status(buffer=3840))+wire(1,1,u16(41)),'PCMDEMO CANCELLED\n> '),
   ('wrong-initial-credit',wire(7,4,config_status(buffer=3840))+wire(7,6,u16(3839)),'PCMDEMO ERROR 271 REMOTE 0\n> '),
   ('different-effective-rate',wire(7,4,config_status(rate=16000)),'PCMDEMO ERROR 300 REMOTE 0\n> ')]:
   host.call(reset=True,enabled=True);raw,fs=d.pump(h.command('PCMDEMO RUN',True));allwire=bytearray(raw);r=host.call(fs)
   raw,fs=d.pump(response_bytes(r));allwire.extend(raw);host.call(fs)
   raw,fs=d.pump(reply);allwire.extend(raw);r=host.call(fs);assert h.text(raw).endswith(ending),h.text(raw)
   assert not [f for f in h.frames(bytes(allwire)) if (f.endpoint,f.opcode)==(7,5)]
   d.echo();remember(lane,name,allwire,[]);record(name+' no premature PCM_DATA '+lane)
  streaming();d.m.clear();d.m.feed(h.CLOSE,lane);h.wait_prompt(d.c,d.m,lane,False);assert d.m.bytes(lane)==h.ACK+b'> '
  assert not host.call(reset=True)['snapshot']['pcm']['active'];record('CLOSE during stream is OS-owned; client reset stops PCM '+lane)
  # All three actual compiled demos loaded together, single uninterrupted LINK.
  chain=Demo(lane)
  for name in ['SOUNDDEMO','SYNTHDEMO']:
   old=h.module
   try:h.module=lambda n:(probes/(n+'.bin')).read_bytes();h.load(chain.c,chain.m,name,lane,True)
   finally:h.module=old
  host.call(reset=True,enabled=True)
  for name in ['SOUNDDEMO','SYNTHDEMO','PCMDEMO','SYNTHDEMO','SOUNDDEMO']:
   raw,fs=chain.pump(h.command(name+' RUN',True));allwire=bytearray(raw);responses=[];r=host.call(fs)
   for _ in range(160):
    incoming=response_bytes(r);responses.extend(r['responses'])
    if not incoming:
     r=host.call(advance_ms=31);incoming=response_bytes(r);responses.extend(r['responses'])
     if not incoming:continue
    raw,fs=chain.pump(incoming);allwire.extend(raw);r=host.call(fs)
    if raw.endswith(h.FRAME_PROMPT):break
   else:raise AssertionError('integration did not finish '+name)
   assert h.text(bytes(allwire)).endswith(name+' OK\n> '),(name,h.text(bytes(allwire)))
   snap=r['snapshot'];assert not snap['voices'] and not snap['synth'] and not snap['pcm']['active'] and snap['pcm']['prebufferBytes']==0 and not snap['pcm']['playing']
   chain.echo(response_bytes(r));remember(lane,'integration-'+name,allwire,responses)
  record('SOUND → SYNTH → PCM → SYNTH → SOUND with all modules loaded, same LINK and no audio leftovers '+lane)
 c,m=setup('uart','PCMDEMO',False);m.clear();m.feed(h.command('PCMDEMO RUN'));h.wait_prompt(c,m);assert b'ERR ENDPOINT REQUIRES LINKTERM\r\n> ' in m.bytes()
 record('RAW rejects RUN before entry')
 report=dict(result='PASS',scope=__doc__,demo_settings={'module_version':'0.1.1','format':'U8 mono','sample_rate_hz':8000,'buffer_bytes':3840,'block_bytes':240,'blocks':60,'duration_seconds':1.8,'frequencies_hz':[250,500,750],'sample_min':96,'sample_max':160},os_sha256=hashlib.sha256(h.IMAGE).hexdigest(),receiver_sha256=host.hashes,checked_probe_calls=checked,sequence_wrap_method='White-box seed of production NEXT_SEQ to 65535 by assembled symbol offset; two unchanged public SEND calls assert FFFF then 0000 on wire.',results=results,traces=traces)
 result.parent.mkdir(parents=True,exist_ok=True);result.write_text(json.dumps(report,indent=2)+'\n')
finally:host.stop()
