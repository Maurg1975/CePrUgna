#!/usr/bin/env python3
"""TCP integration using real modules, real JS services, and an in-memory IndexedDB model."""
import argparse,base64,json,socket,subprocess,time
from collections import deque
from pathlib import Path
import smoke as s
import link_protocol as lp
ROOT=Path(__file__).resolve().parents[1]

def key(k):return lp.key_down(k)+lp.key_up(k)
def txt(t):return lp.utf8_fragment(t.encode())

def main():
 p=argparse.ArgumentParser();p.add_argument('--tcp-port',type=int,default=5053);a=p.parse_args()
 peer=subprocess.Popen(['node',str(ROOT/'tests/peer.js')],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True,bufsize=1)
 def ask(x):
  peer.stdin.write(json.dumps(x)+'\n');peer.stdin.flush();v=json.loads(peer.stdout.readline());assert 'error' not in v,v;return v
 try:
  source='MODULE VHELLO\nFORMAT CPM6\nVERSION 0 1 0\nCOMMAND RUN RUN\nDEFINE RUN\n CONSOLE LINE "VIRTUAL BUILD OK"\n RETURN\nEND\n'
  ask({'seed':[{'id':42,'name':'sample.txt','text':'first\nsecond\n'},{'id':43,'name':'vhello.cepr','text':source,'mime':'text/x-cepr'}]})
  with socket.create_connection(('127.0.0.1',a.tcp_port),timeout=90) as sock:
   assert b'CePrUgna OS 0.16.0' in s.until(sock,b'> ')
   sock.sendall(b'LINKTERM\r'+s.CAP);assert b'OK LINK TERMINAL 1' in s.until(sock,s.PROMPT)
   for tid,name in enumerate(('EDITOR','FILES','DEV'),100):s.load(sock,name,tid)
   def drive(command,actions):
    parser=lp.LinkParser();todo=deque(actions);tail=deque(maxlen=15);alltext=[];deadline=time.monotonic()+120;s.cmd(sock,command)
    while time.monotonic()<deadline:
     part=sock.recv(16384);assert part,'EOF'
     for f in parser.feed(part):
      if f.endpoint in (10,11) and f.opcode<128:
       response=ask({'ep':f.endpoint,'op':f.opcode,'payload':list(f.payload)});sock.sendall(lp.encode_frame(response['ep'],response['op'],bytes(response['payload'])))
      elif (f.endpoint,f.opcode)==(3,10):sock.sendall(s.CAP)
      elif (f.endpoint,f.opcode)==(3,1):
       tail.append(f.payload);alltext.append(f.payload)
       if todo and todo[0][0] in f.payload:
        token,action=todo.popleft();print('UI',token,flush=True);sock.sendall(action)
       if f.payload==b'> ' and not todo:
        assert not todo,(command,todo,tail);assert not parser.rejected_checksums;return b''.join(alltext)
    raise RuntimeError((command,todo,tail))
   def row(id):
    st=ask({'state':True});assert not st['handles'];return next(r for r in st['entries'] if r['id']==id)
   drive('EDITOR OPEN 42',[(b'F2 Save',txt('X')+key(59)),(b'SAVED',key(41))]);assert base64.b64decode(row(42)['data'])==b'Xfirst\nsecond\n';print('PASS EDITOR edit/save exact bytes',flush=True)
   drive('EDITOR OPEN 42',[(b'F2 Save',key(41))]);assert base64.b64decode(row(42)['data'])==b'Xfirst\nsecond\n';print('PASS EDITOR reopen',flush=True)
   out=drive('FILES RUN',[(b'E Open N New',key(41))]);assert b'sample.txt' in out;print('PASS FILES lists resource and exits',flush=True)
   # DEV picker for CePr source, one matching resource, select row 1.
   out=drive('DEV RUN',[(b'Choice:',txt('C')+key(40)),(b'PICKER: RESOURCES',b''),(b'1-8 Select',txt('1')+key(40)),(b'Choice:',txt('B')+key(40)),(b'Choice:',txt('Q')+key(40))]);assert b'DEV: BUILD OK' in out,out
   st=ask({'state':True});binary=next(r for r in st['entries'] if r['name'].upper()=='VHELLO.BIN');obj=base64.b64decode(binary['data']);assert obj[:4]==b'CPM6';print('PASS DEV build real compiler and catalog commit',flush=True)
   # Transfer the actual compiler output, rather than a pre-built fixture.
   s.load_bytes(sock,'VHELLO',103,obj);s.cmd(sock,'VHELLO RUN');assert b'VIRTUAL BUILD OK' in s.text(s.until(sock,s.PROMPT));print('PASS compiled output executes',flush=True)
 finally:peer.terminate();peer.wait()
if __name__=='__main__':main()
