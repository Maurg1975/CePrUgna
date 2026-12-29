# CePrUgna Virtual 3.7.0 STABLE

Maurizio tested CePrUgna Virtual 3.7.0 RC1 (`51074d3`) in the browser and approved its promotion on 29 December 2026. The stable HTML changes only four version labels. All 35 embedded modules and both boot images match the approved client byte for byte.

On 28 December 2026 Maurizio confirmed [EDITOR 0.10.0 RC1](08_APPLICATIONS/EDITOR/RELEASE_STATUS.md) in the browser. The tested client (`48af6fb`) includes the multiline text field and draft protection from `86a5520`. See [3.6.0 STABLE](COLLAUDO360.md) for the previous release.

## Quick check in a browser

1. Choose **Archive → Export backup** in your current client. Extract the ZIP and open **CePrUgna.html**. Check that the page identifies itself as **3.7.0 STABLE**. A different browser profile or location may have a separate archive.
2. Open **Development → N · New**. Paste two lines with a blank line between them into **Text**. Press **Esc** once. The warning should leave the text in the field.
3. Press **F2**. Advance through the optional Description and Subjects fields, enter a Name and confirm with **F2**. Check **SAVED**, the line breaks and the ID and name in the header.
4. Press **F2** again without editing. Expect **UNCHANGED** and the same ID. Add some text and press **F2** again. Expect **SAVED** and a new revision ID.
5. Press **F3** and cancel with **Esc**. Check that the current ID is unchanged. Repeat **F3** and confirm the same name with **F2**. The copy should have a different ID. Exit to DEV and check the selected ID. Reopen that copy in **Files**.
6. If you have a saved runnable module, choose **Development → A**, select it and press Enter. Choose **Run** after it loads. With persistent storage you can repeat this after restarting the client in the same location. In memory-only mode, export a backup before closing.

## What changed

Compared with 3.6.0 STABLE, only two of the 35 modules changed. EDITOR 0.10.0 is available directly and through FILES. DEV 0.11.0 links the same editor library. All modules and both boot images match the tested EDITOR candidate byte for byte. The HTML differences from that candidate are confined to release labels, module provenance and verification flags.

The compiler catalog retains all 60 existing packages and adds EDITOR 0.10.0. Projects requesting EDITOR 0.9.0 can still use it. The OS, compiler, BUILD 0.4.0, storage schema 4 and backup format 3 are unchanged.

## RC1 checks on 28 December 2026

Run the [test commands](README.md#build-and-test) from Project. Use a disposable Chromium profile for each browser test. The browser checks use simulated touch and keyboard input. Physical tablet and Tang Nano 20K qualification remain separate.

| Check | Result |
|---|---|
| Component rebuild | All supported binaries reproduced exactly, including EDITOR and the linked DEV module. |
| EDITOR with IndexedDB and in memory | Both modes passed the draft, UTF-8 paste, size limit, first save, unchanged save, revision, copy, cancellation and FILES checks. |
| Compiler and API | All 30 packaged examples and 28 API tests passed. |
| DEV and command-line compiler | All 117 project comparisons passed. |
| DEV with IndexedDB and in memory | Both modes passed source selection, build diagnostics, saved modules, library links, resume, replacement, Use resident, Run and manual unload checks. |
| Archive upgrades | Separate profiles started with 3.6.0 STABLE and EDITOR 0.10.0 RC1. Each preserved six resources and ran its saved SALUTO module without recompiling. |
| Offline use | The browser reopened the IndexedDB archive after a cold restart. The memory-only archive was empty after restart. HELLO printed all three steps. FILES reopened the saved source. |
| Package and web export | The extracted client passed 1,791 file checks before and after a rebuild. The web export matched the client and all five offline files passed their digest checks. A fresh tab opened the installed client with the server stopped and Chromium offline. |

For the upgrade tests, each older client created five examples and compiled SALUTO.cepr (ID 4) once. We replaced the HTML at the same path in the same disposable profile, opened the source and pressed F2. It showed **UNCHANGED**. We then loaded and ran SALUTO.bin (ID 6) from the archive. The resource IDs, names, sizes, types, descriptions, subjects, relations and content digests matched before and after the test.

## Stable package

On 29 December 2026 the stable client passed the offline test with IndexedDB and in memory-only mode. The editor tests covered multiline input, F2, F3 and reopening from FILES. HELLO printed all three steps. A separate profile upgraded from 3.7.0 RC1 to STABLE at the same path. All six resources retained their IDs, names, types, descriptions, subjects, relations and content digests. SALUTO ran from the original build without recompilation.

The [manifest](RELEASE_MANIFEST.json) records the source revisions and expected binary digests. The complete package includes [SHA256SUMS.txt](SHA256SUMS.txt) for verification with `python3 -B VERIFY.py`.
