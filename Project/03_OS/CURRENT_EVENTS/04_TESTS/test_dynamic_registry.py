#!/usr/bin/env python3
"""Growth, pointer stability, fragmentation, memory pressure, BREAK, both CPM1 profiles.
Runs actual assembled OS on ISA3 interpreter, not a hardware timing test.
"""
import struct, random
import harness as h
HELLO=(h.FIX/'HELLO.bin').read_bytes()
LINK=(h.FIX/'LINK_v0.1.1_RC1.bin').read_bytes()
FW=h.FW

def setprofile(sdram):
    fw=bytearray(FW)
    fw[0x60:0x80]=(struct.pack('<HHHHIIHHIIHH',0x5043,0x314D,1,2,0x01000000,0x01800000,1,0,0x0001F000,0x00020000,2,0) if sdram else bytes(32))
    h.FW=bytes(fw)

def rd(m,k):return h.get32(m,h.SYMS[k])
def wr(m,k,v):
    for i,b in enumerate(struct.pack('<I',v)):m[h.SYMS[k]+i]=b

def cmd(c,m,s,lane='uart',link=False):
    m.clear();m.feed(h.command(s,link),lane);h.wait_prompt(c,m,lane,link,limit=30_000_000)
    return h.text(m.bytes(lane)) if link else m.bytes(lane).decode()

def load(c,m,obj,name,lane='uart',link=False,expected=None,bad_crc=False):
    m.clear();m.feed(h.command(f'LOAD {len(obj)} 0x{sum(obj)&65535:04X}',link),lane)
    marker=h.lp.encode_frame(3,1,b'SEND DATA\n') if link else b'SEND HEX\r\n'
    h.run(c,lambda:m.bytes(lane).endswith(marker))
    m.feed(h.data_transfer(obj,0 if bad_crc else None) if link else obj.hex().encode(),lane)
    h.wait_prompt(c,m,lane,link,limit=45_000_000)
    out=h.text(m.bytes(lane)) if link else m.bytes(lane).decode()
    assert (expected or 'LOADED '+name) in out,out[-500:]
    if expected:assert 'NOT LOADED' in out or 'ERR DATA' in out,out
    return out

def obj_for(name):
    assert len(name)==5 and HELLO.count(b'HELLO')==1
    return HELLO.replace(b'HELLO',name.encode())

def multi_for(name):
    # Use the original CPM5 LINK fixture (four commands), with a fresh
    # same-length namespace. The commands are listed but never invoked.
    assert len(name)==4
    return LINK.replace(b'LINK\x00',name.encode()+b'\x00',1)

def audit(m,active,base):
    mt=rd(m,'module_table_ptr');dt=rd(m,'dynamic_table_ptr');ht=rd(m,'hole_table_ptr');cap=h.word(m,'registry_capacity')
    assert h.word(m,'module_count')==len(active)
    assert len(active)<=cap
    idx=0;intervals=[];observed={}
    for i,(name,obj) in enumerate(active.items()):
        p=mt+14*i;ptr=h.get32(m,p);b=h.get32(m,p+8);n=int.from_bytes(obj[6:8],'little')
        assert bytes(m[ptr+j] for j in range(len(name)+1))==name.encode()+b'\0',(name,hex(ptr))
        assert (h.get16(m,p+4),h.get16(m,p+6))==(idx,n),(name,idx)
        for j in range(n):assert h.get32(m,dt+16*(idx+j))!=0
        idx+=n;observed[name]=b
        assert b%2==0
        intervals.append((b,b+((len(obj)+1)&~1),'module:'+name))
    assert idx==h.word(m,'dynamic_count')<=cap*2
    assert h.get32(m,mt+14*len(active))==0
    high=rd(m,'module_next_addr');rb=rd(m,'registry_base');re=rd(m,'registry_end')
    if rb:
        assert cap>16 and mt==rb and dt==rb+14*(cap+1) and ht==dt+16*(2*cap+1) and re==ht+8*(cap+2)
        intervals.append((rb,re,'registry'))
    else:
        assert cap==16 and mt==h.SYMS['module_table'] and dt==h.SYMS['dynamic_table'] and ht==h.SYMS['hole_table']
    nh=h.word(m,'hole_count');assert nh<=cap+2
    for i in range(nh):
        a=h.get32(m,ht+i*8);b=h.get32(m,ht+i*8+4)
        assert a%2==b%2==0 and a<b
        intervals.append((a,b,'hole'))
    intervals.sort();pos=base
    for a,b,k in intervals:
        assert a==pos and a<b<=high,(hex(pos),hex(a),hex(b),k,intervals)
        pos=b
    assert pos==high<=rd(m,'arena_next_addr'),(hex(pos),hex(high))
    if not active:assert nh==0 and rb==0 and high==base
    return observed

