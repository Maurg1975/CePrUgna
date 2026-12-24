#!/usr/bin/env python3
"""Rebuild with the current central toolchain in a disposable suite copy."""
from pathlib import Path
import tempfile,shutil,subprocess,hashlib,json,os
r=Path(__file__).resolve().parents[1]
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
m={'compiler':sha(r/'02_TOOLCHAIN/CORE/cepr_lang_core_v0.17.7_STABLE.js'),'outputs':{n:{'reference':n,'sha256':sha(r/n)} for n in ['08_APPLICATIONS/EDITOR/EDITOR.bin','08_APPLICATIONS/EDITOR/EDITOR_LIB.cpl.json','08_APPLICATIONS/DEV/DEV.bin','08_APPLICATIONS/FILES/FILES.bin','08_APPLICATIONS/PICKER/PICKER.bin','08_APPLICATIONS/PICKER/PICKER_LIB.cpl.json','08_APPLICATIONS/PICKER/EXAMPLE_CONSUMER/USEPICK.bin','08_APPLICATIONS/PICKER/EXAMPLE_CONSUMER/USEPICK_EMPTY.bin']}}
assert not (r/'08_APPLICATIONS/EDITOR/tools').exists()
assert sha(r/'02_TOOLCHAIN/CORE/cepr_lang_core_v0.17.7_STABLE.js')==m['compiler']
with tempfile.TemporaryDirectory(prefix='cepr_central_tools_') as t:
 c=Path(t)/'suite';shutil.copytree(r,c)
 for app in ('PICKER','EDITOR','DEV','FILES'):
  script=c/'08_APPLICATIONS'/app/('BUILD.bat' if os.name=='nt' else 'BUILD.sh')
  subprocess.run(['cmd','/c',str(script)] if os.name=='nt' else ['sh',str(script)],cwd=script.parent,check=True)
 for n,e in m['outputs'].items():
  assert sha(c/n)==sha(r/e['reference'])==e['sha256'],n
  print('PASS identical',n)
print('PASS eight outputs with central 0.17.7')
