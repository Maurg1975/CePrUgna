# CePrUgna 3.9.0 STABLE · Virtual + USB

**30 December 2026** · One offline browser client for Virtual and the Tang Nano 20K over USB.

## What changed

The [client](../CePrUgna.html) starts in Virtual. **Connection** below the logo also opens the UART loader. It can start the included OS or load a compatible binary. The same distribution includes the [Gowin project](02_HARDWARE/TANG_NANO_20K/UART/CePrUgna_UART.gprj), firmware, diagnostic images and simulation benches. The hardware design has no Ethernet controller. There is no network bridge to install and no bitstream is supplied.

All 35 embedded modules and both boot images match [3.8.0 STABLE](COLLAUDO380.md) and the accepted USB package byte for byte. The editor, compiler, archive schema 4 and backup format 3 are unchanged. The R4A32 memory bus now handles words crossing a region boundary. See [the boundary tests and memory map](02_HARDWARE/TANG_NANO_20K/MEMORY_CURRENT.md).

## Upgrading and first use

1. Save your work. In your existing client select **Archive and backup → Export backup**. A different location or browser profile may have its own archive. Restoring a backup replaces the active archive.
2. Extract the complete ZIP and open **CePrUgna.html**. Check **3.9.0 STABLE** and choose **Quick guide → Try HELLO**. Expect “Hello from CePr!” and steps 0 through 2.
3. For a board running the tested UART design, use desktop Chrome or Edge. Choose **Connection → Disconnect** if needed, select **UART → Connect** and choose the serial port.
4. Save any running work before pressing **S2**. Wait for `READY`, choose **Boot included OS** and confirm. At the prompt select **Open terminal** and type `HELP`. See the [Italian USB guide](12_TRANSPORT/README_CURRENT.md) for the diagnostic images and [board instructions](02_HARDWARE/TANG_NANO_20K/UART/LEGGIMI.txt) for initial programming.

## Integrated build checks

Run the [test commands](README.md#build-and-test) from Project. The [release manifest](RELEASE_MANIFEST.json) records the inputs and expected digests.

| Check | Result |
|---|---|
| Compiler and API | All 30 examples and seven negative cases passed. All 117 CLI parity comparisons and 28 API tests passed. |
| Rebuild | `REBUILD_CRM.py` reproduced every supported binary. The existing TEXTTEST numeric address warnings did not change its binary. |
| Browser | Chromium passed the offline test with IndexedDB and in memory-only mode. FILES, EDITOR and DEV passed the editing, revision, project, build and module tests. |
| Upgrade | Restored a backup created with 3.8.0 in a separate temporary 3.9.0 profile. Two resources with the same name retained their IDs, content types and UTF-8 data across restart. |
| Web export | The exported index matched the standalone client. All five cached file hashes matched. |
| Simulated Web Serial | Only Virtual and UART appeared, including with a legacy TCP URL. Both diagnostics loaded via the file picker. The included OS reached its prompt, the terminal opened and HELLO ran after switching back to Virtual. |
| FPGA sources | The 14 RTL files, Gowin project, two constraints, loader assembly and six diagnostic and test files match the accepted USB package. The reassembled loader and both diagnostic images matched the included binaries. |
| Icarus Verilog | Memory boundaries, `R4 OK`, `PASS UART 115200 CPR4`, six SDRAM read delays from 1 to 6 ns, and the integrated UART SDRAM quick test at 6 ns passed. |

The browser environment restricted direct file URLs. Playwright served the extracted HTML to Chromium through an intercepted loopback URL in disposable profiles. These runs used the R4A32 model for Web Serial. There was no new Windows, physical tablet or board session during integration.

## Physical board evidence

Maurizio confirmed `SDRAM QUICK PASS`, all four phases of `SDRAM FULL PASS` over the 8 MiB SDRAM, and the OS restart on the UART-only design before integration. The full test destroys SDRAM contents. The earlier physical `R4 OK` used the preceding dual design. For the UART-only design that specific result is from simulation.

The [Gowin report](08_RELEASE_VALIDATION/UART_27MHz.md) recorded no violations on the analyzed paths at 27 MHz after routing. Minimum setup and hold margins were +3.405 ns and +0.347 ns. Check timing and clock routing warning PR1014 on each new build.
