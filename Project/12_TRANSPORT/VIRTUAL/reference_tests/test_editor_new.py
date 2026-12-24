"""Reproduce physical Enter release vs a line of LINK/TEXT on the actual JS Worker."""
import subprocess,socket
from pathlib import Path
import smoke as s,link_protocol as lp
ROOT=Path(__file__).resolve().parents[1]
# Actual terminal profile: both charset banks, not the older one-bank smoke fixture.
CAP=subprocess.check_output(['node','-e',"process.stdout.write(require('./browser/terminal_core.js').TerminalModel.prototype.capabilitiesFrame.call(new (require('./browser/terminal_core.js').TerminalModel)()))"],cwd=ROOT)
server=subprocess.Popen(['node',str(ROOT/'tests/js_worker_tcp.js')],stdout=subprocess.PIPE,text=True,cwd=ROOT)
def line(t):return lp.utf8_fragment(t.encode()+b'\n')
def tap(t):return lp.utf8_fragment(t.encode())+lp.key_down(40)+lp.key_up(40)
try:
 port=int(server.stdout.readline())
 for method in ('tap','line'):
  with socket.create_connection(('127.0.0.1',port),timeout=15) as sock:
   assert b'CePrUgna OS 0.16.0' in s.until(sock,b'> ')
   sock.sendall(b'LINKTERM\r'+CAP);s.until(sock,s.PROMPT);s.load(sock,'EDITOR',100)
   sock.sendall(line('EDITOR NEW') if method=='line' else tap('EDITOR NEW'))
   p=lp.LinkParser();phase=0;out=b'';queries=0;done=False
   while not done:
    data=sock.recv(16384);assert data
    for f in p.feed(data):
     if (f.endpoint,f.opcode)==(3,10):queries+=1;sock.sendall(CAP)
     if (f.endpoint,f.opcode)!=(3,1):continue
     out+=f.payload
     if phase==0 and b'Type (' in out:
      sock.sendall((line if method=='line' else tap)('1'));phase=1
     if phase==1 and b'Resource name' in out:
      sock.sendall((line if method=='line' else tap)('Smart1'));phase=2
     if phase==2 and b'F2 Save' in out:
      sock.sendall(lp.key_down(41)+lp.key_up(41));phase=3
     if f.payload==b'> ':done=True;break
   assert queries==1 and not p.rejected_checksums
   if method=='tap':assert b'TERMINAL QUERY failed' in out and b'401' in out;print('REPRODUCED original EDITOR ERROR 401 (physical ENTER tap)',flush=True)
   else:assert phase==3 and b'EDITOR: Closed' in out and b'401' not in out;print('PASS EDITOR NEW via LINK/TEXT LF; opened and exited normally',flush=True)
finally:server.terminate();server.wait()
