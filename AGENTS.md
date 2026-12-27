# Working on CePrUgna

These instructions apply throughout the repository. Keep the design mathematically
and architecturally simple. Prefer the smallest change that solves the problem.
Explain any new abstraction and its cost on the target machine.

## Start a change

- Check the current branch, base commit and working tree. Preserve unrelated edits.
  When working from an archive, identify the release and report that Git history
  is unavailable. Never imply that a local result was pushed.
- Keep `main` stable. Use `develop` for ongoing work. Review changes against the
  stable base before promotion. Publish a stable release only with Maurizio's approval.
- Develop new libraries and applications as standalone release candidates.
  Test the candidate before integrating it into the Unified Suite. Record the
  accepted version and retest the integrated build.
- Keep paths short for Windows. Use names such as `CePrUgna360_RC1.zip` for
  candidates and reserve `CePrUgna360.zip` for the accepted stable release.

## Find the source

Read `Project/README.md` and `Project/SOURCE_INVENTORY.md` first. Paths below
are relative to `Project/` unless stated otherwise.

- Trace embedded modules and boot images through `catalog_sources.json`.
  Check `COMPONENT_VERSIONS.txt` before changing dependencies.
- For browser changes, start in `WEB/` or `11_BUILD/port/`. Edit the source
  templates and scripts. Generate the root `CePrUgna.html` with `python3 build.py`.
  This also replaces the manual and credits. Review the generated diff.
- For CPU changes, consult `01_ARCHITECTURE/`. Check R4A32 instruction encoding,
  16-bit data registers and 32-bit address registers against the assembler,
  compiler, virtual CPU and affected hardware sources.
- Reuse shared input, selection and save routines across Editor, DEV and FILES.
  Preserve resource IDs, homonyms, revisions and caller-provided content types.
  Test storage changes against a disposable copy of an existing archive.
- Preserve component licenses, notices and attribution. Consult `LICENZE.md`
  and `SOURCE_POLICY.txt` before redistributing assets.

## Verify the change

Run relevant checks from `Project/` with Python 3.10+ and Node.js as needed.

| Scope | Command |
| --- | --- |
| Unmodified release or finalized package | `python3 -B VERIFY.py` |
| Recompile supported components and compare binaries | `python3 REBUILD_CRM.py` |
| Compiler and examples | `node 08_RELEASE_VALIDATION/test_toolchain.js` |
| DEV and command-line compiler parity | `node 08_RELEASE_VALIDATION/compare.js` |
| API catalog | `python3 -B 02_TOOLCHAIN/API_CATALOG/test_api_catalog.py` |
| Offline browser with Playwright and Chromium | `python3 11_BUILD/port/test.py` |
| Memory-only fallback | `python3 11_BUILD/port/test.py --ram` |

Release hashes describe a specific build. After a rebuild, investigate differences
against the accepted baseline. Never refresh hashes just to make a check pass.
For documentation-only changes, check referenced paths and avoid rebuilding the client.

For UI changes, exercise HELLO, first-press F2 save, reopen in FILES, DEV build
and offline persistence as applicable. Use temporary browser profiles. Restoring
a backup replaces the active archive.

## Report results

List the changed components, commands run, results and remaining checks.
Distinguish Virtual, tablet and physical Tang Nano 20K results. For hardware
changes, give Maurizio a short board checklist with expected output. Claim a
physical pass only when confirmed on the board. Record the scope of acceptance
in the release notes.
