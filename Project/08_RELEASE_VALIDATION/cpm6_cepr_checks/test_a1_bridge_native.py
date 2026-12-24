#!/usr/bin/env python3
"""A1-FAR bridge test against the unchanged native OS/ISA3 emulator, including output."""
from pathlib import Path
import sys,json
ROOT=Path(__file__).resolve().parents[2]
VENDOR=ROOT/'08_RELEASE_VALIDATION/cpm6_cepr_checks/native_os/04_TESTS'
sys.path.insert(0,str(VENDOR))
import test_cpm6_native as t
fx=ROOT/'06_EXAMPLES/CPM6_A1_BRIDGE_RC1'
image=(fx/'A1FAR.bin').read_bytes()
sym=json.loads((fx/'A1FAR.sym.json').read_text())
assert len(image)>65535
traces=[]
for base in (0x01004000,0x01520000,0x01700000):
    c=t.new(base,image=image)
    t.invoke(c,'validate_module',a1=base)
    assert c.r[0]==0,(base,'validation',c.r[0])
    t.invoke(c,'register_module',a1=base)
    t.invoke(c,'register_module_name',a1=base)
    t.put(c.mem,0x1D000,b'A1FAR\0');t.put(c.mem,0x1D100,b'RUN\0')
    t.put32(c.mem,t.S['argv_table'],0x1D000)
    t.put32(c.mem,t.S['argv_table']+4,0x1D100)
    t.put16(c.mem,t.S['current_argc'],2)
    steps=t.invoke(c,'dispatch_command',cap=400000)
    a=t.get32(c.mem,base+sym['cepl_a1far_data_check_a'])
    b=t.get32(c.mem,base+sym['cepl_a1far_data_check_b'])
    assert (a,b)==(0x12345678,0x89ABCDEF),(hex(base),hex(a),hex(b))
    assert b'A1 FAR CALL OK' in c.mem.bytes('uart'),('UART',c.mem.bytes('uart')[-128:])
    assert b'A1 FAR CALL OK' in c.mem.bytes('tcp'),('TCP',c.mem.bytes('tcp')[-128:])
    assert b'A1 FAR CALL FAIL' not in c.mem.bytes('uart')
    traces.append(steps)
    print(f'PASS native OS A1 bridge base=0x{base:08X} steps={steps} A0=0x{a:08X} A1=0x{b:08X}')
assert len(set(traces))==1, 'different PIC instruction count'
print('PASS 3/3 positions, both parameters, UART+TCP output, return/dispatch')
