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
    # A reopened profile can have a second tab. Keep touch input on this one.
    page.bring_to_front()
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
    tap('#devSetup [data-action="p"]:visible')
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


def exercise_projects():
    # Keep identical names and package contents, but assign distinct IDs.
    ids = p.evaluate("""async () => {
        const ids=[], blob=await fileVolume.getBlob(8);
        for(let i=0;i<7;i++){
            const row=await fileVolume.fileCommitCreate('COPY.cpl.json',blob,
                {'content.type':'application/x-cepr-cpl','content.charset':'utf-8'});
            ids.unshift(row.id);
        }
        return ids;
    }""")
    before = inventory()
    dev()
    choose(2, '2  PROVA.cepr')
    action('p')
    tap('#devSetup [data-action="p"]:visible')
    see('PROVA.project')
    key(40)
    see('Project #3  PROVA.project')
    tap('#devLinked')
    see('No linked libraries')
    for index, resource in enumerate(ids):
        action('a')
        see('Navigation ready')
        for _ in range(index):
            key(81)
        key(40)
        see('Last library #'+str(resource))
    action('a')
    see('Navigation ready')
    key(40)
    see('Duplicate ID')
    tap('#devLinked')
    # The same letters also exist in the main menu while touch controls refresh.
    see('N Next page')
    tap('#devLinks button[data-action="n"]:visible')
    see('P Previous page')
    see('#'+str(ids[6]))
    tap('#devLinks button[data-action="p"]:visible')
    see('N Next page')
    tap('#devLinks button[data-action="2"]:visible')
    see('Library unlinked')
    see('Libs 6')
    tap('#devLinked')
    see('Linked libraries:')
    # The native terminal and the touch panel paint independently.
    p.wait_for_selector('#devLinks button[data-action="6"]:visible')
    buttons = p.locator('#devLinks button:visible').all_text_contents()
    assert [int(v.split('#')[-1]) for v in buttons] == ids[:1]+ids[2:], buttons
    key(41)
    for count in range(5, 0, -1):
        action('u')
        see('Libs '+str(count))
    action('t')
    action('o')
    action('2')
    key(41)
    key(41)
    p.wait_for_selector('#pvShell:visible')
    dev()
    see('no document selected')
    tap('#devResume')
    see('Resumed exact IDs')
    see('selected ID 2  PROVA.cepr')
    see('CePr / ASM  Project 3  Libs 1  Catalog off')
    assert inventory() == before
    action('p')
    action('o')
    action('1')
    key(41)
    action('b')
    see('CPM6 PROVA.bin')
    product = inventory()[-1][0]
    assert p.evaluate("id=>fileVolume.getMetadata(id,'build.lib.01')", product) == str(ids[0])
    action('l')
    see('LOADED PROVA')
    tap('#devRun')
    see('42')
    p.wait_for_selector('#pvShell:visible')
    dev()
    tap('#devResume')
    see('Resumed exact IDs')
    action('p')
    action('a')
    see('Navigation ready')
    key(81)
    key(40)
    see('Libs 2')
    key(41)
    key(41)
    p.wait_for_selector('#pvShell:visible')
    p.evaluate('id=>fileVolume.deleteEntry(id)', ids[1])
    dev()
    tap('#devResume')
    see('Resume stopped. Library missing')
    see('no document selected')
    see('CePr / Auto  Project 0  Libs 0  Catalog on')
    action('p')
    action('x')
    key(41)
    see('Choice:')
    assert not p.locator('#devResume').is_visible()
    key(41)
    p.wait_for_selector('#pvShell:visible')
    print('PASS library pages, selective unlink, undo, resume, missing ID and reset', flush=True)


