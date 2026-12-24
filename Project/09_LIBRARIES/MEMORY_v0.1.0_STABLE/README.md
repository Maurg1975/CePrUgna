# CePrUgna MEMORY v0.1.0 STABLE

**Status: RELEASE CANDIDATE — hardware acceptance pending.**
Built from the toolchain in Unified Suite **v2.5.30 STABLE CLEAN**, using the
existing **Dynamic Memory ABI v0.1 (DMA1)** in **OS Shell v0.15.3 STABLE**.
No OS source, firmware, FPGA bitstream, Browser Client or STABLE suite is changed.

## What this release contains

- `LIBRARY/MEMORY.cepr` — human-readable native CePr wrapper.
- `LIBRARY/MEMORY.project` — public library declarations.
- `LIBRARY/MEMORY.cpl.json` — **ready-to-import user library** for the CePr compiler/browser.
- `LIBRARY/MEMORY.asm`, `LIBRARY/MEMORY.sdk-project` — generated native source and link metadata.
- `MEMORYTEST/MEMORYTEST.bin` — **ready-to-load CPM6 hardware test**.
- `MEMORYTEST/MEMORYTEST.cepr`, `.project`, `.asm`, `.sdk-project` — reproducible test source.
- `MEMORYTEST/verify_memorytest.py`, `MEMORYTEST/SIMULATOR_REPORT.json` — simulator validation and evidence.
- `MEMORYTEST/HARDWARE_TEST.txt` — instructions and expected output on Tang.

## CePr API

Call it as `MEMORY <OPERATION> <result-variable> [arguments...]` after
`USE MEMORY 0.1.0` in the project. The current CePr compiler already provides
the low-level `DYNMEM` namespace; MEMORY is a small **library**, not another
allocator. It uses the compiler's existing DMA1 presence check before every OS call.

| Operation | Parameters in CePr | Result |
|---|---|---|
| `INFO` | `status:U16` | Refreshes cached ABI details, returns `0` if available |
| `STATUS` | `status:U16` | Last raw OS result, `0xFFFF` means DMA1 missing |
| `MAJOR`, `MINOR` | `value:U16` | ABI version after `INFO` |
| `FEATURES`, `LIMITS` | `value:U16` | Flags / packed limits after `INFO` |
| `ALLOC` | `ptr:U32 bytes:U16` | Pointer, or 0 on error |
| `MARK` | `token:U32` | Token/frontier, or 0 on error |
| `RELEASE` | `status:U16` | LIFO undo of the latest mark |
| `RESET` | `status:U16` | Reset **all transient** arena allocations/marks |
| `POOL_CREATE` | `id:U16 block_size:U16 count:U16` | Pool id, or `0xFFFF` on error |
| `POOL_BASE` | `base:U32` | Base from last POOL_CREATE call; 0 on failure |
| `POOL_GET` | `ptr:U32 id:U16` | Block pointer, or 0 on error |
| `POOL_FREE` | `status:U16 id:U16 ptr:U32` | 0 on success |
| `POOL_DESTROY` | `status:U16 id:U16` | 0 on success |

In all calls, `MEMORY STATUS` contains the result of the **most recent**
state-changing/query operation (except simple cached getters), **not** a
persistent per-pointer error record. Read it immediately after `ALLOC`, `MARK`,
`POOL_CREATE`, or `POOL_GET`. A pool id of **0 may be valid**; only `0xFFFF`
is the wrapper's failure sentinel. Error codes **1..5** depend on the operation;
see the canonical DMA1 specification in the Unified Suite:
`03_OS/CURRENT_EVENTS/05_DOCS/MEMORY/CePrUgna_Dynamic_Memory_ABI_v0.1_STABLE_SPEC.txt`.

`MEMORY INFO` returns version major 0, minor 1, features `0x001F` and limits
`0x0840` in the present OS. Cached getters return zero until the first INFO.

## Minimal CePr usage

