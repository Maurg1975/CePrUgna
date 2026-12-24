# CePrUgna STRING 0.1.0 STABLE

Native CePr library for bounded, NUL-terminated UTF-8/byte strings. No FILE, LINK,
EVENT or OS services are required. **STABLE**: unchanged native implementation accepted on Tang Nano 20K on 2026-11-20 (74/74 assertions).
All API identifiers, comments and diagnostic messages are in English.

## Contract and limitations

Every address supplied must be a valid address into a **caller-owned contiguous
allocation** with at least the declared `CAP` bytes accessible. The library can
check the declared bounds, but the present CePr ABI cannot establish the real size
of arbitrary memory allocations: deliberately lying about capacity is **not** safe.
Never pass MMIO addresses, unmapped addresses or pointers outside an allocation.
Destinations must be writable. Concurrent modifications to source/destination are
not supported. Buffer capacities count bytes including the terminating NUL.

The CePr API accepts `BYTE ARRAY` symbols or `U32` buffer pointers for the
address arguments, not `STR` scalars or quoted literals. To use a `STR`, first
copy it with the built-in `TEXTCOPY` into a bounded `BYTE ARRAY` and check
its status; this makes the accessible capacity explicit.

All functions either stop on errors or stay within the declared capacities.
`COPY`, `APPEND`, `SLICE` support identical/overlapping source and destination,
with memmove semantics. On **any** error in those three functions, destination
bytes remain unchanged. No implicit truncation, allocation or mutable global
state. Strings cannot contain embedded NUL; for arbitrary binary data use FILE
or explicit-length byte arrays instead. Byte offsets may bisect UTF-8 sequences;
`SLICE` is deliberately byte-based. Validate UTF-8 when textual semantics matter.
A maximum length of 65,534 bytes is expressible (capacity 65,535).

| Call | Meaning | Return |
| --- | --- | --- |
| `STRING LENGTH out ptr cap` | Bounded byte length | 0..65534; `65535` invalid |
| `STRING COPY status dst dcap src scap` | Bounded full copy | 0 success; 1 bad buffer; 2 no room |
| `STRING APPEND status dst dcap src scap` | Bounded concatenation | 0 / 1 / 2 |
| `STRING COMPARE out a acap b bcap` | Unsigned byte order | 0 equal, 1 less, 2 greater, `65535` invalid |
| `STRING SLICE status dst dcap src scap begin count` | Copy bytes plus NUL | 0 / 1 / 2 / 3 bad range |
| `STRING FIND index hay hcap needle ncap` | Byte substring search | Index; `65534` missing; `65535` invalid (empty needle invalid) |
| `STRING UTF8_VALID status src cap` | RFC 3629 validation | 0 valid; 1 invalid buffer; 4 malformed UTF-8 |
| `STRING UTF8_CHARS out src cap` | Count Unicode scalars | Count or `65535` invalid |

`FIND` uses a bounded straightforward byte search with O(haystack × needle)
worst-case time; do not apply it to untrusted megabyte-scale repeated patterns
inside a latency-sensitive event loop. All comparisons are bytewise, not locale-
aware or normalized; `UTF8_CHARS` counts scalars rather than grapheme clusters.

## Example

```cepr
MODULE STRDEMO
FORMAT CPM6
VERSION 0 1 0
USE STRING 0.1.0
COMMAND RUN RUN
ARRAY A BYTE 16 0
ARRAY B BYTE 32 0
VAR PA U32 0
VAR PB U32 0
VAR STATUS U16 0
VAR N U16 0
DEFINE RUN
    SET PA A
    SET PB B
    STORE A 0 72 ; H
    STORE A 1 105 ; i
    STORE A 2 0
    STRING COPY STATUS PB 32 PA 16
    IF NE STATUS 0
        CONSOLE LINE "COPY FAILED"
        RETURN
    END
    STRING LENGTH N PB 32
    CONSOLE PRINT N 10 ; prints 2
    CONSOLE NL
    RETURN
END
```

## Verification

- Compiler: CePr 0.17.6, zero warnings; CPM6 module fits target.
- CPU16 ISA3 simulator + actual OS Shell 0.15.2: **74/74 assertions pass**.
- Deliberately falsified first assertion: **73/74 pass, 1 fail** as expected.
- SDRAM stack guard preserved, no reported stack fault.
- **Tang Nano 20K hardware verification: PASS** on 2026-11-20, OS 0.15.3 APP2 CURSOR RC1, R4A32 ISA 3.0; STRINGTEST RUN 74/74. See `STRING_HARDWARE_ACCEPTANCE_2026-11-20.md` at the suite root.
- The simulator is a software model of CPU and OS, not a substitute for hardware.

Run `python 08_RELEASE_VALIDATION/PROGRAMS/STRINGTEST/verify_stringtest.py`
inside the integrated Suite. The standalone ZIP includes the already compiled
`STRINGTEST.bin` and the simulation report, but the simulator harness remains in
the Unified Suite to avoid duplicating it.

## Build (from the Unified Suite root)

```sh
node 02_TOOLCHAIN/compile_cepr.js 09_LIBRARIES/STRING_v0.1.0_STABLE/STRING.project \
  09_LIBRARIES/STRING_v0.1.0_STABLE/STRING.cepr \
  09_LIBRARIES/STRING_v0.1.0_STABLE/STRING
node 02_TOOLCHAIN/compile_cepr.js 08_RELEASE_VALIDATION/PROGRAMS/STRINGTEST/STRINGTEST.project \
  08_RELEASE_VALIDATION/PROGRAMS/STRINGTEST/STRINGTEST.cepr \
  08_RELEASE_VALIDATION/PROGRAMS/STRINGTEST/STRINGTEST \
  09_LIBRARIES/STRING_v0.1.0_STABLE/STRING.cpl.json
```

Load `STRINGTEST.bin` using Browser Client LOAD MODULE FILE, then run
`STRINGTEST RUN` from Shell. A successful hardware test prints
`STRINGTEST COMPLETE - PASS`. Hardware test accepted; no code or binary was changed during STABLE promotion.

No changes were made to the OS, FPGA, Browser Client or existing libraries.
