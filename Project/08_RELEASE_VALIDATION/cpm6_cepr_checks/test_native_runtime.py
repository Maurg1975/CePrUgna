#!/usr/bin/env python3
"""Self-contained native assembly OS test; no FPGA/timing assertion."""
from pathlib import Path
import sys,json,hashlib
ROOT=Path(__file__).resolve().parent
VENDOR=ROOT/'native_os'/'04_TESTS'
sys.path.insert(0,str(VENDOR))
import test_cpm6_native as t
image=(ROOT/'fixtures/BRANCH.bin').read_bytes()
sym=json.loads((ROOT/'fixtures/BRANCH.sym.json').read_text())
traces=[]
for base in (0x01004000,0x01520000,0x01700000):
    c=t.new(base,image=image)
    t.invoke(c,'validate_module',a1=base)
    assert c.r[0]==0,(hex(base),'format not accepted',c.r[0])
    assert t.get16(c.mem,t.S['load_module_format'])==6
    t.invoke(c,'register_module',a1=base)
    t.invoke(c,'register_module_name',a1=base)
    t.put(c.mem,0x1D000,b'BRANCH\0')
    t.put(c.mem,0x1D100,b'RUN\0')
    t.put32(c.mem,t.S['argv_table'],0x1D000)
    t.put32(c.mem,t.S['argv_table']+4,0x1D100)
    t.put16(c.mem,t.S['current_argc'],2)
    n=t.invoke(c,'dispatch_command',cap=300000)
    assert c.mem[base+sym['cepl_branch_array_pad3']]==79
    assert t.get32(c.mem,t.S['dynamic_table']+4)==base+sym['cmd_run']
    traces.append(n)
    print('PASS CPM6 by native OS',hex(base),'dispatch steps',n)
assert traces==[traces[0]]*3
print('PASS 3/3 native OS registrations, PIC command calls and far data writes')
