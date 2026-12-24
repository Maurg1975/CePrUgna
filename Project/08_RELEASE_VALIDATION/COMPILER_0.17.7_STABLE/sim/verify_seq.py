from verify_copy import ROOT,fixture,run,BASE
import json,random
new,sn=fixture('SEQFIX');old,so=fixture('SEQFIX_OLD')
rng=random.Random(77);checks=0;bench=[]
def typed(img,s,typ,n,op,vals,needle,fn=None,limit=None):
 w=1 if typ=='byte' else 2;a=BASE+s[f'cepl_fixture_array_{typ}_{n}'];blob=b''.join(v.to_bytes(w,'little') for v in vals)
 def setup(c):
  c.r[0]=needle
  for i,v in enumerate(blob):c.mem[a+i]=v
 c=run(img,s,fn or f'{op}_{typ}_{n}',setup=setup)
 seq=vals if limit is None else vals[:limit]
 expected=seq.count(needle) if op=='count' else (seq.index(needle) if needle in seq else len(seq))
 assert c.r[0]==expected,(typ,n,op,needle,expected,c.r[0]);assert bytes(c.mem[a+i] for i in range(len(blob)))==blob
 return c.retired
for typ in ['byte','u16','s16']:
 maxv=255 if typ=='byte' else 65535
 for n in [1,15,16,17,19,33,257]:
  for needle in [0,1,maxv,maxv//2]:
   other=(needle+1)&maxv
   for vals in [[other]*n,[needle]*n,[needle if i%3==1 else other for i in range(n)]]:
    for op in ['count','find']:
     typed(new,sn,typ,n,op,vals,needle);checks+=1
for needle in range(256):
 vals=[(needle+1)&255]*33;vals[needle%33]=needle
 for op in ['count','find']:
  typed(new,sn,'byte',33,op,vals,needle);checks+=1
for op in ['count','find']:
 for pos in range(33):
  vals=[42]*33;vals[pos]=167
  typed(new,sn,'byte',33,op,vals,167,fn=f'prefix_{op}',limit=19);checks+=1
 for v in [0,167,255]:
  c=run(new,sn,'local_'+op,setup=lambda c:c.r.__setitem__(0,v));assert c.r[0]==(33 if (op=='count' and v==167) or (op=='find' and v!=167) else 0);checks+=1
 for n in [0,1,15,16,19,33]:
  a=BASE+sn['cepl_fixture_array_byte_33'];vals=[(i%5) for i in range(33)]
  def setup(c):
   c.r[0]=n;c.r[1]=2
   for i,v in enumerate(vals):c.mem[a+i]=v
  c=run(new,sn,'dyn_'+op,setup=setup);assert c.r[0]==(vals[:n].count(2) if op=='count' else (vals[:n].index(2) if 2 in vals[:n] else n));checks+=1
print('typed checks',checks,flush=True)
for typ in ['byte','u16','s16']:
 n=16385 if typ=='byte' else 8193
 for op in ['count','find']:
  for pattern in ['absent','last','dense']:
   vals=[42]*n
   if pattern=='last':vals[-1]=167
   if pattern=='dense':vals=[167 if i%3==0 else 42 for i in range(n)]
   a=typed(old,so,typ,n,op,vals,167);b=typed(new,sn,typ,n,op,vals,167);checks+=1
   bench.append(dict(type=typ,elements=n,operation=op,pattern=pattern,old_retired=a,new_retired=b,speedup=round(a/b,3)))
class Trace:
 def __init__(self,m,lo,hi):self.m=m;self.lo=lo;self.hi=hi;self.events=[]
 def __getitem__(self,a):
  v=self.m[a]
  if self.lo<=a<self.hi:self.events.append(('r',a,v))
  return v
 def __setitem__(self,a,v):self.m[a]=v
for op in ['count','find']:
 for addr in [0x01050001,0x02002001,0xffffff10]:
  for n in [0,1,17]:
   results=[]
   for img,s in [(old,so),(new,sn)]:
    def setup(c):
     c.r[0]=n;c.r[1]=0x1234
     for i in range(n*2):c.mem[addr+i]=0x34 if i%2==0 else 0x12
     c.mem=Trace(c.mem,addr,addr+n*2+2)
    c=run(img,s,'raw_'+op,(addr,),setup);results.append((c.r[0],c.mem.events))
   assert results[0]==results[1];checks+=1
report=dict(status='PASS',checks=checks,benchmark=bench);(ROOT/'SEQ_REPORT.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2),flush=True)
