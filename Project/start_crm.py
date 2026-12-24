"""Optional local testing. Double-clicking CePrUgna.html needs no server."""
from pathlib import Path
from functools import partial
from http.server import ThreadingHTTPServer,SimpleHTTPRequestHandler
from tempfile import TemporaryDirectory
import argparse,sys,webbrowser
sys.dont_write_bytecode=True
root=Path(__file__).resolve().parent
sys.path.insert(0,str(root/'11_BUILD'))
from export_crm_web import export
p=argparse.ArgumentParser()
p.add_argument('--port',type=int,default=8769)
p.add_argument('--tests',action='store_true')
p.add_argument('--no-open',action='store_true')
a=p.parse_args()
with TemporaryDirectory() as temp:
    folder=root if a.tests else export(temp)
    handler=partial(SimpleHTTPRequestHandler,directory=str(folder))
    with ThreadingHTTPServer(('127.0.0.1',a.port),handler) as server:
        url='http://127.0.0.1:'+str(server.server_port)+('/BROWSER_TEST/test.html' if a.tests else '/')
        print(url,flush=True)
        if not a.no_open:webbrowser.open(url)
        try:server.serve_forever()
        except KeyboardInterrupt:pass
