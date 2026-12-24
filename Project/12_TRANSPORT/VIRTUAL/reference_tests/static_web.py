"""Check export inventory, static HTTP bytes, module manifest and native module headers."""
import hashlib,json,re,subprocess,tempfile,threading,urllib.request
from functools import partial
from http.server import SimpleHTTPRequestHandler,ThreadingHTTPServer
from pathlib import Path
from export_web import export,ROOT
class Quiet(SimpleHTTPRequestHandler):
 def log_message(self,*a):pass
with tempfile.TemporaryDirectory() as t:
 out=Path(t)/'app';n=export(out)
 assert len([p for p in out.rglob('*') if p.is_file()])==n+1
 assert not list(out.rglob('*.py')) and not list(out.rglob('test_*'))
 html=(out/'index.html').read_text();assert 'value="virtual" selected' in html and 'value="tcp"' not in html
 assert 'id="bundledModule"' in html and 'id="loadBundledModule"' in html
 items=json.loads(subprocess.check_output(['node','-e',f'require({json.dumps(str(out/"bundled_modules.js"))}); console.log(JSON.stringify(CePrBundledModules))'],text=True))
 assert len(items)==18 and len({i['name'] for i in items})==18
 for item in items:
  p=out/item['path'];orig=list((ROOT/'modules').rglob(item['name']+'.bin'));assert len(orig)==1 and p.read_bytes()==orig[0].read_bytes() and p.stat().st_size==item['size']
 for p in (ROOT/'images').glob('*.bin'):assert (out/'virtual_images'/p.name).read_bytes()==p.read_bytes()
 print('PASS 18 included modules and 2 original boot images byte-identical',flush=True)
 with ThreadingHTTPServer(('127.0.0.1',0),partial(Quiet,directory=str(out))) as server:
  th=threading.Thread(target=server.serve_forever,daemon=True);th.start()
  try:
   base=f'http://127.0.0.1:{server.server_port}/'
   for line in (out/'SHA256SUMS.txt').read_text().splitlines():
    sha,name=line.split('  ',1)
    with urllib.request.urlopen(base+name,timeout=5) as res:
     assert hashlib.sha256(res.read()).hexdigest()==sha,name
     if name.endswith('.js'):assert res.headers.get_content_type() in ('text/javascript','application/javascript'),name
   for page in ('index.html','search_index.html'):
    for url in re.findall(r'<script\s+src="([^"]+)"',(out/page).read_text()):
     with urllib.request.urlopen(base+url,timeout=5) as res:
      assert res.status==200;assert res.read()==(out/url.split('?')[0]).read_bytes()
   print(f'PASS HTTP content and SHA256 for {n} runtime assets; all HTML script URLs resolved',flush=True)
  finally:server.shutdown();th.join()
print('STATIC WEB PASS (HTTP client, not real browser)',flush=True)
