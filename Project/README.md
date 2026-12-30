# CePrUgna 3.9.0 STABLE · Virtual + USB · Project

The [offline client](../CePrUgna.html) includes the R4A32 virtual CPU, two boot images, 35 modules, the compiler and its libraries. The [Gowin project](02_HARDWARE/TANG_NANO_20K/UART/CePrUgna_UART.gprj), firmware and diagnostics are part of this same release.

**Connection** below the logo switches between Virtual (the default) and UART over USB. Both work offline. For USB, use desktop Chrome or Edge with Web Serial. See [board setup and CPR4](12_TRANSPORT/README_CURRENT.md).

## Build and test

All 35 modules and both boot images match [3.8.0 STABLE](COLLAUDO380.md) byte for byte. The [manifest](RELEASE_MANIFEST.json) and [checksums](SHA256SUMS.txt) identify the integrated 3.9.0 release.

Run these commands from the Project directory with Python 3.10 or later.

| Command | Purpose |
|---|---|
| `python -B VERIFY.py` | Verify the unmodified 3.9.0 STABLE distribution against the release manifest and checksums |
| `python build.py` | Regenerate the manual, credits page and main HTML file, replacing the three generated files |
| `python REBUILD_CRM.py` | Recompile supported components and compare the results with the supplied binaries. Requires Node.js |
| `node 08_RELEASE_VALIDATION/test_toolchain.js` | Check compiler output, the CLI and the 30 examples |
| `node 08_RELEASE_VALIDATION/compare.js` | Compare the development tools with the command-line compiler |
| `python -B 02_TOOLCHAIN/API_CATALOG/test_api_catalog.py` | Test the API catalog |
| `python 11_BUILD/port/test.py` | Run the offline browser test with Python Playwright and Chromium |
| `python 11_BUILD/port/test_connection.py` | Check the selector, both UART upload choices, the diagnostics and the return to Virtual with the R4A32 model. Requires Playwright and Chromium |
| `python 11_BUILD/port/test_files.py` | Check a cold FILES launch, F2 and F3, homonyms, discards, failures and unrelated revisions. Add `--ram` for temporary storage |
| `python 11_BUILD/port/test_editor.py` | Check pending text, multiline paste, resource IDs, unchanged saves, revisions and copies across EDITOR, DEV and FILES. Add `--ram` for temporary storage |
| `python 11_BUILD/port/test_dev.py` | Check DEV menus, source revisions, diagnostics, library links, resume, archived builds and resident modules. Add `--ram` for temporary storage |
| `python 11_BUILD/port/test.py --ram` | Repeat without IndexedDB, Web Crypto or Web Workers |

Use Playwright’s Chromium installation or set the CHROMIUM environment variable to the browser executable. The tests use temporary profiles. Rebuilding leaves the original release checksums intact.

- [Interface template](11_BUILD/port/ui.html), [styles](11_BUILD/port/ui.css), [actions](11_BUILD/port/app.js) and [generator](11_BUILD/port/make.py).
- [Runtime and services](WEB/), [source map](catalog_sources.json), [inventory](SOURCE_INVENTORY.md) and [component versions](COMPONENT_VERSIONS.txt).
- [Test notes](COLLAUDO390.md), [CePr manual](11_GUIDE/MANUALE_CEPR.html), [technical documentation](90_DOCUMENTATION/INDEX.md) and [component licensing](LICENZE.md). The manual and parts of the technical documentation are in Italian.

## Optional HTTP access

To use an existing local HTTP archive, keep the same browser profile, host and port. Run `python start_crm.py` to serve a temporary export at http://127.0.0.1:8769/. Press Ctrl+C to stop the server. Local files and HTTP sites use separate archives. Back up your work before switching.

To export a website, run `python 11_BUILD/export_crm_web.py`. The default destination is CePrUgnaWeb next to the release folder. You can also pass an empty directory as an argument. The exported index.html is byte-for-byte identical to CePrUgna.html. The manifest, icons and service worker support installation and offline access on HTTPS or localhost. Open the site once while connected. The cache is ready when Tools displays “Available offline.”

## Tang Nano 20K

Use the [UART instructions](02_HARDWARE/TANG_NANO_20K/UART/LEGGIMI.txt) to build the design or load the two diagnostics from the browser. The tested 27 MHz design uses the existing CPU, loader and serial interface. The second input of the shared router is tied inactive. No Ethernet controller, network configuration or bitstream is included.

See the [memory map and boundary test](02_HARDWARE/TANG_NANO_20K/MEMORY_CURRENT.md), [Gowin timing results](08_RELEASE_VALIDATION/UART_27MHz.md) and [board results](12_TRANSPORT/README_CURRENT.md#verifiche). Recheck timing and clock routing warning PR1014 for each new build.
