"""Reproduce the canonical modules from current sources without updating the installation."""
from pathlib import Path
import tempfile,shutil,subprocess,sys,os,json,argparse,hashlib
root=Path(__file__).resolve().parent
def check(a,b):
 if a.read_bytes()!=b.read_bytes():raise RuntimeError('Different output: '+str(a))
def run(work,only):
 tool=root/'02_TOOLCHAIN/compile_cepr.js'
 lib=work/'09_LIBRARIES'
 apps=work/'08_APPLICATIONS'
 for folder in ('09_LIBRARIES','08_APPLICATIONS','06_EXAMPLES'):
  shutil.copytree(root/folder,work/folder)
 def pkg(path):
  return lib/path/(path.split('_v')[0]+'.cpl.json')
 def build(d,name,deps=(),source=None):
  result=json.loads(subprocess.check_output(['node',str(tool),str(d/(name+'.project')),str(d/((source or name)+'.cepr')),str(d/name),*map(str,deps)],text=True))
  if result['warnings']:print(name,'diagnostics',result['warnings'])
  if result.get('fitsTarget') is False:raise RuntimeError(name)
  if result['kind']=='LIBRARY':return d/(name+'.cpl.json')
  if name=='EDITOR':subprocess.run(['node','PATCH_OPEN.js'],cwd=d,check=True)
  if name=='FILES':
   for script in ('PATCH_FILES_APP2.py','PATCH_FILES_APP2_DIAGNOSTIC.py'):
    subprocess.run([sys.executable,script],cwd=d,check=True)
   subprocess.run(['node','ASSEMBLE_APP2_SHIM.js'],cwd=d,check=True,env={**os.environ,'CEPR_SUITE':str(root)})
  binary=d/(name+'.bin')
  check(binary,root/binary.relative_to(work))
  check(binary,root/'WEB/bundled'/binary.name)
  print('PASS',name,binary.stat().st_size,hashlib.sha256(binary.read_bytes()).hexdigest(),flush=True)
 shutil.copytree(root/'02_TOOLCHAIN/CORE',work/'02_TOOLCHAIN/CORE')
 def libbuild(label,deps,stem=None):
  folder=lib/label
  name=stem or label.split('_v')[0]
  result=build(folder,name,deps)
  for suffix in ('.asm','.sdk-project','.cpl.json'):
   file=folder/(name+suffix)
   check(file,root/file.relative_to(work))
  print('PASS library',label,flush=True)
  return result
 i=pkg('INPUT_v0.1.0_RC1');ti=pkg('TEXTINPUT_v0.4.0_STABLE');m=pkg('MEMORY_v0.1.0_STABLE')
 t=libbuild('TERMINAL_v0.1.1',[])
 s=libbuild('SEARCH_v0.2.0_CRM_RC1',[])
 f=libbuild('FILE_v0.6.1_STABLE',[])
 lv=libbuild('LISTVIEW_v0.1.0',[t])
 form=libbuild('FORM_v0.2.0',[t,lv,i])
 save=libbuild('RESOURCESAVE_v0.2.0',[f,t,form,lv,i])
 menu=libbuild('ACTIONMENU_v0.1.0',[form,lv,i,t])
 dialog=libbuild('DIALOG_v0.1.0',[form,lv,t,i])
 ui=[f,t,i,form,lv,dialog]
 info=libbuild('RESOURCEINFO_v0.1.1',ui)
 stack=ui+[info,s]
 rs=libbuild('RESOURCESELECT_v0.14.0',stack)
 common=stack+[rs,save,m,ti]
 if only in ('ALL','EDITOR','DEV'):
  e=apps/'EDITOR'
  build(e,'EDITOR',common)
  el=build(e,'EDITOR_LIB',common,'EDITOR')
  for n in ('EDITOR.cepr','EDITOR_LIB.project','EDITOR_LIB.asm','EDITOR_LIB.sdk-project','EDITOR_LIB.cpl.json'):
   check(e/n,root/'09_LIBRARIES/EDITOR_v0.10.0'/n)
   check(e/n,root/'08_APPLICATIONS/EDITOR'/n)
  if only!='EDITOR':
   b=libbuild('BUILD_v0.4.0',[])
   build(apps/'DEV','DEV',[el,menu,b]+common)
 if only in ('ALL','FILES'):
  rsf=libbuild('RESOURCESELECT_v0.13.1',stack)
  build(apps/'FILES','FILES',stack+[rsf])
 if only in ('ALL','RSCALL','SAVEDEMO'):
  rs12=libbuild('RESOURCESELECT_v0.12.0',[f,s,t,i,form,lv])
  v12=[rs12,s,f,i,t,form,lv]
  if only!='RSCALL':build(apps/'SAVEDEMO','SAVEDEMO',[save]+v12)
  if only!='SAVEDEMO':build(apps/'RSCALL','RSCALL',v12+[m,ti])
 if only in ('ALL','RSDEMO','RIDEMO'):
  di=[f,t,i,lv,form,dialog]
  reader=libbuild('RESOURCEINFO_v0.1.0',di)
  if only!='RSDEMO':build(apps/'RIDEMO','RIDEMO',[reader]+di+[s])
  if only!='RIDEMO':
   rs13=libbuild('RESOURCESELECT_v0.13.0',di+[reader,s])
   build(apps/'RSDEMO','RSDEMO',[rs13]+di+[reader,s])
 if only=='ALL':
  old=libbuild('FILE_v0.6.0_CRM_RC1',[])
  build(work/'06_EXAMPLES/START','HELLO')
  build(apps/'PACKAGE','PACKAGE',[old])
  build(work/'06_EXAMPLES/FILE/NOTE','NOTE',[old])
  build(apps/'TEXTTEST','TEXTTEST',[ti,m,pkg('LOCTIMER_v0.1.0_STABLE'),old])
if __name__=='__main__':
 p=argparse.ArgumentParser(description=__doc__)
 p.add_argument('module',nargs='?',default='ALL',choices=['ALL','SAVEDEMO','EDITOR','DEV','FILES','RSCALL','RSDEMO','RIDEMO'])
 args=p.parse_args()
 with tempfile.TemporaryDirectory(prefix='cp34_') as tmp:run(Path(tmp),args.module)
 print('PASS exact rebuild',args.module)
