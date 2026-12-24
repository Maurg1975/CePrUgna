"""Run from local disk, without a web server. Requires Python Playwright and Chromium."""
import os,sys,json,hashlib,tempfile
from pathlib import Path
from playwright.sync_api import sync_playwright
root=Path(__file__).resolve().parent
url=(root.parents[2]/'CePrUgna.html').as_uri()
ram='--ram' in sys.argv
def check(s,b):
 if not b:raise RuntimeError('FAIL '+s)
 print('PASS',s,flush=True)
with sync_playwright() as pw,tempfile.TemporaryDirectory() as profile,tempfile.TemporaryDirectory() as files:
 errors=[];network=[]
 def open_page():
  ctx=pw.chromium.launch_persistent_context(profile,executable_path=os.environ.get('CHROMIUM'),accept_downloads=True,viewport={'width':1024,'height':768},has_touch=True,is_mobile=True,offline=True)
  p=ctx.pages[0]
  p.set_default_timeout(12000)
  p.on('pageerror',lambda e: errors.append(str(e)))
  p.on('request',lambda r:network.append(r.url) if r.url.startswith(('http:','https:','ws:','wss:')) else None)
  if ram:p.add_init_script('Object.defineProperty(window,"indexedDB",{get(){throw Error("disabled")}});Object.defineProperty(window.crypto,"subtle",{value:undefined});window.Worker=undefined;')
  p.goto(url)
  p.wait_for_function('document.querySelector("#pvStart").disabled===false')
  check('correct storage mode',p.evaluate('PV.temporary')==ram)
  return ctx,p
 ctx,p=open_page()
 def wait(ms):p.wait_for_timeout(ms)
 def see(s):
  try:p.wait_for_function('s=>screenText().includes(s)',arg=s)
  except Exception:print(p.evaluate('[screenText(),$("pvWarning").innerText,$("pvInfo").innerText]'));raise
 def tap(s):p.tap(s);wait(270)
 def put(t):p.fill('#pvText',t)
 def cmd(c):tap('[data-cmd="'+c+'"]')
 def snap():
  return p.evaluate('''async()=>Promise.all((await fileVolume.list()).map(async e=>({...e,subjects:await fileVolume.listSubjects(e.id),
   links:await fileVolume.relationsFrom(e.id),desc:await fileVolume.getMetadata(e.id,'resource.description'),
   data:[...new Uint8Array(await (await fileVolume.getBlob(e.id)).arrayBuffer())]})))''')
 check('35 CPM6 digests',p.evaluate('''async()=>CePrBundledModules.length===35 && (await Promise.all(CePrBundledModules.map(async x=>{const b=PV.bytes(x.path);return b.length===x.size&&Array.from(await PV.digest(b),c=>c.toString(16).padStart(2,"0")).join("")===x.sha256}))).every(Boolean)'''))
 def screen():
  print(p.evaluate('[screenText(),$("pvWarning").innerText,$("pvInfo").innerText,$("pvLabel").innerText]'),flush=True)
 def key(k):tap('[data-k="'+str(k)+'"]')
 def checkdoc(i,data,typ='text/plain'):
  p.wait_for_function('async n=>(await fileVolume.list()).length>=n',arg=i)
  see('SAVED |');v=snap()
  r=v[i-1]
  check('ID '+str(i)+' exact content and name',len(v)==i and bytes(r['data']).decode()==data and r['name']=='PROVA.cepr')
  check(typ+' and UTF-8',p.evaluate('async id=>Promise.all(["content.type","content.charset"].map(k=>fileVolume.getMetadata(id,k)))',i)==[typ,'utf-8'])
  return r
 def button(cmd):
  tap('#pvCommands [data-cmd="'+cmd+'"]')
 def wait_for(t):
  p.wait_for_function('t=>screenText().includes(t)',arg=t,timeout=140000)
 def screen_key(k):tap('#pvKeys [data-k="'+str(k)+'"]:visible')
 tap('[data-panel="tools"]:visible');tap('#tools [data-panel="examples"]');tap('#pvSearch');wait_for('Navigation ready');before=snap()
 check('seeded examples',len(before)==16)
 tap('#riInfo');see('Read only');check('editing hidden',not p.locator('#fileOps').is_visible())
 screen_key(41);see('Navigation ready');screen_key(40);see('F2 Save')
 put('Roma');tap('#fSave');see('SAVED |');screen_key(41);see('Navigation ready')
 check('new version',len(snap())==17)
 screen_key(41);p.wait_for_selector('#pvCommands:visible')
 button('DEV RUN');wait_for('Choice:');tap('#devCode');screen_key(40);see('Navigation ready')
 screen_key(40);see('selected ID 15');tap('#devBuild');screen_key(40);wait_for('BUILD OK')
 screen_key(41);p.wait_for_selector('#pvCommands:visible')
 button('FILES RUN');wait_for('Navigation ready');tap('#riInfo');see('R Rename')
 screen_key(41);screen_key(41);p.wait_for_selector('#pvCommands:visible')
 before=snap()
 tap('#pvArchive');p.wait_for_selector('#archive:visible')
 tap('#closeDrawer');p.wait_for_selector('#pvCommands:visible')
 check('archive panel',snap()==before)
 ctx.close()
 ctx,p=open_page()
 check('cold restart '+('RAM empty' if ram else 'IndexedDB intact'),snap()==([] if ram else before))
 check('offline execution',network==[] and errors==[])
 ctx.close()
