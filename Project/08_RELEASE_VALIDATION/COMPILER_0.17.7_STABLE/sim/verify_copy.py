#!/usr/bin/env python3
from pathlib import Path
import subprocess,json
from cpu16r4a32_isa3 import CPU16R4A32
ROOT=Path(__file__).resolve().parents[1]; T=ROOT/'TEST'; BASE=0x01000000; SP=0x017ff000; RET=0x00808080

def fixture(stem):
 return (T/(stem+'.bin')).read_bytes(),json.loads(subprocess.check_output(['node',str(T/'symbols.js'),str(T/(stem+'.asm'))]))
def run(img,syms,fn,args=(),setup=lambda c:None):
 c=CPU16R4A32();c.pc=BASE+syms['cepl_fixture_fn_'+fn];c.a=[0,0,RET,SP]
 for i,v in enumerate(img):c.mem[BASE+i]=v
 for i,v in enumerate(args[:2]):c.a[i]=v
 if len(args)>2:c.r[0]=args[2]
 setup(c)
 for i in range(2500000):
  if c.pc==RET:break
  c.step();assert not c.fault_lock and not c.ill_count,(fn,args,hex(c.pc))
 else:raise AssertionError((fn,args,hex(c.pc),'timeout'))
 assert c.a[3]==SP and c.a[2]==RET,(fn,args,c.a)
 return c

def raw(img,s,src,dst,n):
 initial={a:(a*73+(a>>7)*17+91)&255 for start in (src,dst) for a in range(start-2,start+n+3)};expected=initial.copy()
 for i in range(n):expected[dst+i]=initial[src+i]
 def setup(c):
  for a,v in initial.items():c.mem[a]=v
 c=run(img,s,'rawcopy',(dst,src,n),setup)
 assert all(c.mem[a]==v for a,v in expected.items()),(hex(src),hex(dst),n,'memory mismatch')
 return c.retired

def main():
 img,s=fixture('FIXTURE'); old,so=fixture('FIXTURE_OLD'); total=0
 for base in (0x01020000,0x00012000,0x0102ffb0,0x02002000):
  for n in (0,1,2,3,4,5,7,15,16,17,33,65):
   for off in (0,1,2,3):
    for delta in (-35,-3,-1,0,1,3,35):
     src=base+off+64;raw(img,s,src,src+delta,n);total+=1
 print('PASS small raw cases',total,flush=True)
 for n in (16384,32767,32768,32769,65535):
  for delta in (-3,3,70001,-70001):
   raw(img,s,0x01050003,0x01050003+delta,n);total+=1
 for src,dst,n in [(0x017fffa0,0x01030001,16),(0x017ffff0,0x01030001,32),(0x01030001,0x017ffff0,32),(0x0001fff0,0x01030001,32),(0x01030001,0x0001fff0,32),(0x01020000,0x00012001,33),(0x00012001,0x01020000,33)]:
  raw(img,s,src,dst,n);total+=1
 expected={}
 def static_setup(c):
  for suffix,length,dlen in [('byte',33,35),('word',18,18),('long',20,20)]:
   src=BASE+s['cepl_fixture_array_src'+suffix];dst=BASE+s['cepl_fixture_array_dst'+suffix]
   for i in range(dlen):c.mem[dst+i]=0xA9;expected[dst+i]=0xA9
   for i in range(length):
    v=(i*23+17)&255;c.mem[src+i]=v;expected[src+i]=v;expected[dst+i]=v
 c=run(img,s,'staticcopy',setup=static_setup);assert all(c.mem[a]==v for a,v in expected.items());total+=1
 c=run(img,s,'localcopy');assert c.r[0]==7;total+=1
 bench=[]
 for n in (16,256,1024,16384,65535):
  for delta in (-3,3):
   a=raw(old,so,0x01050003,0x01050003+delta,n);b=raw(img,s,0x01050003,0x01050003+delta,n)
   bench.append(dict(bytes=n,direction='forward' if delta<0 else 'backward',old_retired=a,new_retired=b,speedup=round(a/b,3)))
 report=dict(raw_and_static_checks=total,status='PASS',benchmark=bench)
 (ROOT/'SIMULATOR_REPORT.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2),flush=True)
if __name__=='__main__':main()
