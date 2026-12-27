"""DEV loading and build identity in the generated offline client. Use a disposable profile."""
import os
import sys
import tempfile
from pathlib import Path
from playwright.sync_api import sync_playwright

url = (Path(__file__).resolve().parents[3] / 'CePrUgna.html').as_uri()
ram = '--ram' in sys.argv
errors = []


def open_client():
    context = pw.chromium.launch_persistent_context(
        profile, executable_path=os.environ.get('CHROMIUM'), offline=True,
        viewport={'width': 1024, 'height': 768}, is_mobile=True, has_touch=True)
    page = context.pages[0]
    page.on('pageerror', lambda error: errors.append(str(error)))
    if ram:
        page.add_init_script('Object.defineProperty(window,"indexedDB",{value:undefined});window.Worker=undefined;')
    page.goto(url)
    page.wait_for_function('!document.querySelector("#pvStart").disabled')
    assert page.evaluate('PV.temporary') == ram
    return page


def see(value):
    p.wait_for_function('s => screenText().includes(s)', arg=value, timeout=120000)


def tap(selector):
    p.tap(selector)
    p.wait_for_timeout(270)


def key(code):
    tap(f'#pvKeys [data-k="{code}"]:visible')


def action(letter):
    tap(f'#pvKeys [data-action="{letter}"]:visible')
    key(40)


def dev():
    tap('[data-cmd="DEV RUN"]:visible:enabled')
    see('Choice:')


def shell(command):
    p.fill('#pvShell', command)
    tap('#pvExecute')


def choose(index, expected):
    action('c')
    see('Navigation ready')
    for _ in range(index):
        key(81)
    key(40)
    see('selected ID '+expected)


def archive(letter, hint):
    action(letter)
    see('Navigation ready')
    p.wait_for_function('s => $("pvHint").innerText.includes(s)', arg=hint)


def inventory():
    return p.evaluate('async () => (await fileVolume.list()).map(e=>[e.id,e.name,e.size])')


def exercise():
    global p
    tap('[data-panel="tools"]:visible')
    tap('#tools [data-panel="examples"]')
    tap('#devExamples')
    tap('#closeDrawer')
    dev()
    action('a')
    see('Return empty')
    key(40)
    see('No CPM5/6 modules')
    choose(0, '5  CLASSICO.cepr')
    action('b')
    see('L Load #6 from source #5')
    see('CPM5 CLASSICO.bin')
    archive('a', 'CPM5 #6 from source #5')
    key(41)
    see('L Load #6 from source #5')
    action('p')
    action('t')
    key(41)
    see('Last output #6')
    archive('l', 'CPM5 #6')
    key(41)
    action('p')
    action('x')
    key(41)
    choose(1, '4  SALUTO.cepr')
    action('b')
    see('L Load #7 from source #4')
    see('CPM6 SALUTO.bin')
    choose(2, '2  PROVA.cepr')
    archive('l', 'CPM6 #7 from source #4')
    key(41)
    see('selected ID 2  PROVA.cepr')
    action('b')
    see('BUILD FAILED for source #2')
    see('Select .project')
    action('d')
    see('Select .project')
    archive('l', 'CPM6 #7')
    key(41)
    print('PASS empty archive, cancellation, changed inputs and immediate errors', flush=True)
    choose(3, '1  DOPPIO.cepr')
    action('b')
    see('Library DOPPIO.cpl.json')
    archive('l', 'CPM6 #7')
    assert 'DOPPIO.cpl.json' not in p.evaluate('screenText()')
    key(41)
    choose(1, '4  SALUTO.cepr')
    action('b')
    see('L Load #9 from source #4')
    action('e')
    see('F2 Save')
    p.fill('#pvText', ' ')
    tap('#fSave')
    see('SAVED |')
    key(41)
    see('selected ID 10  SALUTO.cepr')
    see('Last output #9 from source #4')
    archive('l', 'CPM6 #9 from source #4')
    key(41)
    see('selected ID 10  SALUTO.cepr')
    action('b')
    see('L Load #11 from source #10')
    action('l')
    see('LOADED SALUTO')
    p.wait_for_function('() => $("pvResult").innerText.includes("SALUTO RUN")')
    shell('SALUTO RUN')
    see('Hello from DEV!')
    dev()
    archive('a', 'CPM6 #11 from source #10')
    key(81)
    key(81)
    p.wait_for_function('() => $("pvHint").innerText.includes("CPM6 #7")')
    key(40)
    see('ERR NAME EXISTS')
    p.wait_for_function('() => $("pvResult").innerText.includes("UNLOAD SALUTO")')
    print('PASS quick load, homonyms and resident module conflict', flush=True)
    before = inventory()
    if not ram:
        p.context.close()
        p = open_client()
    dev()
    archive('l', 'CPM6 #11 from source #10')
    key(81)
    key(81)
    key(81)
    p.wait_for_function('() => $("pvHint").innerText.includes("CPM5 #6 from source #5")')
    key(40)
    see('LOADED CLASSICO')
    shell('CLASSICO RUN')
    see('CPM5')
    assert inventory() == before
    assert not errors, errors
    print('PASS archived CPM5 without rebuilding', 'RAM' if ram else 'after restart')


with sync_playwright() as pw, tempfile.TemporaryDirectory() as profile:
    p = open_client()
    try:
        exercise()
    except Exception:
        if not p.is_closed():
            print(p.evaluate('[screenText(),$("pvWarning").innerText,$("pvHint").innerText,$("pvResult").innerText]'))
        raise
    finally:
        p.context.close()
