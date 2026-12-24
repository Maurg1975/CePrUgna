from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
import harness as h
ROOT=Path(__file__).resolve().parent
HELLO=(ROOT/'fixtures'/'HELLO.bin').read_bytes()
for name in ('BRAVO','CHARL','DELTA','ALPHA'):
 assert len(name)==5
 assert HELLO.count(b'HELLO')==1
 (ROOT/'fixtures'/f'{name}.bin').write_bytes(HELLO.replace(b'HELLO',name.encode()))


def cmd(c,m,s):
 m.clear();m.feed(h.command(s));h.wait_prompt(c,m,limit=12_000_000)
 return m.bytes().decode(errors='replace')

def load(c,m,name,corrupt_checksum=False):
 obj=(ROOT/'fixtures'/f'{name}.bin').read_bytes()
 m.clear();m.feed(h.command(f'LOAD {len(obj)} {(sum(obj)+int(corrupt_checksum))&65535}'))
 h.run(c,lambda:m.bytes().endswith(b'SEND HEX\r\n'),limit=3_000_000)
 m.feed(obj.hex().encode());h.wait_prompt(c,m,limit=12_000_000)
 out=m.bytes().decode(errors='replace')
 if corrupt_checksum:
  assert 'NOT LOADED' in out and 'LOADED '+name not in out,out[-300:]
 else:
  assert 'LOADED '+name in out,out[-300:]
 return out

def check(c,m,active,holes=None,top=None):
 assert h.word(m,'module_count')==len(active),(h.word(m,'module_count'),active)
 assert h.word(m,'dynamic_count')==len(active),h.word(m,'dynamic_count')
 table=h.SYMS['module_table']; dyn=h.SYMS['dynamic_table']
 ptrs=[]
 for i,n in enumerate(active):
  p=table+14*i
  ptr=h.get32(m,p)
  assert bytes(m[ptr+k] for k in range(len(n)))==n.encode(),(n,hex(ptr))
  idx=h.get16(m,p+4)
  assert idx==i,(n,idx,i)
  assert h.get16(m,p+6)==1
  assert h.get32(m,dyn+16*idx)!=0
  ptrs.append(h.get32(m,p+8))
 assert h.get32(m,table+14*len(active))==0
 if holes is not None: assert h.word(m,'hole_count')==holes,(h.word(m,'hole_count'),holes)
 if top is not None: assert h.get32(m,h.SYMS['module_next_addr'])==top
 return ptrs

c,m=h.boot()
base=h.get32(m,h.SYMS['module_next_addr'])
assert base>=h.SYMS['os_image_end']
load(c,m,'HELLO');check(c,m,['HELLO'],0)
load(c,m,'EPTEST');check(c,m,['HELLO','EPTEST'],0)
load(c,m,'BRAVO');check(c,m,['HELLO','EPTEST','BRAVO'],0)
top=h.get32(m,h.SYMS['module_next_addr'])
# Arbitrary middle removal: survivors retain exact addresses and functionality.
before=check(c,m,['HELLO','EPTEST','BRAVO'],0)
assert 'UNLOADED EPTEST' in cmd(c,m,'UNLOAD EPTEST')
after=check(c,m,['HELLO','BRAVO'],1,top)
assert after==[before[0],before[2]],(before,after)
assert 'Ciao da CePr' in cmd(c,m,'HELLO RUN')
assert 'Ciao da CePr' in cmd(c,m,'BRAVO RUN')
# Failed checksum must not consume or damage a hole.
load(c,m,'CHARL',corrupt_checksum=True)
check(c,m,['HELLO','BRAVO'],1,top)
# Valid smaller module reuses the freed address; remainder persists as hole.
load(c,m,'CHARL')
check(c,m,['HELLO','BRAVO','CHARL'],1,top)
assert h.get32(m,h.SYMS['module_table']+14*2+8)==before[1]
assert 'Ciao da CePr' in cmd(c,m,'CHARL RUN')
# Reclaim top, coalescing with the remainder of middle hole.
assert 'UNLOADED BRAVO' in cmd(c,m,'UNLOAD BRAVO')
check(c,m,['HELLO','CHARL'],0)
assert 'Ciao da CePr' in cmd(c,m,'CHARL RUN')
# Reload into freshly recovered top, then unload oldest and middle.
load(c,m,'DELTA');check(c,m,['HELLO','CHARL','DELTA'],0)
assert 'UNLOADED HELLO' in cmd(c,m,'UNLOAD HELLO')
check(c,m,['CHARL','DELTA'],1)
assert 'UNLOADED CHARL' in cmd(c,m,'UNLOAD CHARL')
check(c,m,['DELTA'],1)
assert 'Ciao da CePr' in cmd(c,m,'DELTA RUN')
assert 'UNLOADED DELTA' in cmd(c,m,'UNLOAD DELTA')
check(c,m,[],0,base)
assert 'NO MODULES' in cmd(c,m,'UNLOAD DELTA')
# Fresh load after full coalescing must begin at the original base.
load(c,m,'ALPHA');
assert check(c,m,['ALPHA'],0)[0]==base
assert 'ERR NO SUCH MODULE' in cmd(c,m,'UNLOAD UNKNOWN')
check(c,m,['ALPHA'],0)
assert 'Ciao da CePr' in cmd(c,m,'ALPHA RUN')
assert 'UNLOADED ALPHA' in cmd(c,m,'UNLOAD ALPHA')
check(c,m,[],0,base)
print('PASS arbitrary unload + surviving commands + hole reuse + failed-checksum rollback + full coalescence')
