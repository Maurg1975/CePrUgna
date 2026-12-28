"""Offline editor drafts, paste, resource identity and saves in a disposable profile."""
import os
import sys
import tempfile
from pathlib import Path

from playwright.sync_api import sync_playwright

url = (Path(__file__).resolve().parents[3] / 'CePrUgna.html').as_uri()
ram = '--ram' in sys.argv
errors = []


def see(text):
    page.wait_for_function('t => screenText().includes(t)', arg=text, timeout=100000)


def tap(selector):
    page.tap(selector)
    page.wait_for_timeout(260)


def key(code):
    tap(f'#pvKeys [data-k="{code}"]:visible')


def press(key_name):
    page.keyboard.press(key_name)
    page.wait_for_timeout(260)


def paste(text):
    page.focus('textarea#pvText')
    page.evaluate('t => navigator.clipboard.writeText(t)', text)
    press('Control+v')
    assert page.input_value('#pvText') == text.replace('\r\n', '\n').replace('\r', '\n')


def header(label):
    page.wait_for_function('t => screenText().split("\\n")[0].trim()==="CePrUgna EDITOR  "+t', arg=label)


def saved(resource, text, mime, name='PROVA.cepr'):
    page.wait_for_function('async n => (await fileVolume.list()).length >= n', arg=resource)
    see('SAVED |')
    header(f'ID {resource}  {name}')
    assert page.evaluate('id => fileVolume.getMetadata(id,"content.type")', resource) == mime
    data = page.evaluate('async id => [...new Uint8Array(await (await fileVolume.getBlob(id)).arrayBuffer())]', resource)
    assert bytes(data) == text.encode()
    assert page.input_value('textarea#pvText') == ''


def first_save(name):
    for label in ('Description', 'Subjects', 'Name'):
        page.wait_for_function('s => $("pvLabel").innerText===s', arg=label)
        assert page.input_value('input#pvText') == ''
        if label != 'Name':
            key(40)
    page.fill('#pvText', name)
    tap('#fSave')


