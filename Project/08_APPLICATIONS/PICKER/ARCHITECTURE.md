> Current integration 2.5.44 STABLE CLEAN: FILE 0.5.4 rebuild; the text below is historical documentation for the previous FILE 0.5.3 release. See root release notes for current instructions.

# Component boundaries and dependencies (RESOURCE PICKER v0.1.2 FILE053 RC1)

```text
                         +--------------------+
                         |    IDE / MYAPP     |
                         +--------------------+
                            |             |
                      PICKER CHOOSE     FILE APIs
                            |             |
                         +-----+          |
                         |PICKER|         |
                         +-----+          |
                            |             |
                            +-----+-------+
                                  |
                            +-----------+
                            | FILE 0.5.3|
                            +-----------+
                                  |
                            EVENT / LINK
                                  |
                            Browser FILE v2
                                  |
                               IndexedDB
```

EDITOR is a **sibling application**, not a dependency of PICKER.

- Source-level: PICKER is a real CePrUgna `LIBRARY` with exported `CHOOSE`, `LAST_ID`, `LAST_STATUS`. The same source also builds an autonomous CPM6 `MODULE` with Shell commands `SELECT`, `TEXT`, `LAST`.
- Link-time: `PICKER_LIB.cpl.json` declares a dependency on `FILE 0.5.3` and the example consumer links with both `.cpl.json` descriptions. There is no loader-time dynamic dependency on a resident PICKER process.
- Event ownership: FILE itself has no `EVENT AWAIT`. Picker owns `EVENT AWAIT` during CHOOSE, and routes FILE responses through `FILE ACCEPT`, **never** while another application is concurrently waiting on the same event stream.
- Identity: Selected ID is a U32, 0 reserved as no selection. The name is optional, retrieved by ID via NAME_GET, sanitized for display. BLOB is opaque and uninspected.
- Capability limitation: The picker deliberately uses only exact metadata equality via `META_FIND`; FILE 0.5.3 also provides LIST, but this migration does not use it.
- No database schema changes, no client JS changes, no OS changes. Target: current Browser Client and OS 0.15.4 in Unified 2.5.41 CLEANUP RC10; physical acceptance pending.

## Empty-result contract (unchanged)

`CHOOSE` returns U32 ID=0, and `LAST_STATUS` distinguishes explicit CANCEL=2, ERROR=3 and NO_MATCH=4. A successful selection remains status 1. A zero-result first page returns immediately without consuming keyboard input, while an exhausted later page automatically moves backward and re-fetches. No extra FILE opcodes, no BLOB inspection, and no database layout changes.
