#!/usr/bin/env python3
"""Unified host-side language regression; does not replace hardware COMPILERTEST."""
from pathlib import Path
import sys,subprocess,tempfile,json,hashlib,struct
sys.dont_write_bytecode=True
p=Path(__file__).resolve().parent;r=p.parents[1]
subprocess.run([sys.executable,str(p/'run_primitives.py')],check=True)
sys.path.insert(0,str(r/'03_OS/CURRENT_EVENTS/04_TESTS'))
import harness as h
assert h.IMAGE==(r/'03_OS/CURRENT_EVENTS/02_TARGET/CePrUgna_OS_Shell_v0.16.0_DYNAMIC_REGISTRY_RC1.bin').read_bytes()
fw=bytearray(h.FW);fw[0x60:0x80]=struct.pack('<HHHHIIHHIIHH',0x5043,0x314D,1,2,0x01000000,0x01800000,1,0,0x0001F000,0x00020000,2,0);h.FW=bytes(fw)
expected=json.loads((p/'legacy_expected.json').read_text())
with tempfile.TemporaryDirectory() as tmp:
 t=Path(tmp)
 def execute(name,source):
  args=['node',str(r/'02_TOOLCHAIN/compile_cepr.js')];pr=p/(name+'.project')
  if pr.exists():args.append(str(pr))
  args += [str(source),str(t/name)]
  x=json.loads(subprocess.check_output(args,text=True));assert not x['warnings'] and x['fitsTarget'],x
  binary=(t/(name+'.bin')).read_bytes();h.module=lambda n:binary
  c,m=h.boot();h.enter(c,m);h.load(c,m,name,link=True);m.clear();m.feed(h.command(name+' RUN',True));h.wait_prompt(c,m,link=True,limit=20000000)
  out=h.text(m.bytes());assert h.word(m,'module_stack_fault')==0 and h.get16(m,0x017DFFFC)==0x5A39
  print('BUILD',name,len(binary),hashlib.sha256(binary).hexdigest(),flush=True);print(out,flush=True)
  return out
 for n in ['ARITHEDGE','BITEDGE','RECURSE','U32ADDTEST','ARITHTEST','LOCALCALLTEST']:
  out=execute(n,p/(n+'.cepr'))
  if n in expected:assert out==expected[n],(n,repr(out),repr(expected[n]))
  else:
   count={'ARITHTEST':161,'LOCALCALLTEST':12}[n];assert f'TOTAL {count} PASSED, 0 FAILED, FIRSTFAIL=0' in out and n+' COMPLETE - PASS' in out,out
  print('PASS',n,flush=True)
 for n,count,before,after in [('ARITHTEST',161,'    SET EXPECT 0\n','    SET EXPECT 1\n'),('LOCALCALLTEST',12,'    CHECK 90 MAGIC\n','    CHECK 91 MAGIC\n')]:
  s=(p/(n+'.cepr')).read_text();assert before in s
  bad=t/(n+'_BAD.cepr');bad.write_text(s.replace(before,after,1));out=execute(n,bad)
  assert f'TOTAL {count-1} PASSED, 1 FAILED, FIRSTFAIL=1' in out and n+' COMPLETE - FAIL' in out,out
  print('PASS negative',n,flush=True)
print('PASS language regression: 143 primitive checks, 173 arithmetic/localcall checks, 4 exact output scenarios, 4 negative controls',flush=True)
