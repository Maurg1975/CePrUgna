"""Generate deterministic oracle from original Python interpreter, run Node differential tests."""
import json,sys,random,subprocess,hashlib
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1];sys.path.insert(0,str(ROOT))
from vm.cpu16r4a32_isa3 import CPU16R4A32
from vm.machine import Memory, Machine, UART
class LogMemory(Memory):
 def __init__(self):super().__init__();self.writes=[]
 def __setitem__(self,a,v):self.writes.append([a&0xffffffff,v&255]);super().__setitem__(a,v)
def state(c):return {k:v for k,v in vars(c).items() if k!='mem'}
def main():
 rng=random.Random(3106);cases=[];c=CPU16R4A32();c.mem=LogMemory()
 for op in range(256):
  for p in range(8):
   I=0x11000 if p%2 else 0x1001000; regs=[rng.randrange(65536) for _ in range(4)]
   if p%3==0:regs[op>>2&3]=0
   aa=[0xf000,0x1ffff,0x1000040,0x17fffff] if p<4 else [0x10040,0xffffffff,UART,0x1000060];aa=aa[p%4:]+aa[:p%4]
   c.r=regs;c.a=aa;c.pc=I;c.epc=0x1000100;c.cause=0;c.trap_active=bool(p&1);c.fault_lock=False;c.retired=c.cycles=c.ill_count=c.irq_count=c.iret_count=0
   initial=json.loads(json.dumps(state(c)));c.mem.rx.clear();c.mem.rx.extend(b'AB');c.mem.tx.clear();c.mem.active=False
   data=[op,*rng.randbytes(4)];
   for j,v in enumerate(data):c.mem[I+j]=v
   c.mem.writes=[];irq=bool(p&2);trace=c.step(irq)
   cases.append(dict(initial=initial,data=data,irq=irq,trace=trace,state=state(c),writes=c.mem.writes.copy(),rx=list(c.mem.rx),tx=list(c.mem.tx),active=c.mem.active))
 # Boot memory full hash, exact architectural state and byte stream.
 v=Machine(True);v.boot();boot=dict(state=state(v.cpu),tx=list(v.mem.tx),hashes=[hashlib.sha256(x).hexdigest() for x in (v.mem.ws,v.mem.app,v.mem.sdram)])
 subprocess.run(['node',str(ROOT/'tests/js_cpu_vectors.js')],input=json.dumps(dict(cases=cases,boot=boot)),text=True,check=True,cwd=ROOT)
if __name__=='__main__':main()
