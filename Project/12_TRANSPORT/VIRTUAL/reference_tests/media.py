#!/usr/bin/env python3
"""Native media programs against original JS receivers with stubbed rendering/audio nodes."""
import argparse,base64,json,socket,subprocess,threading,queue,time
from pathlib import Path
import smoke as s,link_protocol as lp
ROOT=Path(__file__).resolve().parents[1]
def main():
 p=argparse.ArgumentParser();p.add_argument('--tcp-port',type=int,default=5053);a=p.parse_args()
 for n,name in enumerate(('VECTORLAB','RASTERLAB','MUSICDEMO')):
  with socket.create_connection(('127.0.0.1',a.tcp_port),timeout=60) as sock:
   assert b'CePrUgna OS 0.16.0' in s.until(sock,b'> ');sock.sendall(b'LINKTERM\r'+s.CAP);assert b'OK LINK TERMINAL 1' in s.until(sock,s.PROMPT);s.load(sock,name,500+n)
   peer=subprocess.Popen(['node',str(ROOT/'tests/media_peer.js')],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True,bufsize=1);states=queue.Queue();fail=[];cancelled=threading.Event();first_batch=threading.Event()
   def receive():
    try:
     for line in peer.stdout:
      x=json.loads(line)
      if 'error'in x:fail.append(x['error']);sock.shutdown(socket.SHUT_RDWR);return
      if 'wire'in x:
       b=base64.b64decode(x['wire']);sock.sendall(b)
       # Record first successful note batch; main loop cancels after scene commit.
       if name=='MUSICDEMO' and b[3:5]==bytes([7,68]) and b[10]<247 and b[11]==0 and int.from_bytes(b[12:14],'little')>0 and not cancelled.is_set():
        first_batch.set()
      else:states.put(x)
    except Exception as e:fail.append(str(e))
   t=threading.Thread(target=receive,daemon=True);t.start()
   def send(x):peer.stdin.write(json.dumps(x)+'\n');peer.stdin.flush()
   try:
    parser=lp.LinkParser();text=b'';s.cmd(sock,name+' RUN');deadline=time.monotonic()+120;done=False
    while not done:
     assert time.monotonic()<deadline and not fail,(name,fail,text[-500:]);b=sock.recv(16384);assert b,(name,fail,text[-500:])
     for f in parser.feed(b):
      if f.endpoint in (5,6,7,8,9):send({'ep':f.endpoint,'op':f.opcode,'payload':list(f.payload)})
      if name=="MUSICDEMO" and (f.endpoint,f.opcode)==(5,12) and first_batch.is_set() and not cancelled.is_set():cancelled.set();sock.sendall(lp.key_down(41)+lp.key_up(41))
      elif (f.endpoint,f.opcode)==(3,10):sock.sendall(s.CAP)
      elif (f.endpoint,f.opcode)==(3,1):
       text+=f.payload
       if f.payload==b'> ':done=True
    assert not parser.rejected_checksums and not parser.rejected_headers and not fail
    send({'state':True});x=states.get(timeout=5);c=x['state'];assert not x['vectorErrors'] and not x['rasterErrors'] and not x['vectorUnsupported'] and not x['rasterUnsupported'];assert b'ERR ENDPOINT' not in text
    if name=='VECTORLAB':assert c['vector']>0 and c['items']>0
    elif name=='RASTERLAB':assert all(x['rasterCounts']),x
    else:assert cancelled.is_set() and b'MUSICDEMO CANCELLED' in text and c['waves']==4 and c['notes']>0 and c['views']==['vector','terminal'] and c['vector']>0 and all(ack[1]==0 for ack in c['acks']),(text,x)
    print('PASS',name,json.dumps(x), 'text:',repr(text[-350:]),flush=True)
   finally:peer.stdin.close();peer.wait(timeout=5);t.join(timeout=2)
 print('MEDIA PASS: vector/raster protocol and MusicDemo startup/first batch/cancel; no physical audio or Canvas claim',flush=True)
if __name__=='__main__':main()
