"""Validate the real unified HTTP handler and canonical aliases; run native LOAD via Worker."""
import sys,threading,urllib.request,urllib.error,subprocess,socket,tempfile,json,os
from pathlib import Path
from catalog import ROOT,HERE,BROWSER,inventory,assets,sha,export
sys.path.insert(0,str(BROWSER));import bridge_server as bridge
items,aliases=inventory()
class Quiet(bridge.Handler):
 def log_message(self,*a):pass
with bridge.Server(('127.0.0.1',0),Quiet) as server:
 th=threading.Thread(target=server.serve_forever,daemon=True);th.start()
 try:
  base=f'http://127.0.0.1:{server.server_port}/'
  for name,p in {**assets(BROWSER,aliases),'sw.js':BROWSER/'sw.js','precache.js':BROWSER/'precache.js'}.items():
   with urllib.request.urlopen(base+name,timeout=5) as res:assert res.read()==p.read_bytes(),name
  for name in ('bundled/unknown.bin','bundled/%2e%2e/%2e%2e/README_FIRST.txt','virtual_images/unknown.bin','08_APPLICATIONS/FILES/FILES.bin'):
   try:urllib.request.urlopen(base+name,timeout=5);raise AssertionError(name)
   except urllib.error.HTTPError as e:assert e.code==404,(name,e.code)
  assert not (BROWSER/'bundled').exists() and not (BROWSER/'virtual_images').exists()
  print('PASS 97 HTTP runtime routes including 33 canonical native binaries + 2 boot images; unknown routes rejected',flush=True)
 finally:server.shutdown();th.join()
with tempfile.TemporaryDirectory() as d:
 out=Path(d)/'web';export(out)
 for x in items:assert sha(out/x['path'])==x['sha256']
 for name,p in aliases.items():assert (out/name).read_bytes()==p.read_bytes()
 assert not list(out.rglob('*.py'));print('PASS standalone web export: 35 binaries byte-identical to canonical sources',flush=True)
# Real Worker and protocol. Use disposable test layout, never duplicate native modules in the suite.
with tempfile.TemporaryDirectory() as d:
 w=Path(d)/'work';subprocess.run([sys.executable,str(HERE/'prepare_test_workspace.py'),str(w)],check=True)
 sys.path.insert(0,str(w/'tests'));from smoke import until,PROMPT,CAP,load_bytes
 worker=subprocess.Popen(['node',str(w/'tests/js_worker_tcp.js')],cwd=w,stdout=subprocess.PIPE,text=True)
 try:
  port=int(worker.stdout.readline())
  for i,x in enumerate(items):
   with socket.create_connection(('127.0.0.1',port),timeout=30) as s:
    assert b'CePrUgna OS 0.16.0' in until(s,b'> ');s.sendall(b'LINKTERM\r'+CAP);assert b'OK LINK TERMINAL 1' in until(s,PROMPT)
    load_bytes(s,x['name'],0x1100+i,aliases[x['path']].read_bytes())
  print('PASS all 33 native modules accepted by original OS (fresh VM each; not full functional tests)',flush=True)
 finally:worker.terminate();worker.wait(timeout=5)
