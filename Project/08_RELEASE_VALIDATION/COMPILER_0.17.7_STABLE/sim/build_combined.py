from pathlib import Path
import re
p=Path(__file__).resolve().parents[1]/'TEST'
names=['MEMCOPYTEST','MEMFILLTEST','SEQTEST','TEXTPRIMTEST']; expected=[69,108,36,38]
first=(p/(names[0]+'.cepr')).read_text(); logger=first[first.index('ARRAY LOG_BUF'):first.index('\nARRAY BUF BYTE')].replace('MEMCOPYTEST','COMPILERTEST').replace('MEMCOPY_0.17.7_RC2_TEST.log','COMPILER_0.17.7_RC6_TEST.log')
head='MODULE COMPILERTEST\nFORMAT CPM6\nVERSION 0 1 0\n'+''.join(f'USE {n} 0.1.0\n' for n in ['OLDCOPY','OLDFILL','OLDSEQ','OLDTEXT','LOCTIMER'])+'USE FILE 0.5.3\nCOMMAND RUN RUN\n'
parts=[]
for i,n in enumerate(names):
 s=(p/(n+'.cepr')).read_text(); s=s[s.index('\nARRAY ',s.index('DEFINE LOG_CHECKPOINT'))+1:]; prefix=f'T{i+1}_'
 ids=set(re.findall(r'^(?:ARRAY|VAR|DEFINE) (\w+)',s,re.M));
 def trans(line):
  # Preserve library method names and literal transcript text.
  if line.strip().startswith(('OLDCOPY ','OLDFILL ','OLDSEQ ','OLDTEXT ')):
   m=re.match(r'(\s*\w+\s+\w+)(.*)',line);return m[1]+re.sub(r'\b\w+\b',lambda x:prefix+x[0] if x[0] in ids else x[0],m[2])
  return re.sub(r'"[^"\n]*"|\b\w+\b',lambda x:prefix+x[0] if x[0] in ids else x[0],line)
 s='\n'.join(trans(l) for l in s.splitlines())+'\n'; s=re.sub(r'^\s*SET LOG_(?:LEN|OVER|BAD|ID|OFFSET) 0\s*$', '',s,flags=re.M)
 s=re.sub(r'"CePrUgna .*? - CePr compiler 0\.17\.7[^"\n]*"',f'"{n} - current compiler RC6"',s)
 parts.append(s)
run='DEFINE RUN\n    VAR OK U16 0\n    VAR SUMV U16 0\n    VAR FAILV U16 0\n'+''.join(f'    SET LOG_{v} 0\n' for v in ['LEN','OVER','BAD','ID','OFFSET'])+'    CALL LOG_LINE "CePrUgna COMPILERTEST 0.1.0 RC1 - CePr 0.17.7 RC6"\n'
for i,(n,e) in enumerate(zip(names,expected),1):
 run+=f'    CALL LOG_LINE "STAGE {i}/4 {n} START"\n    CALL T{i}_RUN\n    ADD SUMV T{i}_TOTAL\n    ADD FAILV T{i}_FAILED\n    IF NE T{i}_TOTAL {e}\n        ADD FAILV 1\n    END\n'
run+='    CALL LOG_WRITE "TOTAL "\n    CALL LOG_NUM16 SUMV\n    CALL LOG_WRITE " FAILED="\n    CALL LOG_NUM16 FAILV\n    CALL LOG_NL\n    IF EQ FAILV 0\n        CALL LOG_LINE "COMPILERTEST COMPLETE - PASS (4/4)"\n    ELSE\n        CALL LOG_LINE "COMPILERTEST COMPLETE - FAIL"\n    END\n    CALL OK LOG_CHECKPOINT\n    IF EQ LOG_BAD 1\n        LINE "COMPILERTEST: log not saved completely"\n    END\n    RETURN\nEND\n'
(p/'COMPILERTEST.cepr').write_text(head+logger+'\n'+'\n'.join(parts)+run)
