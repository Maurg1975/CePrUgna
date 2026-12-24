"""Exercise the real JS worker using existing LINK tests through test-only TCP adapter."""
import argparse,subprocess,sys,socket
from pathlib import Path
from smoke import exercise
ROOT=Path(__file__).resolve().parents[1]
p=argparse.ArgumentParser();p.add_argument('--apps',action='store_true');p.add_argument('--large',action='store_true');a=p.parse_args()
server=subprocess.Popen(['node',str(ROOT/'tests/js_worker_tcp.js')],stdout=subprocess.PIPE,text=True,cwd=ROOT)
try:
 port=int(server.stdout.readline());exercise(socket.create_connection(('127.0.0.1',port),timeout=30),a.large)
 if a.apps:subprocess.run([sys.executable,'tests/apps.py','--tcp-port',str(port)],cwd=ROOT,check=True,timeout=300)
 print('PASS JS Worker regression',flush=True)
finally:
 server.terminate();server.wait(timeout=5)
