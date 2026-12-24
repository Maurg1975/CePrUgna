#!/usr/bin/env python3
"""Optional real-browser acceptance (Playwright + Chromium). Not a mock.
Run against a local virtual server on a test port. Temporary profile only.
This test requires an environment that permits the browser to access localhost.
"""
import argparse,tempfile
from pathlib import Path
from playwright.sync_api import sync_playwright

def main():
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('--port',type=int,default=8766);p.add_argument('--chromium',default=None);a=p.parse_args();url=f'http://127.0.0.1:{a.port}'
 with tempfile.TemporaryDirectory(prefix='cepr-acceptance-') as profile,sync_playwright() as pw:
  def launch():return pw.chromium.launch_persistent_context(profile,executable_path=a.chromium,headless=True)
  def open_page(ctx,path):
   page=ctx.pages[0] if ctx.pages else ctx.new_page();page.goto(url+path,timeout=20000);return page
  def check(page,selector,token,timeout=120000):
   page.wait_for_function("([s,t])=>document.querySelector(s)?.textContent.includes(t)",arg=[selector,token],timeout=timeout)
   print('PASS',token,flush=True)
  ctx=launch()
  try:
   page=open_page(ctx,'/test_catalog_acceptance.html')
   for name in ('subjects','backup'):
    page.click('#'+name);check(page,'#'+name+'-status','PASS')
   page.click('#persist-prepare');check(page,'#persist-status','READY')
  finally:ctx.close()
  ctx=launch()
  try:
   page=open_page(ctx,'/test_catalog_acceptance.html');page.click('#persist-check');check(page,'#persist-status','PASS');page.click('#cleanup');check(page,'#log','CLEANUP completato')
   for path,token in [('/test_search_browser.html?autorun','SEARCH BROWSER 23/23 PASS'),('/test_search_index_browser.html?autorun','SEARCH INDEX BROWSER 8/8 PASS')]:
    page=open_page(ctx,path);check(page,'#out',token)
   page=open_page(ctx,'/test_subjects.html');page.click('#run');check(page,'#result','"result": "PASS"')
   page=open_page(ctx,'/?backend=tcp');page.click('#connect');check(page,'#rawConsole','CePrUgna OS 0.16.0');page.click('#enter');check(page,'#mode','LINK')
   page.click('#close');check(page,'#mode','RAW');page.click('#disconnect');print('PASS browser boot, LINK entry and close',flush=True)
  finally:ctx.close()
if __name__=='__main__':main()
