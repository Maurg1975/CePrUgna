"""Feed the exact native output of a new Worker VM to the new JS gates."""
import json, socket, subprocess, struct,zlib
from smoke import until,frames,text,cmd,PROMPT,CAP,ROOT
import link_protocol as lp
server=subprocess.Popen(['node','tests/js_worker_tcp.js'],stdout=subprocess.PIPE,text=True,cwd=ROOT)
try:
 port=int(server.stdout.readline())
 with socket.create_connection(('127.0.0.1',port),timeout=30) as s:
  raw=until(s,b'> ')
  s.sendall(b'LINKTERM\r'+CAP);entry=until(s,PROMPT);head,link=entry.split(b'OK LINK TERMINAL 1\r\n',1)
  obj=(ROOT/'modules/HELLO.bin').read_bytes();tid=0x1256
  cmd(s,f'LOAD {len(obj)} 0x{sum(obj)&65535:04X}')
  first=until(s,lp.encode_frame(3,1,b'SEND DATA\n'))
  s.sendall(lp.encode_frame(4,1,struct.pack('<HI',tid,len(obj))));begin=until(s,lp.encode_frame(4,5,struct.pack('<HBI',tid,0,0)))
  for i in range(0,len(obj),160):s.sendall(lp.encode_frame(4,2,struct.pack('<HI',tid,i)+obj[i:i+160]))
  s.sendall(lp.encode_frame(4,3,struct.pack('<HI',tid,zlib.crc32(obj))));last=until(s,PROMPT)
  def convert(x):return [{'endpoint':f.endpoint,'opcode':f.opcode,'payload':list(f.payload)} for f in frames(x)]
  payload={'raw':list(raw),'shell':convert(link),'load':convert(first+begin+last)}
  js="""require('./browser/guided_core.js');const fs=require('node:fs');const a=JSON.parse(fs.readFileSync(0,'utf8'));(async()=>{const boot=new CePrGuided.Gate('boot',{timeout:1000});for(const b of a.raw)boot.observe([b]);await boot.promise;const shell=new CePrGuided.Gate('shell',{timeout:1000});for(const f of a.shell)shell.frame(f);await shell.promise;const load=new CePrGuided.Gate('load',{name:'HELLO',timeout:1000});for(const f of a.load)load.frame(f);await load.promise;console.log('PASS actual Worker RAW boot, LINK and native LOAD confirmation gates');})().catch(e=>{console.error(e);process.exitCode=1;});"""
  print('RAW',repr(raw));print('LINK text',repr(text(link)));print('LOAD text',repr(text(first+begin+last)))
  subprocess.run(['node','-e',js],input=json.dumps(payload),text=True,cwd=ROOT,check=True)
finally:server.terminate();server.wait(timeout=5)
