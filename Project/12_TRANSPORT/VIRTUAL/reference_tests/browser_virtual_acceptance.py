"""Real browser test on static HTTP, no Python VM or websocket bridge."""
from pathlib import Path
from functools import partial
from http.server import ThreadingHTTPServer,SimpleHTTPRequestHandler
from threading import Thread
from playwright.sync_api import sync_playwright
ROOT=Path(__file__).resolve().parents[1]
with ThreadingHTTPServer(('127.0.0.1',0),partial(SimpleHTTPRequestHandler,directory=str(ROOT/'browser'))) as server:
 t=Thread(target=server.serve_forever,daemon=True);t.start()
 try:
  with sync_playwright() as pw:
   browser=pw.chromium.launch(executable_path='/usr/bin/chromium',headless=True)
   page=browser.new_page();page.goto(f'http://127.0.0.1:{server.server_port}/',timeout=15000)
   page.select_option('#transport','virtual');page.click('#connect');page.wait_for_function("document.querySelector('#rawConsole').textContent.includes('CePrUgna OS 0.16.0')",timeout=15000)
   page.click('#enter');page.wait_for_function("document.querySelector('#mode').textContent.includes('LINK')",timeout=15000)
   print('PASS static browser Worker boot and LINK',flush=True)
   page.select_option('#bundledModule','HELLO');page.click('#loadBundledModule');page.wait_for_function("screenText().includes('LOADED HELLO')",timeout=30000)
   page.evaluate("sendText('HELLO RUN\\n')");page.wait_for_function("screenText().includes('Ciao da CePr!')",timeout=15000)
   print('PASS included HELLO load and native execution in browser',flush=True)
   page.click('#close');page.wait_for_function("document.querySelector('#owner').textContent==='RAW'",timeout=15000);page.click('#disconnect');browser.close()
 finally:server.shutdown();t.join()
