#!/usr/bin/env python3
"""Run STRINGTEST native CePr module on the actual OS Shell in CPU16 ISA simulator."""
from pathlib import Path
import hashlib,json,struct,sys,re,tempfile,subprocess
D=Path(__file__).resolve().parent
R=D.parents[2]
sys.path.insert(0,str(R/'03_OS/CURRENT_EVENTS/04_TESTS'))
import harness as h
assert h.IMAGE==(R/'03_OS/CURRENT_EVENTS/02_TARGET/CePrUgna_OS_Shell_v0.16.0_DYNAMIC_REGISTRY_RC1.bin').read_bytes()

def sha(b):return hashlib.sha256(b).hexdigest()

def run(binary):
    oldfw,oldmod=h.FW,h.module
    fw=bytearray(oldfw)
    fw[0x60:0x80]=struct.pack('<HHHHIIHHIIHH',0x5043,0x314D,1,2,
                              0x01000000,0x01800000,1,0,0x0001F000,0x00020000,2,0)
    h.FW=bytes(fw)
    h.module=lambda name:binary
    try:
        c,m=h.boot()
        assert h.word(m,'module_stack_enabled')==1
        assert h.get16(m,0x017DFFFC)==0x5A39
        h.enter(c,m)
        h.load(c,m,'STRINGTEST',link=True)
        min_a3=[0xFFFFFFFF]
        orig=c.step
        def watch():
            if 0x01000000<=c.pc<0x01800000:min_a3[0]=min(min_a3[0],c.a[3])
            orig()
        c.step=watch
        m.clear();m.feed(h.command('STRINGTEST RUN',True))
        h.wait_prompt(c,m,link=True,limit=25_000_000)
        output=h.text(m.bytes())
        assert h.get16(m,0x017DFFFC)==0x5A39
        assert h.word(m,'module_stack_fault')==0
        assert 0x017E0000<=min_a3[0]<0x01800000
        assert 0x0001F000<=c.a[3]<0x00020000
        return output,c.retired,hex(min_a3[0])
    finally:
        h.FW=oldfw
        h.module=oldmod

def build(src,out):
    cmd=['node',str(R/'02_TOOLCHAIN/compile_cepr.js'),str(D/'STRINGTEST.project'),str(src),str(out),
         str(R/'09_LIBRARIES/STRING_v0.1.0_STABLE/STRING.cpl.json')]
    p=subprocess.run(cmd,capture_output=True,text=True,timeout=60)
    assert p.returncode==0, p.stderr+p.stdout
    info=json.loads(p.stdout)
    assert not info['warnings'] and info['fitsTarget'] and info['commands']==['STRINGTEST RUN']
    return Path(str(out)+'.bin').read_bytes()

def main():
    src=(D/'STRINGTEST.cepr').read_text()
    assert src.count('CALL CHECK ')==74
    shipped=(D/'STRINGTEST.bin').read_bytes()
    with tempfile.TemporaryDirectory() as td:
        td=Path(td)
        assert build(D/'STRINGTEST.cepr',td/'STRINGTEST')==shipped
        print('PASS: native CePr build byte-identical / zero warnings',flush=True)
        out,retired,min_a3=run(shipped)
        print(out,flush=True)
        assert 'TOTAL 74 PASSED=74 FAILED=0 FIRST=0' in out
        assert 'STRINGTEST COMPLETE - PASS' in out
        assert 'FAIL CASE' not in out
        print('PASS: 74/74 checks on CPU16 ISA3 + actual OS Shell, stack guarded',flush=True)
        # Negative control: a deliberate incorrect expected literal must fail.
        bad=src.replace('    CALL CHECK 0 OUTV\n    CALL ABC_A', '    CALL CHECK 1 OUTV\n    CALL ABC_A',1)
        assert bad!=src
        badpath=td/'STRINGTEST_BAD.cepr';badpath.write_text(bad)
        badout,bad_retired,_=run(build(badpath,td/'BAD'))
        assert 'TOTAL 74 PASSED=73 FAILED=1 FIRST=1' in badout,badout
        assert 'STRINGTEST COMPLETE - FAIL' in badout,badout
        print('PASS: negative control detected injected wrong expectation',flush=True)
    report={'component':'STRING','version':'0.1.0_RC1','compiler':'CePr 0.17.7 STABLE',
       'environment':'CPU16 ISA3 simulator + actual OS Shell 0.15.4 stable',
       'hardware_tested':False,'checks':74,'passed':74,'failed':0,'negative_control':'PASS',
       'module_sha256':sha(shipped),'cpu_instructions':retired,'min_module_stack_address':min_a3,
       'stack_guard':'0x5A39','stack_fault':0,'output':out}
    (D/'SIMULATOR_REPORT.json').write_text(json.dumps(report,indent=2)+'\n')
    print('ALL STRINGTEST SIMULATOR CHECKS PASS',flush=True)

if __name__=='__main__':main()
