#!/usr/bin/env python3
"""Native CPU16R4A32 ISA3 simulation against the unmodified OS 0.16.0 STABLE."""
from pathlib import Path
import hashlib, json, struct, sys, tempfile, subprocess
D=Path(__file__).resolve().parent
R=Path(__file__).resolve().parents[3]
sys.path.insert(0,str(R/'03_OS/CURRENT_EVENTS/04_TESTS'))
import harness as h
isa=h.isa

def rebuild():
    with tempfile.TemporaryDirectory() as td:
        cmd=['node',str(R/'02_TOOLCHAIN/compile_cepr.js'),str(D/'MEMORYTEST.project'),
             str(D/'MEMORYTEST.cepr'),str(Path(td)/'MEMORYTEST'),
             str(R/'09_LIBRARIES/MEMORY_v0.1.0_STABLE/MEMORY.cpl.json')]
        p=subprocess.run(cmd,capture_output=True,text=True,timeout=60)
        assert p.returncode==0, p.stderr+p.stdout
        info=json.loads(p.stdout)
        assert info['fitsTarget'] and not info['warnings'], info
        binary=(Path(td)/'MEMORYTEST.bin').read_bytes()
        assert binary==(D/'MEMORYTEST.bin').read_bytes(), 'binary rebuild mismatch'
        return binary

def exercise(binary):
    old=(h.IMAGE,h.SYMS,h.FW,h.module)
    try:
        h.IMAGE,h.SYMS,_=isa.assemble(R/'03_OS/CURRENT_EVENTS/01_SOURCE/CePrUgna_OS_Shell_v0.16.0_DYNAMIC_REGISTRY_RC1.asm',image_base=0x10000,image_limit=0xF000)
        assert h.IMAGE==(R/'03_OS/CURRENT_EVENTS/02_TARGET/CePrUgna_OS_Shell_v0.16.0_DYNAMIC_REGISTRY_RC1.bin').read_bytes(), 'OS mismatch'
        fw=bytearray(h.FW)
        fw[0x60:0x80]=struct.pack('<HHHHIIHHIIHH',0x5043,0x314D,1,2,
                                    0x01000000,0x01800000,1,0,0x0001F000,0x00020000,2,0)
        h.FW=bytes(fw)
        h.module=lambda name:binary
        c,m=h.boot()
        assert bytes(m[0x100D4+i] for i in range(4))==b'DMA1', 'DMA1 signature absent'
        h.enter(c,m)
        h.load(c,m,'MEMORYTEST',link=True)
        m.clear();m.feed(h.command('MEMORYTEST RUN',True))
        h.wait_prompt(c,m,link=True,limit=20_000_000)
        output=h.text(m.bytes())
        assert 'MEMORYTEST COMPLETE - PASS' in output,output
        assert 'TOTAL 109 PASSED=109 FAILED=0 FIRST=0' in output,output
        assert h.word(m,'module_stack_fault')==0
        assert h.get16(m,0x017DFFFC)==0x5A39, 'module stack canary modified'
        m.clear();m.feed(h.command('MEMORYTEST RUN',True))
        h.wait_prompt(c,m,link=True,limit=20_000_000)
        again=h.text(m.bytes())
        assert 'TOTAL 109 PASSED=109 FAILED=0 FIRST=0' in again,again
        assert 'MEMORYTEST COMPLETE - PASS' in again,again
        assert h.get16(m,0x017DFFFC)==0x5A39 and h.word(m,'module_stack_fault')==0
        return output+'SECOND RUN:\n'+again,c.retired
    finally:
        h.IMAGE,h.SYMS,h.FW,h.module=old

