# CePrUgna 3.9.0 STABLE · Source inventory

| Component | Location relative to Project |
|---|---|
| Main client | [CePrUgna.html](../CePrUgna.html) |
| Architecture and CRM draft | 01_ARCHITECTURE |
| FPGA and board reference | 02_HARDWARE, 09_DEPLOY |
| Compiler, SDK, editor and API catalog | 02_TOOLCHAIN |
| Monitor and OS | 03_MON, 03_OS/CURRENT_EVENTS |
| Examples | 06_EXAMPLES |
| Browser runtime, virtual CPU and client generator | WEB, 11_BUILD/port |
| Applications, games and MusicDemo | 08_APPLICATIONS |
| Libraries | 09_LIBRARIES |
| Module and boot image sources | [catalog_sources.json](catalog_sources.json) |
| Browser, compiler and regression tests | BROWSER_TEST, 08_RELEASE_VALIDATION, 11_BUILD/port/test.py, 11_BUILD/port/test_editor.py, 11_BUILD/port/test_files.py, 11_BUILD/port/test_dev.py |
| Protocols and reference transports | 10_LINK, 12_TRANSPORT |
| Documentation | 11_GUIDE, 90_DOCUMENTATION |

The client embeds 35 modules and both boot images. The English HELLO sample is in 06_EXAMPLES/START. The older OS fixture and the original source for the compiler comparison are retained for regression tests. The same browser client runs Virtual and loads a Tang Nano 20K via Web Serial. The [UART source project](02_HARDWARE/TANG_NANO_20K/UART/CePrUgna_UART.gprj) includes the loader and board diagnostics. See [validation scope](COLLAUDO390.md).

The separate CePrUgna350Hist.zip preserves removed release reports, the frozen COMPONENTS test workspace, redundant launchers and previous UI checks. For historical replay use the matching original release. See [licensing](LICENZE.md) for the applicable terms.
