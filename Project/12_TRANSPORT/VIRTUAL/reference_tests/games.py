#!/usr/bin/env python3
"""Run original game binaries via LINK; isolated fresh VM per game."""
import argparse,socket,time
from pathlib import Path
import smoke as s,link_protocol as lp
ROOT=Path(__file__).resolve().parents[1]
class Game:
 def __init__(self,sock):self.sock=sock;self.parser=lp.LinkParser();self.text=b'';self.pos=0
 def wait(self,token):
  deadline=time.monotonic()+60
  while token not in self.text[self.pos:]:
   assert time.monotonic()<deadline,(token,self.text[-500:]);b=self.sock.recv(16384);assert b,'EOF'
   for f in self.parser.feed(b):
    if (f.endpoint,f.opcode)==(3,1):self.text+=f.payload
    elif (f.endpoint,f.opcode)==(3,10):self.sock.sendall(s.CAP)
   assert self.parser.rejected_checksums==0 and self.parser.rejected_headers==0
  self.pos=self.text.index(token,self.pos)+len(token)
 def send(self,t):s.cmd(self.sock,t)
def main():
 p=argparse.ArgumentParser();p.add_argument('--tcp-port',type=int,default=5053);p.add_argument('--only',nargs='*');a=p.parse_args()
 for i,path in enumerate(sorted((ROOT/'modules/games').glob('*.bin'))):
  name=path.stem
  if a.only and name not in a.only:continue
  with socket.create_connection(('127.0.0.1',a.tcp_port),timeout=65) as sock:
   assert b'CePrUgna OS 0.16.0' in s.until(sock,b'> ');sock.sendall(b'LINKTERM\r'+s.CAP);assert b'OK LINK TERMINAL 1' in s.until(sock,s.PROMPT)
   s.load_bytes(sock,name,300+i,path.read_bytes());g=Game(sock);g.send(name+' RUN')
   if name=='SUDOKUGAME':g.wait(b'Difficulty: ');g.send('1');g.wait(b'Row/action: ');g.send('0');g.wait(b'Game ended.');g.wait(b'> ');print('PASS SUDOKU start + normal quit',flush=True)
   else:
    g.wait(b'Players: ')
    if name=='TRISGAME':
     g.send('2')
     for row,col in [(1,1),(2,1),(1,2),(2,2),(1,3)]:g.wait(b'Row (1-3): ');g.send(str(row));g.wait(b'Column (1-3): ');g.send(str(col))
     g.wait(b'wins');g.wait(b'> ');print('PASS TRIS complete five-move game and shell return',flush=True)
    else:print(f'PASS {name} startup reaches interactive player prompt (not gameplay)',flush=True)
 print('GAMES PASS selected startup and interaction paths',flush=True)
if __name__=='__main__':main()
