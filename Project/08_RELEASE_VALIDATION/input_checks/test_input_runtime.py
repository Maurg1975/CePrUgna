#!/usr/bin/env python3
"""Real OS/module code in a functional ISA; simulated UART/TCP, no timing/hardware."""
from pathlib import Path
import sys,json,struct,hashlib
complete,probes,host,result=map(Path,sys.argv[1:5]);sys.path.insert(0,str(complete.resolve()/'03_OS/CURRENT_EVENTS/04_TESTS'))
import harness as h
assert hashlib.sha256(h.IMAGE).hexdigest()=='fa7e11116b1b1845f7cef8ee9a28dc6fd13908b33d8ccf016bc371b5042aa6a0'
results=[];traces=[];cases_checked=0
wire=h.lp.encode_frame
u16=lambda *v:struct.pack('<'+'H'*len(v),*v)
def pad(layout=0,axes=(),values=(),mask=0,flags=0):return bytes([layout,len(axes),len(values),flags])+struct.pack('<I',mask)+struct.pack('<'+'h'*len(axes),*axes)+u16(*values)
def setup(lane,name,link=True):
 c,m=h.boot()
 if link:h.enter(c,m,lane)
 old=h.module
 try:
  h.module=lambda n:(probes/(n+'.bin')).read_bytes();h.load(c,m,name,lane,link)
 finally:h.module=old
 return c,m
def invoke(c,m,line,lane,extra=b''):
 m.clear();before=sum(e[0]=='release' for e in m.events);m.feed(h.command(line,True)+extra,lane);h.wait_prompt(c,m,lane,True)
 raw=m.bytes(lane);fs=h.frames(raw)
 assert h.word(m,'console_backend_link')==1 and m.active==lane
 assert sum(e[0]=='release' for e in m.events)==before
 assert all(f.endpoint!=0 or f.opcode==16 for f in fs)
 return h.text(raw),fs,raw
def record(name,**extra):results.append({'test':name,'result':'PASS',**extra});print('PASS',name,flush=True)
class Model:
 def __init__(self):self.keys=set();self.pos=0;self.x=self.y=self.buttons=0;self.layout=0;self.axes=[];self.values=[];self.mask=0;self.clear()
 def clear(self):self.kind=self.key=self.changed=self.dx=self.dy=0;self.text=b''
 def decode(self,ep,op,p):
  self.clear();n=len(p)
  if not (ep==1 and 1<=op<=9 or ep==2 and op==1):return 256
  if ep==2:
   try:p.decode('utf-8')
   except UnicodeDecodeError:return 258
   self.text=p;self.kind=10;return 0
  if op in (1,2,3,4,5,6,7,9):
   if n!={1:2,2:2,3:0,4:4,5:4,6:2,7:4,9:0}[op]:return 257
   if op in (1,2):
    key=struct.unpack('<H',p)[0];old=key in self.keys
    if op==1 and not old and len(self.keys)==64:return 261
    if op==1:self.keys.add(key)
    else:self.keys.discard(key)
    self.changed=int(old!=(key in self.keys));self.key=key
   elif op==3:self.changed=int(bool(self.keys));self.keys.clear()
   elif op==4:self.x,self.y=struct.unpack('<HH',p);self.pos=1
   elif op in (5,7):self.dx,self.dy=struct.unpack('<HH',p)
   elif op==6:self.buttons=struct.unpack('<H',p)[0]
   elif op==9:self.axes=[0]*len(self.axes);self.values=[0]*len(self.values);self.mask=0
  else:
   if n<8:return 257
   layout,ac,bc,flags=p[:4]
   if layout>1 or ac>8 or bc>32 or flags or layout==1 and (ac!=4 or bc!=17):return 259
   if n!=8+2*ac+2*bc:return 257
   mask=struct.unpack_from('<I',p,4)[0]
   if mask>>bc:return 259
   self.layout=layout;self.mask=mask;self.axes=list(struct.unpack_from('<'+'H'*ac,p,8));self.values=list(struct.unpack_from('<'+'H'*bc,p,8+2*ac))
  self.kind=op;return 0
 def snapshot(self,st):
  axis=lambda i:self.axes[i] if i<len(self.axes) else 0
  value=lambda i:self.values[i] if i<len(self.values) else 0
  return [0,st,self.kind,self.key,self.changed,len(self.keys),self.pos,self.x,self.y,self.dx,self.dy,self.buttons,self.layout,len(self.axes),len(self.values),len(self.text),self.mask,*[int(k in self.keys) for k in [0,41,65535,224]],axis(0),axis(7),axis(0)^32768,axis(7)^32768,value(0),value(31),self.mask&1,(self.mask>>31)&1]
