"""Offline FILES launch, editor results and return to the suspended list."""
import os
import sys
import tempfile
from pathlib import Path

from playwright.sync_api import sync_playwright


def exercise(page):
    def see(text):
        page.wait_for_function('t => screenText().includes(t)', arg=text, timeout=90000)

    def tap(selector):
        page.tap(selector)
        page.wait_for_timeout(260)

    def key(code):
        tap(f'#pvKeys [data-k="{code}"]:visible')

    def card(rid):
        see('R Rename')
        see(f'ID {rid}    Bytes')

    def edit(rid):
        tap('#fEdit')
        see('F2 Save')
        see(f'ID {rid}  same.cepr')

    def fail_once(method):
        page.evaluate("""key => {
            const original = fileVolume[key];
            fileVolume[key] = async function () {
                fileVolume[key] = original;
                throw Error('Simulated archive failure');
            };
        }""", method)

    def editor_error(rid):
        see('Editor error')
        see(f'Returning to resource ID {rid}')
        key(40)
        card(rid)

    page.evaluate("""async () => {
        window.loads = [];
        $('bundledModule').addEventListener('change', e => loads.push(e.target.value));
        await fileVolume.create({name:'same.cepr', data:new Blob(['body']),
            metadata:{'content.type':'text/x-cepr','content.charset':'utf-8'}});
    }""")
    tap('[data-cmd="FILES RUN"]:visible:enabled')
    see('Navigation ready')
    assert page.evaluate('loads') == ['FILES']
    tap('#riInfo')
    card(1)
    edit(1)
    page.fill('#pvText', 'X')
    tap('#fSave')
    see('SAVED |')
    see('ID 2  same.cepr')
    key(41)
    card(2)
    edit(2)
    tap('#fAs')
    see('SAVE AS NEW RESOURCE')
    tap('#fSave')
    see('ID 3  same.cepr')
    key(41)
    card(3)
    assert page.evaluate('fileVolume.relationsFrom(3)') == []
    assert page.evaluate('fileVolume.getMetadata(3,"content.type")') == 'text/x-cepr'
    key(41)
    see('Navigation ready')
    tap('#riInfo')
    card(3)
    print('PASS FILES alone, F2 revision, independent F3 homonym, list selection')

    edit(3)
    tap('#fAs')
    see('SAVE AS NEW RESOURCE')
    key(41)
    see('F2 Save')
    key(41)
    card(3)
    edit(3)
    tap('#fAs')
    see('SAVE AS NEW RESOURCE')
    tap('#fSave')
    see('ID 4  same.cepr')
    page.fill('#pvText', 'Y')
    tap('#fSave')
    see('ID 5  same.cepr')
    page.fill('#pvText', 'discard this')
    tap('#rsSend')
    see('*MODIFIED*')
    key(41)
    see('UNSAVED - Press ESC again')
    key(41)
    card(5)
    assert page.evaluate('async () => (await fileVolume.getBlob(5)).text()') == 'YXbody'
    print('PASS F3 cancel, F3 then F2, discard after publication')

    fail_once('fileSnapshot')
    tap('#fEdit')
    editor_error(5)
    edit(5)
    tap('#fAs')
    see('SAVE AS NEW RESOURCE')
    tap('#fSave')
    see('ID 6  same.cepr')
    fail_once('publishDerived')
    page.fill('#pvText', 'unsaved')
    tap('#fSave')
    see('SAVE FAILED |')
    key(41)
    see('UNSAVED - Press ESC again')
    key(41)
    editor_error(6)
    assert len(page.evaluate('fileVolume.list()')) == 6
    print('PASS failed open, earlier successful save retained on a later failure')

    # A revision published outside this session must not redirect the card.
    edit(6)
    page.evaluate("""() => fileVolume.publishDerived({
        parentId:6, type:'revision_of', data:new Blob(['another writer'])})""")
    key(41)
    card(6)
    edit(6)
    key(41)
    card(6)
    key(41)
    see('Navigation ready')
    key(41)
    page.wait_for_selector('#pvShell:visible')
    assert page.evaluate('loads') == ['FILES']
    print('PASS external revision ignored, repeated edit and clean exit')


url = (Path(__file__).resolve().parents[3] / 'CePrUgna.html').as_uri()
ram = '--ram' in sys.argv
with sync_playwright() as pw, tempfile.TemporaryDirectory() as profile:
    context = pw.chromium.launch_persistent_context(
        profile, executable_path=os.environ.get('CHROMIUM'), offline=True,
        viewport={'width': 1024, 'height': 768}, is_mobile=True, has_touch=True)
    page = context.pages[0]
    errors = []
    page.on('pageerror', lambda error: errors.append(str(error)))
    try:
        if ram:
            page.add_init_script('Object.defineProperty(window,"indexedDB",{value:undefined});window.Worker=undefined;')
        page.goto(url)
        page.wait_for_function('!document.querySelector("#pvStart").disabled')
        assert page.evaluate('PV.temporary') == ram
        exercise(page)
        assert not errors, errors
    except Exception:
        print(page.evaluate('[screenText(), $("pvWarning").innerText, window.loads]'), errors)
        raise
    finally:
        context.close()
