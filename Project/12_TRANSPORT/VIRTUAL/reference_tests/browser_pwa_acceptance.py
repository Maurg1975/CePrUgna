"""Real browser acceptance. Requires Playwright and a browser allowed to access localhost.
Uses temporary origin/profile; no user data. Does not change browser policy."""
from pathlib import Path
from functools import partial
from http.server import ThreadingHTTPServer,SimpleHTTPRequestHandler
from threading import Thread
from tempfile import TemporaryDirectory
from playwright.sync_api import sync_playwright
from export_web import export
with TemporaryDirectory() as t:
 out=Path(t)/'app';export(out)
 with ThreadingHTTPServer(('127.0.0.1',0),partial(SimpleHTTPRequestHandler,directory=str(out))) as server:
  th=Thread(target=server.serve_forever,daemon=True);th.start()
  try:
   with sync_playwright() as pw:
    browser=pw.chromium.launch(executable_path='/usr/bin/chromium',headless=True)
    ctx=browser.new_context(viewport={'width':390,'height':844},has_touch=True,is_mobile=True,device_scale_factor=2)
    page=ctx.new_page();page.goto(f'http://127.0.0.1:{server.server_port}/',timeout=15000)
    page.wait_for_function("document.querySelector('#offlineStatus').textContent.includes('Offline runtime ready')",timeout=60000)
    print('PASS Service Worker installation in browser',flush=True)
    ctx.set_offline(True);page.reload(wait_until='load');page.wait_for_function("document.querySelector('#offlineStatus').textContent.includes('Offline runtime ready')",timeout=15000)
    page.click('#guidedStart');page.wait_for_function("document.querySelector('#guidedStatus').textContent.startsWith('Ready')",timeout=45000)
    page.select_option('#bundledModule','HELLO');page.click('#loadBundledModule');page.wait_for_function("document.querySelector('#bundledStatus').textContent.startsWith('LOADED HELLO')",timeout=30000)
    page.locator('#touchKeyboard summary').click();page.fill('#touchText','HELLO RUN');page.click('#touchSendLine');page.wait_for_function("document.querySelector('#touchText').value===''",timeout=10000)
    page.wait_for_function("screenText().includes('Ciao da CePr!')",timeout=15000)
    print('PASS offline reload, native boot, offline module loading and touch command',flush=True)
    page.check('#touchFit');assert page.locator('#displayHost').evaluate("el=>el.classList.contains('touch-fit')")
    assert page.evaluate('document.documentElement.scrollWidth <= innerWidth+2'), 'page horizontal overflow'
    print('PASS narrow viewport and fit toggle',flush=True)
    ctx.close();browser.close()
  finally:server.shutdown();th.join()
