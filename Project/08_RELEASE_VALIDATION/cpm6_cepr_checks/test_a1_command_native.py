#!/usr/bin/env python3
"""Second A1 case: a command wrapper parses two U32 arguments before a far call."""
from pathlib import Path
import sys,json
ROOT=Path(__file__).resolve().parents[2]
sys.path.insert(0,str(ROOT/'08_RELEASE_VALIDATION/cpm6_cepr_checks/native_os/04_TESTS'))
import test_cpm6_native as t
fx=ROOT/'08_RELEASE_VALIDATION/cpm6_cepr_checks/a1_command_fixture'
image=(fx/'ARGTEST.bin').read_bytes()
sym=json.loads((fx/'ARGTEST.sym.json').read_text())
for base in (0x01004000,0x01520000):
    c=t.new(base,image=image)
    t.invoke(c,'validate_module',a1=base)
    assert c.r[0]==0
    t.invoke(c,'register_module',a1=base)
    t.invoke(c,'register_module_name',a1=base)
    argv=[b'ARGTEST\0',b'RUN\0',b'0x12345678\0',b'0x89ABCDEF\0']
    for i,item in enumerate(argv):
        t.put(c.mem,0x1D000+i*0x100,item)
        t.put32(c.mem,t.S['argv_table']+i*4,0x1D000+i*0x100)
    t.put16(c.mem,t.S['current_argc'],len(argv))
    n=t.invoke(c,'dispatch_command',cap=400000)
    vals=tuple(t.get32(c.mem,base+sym[f'cepl_argtest_data_check_{a}']) for a in ('a','b'))
    assert vals==(0x12345678,0x89ABCDEF),(hex(base),tuple(hex(v) for v in vals),c.mem.bytes('uart')[-120:])
    assert b'A1 COMMAND OK' in c.mem.bytes('uart')
    print('PASS command wrapper',hex(base),n,*map(hex,vals))