def stress(sdram,link=False,lane='uart'):
    setprofile(sdram);c,m=h.boot();base=rd(m,'module_next_addr');active={};prev={}
    if link:h.enter(c,m,lane)
    def add(n):
        name=f'X{n:04d}';obj=obj_for(name);load(c,m,obj,name,lane,link);active[name]=obj
        now=audit(m,active,base);assert all(now[k]==v for k,v in prev.items());prev.update(now)
    def remove(name):
        assert 'UNLOADED '+name in cmd(c,m,'UNLOAD '+name,lane,link)
        active.pop(name);prev.pop(name);assert audit(m,active,base)==prev
    for i in range(1,18):add(i)
    assert h.word(m,'registry_capacity')==32
    assert 'Ciao da CePr' in cmd(c,m,'X0001 RUN',lane,link)
    assert 'Ciao da CePr' in cmd(c,m,'X0017 RUN',lane,link)
    if sdram:
        for i in range(18,71):add(i)
        assert h.word(m,'registry_capacity')==128
        # 35 nonadjacent module removals plus abandoned registry blocks -> >16 holes.
        for i in range(1,71,2):remove(f'X{i:04d}')
        assert h.word(m,'hole_count')>16,h.word(m,'hole_count')
        for i in range(71,91):add(i)
        assert 'Ciao da CePr' in cmd(c,m,'X0090 RUN',lane,link)
        if link:
            h.recover_break(c,m,lane);assert audit(m,active,base)==prev
            assert 'Ciao da CePr' in cmd(c,m,'X0072 RUN',lane,False)
            h.enter(c,m,lane)
    snapshot=audit(m,active,base)
    # Duplicate namespace must not mutate live allocation or table roots.
    name=next(iter(active));load(c,m,active[name],name,lane,link,expected='NOT LOADED')
    assert audit(m,active,base)==snapshot
    order=list(active);random.Random(16).shuffle(order)
    for n in order:remove(n)
    assert h.word(m,'registry_capacity')==16 and rd(m,'module_next_addr')==base
    # A fresh module must see no stale records in the initial resident vectors.
    add(91);assert 'Ciao da CePr' in cmd(c,m,'X0091 RUN',lane,link);remove('X0091')
    print('PASS', 'SDRAM' if sdram else 'fallback','LINK' if link else 'RAW', 'growth, stable addresses, dispatch, fragmentation, duplicate rollback, full reclaim',flush=True)

def pressure():
    setprofile(True);c,m=h.boot();base=rd(m,'module_next_addr');active={}
    for i in range(16):
        name=f'Y{i:04d}';obj=obj_for(name);load(c,m,obj,name);active[name]=obj
    state=audit(m,active,base);front=rd(m,'arena_next_addr');top=rd(m,'module_next_addr')
    # Emulate a live arena frontier directly (no change to published arena limit).
    # Payload fits, new registry block does not. No table or hole mutation allowed.
    wr(m,'arena_next_addr',top+len(HELLO)+32)
    load(c,m,obj_for('Y0016'),'Y0016',expected='ERR REGISTRY SPACE')
    assert audit(m,active,base)==state and rd(m,'module_next_addr')==top
    wr(m,'arena_next_addr',front)
    load(c,m,obj_for('Y0016'),'Y0016');active['Y0016']=obj_for('Y0016')
    assert h.word(m,'registry_capacity')==32
    audit(m,active,base)
    print('PASS registry allocation failure rolls back and retry succeeds',flush=True)

