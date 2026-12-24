# CePrUgna 3.5.0 STABLE · Virtual

The user accepted the English 3.5.0 RC2 client on 24 December 2026. The stable HTML differs from that candidate only in four release labels. All 35 embedded modules and both boot images are byte-identical to RC2. The database names, schema 4 and backup format 3 are unchanged.

## Release checks

- Verify the client, sources, licenses, and checksums with the commands in [Project](README.md).
- Rebuild the HTML and compare its SHA-256 digest with [the manifest](RELEASE_MANIFEST.json).
- Exercise the offline editor, saving a revision, DEV compilation, FILES and archive persistence in Chromium.
- Check the original HELLO fixture against its historical compiler record and the English example against the accepted binary.

These checks cover the browser version. The release does not claim new physical tablet or FPGA testing.

## Quick check

1. Export a backup from your current version. Open CePrUgna.html and choose **Guide → Try HELLO**. Check the greeting and the return to the shell.
2. Choose **Home → Editor**, type a line and press F2 to save. Leave with Esc and reopen the resource in **Files**.
3. Build a CePr example in **Development** and check for BUILD OK.
4. Reopen the same file offline in the same browser profile. Check your saved document. In memory-only mode, export a backup before closing.