```cepr
MODULE MEMORYDEMO
FORMAT CPM6
VERSION 0 1 0
USE MEMORY 0.1.0
COMMAND RUN RUN
VAR PTR U32 0
VAR TOKEN U32 0
VAR ST U16 0
DEFINE RUN
    MEMORY INFO ST
    IF NE ST 0
        CONSOLE LINE "DMA1 NOT AVAILABLE"
        RETURN
    END
    MEMORY MARK TOKEN
    MEMORY STATUS ST
    IF NE ST 0
        RETURN
    END
    MEMORY ALLOC PTR 64
    MEMORY STATUS ST
    IF EQ ST 0
        STORE PTR 0 0x1234
    END
    MEMORY RELEASE ST
    RETURN
END
```

The `RELEASE` call is correct even if `ALLOC` failed after a successful `MARK`.
Never access a released pointer. For a persistent fixed-block object, use
POOL_CREATE / POOL_GET / POOL_FREE / POOL_DESTROY instead.

## Safety and lifecycle

- **Shared global OS memory state**: `RESET`, arena marks and pool operations
  affect the OS allocator, not just this CePr library. Never reset another
  application's allocations. `MEMORYTEST` should run on a freshly booted
  OS with no other module owning dynamic memory.
- Arena allocations are temporary and LIFO; `RELEASE` takes **no token**.
  Up to 16 nested marks; `ALLOC` size is 1..65532 bytes, rounded to 4.
- Up to 8 pools, 64 fixed-size blocks per pool. Pools must be destroyed in
  reverse creation order **after all their blocks are freed**. Creating or
  destroying a pool requires the transient arena to be idle.
- `RESET` does **not** destroy pools. `POOL_BASE` may become stale if a pool is
  later destroyed; do not interpret it as a live allocation.
- Allocation does not zero memory or scrub it on free. No arbitrary-size FREE,
  heap compaction, garbage collection, multi-task safety or reentrancy.
- `LAST_STATUS` belongs to the linked library instance. Calls are single-task
  and non-reentrant. Calling `INFO` overwrites the last status.
- The test exercises invalid sizes and pointers, descriptor exhaustion, arena
  exhaustion, strict LIFO semantics and preservation of pools across RESET.

## Build / run

Use the supplied `MEMORYTEST.bin` directly on the Tang Nano 20K. Load it using
Browser Client's **LOAD MODULE FILE** / LINK DATA and run:

`MEMORYTEST RUN`

Expected summary: `TOTAL 109 PASSED=109 FAILED=0 FIRST=0`, followed by
`MEMORYTEST COMPLETE - PASS`.

To compile a new CePr module, import `LIBRARY/MEMORY.cpl.json`, add
`USE MEMORY 0.1.0` in its project, and use `MEMORY` operations as above.

To rebuild the standalone test with the baseline suite's Node.js compiler,
from this release root (with Unified Suite 2.5.30 STABLE CLEAN extracted nearby):

```sh
node ../CePrUgna_Unified_Suite_v2.5.30_STABLE_CLEAN/02_TOOLCHAIN/compile_cepr.js \
  MEMORYTEST/MEMORYTEST.project MEMORYTEST/MEMORYTEST.cepr \
  MEMORYTEST/MEMORYTEST LIBRARY/MEMORY.cpl.json
```

To run the ISA3 functional simulator checks, extract the original STABLE Suite
in the same parent directory and execute:

`python MEMORYTEST/verify_memorytest.py`

The simulator exercises the **unmodified** compiled OS 0.15.3 (byte equality
checked), checks that the module stack guard stays intact, performs two runs
of 109 assertions each, and a separate negative control that breaks DMA1 only
in simulator RAM. The simulator does **not** prove electrical/timing behavior.
Hardware: the user reported 109/109 PASS on Tang (one run). See HARDWARE_ACCEPTANCE.md; second hardware run not yet supplied.
