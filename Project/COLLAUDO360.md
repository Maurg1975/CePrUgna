# CePrUgna Virtual 3.6.0 STABLE

Maurizio tested CePrUgna Virtual 3.6.0 RC1 (`c85f851`) in the browser and approved its promotion on 28 December 2026. The stable HTML changes only four version labels. All 35 embedded modules and both boot images match the approved client byte for byte. The release includes [DEV 0.11.0](08_APPLICATIONS/DEV/RELEASE_STATUS.md) and BUILD 0.4.0. The [3.5.0 report](COLLAUDO350.md) records the previous release.

## Quick check in a browser

1. Export a backup with your current client. Extract the ZIP and open **CePrUgna.html**. Choose **Guide → Try HELLO**. Expect “Hello from CePr!” and steps 0 through 2.
2. In **Development**, choose **N** and type a line. On the first **F2**, advance through optional Description and Subjects, enter the required Name and press F2. Exit with Esc and reopen the saved document in **Files**.
3. Add the five DEV examples once. In **Development**, choose **C**, select SALUTO.cepr and press Enter. Choose **B** and note the output ID. Use **L**, wait for LOADED and choose **Run SALUTO**. Expect “Hello from DEV!”.
4. Reopen **Development** in the same session and try **F4** to resume. Choose **A** and load the same ID. When the name conflicts, choose **Use resident**, then **Run SALUTO**. For a replacement test, repeat with a disposable module. Confirm the ID before replacing it. UNLOAD discards the resident state.
5. With persistent storage, restart the client at the same path in the same browser profile. Choose **Development → A** and run the saved SALUTO build again. Its ID should be unchanged. In memory-only mode, export a backup before closing.

## RC1 results on 28 December 2026

| Check | Result |
|---|---|
| Standalone DEV in the virtual machine | Compiled without warnings. Loaded through the Shell, resumed by ID and ran PROVA with output 42. |
| Rebuild and compiler checks | All supported binaries reproduced exactly. All 30 examples, 116 DEV and CLI comparisons and 28 API tests passed. |
| Archive upgrade | The 3.5.0 client and the DEV 0.11.0 RC1 client each created a six-resource archive. In both tests, 3.6.0 RC1 preserved the IDs, names, sizes, types and SHA-256 digests and ran the original SALUTO module without recompiling. |
| Editor and FILES | HELLO printed all three steps. The first F2 kept Description, Subjects and Name in order. FILES reopened the saved source. |
| Replacement | Changing one byte at the same ID and size prevented UNLOAD. An 8 MiB comparison read at most 64 KiB per block. A new Shell prompt was required after UNLOAD. |
| Keyboard and text terminal | Tab and F4 selected the correct IDs. Changing a resource type blocked resume or replacement. A module offering only SHOW had no Run button. A simulated 80 × 21 terminal restored the mode and output with R. |
| DEV with IndexedDB and in memory-only mode | Both storage modes passed the library, resume, archived module and replacement tests. Removing a build released the quick LOAD shortcut. After a confirmed manual UNLOAD DEV, Development loaded a fresh copy. |
| Package | The extracted client and a fresh rebuild matched the manifest. The web export reproduced the HTML exactly and all five offline asset hashes matched. |

## Technical checks

Follow the [build and test instructions](README.md) from Project. Run both browser tests with and without `--ram` in disposable profiles. For the archive upgrade check, use a temporary copy of the old client. Record each resource ID, name, size, content type and SHA-256. Replace only the HTML at the same location and compare the inventory before loading the old build.

The [manifest](RELEASE_MANIFEST.json) and SHA256SUMS.txt identify the stable release. The original 3.5.0 Git snapshot (`fa2d708`) already differed from its checksum list for the root README.md. All other listed files matched. Compared with 3.5.0, DEV is the only changed embedded binary. The other 34 modules, both boot images, database names, schema 4 and backup format 3 are unchanged.

The browser checks cover Chromium with simulated touch and keyboard input. Physical tablet and Tang Nano 20K qualification remain separate.
