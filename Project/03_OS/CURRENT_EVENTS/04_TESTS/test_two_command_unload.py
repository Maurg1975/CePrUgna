from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from test_arbitrary_unload import load,cmd,check,ROOT
import harness as h
c,m=h.boot()
load(c,m,'HELLO')
load(c,m,'TIMEROSLAB')
load(c,m,'BRAVO')
assert h.word(m,'dynamic_count')==4
base=h.SYMS['module_table']
assert [h.get16(m,base+14*i+4) for i in range(3)]==[0,1,3]
assert [h.get16(m,base+14*i+6) for i in range(3)]==[1,2,1]
assert 'UNLOADED TIMEROSLAB' in cmd(c,m,'UNLOAD TIMEROSLAB')
check(c,m,['HELLO','BRAVO'],1)
assert 'Ciao da CePr' in cmd(c,m,'BRAVO RUN')
assert 'UNLOADED HELLO' in cmd(c,m,'UNLOAD HELLO')
check(c,m,['BRAVO'],1)
assert h.word(m,'dynamic_count')==1
assert 'Ciao da CePr' in cmd(c,m,'BRAVO RUN')
assert 'UNLOADED BRAVO' in cmd(c,m,'UNLOAD BRAVO')
check(c,m,[],0)
print('PASS multi-command module unload, registry compaction, survivor dispatch')
