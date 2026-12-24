#!/usr/bin/env python3
"""Differential ISA tests against the unmodified reference; no RTL claim."""
import random,sys,time,statistics
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from vm import cpu16r4a32_isa3 as ref
from vm.fast_cpu import FastCPU
from vm.machine import Memory,Machine,UART

def state(c):return {k:v for k,v in vars(c).items() if k!='mem'}
def main():
 rng=random.Random(3106); a=ref.CPU16R4A32();b=FastCPU();a.mem=Memory();b.mem=Memory();n=0
 for op in range(256):
  for pattern in range(8):
   I=0x11000 if pattern%2 else 0x1001000
   imm=rng.randbytes(4); regs=[rng.randrange(65536) for _ in range(4)]
   if pattern%3==0:regs[op>>2&3]=0
   addresses=[0xf000,0x1ffff,0x1000040,0x17fffff] if pattern<4 else [0x10040,0xffffffff,UART,0x1000060]
   addresses=addresses[pattern%4:]+addresses[:pattern%4]
   for c in (a,b):
    c.r=regs.copy();c.a=addresses.copy();c.pc=I;c.epc=0x1000100;c.cause=0;c.trap_active=bool(pattern&1);c.fault_lock=False
    c.retired=c.cycles=c.ill_count=c.irq_count=c.iret_count=0
    c.mem.rx.clear();c.mem.rx.extend(b'AB');c.mem.tx.clear();c.mem.active=False
    for j,v in enumerate(bytes([op])+imm):c.mem[I+j]=v
   irq=bool(pattern&2); t=a.step(irq);u=b.step(irq)
   assert t==u and state(a)==state(b),(op,pattern,t,u,state(a),state(b))
   assert a.mem.app==b.mem.app and a.mem.ws==b.mem.ws and a.mem.sdram==b.mem.sdram and a.mem.rx==b.mem.rx and a.mem.tx==b.mem.tx and a.mem.active==b.mem.active,(op,pattern)
   n+=1
 print(f'PASS {n} single-step differential cases, all 256 encodings; IRQ/trap/unaligned/MMIO cases',flush=True)
 for addr in [0,0xefff,0xffff,0x10000,0x1fffd,0x1fffe,0x1ffff,0x20000,0x1000000,0x17ffffd,0x17ffffe,0x17fffff,0x1800000,0xffffffff]:
  for width in (16,32):
   val=rng.randrange(1<<width);getattr(ref,'wr'+str(width))(a.mem,addr,val);getattr(b.mem,'write'+str(width))(addr,val)
   assert getattr(ref,'dec'+str(width))(a.mem,addr)==getattr(b.mem,'read'+str(width))(addr)
 assert a.mem.app==b.mem.app and a.mem.ws==b.mem.ws and a.mem.sdram==b.mem.sdram
 print('PASS 28 word boundary/wrap comparisons',flush=True)
 x,y=Machine(True),Machine();x.boot();y.boot();assert x.mem.tx==y.mem.tx and state(x.cpu)==state(y.cpu) and x.mem.app==y.mem.app and x.mem.sdram==y.mem.sdram
 print(f'PASS original firmware and OS boot parity ({x.cpu.retired} instructions)',flush=True)
 # Synthetic loop in SDRAM, same instruction count and guest state. No MMIO or timing oracle.
 results={True:[],False:[]}
 for i in range(3):
  for reference in (True,False):
   v=Machine(reference);v.cpu.pc=0x1000000;v.cpu.a[0]=0x1001000
   v.mem.sdram[:7]=bytes([0x51,1,0,0x70,0xf1,0xfc,0xff]) # ADD R0,#1; ST16 [A0],R0; JMP -4
   t=time.perf_counter()
   for _ in range(300000):v.step()
   results[reference].append(time.perf_counter()-t)
   assert v.cpu.r[0]==(100000&65535) and v.mem.read16(0x1001000)==v.cpu.r[0]
 old,new=map(statistics.median,(results[True],results[False]));print(f'BENCH 300000 steps median 3 runs reference={old:.4f}s fast={new:.4f}s speedup={old/new:.3f}x; host-dependent',flush=True)
if __name__=='__main__':main()
