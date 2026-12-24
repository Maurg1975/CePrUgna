"""Run unchanged native game and media tests against Node Worker."""
import subprocess,sys
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
s=subprocess.Popen(['node','tests/js_worker_tcp.js'],stdout=subprocess.PIPE,text=True,cwd=ROOT)
try:
 p=str(int(s.stdout.readline()));print('Worker test port',p,flush=True)
 for t in ['games','media']:
  subprocess.run([sys.executable,'tests/'+t+'.py','--tcp-port',p],cwd=ROOT,check=True,timeout=240)
finally:s.terminate();s.wait(timeout=5)
