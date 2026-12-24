#!/usr/bin/env python3
"""Execute automatically relaxed ISA 3.0 code under three SDRAM load bases."""
import base64, importlib.util,json,sys
from pathlib import Path
HERE=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('cepr_far_cpu_isa3',HERE/'cpu16r4a32_isa3.py')
ref=importlib.util.module_from_spec(spec);sys.modules[spec.name]=ref;spec.loader.exec_module(ref)
cases=json.loads(Path(sys.argv[1]).read_text())
bases=[0x01004000,0x01520000,0x01600000]
results=[]
for t in cases:
 data=base64.b64decode(t['bytes']);syms=t['symbols'];exp=t['expected']
 traces=[]
 for base in bases:
  assert 0x01000000<=base and base+len(data)<=0x01800000,(t['name'],len(data))
  cpu=ref.CPU16R4A32()
  for i,v in enumerate(data): cpu.mem[base+i]=v
  cpu.pc=base+syms[t['entry']]
  trace=[]
  for n in range(200):
   if cpu.pc==base+syms[t['exit']]:break
   assert base<=cpu.pc<base+len(data), (t['name'],hex(cpu.pc))
   trace.append(cpu.pc-base)
   step=cpu.step()
   assert step.get('kind')!='ILL', (t['name'],step)
  else: raise AssertionError(f"{t['name']}: did not terminate in 200 CPU instructions")
  assert trace, t['name']
  if 'r0' in exp: assert cpu.r[0]==exp['r0'],t['name']
  if 'r1' in exp: assert cpu.r[1]==exp['r1'],(t['name'],cpu.r)
  if 'a0' in exp: assert cpu.a[0]==exp['a0'],t['name']
  if 'a0symbol' in exp: assert cpu.a[0]==base+syms[exp['a0symbol']],t['name']
  if 'visited' in exp: assert syms[exp['visited']] in trace,(t['name'],trace)
  if 'visited2' in exp: assert syms[exp['visited2']] in trace,(t['name'],trace)
  if 'notVisited' in exp: assert syms[exp['notVisited']] not in trace,t['name']
  if 'memoryPointer' in exp: assert ref.dec32(cpu.mem,base+syms[exp['memoryPointer']])==base+syms[exp['pointee']],t['name']
  traces.append(trace)
 assert all(traces[0]==tr for tr in traces[1:]),f"{t['name']}: relocation trace differs"
 results.append({'test':t['name'],'bytes':len(data),'instructions':len(traces[0]),'bases':3,'status':'PASS'})
print(json.dumps({'status':'PASS','cases':len(results),'relocated_executions':len(results)*len(bases),'details':results},indent=2))
