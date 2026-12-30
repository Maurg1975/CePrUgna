"""Exercise the browser against the actual CPR4 firmware in the Python R4A32 model."""
import asyncio
import os
from pathlib import Path
import sys

from playwright.async_api import async_playwright

project = Path(__file__).resolve().parents[2]
sys.path[:0] = [str(project), str(project/'12_TRANSPORT/VIRTUAL')]
from vm.machine import Machine, OS
from vm.cpu16r4a32_isa3 import assemble


class Board:
    def __init__(self):
        self.vm = Machine()
        self.vm.mem.rx.clear()
        self.vm.mem.ws[4:6] = bytes(2)
        self.vm.mem.app[:] = bytes(65536)

    def transfer(self, data):
        v = self.vm
        v.mem.rx.extend(data)
        for _ in range(2000000):
            v.step()
            # SDRAMCHECK also executes at the OS input loop address.
            shell_wait = v.cpu.pc == 0x102a3 and v.mem.app[:256] == OS[:256]
            if not v.mem.rx and (v.cpu.pc == 0x2c3 or shell_wait or
                                 v.mem.tx.endswith((b'R4 OK\r\n', b'SDRAM QUICK PASS\r\n'))):
                break
        else:
            raise TimeoutError(f'Unexpected guest PC {v.cpu.pc:x}')
        result = list(v.mem.tx)
        v.mem.tx.clear()
        return result


async def main():
    uart = Board()
    async with async_playwright() as pw:
        browser = await pw.chromium.launch(executable_path=os.environ.get('CHROMIUM'))
        page = await browser.new_page()
        page.set_default_timeout(16000)
        errors = []
        page.on('pageerror', lambda e: errors.append(str(e)))
        page.on('dialog', lambda d: d.accept())
        await page.expose_function('uartTransfer', lambda data: uart.transfer(data))
        await page.add_init_script("""Object.defineProperty(navigator,'serial',{value:{
          requestPort: async()=>({
            async open(opts){
              if(opts.baudRate!==115200)throw Error('wrong baud rate');
              let rx;
              this.readable=new ReadableStream({start(controller){rx=controller}});
              const send=async data=>{
                const response=await uartTransfer([...data]);
                if(response.length)rx.enqueue(Uint8Array.from(response));
              };
              this.writable=new WritableStream({write:send});
              await send([]);
            },async close(){}
          })
        }})""")
        static = 'http://127.0.0.1:8769/CePrUgna.html?backend=tcp'
        await page.route(static, lambda route: route.fulfill(path=project.parent/'CePrUgna.html'))
        await page.goto(static)
        await page.click('[data-panel="tools"]')
        assert 'TCP' not in await page.inner_text('#tools')
        await page.click('#tools [data-panel="connection"]')
        assert await page.input_value('#transport') == 'virtual'
        assert await page.eval_on_selector_all('#transport option', 'opts => opts.map(o => o.value)') == ['virtual', 'uart']
        print('PASS static client ignores legacy TCP URL and offers only Virtual and UART', flush=True)
        local = static.split('?')[0]
        await page.route(local, lambda route: route.fulfill(path=project.parent/'CePrUgna.html'))
        await page.goto(local)
        assert '3.9.0 STABLE' in await page.title()
        assert '3.9.0 STABLE' in await page.inner_text('.pfoot')
        await page.click('#pvConnection')
        assert await page.input_value('#transport') == 'virtual'
        await page.select_option('#transport', 'uart')
        await page.click('#connect')
        await page.wait_for_function("RawConsole.text().includes('READY')")
        assert await page.is_disabled('#transport')
        await page.set_input_files('#osFile', {'name':'empty.bin','mimeType':'application/octet-stream','buffer':b''})
        await page.wait_for_function("$('bootStatus').textContent.includes('invalid CPR4')")
        asm = project/'02_HARDWARE/TANG_NANO_20K/UART/tests/boundary.asm'
        binary = asm.with_suffix('.bin').read_bytes()
        assert binary == assemble(asm, image_base=0x10000)[0]
        async with page.expect_file_chooser() as picker:
            await page.click('#bootOS')
        await (await picker.value).set_files({'name':'test.bin', 'mimeType':'application/octet-stream', 'buffer':binary})
        await page.wait_for_function("RawConsole.text().includes('R4 OK')")
        print('PASS UART diagnostic via file picker', flush=True)
        await page.click('#disconnect')
        uart = Board()
        await page.click('#connect')
        await page.wait_for_function("RawConsole.text().includes('READY')")
        check = project/'02_HARDWARE/TANG_NANO_20K/UART/tests/SDRAMCHECK_v0.1.0_RC1.bin'
        async with page.expect_file_chooser() as picker:
            await page.click('#bootOS')
        await (await picker.value).set_files({'name':check.name, 'mimeType':'application/octet-stream',
                                             'buffer':check.read_bytes()})
        await page.wait_for_function("RawConsole.text().includes('SDRAM QUICK PASS')")
        print('PASS SDRAMCHECK via UART file picker in the R4A32 model', flush=True)
        await page.click('#disconnect')
        uart = Board()  # S2 reset before loading another image
        await page.click('#connect')
        await page.wait_for_function("RawConsole.text().includes('READY')")
        await page.click('#bootIncluded')
        await page.wait_for_function("RawConsole.text().includes('CePrUgna OS 0.16.0')")
        assert await page.is_disabled('#transport')
        assert uart.vm.mem.app[:256] == OS[:256]
        await page.click('#enter')
        await page.wait_for_selector('#pvCommands:visible')
        assert await page.evaluate("serial.transport==='uart' && linkInputReady()")
        print('PASS UART included OS and shell', flush=True)
        await page.click('#pvConnection')
        await page.click('#close')
        await page.wait_for_selector('#bootOS:visible')
        await page.click('#disconnect')
        await page.select_option('#transport','virtual')
        await page.click('#startVirtual')
        await page.wait_for_selector('#pvCommands:visible')
        assert await page.evaluate("serial.transport==='virtual' && linkInputReady()")
        await page.click('[data-panel="help"]')
        await page.click('#helloDemo')
        await page.wait_for_function("screenText().includes('Hello from CePr!') && screenText().includes('Step 2')")
        print('PASS return to Virtual and Try HELLO', flush=True)
        await page.wait_for_selector('#pvConnection:enabled')
        await page.click('[data-panel="tools"]')
        await page.click('#tools [data-panel="connection"]')
        assert await page.is_disabled('#transport')
        await page.click('#disconnect')
        await page.wait_for_selector('#transport:enabled')
        assert not errors, errors
        print('PASS Tools selector and Virtual disconnect', flush=True)
        await browser.close()


if __name__ == '__main__':
    asyncio.run(main())
