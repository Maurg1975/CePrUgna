#!/usr/bin/env python3
"""Compile former standalone diagnostics with the current toolchain; run on current OS ISA3.
No distributed module binaries, no hardware or physical timing claims."""
from pathlib import Path
import sys, subprocess, tempfile, struct, json, hashlib, os
sys.dont_write_bytecode=True
P=Path(__file__).resolve().parent; R=P.parents[1]
sys.path.insert(0,str(R/'03_OS/CURRENT_EVENTS/04_TESTS'))
import harness as h
assert h.IMAGE==(R/'03_OS/CURRENT_EVENTS/02_TARGET/CePrUgna_OS_Shell_v0.16.0_DYNAMIC_REGISTRY_RC1.bin').read_bytes()
fw=bytearray(h.FW);fw[0x60:0x80]=struct.pack('<HHHHIIHHIIHH',0x5043,0x314D,1,2,0x01000000,0x01800000,1,0,0x0001F000,0x00020000,2,0);h.FW=bytes(fw)
# Check original expected values independently, before exercising the compiled programs.
b=json.loads((P/'BYTECHECK_vectors.json').read_text())['cases']; assert len(b)==32
for i,x in enumerate(b,1):
 cat,v=x['category'],x['value']; assert x['id']==i
 expected,st={'CHECKED_OK':lambda:(v,0),'CHECKED_REJECT':lambda:(90,1),'TRUNCATE':lambda:(v&255,2345),'REUSE':lambda:(v[1],0)}[cat]()
 assert (x['expected_byte'],x['expected_status'])==(expected,st)
q=json.loads((P/'COMPARETEST_vectors.json').read_text())['cases'];assert len(q)==108
for i,x in enumerate(q,1):
 a,b=x['a'],x['b']; assert x['id']==i and x['expected']==int({'GT':a>b,'GE':a>=b,'LE':a<=b}[x['op']])
print('PASS 140 independent vector expectations',flush=True)
with tempfile.TemporaryDirectory() as t:
 t=Path(t)
 for name in ('BYTECHECK','COMPARETEST','TEXTPRIM'):
  args=['node',str(R/'02_TOOLCHAIN/compile_cepr.js')]
  if name=='TEXTPRIM':args+=[str(P/(name+'.project'))]
  args += [str(P/(name+'.cepr')),str(t/name)]
  result=json.loads(subprocess.check_output(args,text=True));assert not result['warnings'],result
  binary=(t/(name+'.bin')).read_bytes(); print('BUILD',name,len(binary),hashlib.sha256(binary).hexdigest(),flush=True)
  h.module=lambda n:binary
  c,m=h.boot(); h.enter(c,m); assert h.word(m,'module_stack_enabled')==1
  h.load(c,m,name,link=True)
  if name!='TEXTPRIM':
   m.clear();m.feed(h.command(name+' RUN',True));h.wait_prompt(c,m,link=True,limit=20000000)
   out=h.text(m.bytes()); total={'BYTECHECK':32,'COMPARETEST':108}[name]
   assert f'TOTAL {total} PASSED, 0 FAILED, FIRSTFAIL=0' in out and name+' COMPLETE - PASS' in out,out
   print(out,flush=True)
  else:
   for typing,expect in [('42','len=2\ncopy=42 status=0\ncompare42=0\nvalue=42\n'),('abc','len=3\ncopy=abc status=0\ncompare42=2\nERR NUMBER\n'),('','len=0\ncopy= status=0\ncompare42=1\nERR NUMBER\n')]:
    m.clear();m.feed(h.command(name+' RUN',True))
    h.run(c,lambda:b'Type decimal then Enter:' in m.bytes(),limit=1000000)
    m.feed(h.lp.utf8_fragment(typing.encode())+h.lp.key_down(0x28));h.wait_prompt(c,m,link=True)
    out=h.text(m.bytes());assert out==name+' RUN\nType decimal then Enter:\n'+expect+'> ',repr(out)
    print('PASS TEXTPRIM input',repr(typing),flush=True)
  assert h.word(m,'module_stack_fault')==0
  assert h.get16(m,0x017DFFFC)==0x5A39
  m.clear();m.feed(h.command('UNLOAD '+name,True));h.wait_prompt(c,m,link=True);assert 'UNLOADED '+name in h.text(m.bytes())
 # Negative controls: preserve original deliberate oracle-corruption regressions.
 for name,total in [('BYTECHECK',32),('COMPARETEST',108)]:
  src=(P/(name+'.cepr')).read_text();a=src.index('    ; Case 1:');b=src.index('    ; Case 2:',a)
  block=src[a:b];assert block.count('    SET EXPECT 0\n')==1
  bad=t/(name+'_BAD.cepr');bad.write_text(src[:a]+block.replace('    SET EXPECT 0\n','    SET EXPECT 1\n',1)+src[b:])
  result=json.loads(subprocess.check_output(['node',str(R/'02_TOOLCHAIN/compile_cepr.js'),str(bad),str(t/(name+'_BAD'))],text=True));assert not result['warnings']
  binary=(t/(name+'_BAD.bin')).read_bytes();h.module=lambda n:binary
  c,m=h.boot();h.enter(c,m);h.load(c,m,name,link=True);m.clear();m.feed(h.command(name+' RUN',True));h.wait_prompt(c,m,link=True)
  out=h.text(m.bytes());assert f'TOTAL {total-1} PASSED, 1 FAILED, FIRSTFAIL=1' in out and name+' COMPLETE - FAIL' in out and 'FAIL #1 GOT=0 EXPECT=1' in out,out
  assert h.word(m,'module_stack_fault')==0 and h.get16(m,0x017DFFFC)==0x5A39
  print('PASS negative control',name,flush=True)
print('PASS 143 primitive checks; 3 load/unload and stack guard checks; 2 negative controls',flush=True)