def commands():
    setprofile(True);c,m=h.boot();base=rd(m,'module_next_addr');active={}
    # Eight original LINK-shaped modules, each four commands; namespace aliases
    # have same length and preserve all offsets. No execution of LINK commands.
    for i in range(9):
        name=f'Z{i:03d}';obj=multi_for(name);load(c,m,obj,name);active[name]=obj;audit(m,active,base)
    assert h.word(m,'module_count')==9 and h.word(m,'dynamic_count')==36 and h.word(m,'registry_capacity')==32
    out=cmd(c,m,'HELP');assert all(name+' ' in out for name in active)
    for name in list(active):
        assert 'UNLOADED '+name in cmd(c,m,'UNLOAD '+name);active.pop(name);audit(m,active,base)
    print('PASS growth triggered independently by >32 commands, 9 modules',flush=True)

def arena_and_pool():
    setprofile(True);c,m=h.boot();base=rd(m,'module_next_addr');active={}
    # Create a live pool and a live arena mark before growth. Protect marker bytes.
    out=cmd(c,m,'POOL CREATE 64 4');assert 'ERR' not in out,out
    pool_limit=rd(m,'arena_limit_addr');assert h.word(m,'pool_count')==1
    for i in range(256):m[pool_limit+i]=(i^0xA5)&255
    assert 'ERR' not in cmd(c,m,'DMEM MARK')
    assert 'ERR' not in cmd(c,m,'DMEM ALLOC 512')
    front=rd(m,'arena_next_addr');assert h.word(m,'arena_mark_count')==1 and front==pool_limit-512
    for i in range(512):m[front+i]=(i^0x5A)&255
    for i in range(1,18):
        name=f'R{i:04d}';obj=(h.ROOT/'10_HARDWARE_TEST'/f'{name}.bin').read_bytes()
        if i==17:break
        load(c,m,obj,name);active[name]=obj
    # 16*2=32 commands; next load expands with live memory services.
    assert h.word(m,'dynamic_count')==32
    # With live arena and pool a normal expansion must still succeed.
    load(c,m,obj,name);active[name]=obj
    assert h.word(m,'registry_capacity')==32
    audit(m,active,base)
    assert rd(m,'arena_next_addr')==front and rd(m,'arena_limit_addr')==pool_limit
    assert bytes(m[front+i] for i in range(512))==bytes((i^0x5A)&255 for i in range(512))
    assert bytes(m[pool_limit+i] for i in range(256))==bytes((i^0xA5)&255 for i in range(256))
    assert 'ERR' not in cmd(c,m,'DMEM RELEASE');assert rd(m,'arena_next_addr')==pool_limit
    for n in list(active):
        assert 'UNLOADED '+n in cmd(c,m,'UNLOAD '+n);active.pop(n);audit(m,active,base)
    assert h.word(m,'pool_count')==1 and rd(m,'arena_limit_addr')==pool_limit
    print('PASS expansion and full reclaim preserve live arena and persistent pool',flush=True)

def growth_from_hole():
    setprofile(True);c,m=h.boot();base=rd(m,'module_next_addr');active={}
    # Large one-command image has room for a small four-command replacement.
    obj=(h.FIX/'LARGEFIX_v0.1.0.bin').read_bytes()
    load(c,m,obj,'LARGEFIX');active['LARGEFIX']=obj
    for i in range(1,16):
        name=f'R{i:04d}';obj=(h.ROOT/'10_HARDWARE_TEST'/f'{name}.bin').read_bytes();load(c,m,obj,name);active[name]=obj
    assert h.word(m,'dynamic_count')==31
    old=audit(m,active,base)['LARGEFIX']
    assert 'UNLOADED LARGEFIX' in cmd(c,m,'UNLOAD LARGEFIX');active.pop('LARGEFIX');before=audit(m,active,base)
    obj=multi_for('Z999');load(c,m,obj,'Z999');active['Z999']=obj
    assert h.word(m,'dynamic_count')==34 and h.word(m,'registry_capacity')==32
    now=audit(m,active,base);assert now['Z999']==old and all(now[k]==v for k,v in before.items())
    print('PASS registry growth while loading into a reusable hole',flush=True)

if __name__=='__main__':
    stress(False)
    stress(True,True,'tcp')
    pressure()
    commands()
    arena_and_pool()
    growth_from_hole()
    print('ALL DYNAMIC REGISTRY TESTS PASS',flush=True)
