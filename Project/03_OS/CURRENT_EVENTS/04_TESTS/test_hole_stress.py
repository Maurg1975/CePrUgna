"""Deterministic hole reuse and module-table stress on real ISA3 interpreter."""
import sys,random
from pathlib import Path
ROOT=Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT))
import harness as h
from test_arbitrary_unload import load,cmd
baseobj=(ROOT/'fixtures'/'HELLO.bin').read_bytes()
for i in range(1,34):
 (ROOT/'fixtures'/f'M{i:04d}.bin').write_bytes(baseobj.replace(b'HELLO',f'M{i:04d}'.encode()))

c,m=h.boot();rng=random.Random(15231)
active=[];n=0;load_events=0;unload_events=0

# All modules have 1 command, and all live segments are 2-byte aligned.
def audit():
    assert h.word(m,'module_count')==len(active)
    assert h.word(m,'dynamic_count')==len(active)
    mt=h.SYMS['module_table'];dt=h.SYMS['dynamic_table']
    live=[]
    for i,name in enumerate(active):
        p=mt+i*14
        ptr=h.get32(m,p);b=h.get32(m,p+8)
        assert bytes(m[ptr+k] for k in range(5))==name.encode(),(i,name)
        assert h.get16(m,p+4)==i
        assert h.get16(m,p+6)==1
        assert h.get32(m,dt+i*16)!=0
        assert b%2==0
        live.append((b,b+190))
    assert h.get32(m,mt+len(active)*14)==0
    high=h.get32(m,h.SYMS['module_next_addr'])
    hole_count=h.word(m,'hole_count')
    assert 0<=hole_count<=16
    holes=[]
    for i in range(hole_count):
        s=h.get32(m,h.SYMS['hole_table']+i*8)
        e=h.get32(m,h.SYMS['hole_table']+i*8+4)
        assert s%2==0 and e%2==0 and s<e<=high,(hex(s),hex(e),hex(high))
        holes.append((s,e))
    intervals=sorted([(a,b,'live') for a,b in live]+[(a,b,'hole') for a,b in holes])
    for a,b in zip(intervals,intervals[1:]):
        assert a[1]<=b[0],intervals
    if not active:assert hole_count==0
    if active:
        chosen=active[rng.randrange(len(active))]
        assert 'Ciao da CePr' in cmd(c,m,chosen+' RUN')

for _ in range(60):
    can_load=n<33 and len(active)<16
    do_load=can_load and (not active or rng.randrange(100)<60)
    if do_load:
        n+=1;name=f'M{n:04d}';load(c,m,name);active.append(name);load_events+=1
    else:
        j=rng.randrange(len(active));name=active.pop(j)
        assert 'UNLOADED '+name in cmd(c,m,'UNLOAD '+name)
        unload_events+=1
    audit()
while active:
    j=rng.randrange(len(active));name=active.pop(j)
    assert 'UNLOADED '+name in cmd(c,m,'UNLOAD '+name)
    unload_events+=1
    audit()
assert h.get32(m,h.SYMS['module_next_addr'])==h.SYMS['os_image_end']
print(f'PASS deterministic fragmentation stress: {load_events} LOAD, {unload_events} arbitrary UNLOAD, no memory overlap')
