"""Verify helper sharing, stack state, recursion, and far CPM6 calls; CPM5 remains inline."""
from verify_copy import ROOT,T,fixture,run,raw
from pathlib import Path
import tempfile,subprocess,json,re
base=(T/'FIXTURE.cepr').read_text()
recursive='''
DEFINE RECURCOPY U16 N U16
    ARRAY A BYTE 17 0
    ARRAY B BYTE 17 7
    VAR R U16 0
    VAR D U16 0
    STORE B 16 N TRUNCATE
    MEM COPY A B
    IF NZ N
        SET D N
        SUB D 1
        CALL R RECURCOPY D
    END
    LOAD D A 16
    ADD R D
    RETURN R
END
'''
with tempfile.TemporaryDirectory() as tmp:
 p=Path(tmp); n=0; rows=[]
 def build(source,stem,rc1=False):
  q=p/(stem+'.cepr');q.write_text(source);out=p/stem
  if rc1:
   script='''const fs=require('fs'),core=require(process.argv[1]),c=core.compile('',fs.readFileSync(process.argv[2],'utf8'));fs.writeFileSync(process.argv[3]+'.bin',Buffer.from(c.bytes));fs.writeFileSync(process.argv[3]+'.asm',c.assembly);'''
   subprocess.check_call(['node','-e',script,str(ROOT/'toolchain/editor_core_rc1.js'),str(q),str(out)])
  else:subprocess.check_call(['node',str(ROOT/'toolchain/compile_cepr.js'),str(q),str(out)],stdout=subprocess.DEVNULL)
  asm=(p/(stem+'.asm')).read_text();img=(p/(stem+'.bin')).read_bytes();syms=json.loads(subprocess.check_output(['node',str(T/'symbols.js'),str(p/(stem+'.asm'))]));return img,syms,asm
 # near and far CPM6 helper calls, raw and array.
 for fmt,pad in [('CPM6',0),('CPM6',23000)]:
  source=base.replace('FORMAT CPM6','FORMAT '+fmt)+recursive
  if pad:source+='DEFINE PAD\n'+('    ASM EMIT "MOV R0,#0"\n'*pad)+'    RETURN\nEND\n'
  img,s,asm=build(source,fmt+str(pad));assert len(re.findall(r'^cepl_fixture_helper_memcopy_raw:',asm,re.M))==1;assert len(re.findall(r'^cepl_fixture_helper_memcopy_array:',asm,re.M))==1
  distance=s['cepl_fixture_helper_memcopy_raw']-s['cepl_fixture_fn_rawcopy'];assert not pad or distance>32767,(fmt,len(img),distance)
  for d in (-3,3):raw(img,s,0x01050003,0x01050003+d,65);n+=1
  c=run(img,s,'localcopy');assert c.r[0]==7;n+=1
  c=run(img,s,'recurcopy',setup=lambda c:c.r.__setitem__(0,12));assert c.r[0]==78,(fmt,c.r[0]);n+=1
  rows.append(dict(format=fmt,bytes=len(img),distance=distance,checks=4,status='PASS'))
 # no copies and exactly one copy: RC1 output must remain identical.
 for source in ['MODULE FIXTURE\nFORMAT CPM6\nCOMMAND RUN RUN\nDEFINE RUN\n RETURN\nEND\n', 'MODULE FIXTURE\nFORMAT CPM6\nCOMMAND RUN RUN\nDEFINE RUN\n RETURN\nEND\nDEFINE RAWCOPY DST U32 SRC U32 COUNT U16\n MEM COPY DST SRC COUNT\n RETURN\nEND\n']:
  a,_,asm=build(source,'single');b,_,_=build(source,'single_old',True);assert a==b and 'helper_memcopy' not in asm;n+=1
 # CPM5 stays inline (no far CALL support).
 source=base.replace('FORMAT CPM6','FORMAT CPM5')+recursive
 a,s,asm=build(source,'legacy5');b,_,_=build(source,'legacy5_old',True);assert a==b and 'helper_memcopy' not in asm;n+=1
 raw(a,s,0x01050003,0x01050000,65);n+=1
 # array-only helper path.
 source='''MODULE FIXTURE
FORMAT CPM6
COMMAND RUN RUN
DEFINE RUN
 RETURN
END
DEFINE LOCALCOPY U16
 ARRAY A BYTE 17 0
 ARRAY B BYTE 17 7
 VAR R U16 0
 MEM COPY A B
 MEM COPY B A
 LOAD R B 16
 RETURN R
END
'''
 a,s,asm=build(source,'arrayonly');assert 'helper_memcopy_array:' in asm and 'helper_memcopy_raw:' not in asm;assert run(a,s,'localcopy').r[0]==7;n+=1
 # Raw-only helper and a second call site in the same routine.
 source='''MODULE FIXTURE
FORMAT CPM6
COMMAND RUN RUN
DEFINE RUN
 RETURN
END
DEFINE RAWCOPY DST U32 SRC U32 COUNT U16
 MEM COPY DST SRC COUNT
 MEM COPY DST SRC 0
 RETURN
END
'''
 a,s,asm=build(source,'rawonly');assert 'helper_memcopy_array:' not in asm and 'helper_memcopy_raw:' in asm;raw(a,s,0x01050003,0x01050006,65);n+=1
 (ROOT/'SHARED_REPORT.json').write_text(json.dumps(dict(checks=n,status='PASS',variants=rows),indent=2)+'\n');print('PASS',n,rows)