def exercise_resident():
    # Different code and the same namespace. The two versions must stay distinguishable.
    dev()
    p.set_input_files('#devInput', [
        dict(name='MOD.cepr', mimeType='text/plain', buffer=(
            'MODULE TEST\nFORMAT CPM6\nCOMMAND RUN RUN\nDEFINE RUN\n'
            '    LINE "'+label+'"\n    RETURN\nEND\n').encode())
        for label in ('OLD VERSION', 'NEW VERSION')])
    p.wait_for_function('()=>$("devStatus").textContent.split("MOD.cepr").length===3')
    for pos in (1, 0):
        action('c')
        see('Navigation ready')
        if pos:
            key(81)
        key(40)
        see('MOD.cepr')
        action('b')
        see('CPM6 TEST.bin')
    before = inventory()
    old = before[-2][0]
    action('l')
    see('LOADED TEST')
    tap('#devRun')
    see('NEW VERSION')
    for replace in (False, True):
        p.wait_for_selector('#pvShell:visible')
        dev()
        action('a')
        see('Navigation ready')
        key(81)
        key(40)
        see('ERR NAME EXISTS: TEST')
        p.wait_for_selector('#devReplace:visible')
        assert p.inner_text('#devReplace') == 'Replace with #'+str(old)
        if replace:
            # Simulate another archive at the same ID with one changed byte.
            p.evaluate('''() => {
                const snapshot = fileVolume.fileSnapshot.bind(fileVolume);
                fileVolume.fileSnapshot = async id => {
                    const row = await snapshot(id);
                    const bytes = new Uint8Array(await row.blob.arrayBuffer());
                    bytes[bytes.length-1] ^= 1;
                    return {...row,blob:new Blob([bytes])};
                };
            }''')
            p.once('dialog', lambda d: d.accept())
            tap('#devReplace')
            p.wait_for_function('()=>$("pvWarning").innerText.includes("Archive entry changed")')
            assert 'UNLOADED TEST' not in p.evaluate('screenText()')
            p.evaluate('delete fileVolume.fileSnapshot')
        p.once('dialog', lambda d: d.accept() if replace else d.dismiss())
        tap('#devReplace')
        if replace:
            see('UNLOADED TEST')
            see('LOADED TEST')
        else:
            assert 'UNLOADED TEST' not in p.evaluate('screenText()')
            tap('#devKeep')
            see('TEST RUN')
        tap('#devRun')
        see('OLD VERSION' if replace else 'NEW VERSION')
    assert inventory() == before
    assert not errors, errors
    print('PASS explicit RUN, keep resident, cancel and retry exact archive ID', flush=True)


def exercise_stale_load():
    p.wait_for_selector('#pvShell:visible')
    dev()
    action('c')
    see('Navigation ready')
    key(40)
    see('MOD.cepr')
    for missing in (False, True):
        previous = inventory()[-1][0]
        action('b')
        see('CPM6 TEST.bin')
        product = inventory()[-1][0]
        assert product != previous
        see('L Load #'+str(product))
        if missing:
            p.evaluate("""async id => {
                for(const r of await fileVolume.relationsFrom(id))
                    await fileVolume.removeRelation(id,r.type,r.target_id);
                await fileVolume.deleteEntry(id);
            }""", product)
        else:
            p.evaluate('id=>fileVolume.setMetadata(id,"content.type","application/x-cepr-cpm5")', product)
        action('l')
        see('Module missing' if missing else 'Invalid module')
        see('Last output #'+str(product))
        see('L Choose a module from archive')
        if not missing:
            p.evaluate('id=>fileVolume.setMetadata(id,"content.type","application/x-cepr-cpm6")', product)
        before = inventory()
        archive('l', 'CPM6 #'+str(before[-1][0]))
        key(41)
        assert inventory() == before
    assert not errors, errors
    print('PASS missing module or mismatched format releases quick LOAD and keeps diagnostics', flush=True)


def exercise_manual_unload():
    key(41)
    p.wait_for_selector('#pvShell:visible')
    shell('UNLOAD DEV')
    see('UNLOADED DEV')
    dev()
    see('no document selected')
    assert not p.locator('#devResume').is_visible()
    assert not errors, errors
    print('PASS manual UNLOAD clears the launcher cache and starts a fresh DEV session', flush=True)


with sync_playwright() as pw, tempfile.TemporaryDirectory() as profile:
    p = open_client()
    try:
        exercise()
        exercise_projects()
        exercise_resident()
        exercise_stale_load()
        exercise_manual_unload()
    except Exception:
        if not p.is_closed():
            print(p.evaluate('[screenText(),$("pvWarning").innerText,$("pvHint").innerText,$("pvResult").innerText]'))
        raise
    finally:
        p.context.close()
