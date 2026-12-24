# Acceptance — CePrUgna FILE Catalog v0.1.0 STABLE CLEAN

Evidence reported by the user on 2026-11-23 (not independently re-run on the physical device by the packager):

- Tang Nano 20K / OS 0.15.3: `CATALOGBOUNDARYTEST RUN` -> `CATALOGBOUNDARYTEST PASS`, and test resource cleanup completed. Covers FILE name/metadata boundary cases.
- Real browser `SUBJECTS`: **17/17 PASS** (normalization including Unicode NFC, pagination, uniqueness, byte bounds, relationship-restricted deletes, cleanup).
- Real browser `BACKUP`: **20/20 PASS** (five-store export/restore, SHA-256, rollback, IDs, metadata, blobs, etag regeneration).
- Real browser `PERSISTENZA`: **9/9 PASS** after browser restart (schema, subjects, content, metadata, relations, `by_subject`).

Totals: browser 46/46 PASS plus physical Tang boundary test PASS. These tests cover the standalone candidate components; the later Unified Suite packaging requires its own integrity/regression checks, and does not imply a new end-to-end hardware run of the integrated distribution.
