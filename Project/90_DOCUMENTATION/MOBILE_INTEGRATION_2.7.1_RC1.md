# Unified Suite 2.7.1 RC1 — integrated mobile and export launchers

Baseline: 2.7.0 STABLE VIRTUAL VERIFIED. No runtime, CPU, OS, firmware, FPGA, compiler, DB, native binary or browser file changes. The new mobile server reads the 33 allowlisted canonical binary assets plus the client at startup into a read-only in-memory snapshot; no duplicate binary directories or on-disk intermediate WEB ONLY are created. The virtual-only HTML and cache manifest are generated using the exact same transformation for the live server and both exports. All 95 web files match the prior stable standalone WEB ONLY byte for byte. Internal runtime labels and cache revision are deliberately retained.

## Start directly from Unified

- `START_WINDOWS.bat`: physical (8765); `START_VIRTUAL_WINDOWS.bat`: virtual on PC (8766); both unchanged.
- `START_MOBILE_HTTP.bat`: private LAN HTTP (8767); same Wi-Fi, open displayed URL on phone, START CEPRUGNA. `--bind` may specify a private PC IPv4, `--client` optionally restricts phone IP, `--port` changes port. No port forwarding; firewall private networks only.
- `START_MOBILE_HTTPS.bat`: local temporary HTTPS (8443). Install dependency on PC only if needed: `py -3 -m pip install -r 12_TRANSPORT/MOBILE/requirements-https.txt`. Requires an explicitly trusted temporary CA; use only on personal devices, never ignore certificate warnings. The public certificate path and fingerprint are printed. CA private key never serialized. Server key is stored under `~/.ceprugna-mobile-test/tls-local/` outside the suite; never transfer it. Remove temporary CA trust and delete test keys after the test. For a pre-existing trusted PEM certificate use `python 12_TRANSPORT/MOBILE/mobile.py --bind IP_PC --cert cert.pem --key key.pem` instead. See `12_TRANSPORT/MOBILE/LEGGIMI_IT.md` for detailed standalone HTTPS/offline steps (integrated TLS files are outside the suite). HTTP on LAN is not sufficient for offline PWA. No automatic network publication.
- `EXPORT_WEB.bat` and `EXPORT_MOBILE.bat`: generate new sibling directories (or pass a destination as first argument). Existing destinations are refused. Outputs are standalone; mobile export contains web runtime and server. Exported mobile CA files are local to the exported directory, as before. Exported web can be served by static HTTPS hosting subject to permission to distribute.
- Linux/macOS equivalents: `sh START_MOBILE_HTTP.sh`, `sh START_MOBILE_HTTPS.sh`, `sh EXPORT_WEB.sh`, `sh EXPORT_MOBILE.sh`. Python 3.10+; HTTPS test dependency as above.

All original origins preserved (IP, port and scheme must match to reuse data). Close previous servers before starting new ones. Export database before updating; do not clear site data. The mobile server exposes only the allowlisted web payload, not the suite root or a TCP bridge. A new server session is required after changes to runtime files. There is no RAM persistence.

## Evidence and status

Automated HTTP/HTTPS (94 assets each, 5 tests), actual CLI starts, TLS launcher, direct/export identity, WEB ONLY prior stable parity (95 files), selector mock, 2048 CPU comparisons, boot, debugger, Worker/FILES/EDITOR/DEV, game startup/selected interaction, media protocol and cache mock (92 assets) passed. Browser rendering, real IndexedDB, actual PWA install/offline and Windows BAT launch not retested here; no new Tang Nano acceptance. Previous 2.7.0 PC/mobile confirmation remains historical. This is RC1, not a promotion to STABLE. No public deployment. The 13 extra modules retain the earlier load-only scope unless independently tested.

Verify the pristine archive with CHECK_UNIFIED_WINDOWS.bat or CHECK_UNIFIED_LINUX_MAC.sh; do this before running tools that generate logs. Evidence: 08_RELEASE_VALIDATION/RELEASE_271_RC1.
