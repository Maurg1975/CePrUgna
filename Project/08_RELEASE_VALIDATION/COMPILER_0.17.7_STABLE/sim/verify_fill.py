from verify_copy import ROOT,T,fixture,run,BASE
import json
class Trace:
 def __init__(self,m,start,end):self.m=m;self.start=start;self.end=end;self.events=[]
 def __getitem__(self,a):
  v=self.m[a]
  if self.start<=a<self.end:self.events.append(('r',a,v))
  return v
 def __setitem__(self,a,v):
  if self.start<=a<self.end:self.events.append(('w',a,v&255))
  self.m[a]=v
new,sn=fixture('FILLFIX');old,so=fixture('FILLFIX_OLD')
def raw(img,s,addr,n,v,trace=False):
 start=addr-2;end=addr+2*n+3
 expected={a:(a*31+7)&255 for a in range(start,end)}
 def setup(c):
  c.r[0]=n;c.r[1]=v
  for a,b in expected.items():c.mem[a]=b
  if trace:c.mem=Trace(c.mem,start,end)
 c=run(img,s,'rawfill',(addr,),setup)
 events=list(c.mem.events) if trace else None
 for i in range(n*2):expected[addr+i]=(v>>(8*(i%2)))&255
 assert all(c.mem[a]==b for a,b in expected.items()),(hex(addr),n,hex(v))
 return c.retired,events
checks=0
for base in [0x01050000,0x00014000,0x0105fffc,0x02002000]:
 for off in range(4):
  for n in [0,1,2,3,4,7,8,9,15,16,17,31,33,65]:
   for v in [0,0x12ab,0xffff]:
    raw(new,sn,base+off,n,v);checks+=1
print('small raw',checks,flush=True)
for typ,width,values in [('byte',1,[0,1,127,128,255]),('u16',2,[0,0x12ab,65535]),('s16',2,[0,0x8000,0xfffd]),('u32',4,[0,0x89abcdef,0xffffffff])]:
 for n in [1,3,7,8,15,16,17,31,33,257]:
  for v in values:
   a=BASE+sn[f'cepl_fixture_array_{typ}_{n}'];size=n*width
   def setup(c):
    if width==4:c.a[0]=v
    else:c.r[0]=v
    for i in range(-2,size+3):c.mem[a+i]=0x5a
   c=run(new,sn,f'fill_{typ}_{n}',setup=setup)
   assert bytes(c.mem[a+i] for i in range(size))==v.to_bytes(width,'little')*n,(typ,n,v)
   assert all(c.mem[a+i]==0x5a for i in [-2,-1,size,size+1,size+2]),(typ,n,v,'guard');checks+=1
for v in range(256):
 a=BASE+sn['cepl_fixture_array_byte_33']
 c=run(new,sn,'fill_byte_33',setup=lambda c:c.r.__setitem__(0,v));assert bytes(c.mem[a+i] for i in range(33))==bytes([v])*33;checks+=1
for n in [0,1,17,33]:
 a=BASE+sn['cepl_fixture_array_partial'];c=run(new,sn,'part',setup=lambda c:(c.r.__setitem__(0,n),c.r.__setitem__(1,167)))
 assert bytes(c.mem[a+i] for i in range(33))==bytes([167])*n+bytes(33-n);checks+=1
for v in [0,255,129]:
 c=run(new,sn,'local',setup=lambda c:c.r.__setitem__(0,v));assert c.r[0]==v;checks+=1
print('typed+raw',checks,flush=True)
traces=[]
for addr,n in [(0xffffff10,64),(0x02002001,33),(0x017ffff0,64),(0x0001fff0,64),(0x01050001,7),(0x01050001,31),(0xffffff10,0)]:
 a,ta=raw(old,so,addr,n,0x12ab,True);b,tb=raw(new,sn,addr,n,0x12ab,True);assert ta==tb,(addr,n);traces.append(dict(addr=hex(addr),words=n,accesses=len(ta)));checks+=1
bench=[]
for n in [8,32,128,512,8192,32767,32768,65535]:
 a,_=raw(old,so,0x01050001,n,0x12ab);b,_=raw(new,sn,0x01050001,n,0x12ab);checks+=1
 bench.append(dict(bytes=n*2,old_retired=a,new_retired=b,speedup=round(a/b,3)))
for typ,width,v in [('byte',1,167),('u16',2,0x12ab),('u32',4,0x89abcdef)]:
 def setup(c):
  if width==4:c.a[0]=v
  else:c.r[0]=v
 a=run(old,so,f'fill_{typ}_257',setup=setup).retired;b=run(new,sn,f'fill_{typ}_257',setup=setup).retired
 bench.append(dict(type=typ,bytes=257*width,old_retired=a,new_retired=b,speedup=round(a/b,3)))
report=dict(checks=checks,status='PASS',legacy_traces=traces,benchmark=bench)
(ROOT/'FILL_REPORT.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2),flush=True)
