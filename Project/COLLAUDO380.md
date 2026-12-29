# CePrUgna Virtual 3.8.0 STABLE

Maurizio tested CePrUgna Virtual 3.8.0 RC1 (`2476484`) in the browser and approved its promotion to STABLE on 29 December 2026. All 35 embedded modules and both boot images match the approved client byte for byte. Only four version labels changed in the HTML.

Maurizio also confirmed [FILES 0.10.0 RC1](08_APPLICATIONS/FILES/RELEASE_STATUS.md) (`852ce33`) in the browser on 29 December. See [3.7.0 STABLE](COLLAUDO370.md) for the previous release.

## Quick check in a browser

1. In your current client, choose **Archive → Export backup**. Extract the ZIP and open **CePrUgna.html**. Check the version **3.8.0 STABLE**. A different browser profile or location may have a separate archive.
2. In **Development → N · New**, enter two lines and press **F2**. Advance through the optional Description and Subjects fields, enter a Name and confirm with **F2**. Note the ID next to **SAVED**. Press **F2** again and check for **UNCHANGED** with the same ID.
3. Exit to Development, then return to the shell. Open that document in **Files** and press **E**. Press **F3** and confirm the same name with **F2**. The copy should have its own ID.
4. Edit the copy and save with **F2**. Note the revision ID. Press **Esc**. Files should reopen that revision. Press **Esc** again to check the selected row. The original document should still be available by its original ID.
5. In **Development → A**, select a saved module that supports **Run** and press Enter. Choose **Run** after it loads. No build step is needed. With persistent storage you can repeat this after restarting the client in the same location.

## What changed

FILES 0.10.0 and DEV 0.11.0 both link the EDITOR 0.10.0 library. FILES uses the ID returned by the editor to reopen the last saved resource, even after an independent copy or a later failed save. Opening Files in a fresh session loads one CPM6 module, saving 135,249 bytes. If standalone EDITOR is already loaded, the new FILES module adds 93,965 bytes compared with the old one.

Only FILES changed among the 35 modules and two boot images since 3.7.0 STABLE. All 37 match the confirmed FILES candidate byte for byte. The HTML changes since that candidate cover version labels and catalog metadata. The 61 CPL packages, storage schema 4 and backup format 3 are unchanged. In Suite mode, DEV still applies the APP2 adapter to the earlier FILES 0.9.0 project.

## Integrated RC1 checks on 29 December 2026

Run the [test commands](README.md#build-and-test) from Project. Offline Chromium tests use temporary profiles with simulated touch and keyboard input. Physical tablet and Tang Nano 20K checks remain separate.

| Check | Result |
|---|---|
| Component rebuild | All supported binaries matched. TEXTTEST produced the same numeric literal warnings as in 3.7.0. |
| Compiler and API | All 30 packaged examples, seven negative cases and 28 API tests passed. DEV and the command-line compiler agreed on all 117 projects. |
| FILES builds | CePr and Suite modes both reproduced FILES 0.10.0. Suite mode also reproduced the original FILES 0.9.0 binary from the project and source in `v3.7.0`. |
| FILES with IndexedDB and in memory | Both modes passed cold launch, F2 revisions, independent F3 copies with the same name, cancellation and discard. Read and write failures preserved the correct ID. An unrelated revision did not change the selection. |
| FILES navigation | An unchanged edit preserved the page and sort order. Rename and delete affected the selected copy. A copy outside the filter opened by its new ID and the original filter remained active on return. |
| EDITOR with IndexedDB and in memory | Both modes passed draft protection, multiline paste, UTF-8 boundaries, size limits, saves, copies and reopening from FILES. |
| DEV with IndexedDB and in memory | Both modes passed source selection, build diagnostics, archived modules, library links, resume, replacement, Use resident, Run and manual unload checks. |
| Offline use | HELLO ran through Step 2. First save kept the Description, Subjects and Name sequence. FILES reopened the saved source. On restart IndexedDB retained the archive and temporary storage was empty. |
| Archive upgrades | Separate profiles starting with 3.7.0 STABLE and FILES 0.10.0 RC1 each preserved all six resources. The saved SALUTO module ran without recompiling. |
| Complete package | The extracted distribution passed all 1,788 file checks before and after regenerating the client. The HTML matched the single-file ZIP. |
| Web export | The index matched the client and all five offline files passed their digest checks. A fresh tab opened the installed client offline with the local server stopped. |

Each upgrade test created five examples in the earlier client and compiled SALUTO.cepr (ID 4) once. We replaced the HTML at the same path, reopened the source and pressed F2. It showed **UNCHANGED**. We then loaded and ran SALUTO.bin (ID 6). IDs, names, sizes, content types, descriptions, subjects, relations and content digests matched before and after the test.

## Stable package

On 29 December 2026 the STABLE client passed the offline, FILES and EDITOR tests in Chromium with both IndexedDB and memory-only storage. HELLO ran through Step 2. First save kept the optional Description and Subjects fields before Name. FILES reopened the saved source. The installed web client opened offline with the server stopped.

Two temporary profiles upgraded from 3.7.0 STABLE and 3.8.0 RC1 respectively. In each profile all six resources retained their IDs, names, sizes, content types, descriptions, subjects, relations and content digests. F2 showed **UNCHANGED** for the original source. DEV loaded and ran the original SALUTO build without recompiling.

The stable build reproduced all supported binaries. The compiler tests passed all 30 examples and seven negative cases. All 28 API tests passed. The extracted ZIP passed 1,788 file checks before and after regenerating the client.

The [manifest](RELEASE_MANIFEST.json) records the source revisions and expected binary digests. The complete package includes [SHA256SUMS.txt](SHA256SUMS.txt) for verification with `python3 -B VERIFY.py`.
