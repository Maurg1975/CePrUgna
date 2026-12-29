# CePrUgna 3.7.0 + FILES 0.10.0 RC1 · Project

The [browser client](../CePrUgna.html) includes the R4A32 virtual CPU, two boot images, 35 modules, the compiler and its libraries. It runs directly from disk. The separate CePrUgna350Hist.zip contains earlier release reports and the legacy test workspace. The main package includes everything needed to run the virtual computer.

## Build and test

[FILES 0.10.0 RC1](08_APPLICATIONS/FILES/RELEASE_STATUS.md) links [EDITOR 0.10.0](08_APPLICATIONS/EDITOR/RELEASE_STATUS.md) directly, as [DEV 0.11.0](08_APPLICATIONS/DEV/RELEASE_STATUS.md) already does. Launching Files loads only FILES. The standalone EDITOR, DEV and both boot images are unchanged. The [manifest](RELEASE_MANIFEST.json) and checksums still describe [3.7.0 STABLE](COLLAUDO370.md).

Run these commands from the Project directory with Python 3.10 or later.

| Command | Purpose |
|---|---|
| `python VERIFY.py` | Only for an unmodified 3.7.0 STABLE distribution. Use the rebuild and browser tests below for this candidate |
| `python build.py` | Regenerate the manual, credits page and main HTML file, replacing the three generated files |
| `python REBUILD_CRM.py` | Recompile supported components and compare the results with the supplied binaries. Requires Node.js |
| `node 08_RELEASE_VALIDATION/test_toolchain.js` | Check compiler output, the CLI and the 30 examples |
| `node 08_RELEASE_VALIDATION/compare.js` | Compare the development tools with the command-line compiler |
| `python -B 02_TOOLCHAIN/API_CATALOG/test_api_catalog.py` | Test the API catalog |
| `python 11_BUILD/port/test.py` | Run the offline browser test with Python Playwright and Chromium |
| `python 11_BUILD/port/test_files.py` | Check a cold FILES launch, F2 and F3, homonyms, discards, failures and unrelated revisions. Add `--ram` for temporary storage |
| `python 11_BUILD/port/test_editor.py` | Check pending text, multiline paste, resource IDs, unchanged saves, revisions and copies across EDITOR, DEV and FILES. Add `--ram` for temporary storage |
| `python 11_BUILD/port/test_dev.py` | Check DEV menus, source revisions, diagnostics, library links, resume, archived builds and resident modules. Add `--ram` for temporary storage |
| `python 11_BUILD/port/test.py --ram` | Repeat without IndexedDB, Web Crypto or Web Workers |

Use Playwright’s Chromium installation or set the CHROMIUM environment variable to the browser executable. The tests use temporary profiles. Rebuilding leaves the original release checksums intact.

- [Interface template](11_BUILD/port/ui.html), [styles](11_BUILD/port/ui.css), [actions](11_BUILD/port/app.js) and [generator](11_BUILD/port/make.py).
- [Runtime and services](WEB/), [source map](catalog_sources.json), [inventory](SOURCE_INVENTORY.md) and [component versions](COMPONENT_VERSIONS.txt).
- [Test notes](COLLAUDO370.md), [CePr manual](11_GUIDE/MANUALE_CEPR.html), [technical documentation](90_DOCUMENTATION/INDEX.md) and [component licensing](LICENZE.md). The manual and parts of the technical documentation are in Italian.

## Optional HTTP access

To use an existing local HTTP archive, keep the same browser profile, host and port. Run `python start_crm.py` to serve a temporary export at http://127.0.0.1:8769/. Press Ctrl+C to stop the server. Local files and HTTP sites use separate archives. Back up your work before switching.

To export a website, run `python 11_BUILD/export_crm_web.py`. The default destination is CePrUgnaWeb next to the release folder. You can also pass an empty directory as an argument. The exported index.html is byte-for-byte identical to CePrUgna.html. The manifest, icons and service worker support installation and offline access on HTTPS or localhost. Open the site once while connected. The cache is ready when Tools displays “Available offline.”

WEB contains build inputs. The Tang Nano 20K sources and earlier test records remain available for reference. This release covers the virtual computer.
