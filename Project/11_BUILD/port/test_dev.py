"""DEV menus, loading and build identity in the generated offline client. Use a disposable profile."""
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


def choices(expected):
    p.wait_for_selector('#devPick:visible')
    keys = p.locator('#devPick button:visible').evaluate_all('(bs)=>bs.map(b=>b.dataset.action)')
    assert keys == list(expected), keys
    assert p.locator('#devPick button[aria-pressed=true]:visible').count() == 1


def exercise_choices():
    before = inventory()
    tap('#devAll')
    see('Navigation ready')
    see('SALUTO.cepr')
    see('PROVA.project')
    key(41)
    action('b')
    see('Navigation ready')
    key(41)
    see('no document selected')
    action('e')
    see('Navigation ready')
    key(40)
    see('F2 Save')
    key(41)
    see('selected ID 5  CLASSICO.cepr')
    see('document unchanged')
    action('p')
    for mode, name, products in [('1', 'CePr', '1234'), ('2', 'SDK', '1234'),
                                  ('6', 'Suite', '123'), ('4', 'OS', '15'),
                                  ('5', 'ROM', '15'), ('3', 'ASM', '15')]:
        action('m')
        choices('123456')
        action(mode)
        see(name+' / Auto')
        if name == 'SDK':
            see('SDK needs a .sdk-project')
            see('P Select project (.sdk-project)')
        action('o')
        choices(products)
        if name == 'ASM':
            action('5')
        else:
            key(41)
    see('ASM / Symbols')
    action('m')
    key(41)
    see('ASM / Symbols')
    action('m')
    action('1')
    see('CePr / Auto')
    see('Output reset to Auto')
    action('p')
    see('Navigation ready')
    see('PROVA.project')
    key(40)
    see('Project #3  PROVA.project')
    action('f')
    see('Navigation ready')
    key(41)
    see('Project #3  PROVA.project')
    action('r')
    see('Project 0  Libs 0')
    key(41)
    see('selected ID 5  CLASSICO.cepr')
    key(41)
    p.wait_for_selector('#pvShell:visible')
    assert inventory() == before
    print('PASS single taps, combined selector, edit, modes, outputs and project', flush=True)


def exercise():
    global p
    tap('[data-panel="tools"]:visible')
    tap('#tools [data-panel="examples"]')
    tap('#devExamples')
    tap('#closeDrawer')
    dev()
    exercise_choices()
    dev()
    action('a')
    see('Return empty')
    key(40)
    see('No CPM5/6 modules')
    action('b')
    see('Navigation ready')
    key(40)
    see('L Load #6 from source #5')
    see('CPM5 CLASSICO.bin')
    action('p')
    action('m')
    action('1')
    action('o')
    key(41)
    key(41)
    see('L Load #6 from source #5')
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
    print('PASS archived CPM5 without rebuilding', 'RAM' if ram else 'after restart')
    # Imported assembly must stay out of both project filters.
    p.set_input_files('#devInput', [
        dict(name='demo.asm', mimeType='text/plain', buffer=b'; sample'),
        dict(name='DEMO.sdk-project', mimeType='text/plain', buffer=b'LIBRARY DEMO')])
    p.wait_for_function('() => $("devStatus").textContent.includes("DEMO.sdk-project")')
    dev()
    action('p')
    action('p')
    see('Navigation ready')
    see('PROVA.project')
    assert 'demo.asm' not in p.evaluate('screenText()')
    assert 'DEMO.sdk-project' not in p.evaluate('screenText()')
    key(41)
    action('m')
    action('2')
    action('p')
    see('Navigation ready')
    see('DEMO.sdk-project')
    assert 'demo.asm' not in p.evaluate('screenText()')
    assert 'PROVA.project' not in p.evaluate('screenText()')
    key(41)
    action('f')
    see('Navigation ready')
    see('demo.asm')
    see('PROVA.project')
    see('DEMO.sdk-project')
    key(41)
    key(41)
    key(41)
    for command in ('DEV EDIT', 'DEV BUILD'):
        p.wait_for_selector('#pvShell:visible')
        shell(command)
        see('Navigation ready')
        see('demo.asm')
        see('SALUTO.cepr')
        key(41)
    p.wait_for_selector('#pvShell:visible')
    assert len(inventory()) == len(before) + 2
    assert not errors, errors
    print('PASS project filters and Shell selectors')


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