def test_absent_abi():
    # Corrupt ONLY the simulator's RAM after loading the module; never touch
    # the published OS file or the firmware. Every DYNMEM call must fail closed.
    source='''MODULE MEMORYNEG
FORMAT CPM6
VERSION 0 1 0
USE MEMORY 0.1.0
COMMAND RUN RUN
VAR P U32 0
VAR ST U16 0
VAR ID U16 0
DEFINE RUN
    MEMORY INFO ST
    IF NE ST 0xFFFF
        CONSOLE LINE "NEG FAIL INFO"
        RETURN
    END
    MEMORY ALLOC P 16
    MEMORY STATUS ST
    IF NE ST 0xFFFF
        CONSOLE LINE "NEG FAIL ALLOC STATUS"
        RETURN
    END
    IF NE P 0
        CONSOLE LINE "NEG FAIL ALLOC PTR"
        RETURN
    END
    MEMORY MARK P
    MEMORY STATUS ST
    IF NE ST 0xFFFF
        CONSOLE LINE "NEG FAIL MARK STATUS"
        RETURN
    END
    IF NE P 0
        CONSOLE LINE "NEG FAIL MARK PTR"
        RETURN
    END
    MEMORY POOL_CREATE ID 16 1
    MEMORY STATUS ST
    IF NE ST 0xFFFF
        CONSOLE LINE "NEG FAIL POOL STATUS"
        RETURN
    END
    IF NE ID 0xFFFF
        CONSOLE LINE "NEG FAIL POOL ID"
        RETURN
    END
    CONSOLE LINE "MISSING ABI GUARD PASS"
    RETURN
END
'''
    with tempfile.TemporaryDirectory() as td:
        td=Path(td); src=td/'MEMORYNEG.cepr';src.write_text(source)
        out=td/'MEMORYNEG'
        cmd=['node',str(R/'02_TOOLCHAIN/compile_cepr.js'),str(src),str(out),str(R/'09_LIBRARIES/MEMORY_v0.1.0_STABLE/MEMORY.cpl.json')]
        r=subprocess.run(cmd,capture_output=True,text=True,timeout=60)
        assert r.returncode==0,r.stdout+r.stderr
        binary=Path(str(out)+'.bin').read_bytes()
    old=(h.IMAGE,h.SYMS,h.FW,h.module)
    try:
        h.IMAGE,h.SYMS,_=isa.assemble(R/'03_OS/CURRENT_EVENTS/01_SOURCE/CePrUgna_OS_Shell_v0.16.0_DYNAMIC_REGISTRY_RC1.asm',image_base=0x10000,image_limit=0xF000)
        fw=bytearray(h.FW)
        fw[0x60:0x80]=struct.pack('<HHHHIIHHIIHH',0x5043,0x314D,1,2,
                                    0x01000000,0x01800000,1,0,0x0001F000,0x00020000,2,0)
        h.FW=bytes(fw); h.module=lambda name:binary
        c,m=h.boot();h.enter(c,m);h.load(c,m,'MEMORYNEG',link=True)
        m[0x100D4]=0 # deliberately break DMA1
        m.clear();m.feed(h.command('MEMORYNEG RUN',True))
        h.wait_prompt(c,m,link=True,limit=5_000_000)
        output=h.text(m.bytes())
        assert 'MISSING ABI GUARD PASS' in output and 'NEG FAIL' not in output,output
        return output
    finally:
        h.IMAGE,h.SYMS,h.FW,h.module=old

def main():
    b=rebuild()
    print('Build deterministic, size',len(b),flush=True)
    output,steps=exercise(b)
    print(output,flush=True)
    missing=test_absent_abi()
    print(missing,flush=True)
    report={'component':'MEMORY','version':'0.1.0_RC1','hardware_tested':False,
            'os':'0.16.0_STABLE unmodified','simulator':'CPU16 ISA3 + actual OS binary verified',
            'binary_bytes':len(b),'binary_sha256':hashlib.sha256(b).hexdigest(),
            'instructions':steps,'output':output,'missing_abi_negative_control':missing,'status':'PASS'}
    print('SIMULATOR REPORT:',json.dumps(report,sort_keys=True),flush=True)
    print('MEMORYTEST SIMULATOR PASS',flush=True)
if __name__=='__main__':main()
