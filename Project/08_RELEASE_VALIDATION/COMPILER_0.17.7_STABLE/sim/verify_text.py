from verify_copy import ROOT,fixture,run,BASE
import json,random
new,sn=fixture('TEXTFIX');old,so=fixture('TEXTFIX_OLD');rng=random.Random(56);checks=0;bench=[]
def test(img,s,n,a,b,op,fn=None):
 aa=BASE+s[f'cepl_fixture_array_a{n}'];bb=BASE+s[f'cepl_fixture_array_b{n}'];
 def setup(c):
  for i,v in enumerate(a):c.mem[aa+i]=v
  for i,v in enumerate(b):c.mem[bb+i]=v
 c=run(img,s,fn or f'{op}{n}',setup=setup)
 a0=a.split(b'\0')[0];b0=b.split(b'\0')[0];want=len(a0) if op=='len' else (0 if a0==b0 else 1 if a0<b0 else 2)
 assert c.r[0]==want,(n,op,a0[:20],b0[:20],c.r[0],want)
 assert bytes(c.mem[aa+i] for i in range(len(a)))==a and bytes(c.mem[bb+i] for i in range(len(b)))==b
 return c.retired
for n in [1,15,16,17,32,33,257]:
 for pos in sorted(set([0,n-1,n//2,min(1,n-1),min(2,n-1),min(3,n-1)])):
  a=bytearray(rng.randrange(1,256) for _ in range(n));a[pos]=0
  b=bytearray(a);b[pos+1:]=bytes(rng.randrange(256) for _ in range(n-pos-1))
  for op in ['len','cmp']:
   test(new,sn,n,bytes(a),bytes(b),op);checks+=1
  if pos:
   for i in sorted(set([0,pos-1,pos//2])):
    b=bytearray(a);b[i]=1 if a[i]>1 else 255
    for x,y in [(a,b),(b,a)]:test(new,sn,n,bytes(x),bytes(y),'cmp');checks+=1
for v in range(1,256):
 a=bytes([v,255-v or 255,0])+b'X'*13;b=bytes([v,255-v or 255,0])+b'Y'*13
 for op in ['len','cmp']:test(new,sn,16,a,b,op);checks+=1
for n in [17,257,16385]:
 a=b'A'*(n-1)+b'\0';b=a
 for op in ['len','cmp']:
  o=test(old,so,n,a,b,op);v=test(new,sn,n,a,b,op);checks+=1;bench.append(dict(n=n,op=op,old=o,new=v,speedup=round(o/v,3)))
 b=b'A'*(n-2)+b'B\0';o=test(old,so,n,a,b,'cmp');v=test(new,sn,n,a,b,'cmp');checks+=1;bench.append(dict(n=n,op='cmp_last',old=o,new=v,speedup=round(o/v,3)))
for fn,want in [('localtest',0),('literaltest',1)]:
 assert run(new,sn,fn).r[0]==want;checks+=1
# No NUL in a16: legacy walks into following b16; preserve this behavior.
for img,s in [(old,so),(new,sn)]:
 aa=BASE+s['cepl_fixture_array_a16'];bb=BASE+s['cepl_fixture_array_b16']
 def setup(c):
  for i in range(16):c.mem[aa+i]=65;c.mem[bb+i]=0
 c=run(img,s,'len16',setup=setup);assert c.r[0]==16;checks+=1
# Mixed bounds: first array is shorter; compare must fall back at its bound.
for x,y in [(b'A'*15+b'\0',b'A'*15+b'\0'+b'Z'*17),(b'A'*15+b'\0',b'A'*32+b'\0'),(b'A'*16,b'A'*16+b'\0'+b'Z'*16)]:
 results=[]
 for img,s in [(old,so),(new,sn)]:
  aa=BASE+s['cepl_fixture_array_a16'];bb=BASE+s['cepl_fixture_array_b33'];
  def setup(c):
   for i,v in enumerate(x):c.mem[aa+i]=v
   for i,v in enumerate(y):c.mem[bb+i]=v
   c.mem[aa+16]=0
  results.append(run(img,s,'mixed',setup=setup).r[0])
 assert results[0]==results[1];checks+=1
# Raw pointers use exactly the original access sequence, including peripheral-like addresses.
class Trace:
 def __init__(self,m,lo,hi):self.m=m;self.lo=lo;self.hi=hi;self.events=[]
 def __getitem__(self,a):
  v=self.m[a]
  if self.lo<=a<self.hi:self.events.append((a,v))
  return v
 def __setitem__(self,a,v):self.m[a]=v
for addr in [0x01050001,0x02002001,0xffffff00]:
 for fn in ['rawlen','rawcmp']:
  results=[]
  for img,s in [(old,so),(new,sn)]:
   def setup(c):
    for off in [0,32]:
     for i,v in enumerate(b'abcd\0Z'):c.mem[addr+off+i]=v
    c.mem=Trace(c.mem,addr,addr+40)
   c=run(img,s,fn,(addr,addr+32),setup);results.append((c.r[0],c.mem.events))
  assert results[0]==results[1];checks+=1
report=dict(status='PASS',checks=checks,benchmark=bench);(ROOT/'TEXT_REPORT.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2),flush=True)
