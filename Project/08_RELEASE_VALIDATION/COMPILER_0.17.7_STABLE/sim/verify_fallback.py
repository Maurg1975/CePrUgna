from verify_copy import fixture,run,ROOT
import json
class Trace:
 def __init__(self,m,ranges):self.m=m;self.ranges=ranges;self.events=[]
 def tracked(self,a):return any(lo<=a<hi for lo,hi in self.ranges)
 def __getitem__(self,a):
  v=self.m[a]
  if self.tracked(a):self.events.append(('r',a,v))
  return v
 def __setitem__(self,a,v):
  if self.tracked(a):self.events.append(('w',a,v&255))
  self.m[a]=v

def trace(image,symbols,src,dst,n):
 ranges=[(src-2,src+n+3),(dst-2,dst+n+3)]
 def setup(c):
  for lo,hi in ranges:
   for a in range(lo,hi):c.mem[a]=(a*31+7)&255
  c.mem=Trace(c.mem,ranges)
 c=run(image,symbols,'rawcopy',(dst,src,n),setup);return c.mem.events
old,so=fixture('FIXTURE_OLD');new,sn=fixture('FIXTURE'); cases=[]
for src,dst,n in [(0xFFFFFF00,0x01030000,16),(0x01030000,0xFFFFFF10,16),(0x02000001,0x02000002,33),(0x017ffff0,0x01030001,32),(0x01030001,0x017ffff0,32),(0x0001fff0,0x01030001,32),(0x01030001,0x0001fff0,32),(0xFFFFFF00,0xFFFFFF10,0)]:
 a=trace(old,so,src,dst,n);b=trace(new,sn,src,dst,n);assert a==b,(hex(src),hex(dst),n);cases.append(dict(src=hex(src),dst=hex(dst),n=n,accesses=len(a),status='PASS'))
(ROOT/'FALLBACK_REPORT.json').write_text(json.dumps(cases,indent=2)+'\n');print('PASS',len(cases),'legacy access traces')
