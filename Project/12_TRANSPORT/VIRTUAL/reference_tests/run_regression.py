#!/usr/bin/env python3
"""One-command autonomous regression. Requires Node for JS/FILE/BUILD tests only.
Starts private local server, never touches the user's browser IndexedDB.
"""
import argparse,os,re,subprocess,sys,threading,queue,time
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
JS=['test_catalog_metadata.js','test_delete_restrict_mock.js','test_file_native_db_mock.js','test_file_native_rc1.js','test_search_fulltext.js','test_search_index_mock.js','test_search_mock.js','test_search_native.js','verify_display_protocol.js']
def run(cmd):
 print('\n===',' '.join(map(str,cmd)),flush=True);subprocess.run(cmd,cwd=ROOT,check=True,timeout=600)
def main():
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('--skip-apps',action='store_true');p.add_argument('--skip-js',action='store_true');p.add_argument('--skip-games',action='store_true');p.add_argument('--skip-media',action='store_true');a=p.parse_args()
 run([sys.executable,'tests/test_machine.py'])
 run([sys.executable,'tests/test_fast_cpu.py'])
 if not a.skip_js:
  for name in JS:run(['node','browser/'+name])
 # OS assigns free ports atomically; avoid existing virtual or hardware sessions.
 server=subprocess.Popen([sys.executable,'-u','virtual.py','--no-browser','--port','0','--tcp-port','0'],cwd=ROOT,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True,bufsize=1)
 q=queue.Queue()
 def drain():
  for line in server.stdout:
   print('SERVER',line.rstrip(),flush=True)
   if 'TCP ' in line and 'http://' in line:q.put(line)
 t=threading.Thread(target=drain,daemon=True);t.start()
 try:
  line=q.get(timeout=20);m=re.search(r'http://127\.0\.0\.1:(\d+); TCP (\d+)',line);assert m,line;hp,tp=m.groups()
  run([sys.executable,'tests/smoke.py','--port',hp,'--tcp-port',tp])
  if not a.skip_apps:run([sys.executable,'tests/apps.py','--tcp-port',tp])
  if not a.skip_games:run([sys.executable,'tests/games.py','--tcp-port',tp])
  if not a.skip_media:run([sys.executable,'tests/media.py','--tcp-port',tp])
 finally:
  server.terminate()
  try:server.wait(timeout=5)
  except subprocess.TimeoutExpired:server.kill();server.wait()
  t.join(timeout=2)
 print('REGRESSION PASS (selected stages; no graphical or physical claim)',flush=True)
if __name__=='__main__':main()