def exercise():
    tap('[data-cmd="EDITOR NEW"]:visible:enabled')
    see('F2 Save')
    header('New document')
    page.fill('textarea#pvText', 'unsent')
    key(41)
    assert 'Esc again' in page.inner_text('#draftStatus')
    assert page.input_value('#pvText') == 'unsent'
    # Editing disarms the previous warning. A held key cannot confirm a discard.
    page.fill('#pvText', 'revised')
    page.keyboard.down('Escape')
    page.wait_for_timeout(300)
    page.keyboard.down('Escape')
    page.keyboard.up('Escape')
    page.wait_for_timeout(300)
    assert page.input_value('#pvText') == 'revised'
    assert 'Esc again' in page.inner_text('#draftStatus')
    press('Escape')
    page.wait_for_selector('#pvShell:visible')
    assert not page.evaluate('fileVolume.list()')
    print('PASS pending text, edit after warning, held Esc and explicit discard')

    tap('[data-cmd="DEV RUN"]:visible:enabled')
    see('Choice:')
    tap('#devNew')
    see('F2 Save')
    assert page.input_value('textarea#pvText') == ''
    # Make a multi-byte character straddle the 255-byte LINK frame boundary.
    source = 'x' * 254 + 'è\r\n\r\nCittà 🔵\n' + 'altro\n' * 60
    expected = source.replace('\r\n', '\n')
    paste(source)
    key(41)
    assert page.input_value('#pvText') == expected
    tap('#fSave')
    first_save('PROVA.cepr')
    saved(1, expected, 'text/x-cepr')
    tap('#fSave')
    see('UNCHANGED |')
    header('ID 1  PROVA.cepr')
    assert len(page.evaluate('fileVolume.list()')) == 1
    print('PASS DEV multiline clipboard, UTF-8 frame boundary, blank and final lines, first F2')

    paste('dopo\nil salvataggio')
    # Moving focus to the terminal must not bypass the pending field.
    page.focus('#keySink')
    press('Escape')
    assert page.input_value('#pvText') == 'dopo\nil salvataggio'
    assert 'Esc again' in page.inner_text('#draftStatus')
    press('F2')
    expected += 'dopo\nil salvataggio'
    saved(2, expected, 'text/x-cepr')
    key(41)
    see('selected ID 2  PROVA.cepr')
    key(41)
    page.wait_for_selector('#pvShell:visible')
    print('PASS Esc and F2 with terminal focus, revision and DEV selection')

    tap('[data-cmd="FILES RUN"]:visible:enabled')
    see('Navigation ready')
    tap('#riInfo')
    see('R Rename')
    tap('#fEdit')
    see('F2 Save')
    header('ID 2  PROVA.cepr')
    page.focus('#pvText')
    press('Control+s')
    see('UNCHANGED |')
    assert len(page.evaluate('fileVolume.list()')) == 2
    paste('uno\n\ndue')
    tap('#rsSend')
    header('*MODIFIED*  ID 2  PROVA.cepr')
    assert not page.input_value('#pvText')
    paste('tre\nquattro')
    press('Enter')
    tap('#fSave')
    saved(3, 'uno\n\nduetre\nquattro\n' + expected, 'text/x-cepr')
    print('PASS FILES reopening, Insert, Enter and F2 preserve exact content')

    page.fill('#pvText', 'z' * 65537)
    tap('#fSave')
    assert '64 KiB' in page.inner_text('#pvWarning')
    assert len(page.input_value('#pvText')) == 65537
    assert len(page.evaluate('fileVolume.list()')) == 3
    page.fill('#pvText', 'unsaved')
    tap('#rsSend')
    see('*MODIFIED*')
    page.fill('#pvText', 'pending')
    key(41)
    assert page.input_value('#pvText') == 'pending'
    key(41)
    see('UNSAVED - Press ESC again')
    assert not page.input_value('#pvText')
    key(41)
    see('R Rename')
    assert len(page.evaluate('fileVolume.list()')) == 3
    assert not errors, errors
    print('PASS oversize paste retained, native double Esc and return to FILES')

    key(41)
    see('Navigation ready')
    key(41)
    page.wait_for_selector('#pvShell:visible')
    tap('[data-cmd="EDITOR NEW"]:visible:enabled')
    see('F2 Save')
    header('New document')
    tap('#fSave')
    first_save('Città')
    saved(4, '', 'text/plain', 'Città')
    tap('#fAs')
    see('SAVE AS NEW RESOURCE')
    key(41)
    see('F2 Save')
    header('ID 4  Città')
    assert len(page.evaluate('fileVolume.list()')) == 4
    tap('#fAs')
    see('SAVE AS NEW RESOURCE')
    tap('#fSave')
    saved(5, '', 'text/plain', 'Città')
    tap('#fAs')
    see('SAVE AS NEW RESOURCE')
    key(40)
    key(40)
    page.fill('#pvText', '.txt')
    tap('#fSave')
    saved(6, '', 'text/plain', 'Città.txt')
    assert page.evaluate('async () => (await fileVolume.list()).slice(3).map(r=>r.name)') == [
        'Città', 'Città', 'Città.txt']
    assert not errors, errors
    print('PASS empty document, F3 cancel, homonym and new name')


with sync_playwright() as pw, tempfile.TemporaryDirectory() as profile:
    context = pw.chromium.launch_persistent_context(
        profile, executable_path=os.environ.get('CHROMIUM'), offline=True,
        viewport={'width': 1024, 'height': 768}, is_mobile=True, has_touch=True)
    try:
        context.grant_permissions(['clipboard-read', 'clipboard-write'])
        page = context.pages[0]
        page.on('pageerror', lambda error: errors.append(str(error)))
        if ram:
            page.add_init_script('Object.defineProperty(window,"indexedDB",{value:undefined});window.Worker=undefined;')
        page.goto(url)
        page.wait_for_function('!document.querySelector("#pvStart").disabled')
        assert page.evaluate('PV.temporary') == ram
        exercise()
    except Exception:
        print(page.evaluate('[screenText(),$("draftStatus").innerText,$("pvWarning").innerText]'), errors)
        raise
    finally:
        context.close()