def check(c,m,model,lane,name,ep,op,p):
 global cases_checked
 st=model.decode(ep,op,p);text,fs,raw=invoke(c,m,'INPPROBE STEP',lane,wire(ep,op,p))
 try:
  lines=text.split('STATE\n',1)[1].split('ENDSTATE\n',1)[0].splitlines();nums=list(map(int,lines[:29]));assert nums==model.snapshot(st),(nums,model.snapshot(st))
  if model.kind==10:
   assert int(lines[29])==0;assert bytes(map(int,lines[30].split()))==model.text;assert lines[31:33]==['165','165']
  assert all(f.endpoint==3 for f in fs),fs
 except Exception as e:raise AssertionError((name,text)) from e
 cases_checked+=1
for lane in ['uart','tcp']:
 c,m=setup(lane,'INPPROBE');model=Model();invoke(c,m,'INPPROBE RESET',lane)
 keyseq=[(1,0),(1,0),(2,41),(1,41),(1,65535),(1,224),(2,65535),(2,65535),(3,None),(3,None)]
 for op,key in keyseq:check(c,m,model,lane,'keyboard transition',1,op,b'' if key is None else u16(key))
 record('Full U16 keys, duplicate/down-up idempotence and atomic ALL_KEYS_UP '+lane)
 for k in range(64):check(c,m,model,lane,'fill held keys '+str(k),1,1,u16(k))
 check(c,m,model,lane,'duplicate at capacity',1,1,u16(41));check(c,m,model,lane,'overflow keeps state',1,1,u16(65535));check(c,m,model,lane,'release frees slot',1,2,u16(63));check(c,m,model,lane,'high key after free',1,1,u16(65535));check(c,m,model,lane,'all up',1,3,b'')
 record('64 simultaneous keys, explicit capacity failure, reuse and reset '+lane)
 vectors=json.loads(host.read_text())['vectors']
 for v in vectors:check(c,m,model,lane,v['name'],v['endpoint'],v['opcode'],bytes(v['payload']))
 record('14 browser-generated pointer/gamepad vectors, signed extrema and neutral shape '+lane)
 # Seed independent state before interleaved errors/other services.
 for ep,op,p in [(1,1,u16(224)),(1,4,u16(1234,5678)),(1,6,u16(65535)),(1,8,pad(0,[-32768,32767],[123,65535],1))]:check(c,m,model,lane,'seed',ep,op,p)
 for op,p in [(1,b''),(1,b'X'),(2,b'abc'),(3,b'X'),(4,b'abc'),(5,b'abcde'),(6,b''),(7,b'bad'),(9,b'X')]:check(c,m,model,lane,'malformed fixed input',1,op,p)
 badpads=[b'',b'x'*7,pad(2),pad(0,flags=1),bytes([0,9,0,0])+b'\0'*22,bytes([0,0,33,0])+b'\0'*70,pad(1),pad(0,[],[],1),pad(0,[],[1],2),pad(1,[0]*4,[0]*17,1<<17),pad(0,[1],[1])+b'X',pad(0,[1],[1])[:-1]]
 for p in badpads:check(c,m,model,lane,'malformed controller',1,8,p)
 record('21 malformed INPUT frames preserve all persistent state '+lane)
 goodtext=[b'',b'\x00\x09\x0a\x0d\x1b\x7f',b'\xc2\x80\xc2\x9f','Aé€😀'.encode(),b'A'*255,b'A'*251+'😀'.encode(),'\U0010ffff'.encode(),b'\xed\x9f\xbf',b'\xee\x80\x80']
 for p in goodtext:check(c,m,model,lane,'valid TEXT exact copy',2,1,p)
 badtext=[b'\x80',b'\xbf',b'\xc0\x80',b'\xc1\xbf',b'\xc2',b'\xc2A',b'\xe0\x80\x80',b'\xe0\x9f\xbf',b'\xe1\x80',b'\xe1A\x80',b'\xe1\x80A',b'\xed\xa0\x80',b'\xed\xbf\xbf',b'\xf0\x80\x80\x80',b'\xf0\x8f\xbf\xbf',b'\xf1\x80\x80',b'\xf4\x90\x80\x80',b'\xf5\x80\x80\x80',b'\xff']
 for p in badtext:check(c,m,model,lane,'invalid UTF8',2,1,p)
 record('TEXT accepts NUL/control/scalars through 255 bytes; rejects 19 invalid UTF8 fragments '+lane)
 for ep,op,p in [(4,5,b'\x34\x12\x00'+b'\0'*4),(7,7,b'\x01\x00'),(5,10,b'\x00\x01\x04\x00\x03\x00\x03\x00'),(1,10,b'future'),(2,2,b'future'),(250,255,b'opaque'),(0,3,b'\x07\x01\x03\0\0\0')]:check(c,m,model,lane,'other service unchanged',ep,op,p)
 record('Other endpoints and future opcodes are explicit unhandled events '+lane)
 text,fs,raw=invoke(c,m,'INPPROBE GUARDS',lane);assert text.endswith('260\n257\n256\n262\n1\n257\n165\n260\n0\nGUARDS OK\n> '),text
 assert all(f.endpoint==3 for f in fs)
 record('Null/oversize/wrong-kind/short-output guards, no write on failure, empty TEXT '+lane)
 for mask in range(4):
  text,fs,raw=invoke(c,m,'INPPROBE INTEREST '+str(mask),lane)
  interests=[f.payload for f in fs if (f.endpoint,f.opcode)==(0,16)]
  assert interests==([u16(mask),u16(0)] if mask else [u16(0)]),(mask,interests)
  assert text.endswith('0\n> ')
 record('Interest masks 0..3 and OS cleanup on return '+lane)
 c,m=setup(lane,'INPUTDEMO')
 cap=wire(5,10,u16(256,4,3,3))
 # Inputs before capabilities and mixed service replies remain in one ordered dispatch loop.
 seq=wire(1,4,u16(60000,1000))+wire(4,5,b'\x34\x12\x00'+b'\0'*4)+wire(7,7,u16(1))+wire(2,1,b'hello\x00')+cap
 seq+=wire(1,1,u16(79))+wire(1,1,u16(79))+wire(1,2,u16(79))+wire(1,5,struct.pack('<hh',32767,-32768))+wire(1,6,u16(1))
 seq+=wire(1,8,pad(0,[-32768,32767],[12345],0))+wire(1,8,pad(1))+wire(1,9,b'')+wire(1,7,struct.pack('<hh',0,-1))+wire(1,1,u16(41))
 for repeat in range(2):
  text,fs,raw=invoke(c,m,'INPUTDEMO RUN',lane,seq)
  assert text.endswith('TEXT EVENTS 1\nOTHER EVENTS 2\nREJECTED INPUT 1\nINPUTDEMO OK\n> '),text
  assert [(f.opcode,list(f.payload)) for f in fs if f.endpoint==0]==[(16,[3,0]),(16,[0,0])]
  assert len([f for f in fs if (f.endpoint,f.opcode)==(5,9)])==1
  lines=[struct.unpack('<HH',f.payload) for f in fs if (f.endpoint,f.opcode)==(5,6)]
  assert lines==[(60000,1000),(62048,1000),(62048,1000),(62048,1000),(65535,0),(65535,0),(0,65535),(32768,32768),(32768,30720)],lines
  traces.append({'lane':lane,'phase':'INPUTDEMO','wire':raw.hex()})
  text,fs,raw=invoke(c,m,'ECHO INPUT ALIVE',lane);assert text.endswith('INPUT ALIVE\n> ')
  traces.append({'lane':lane,'phase':'ECHO','wire':raw.hex()})
 record('Two mixed-event demos, pre-capability input, duplicate keys, clamp, ECHO and LINK retained '+lane)
 for extra,ending in [(wire(1,1,u16(41)),'INPUTDEMO OK'),(wire(5,10,b'bad'),'INPUTDEMO ERROR 300'),(wire(0,3,b'\x05\x09\x03\0\0\0'),'INPUTDEMO ERROR 301')]:
  text,fs,raw=invoke(c,m,'INPUTDEMO RUN',lane,extra);assert text.endswith(ending+'\n> '),text
  assert not any(f.endpoint==5 and f.opcode not in (9,) for f in fs)
 record('Escape, malformed capabilities and SYSTEM ERROR during initialization clean up without RAW '+lane)
 m.clear();m.feed(h.command('INPUTDEMO RUN',True),lane);h.run(c,lambda:any(f.endpoint==0 and f.opcode==16 for f in h.lp.LinkParser().feed(m.bytes(lane))))
 m.clear();m.feed(h.CLOSE,lane);h.wait_prompt(c,m,lane,False);assert m.bytes(lane)==h.ACK+b'> '
 record('Explicit CLOSE during event wait remains OS-owned '+lane)
c,m=setup('uart','INPUTDEMO',False);m.feed(h.command('INPUTDEMO RUN'));h.wait_prompt(c,m);assert b'ERR ENDPOINT REQUIRES LINKTERM\r\n> ' in m.bytes()
record('RAW dispatch refuses the managed INPUT demo')
report={'result':'PASS','scope':__doc__,'os_sha256':hashlib.sha256(h.IMAGE).hexdigest(),'decoded_cases':cases_checked,'results':results,'traces':traces}
result.parent.mkdir(parents=True,exist_ok=True);result.write_text(json.dumps(report,indent=2)+'\n')
