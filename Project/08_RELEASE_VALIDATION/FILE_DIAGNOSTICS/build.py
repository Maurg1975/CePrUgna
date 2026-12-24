from pathlib import Path
import sys,subprocess,json
p=Path(__file__).resolve().parent;r=p.parents[1];out=Path(sys.argv[1]).resolve();assert out!=r and r not in out.parents
for n in ['FILEAPIDIAG','FILEAPILAB']:
 x=json.loads(subprocess.check_output(['node',str(r/'02_TOOLCHAIN/compile_cepr.js'),str(p/(n+'.project')),str(p/(n+'.cepr')),str(out/n),str(r/'08_RELEASE_VALIDATION/LEGACY_FILE_053/FILE_v0.5.3_STABLE/FILE.cpl.json')],text=True));assert not x['warnings'] and x['fitsTarget'],x
 print('PASS build',n,x['bytes'])
