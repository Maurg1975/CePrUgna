#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
node toolchain/compile_cepr_0176.js DEPENDENCIES/OLDCOPY.cepr DEPENDENCIES/OLDCOPY
node toolchain/compile_cepr_0176.js TEST/FIXTURE.cepr TEST/FIXTURE_OLD
node toolchain/compile_cepr_rc4.js TEST/FIXTURE.cepr TEST/FIXTURE
node toolchain/compile_cepr_rc2.js TEST/MEMCOPYTEST.cepr TEST/MEMCOPYTEST DEPENDENCIES/OLDCOPY.cpl.json DEPENDENCIES/LOCTIMER.cpl.json DEPENDENCIES/FILE.cpl.json
node toolchain/compile_cepr_0176.js DEPENDENCIES/OLDFILL.cepr DEPENDENCIES/OLDFILL
node toolchain/compile_cepr_0176.js TEST/FILLFIX.cepr TEST/FILLFIX_OLD
node toolchain/compile_cepr_rc4.js TEST/FILLFIX.cepr TEST/FILLFIX
node toolchain/compile_cepr_rc4.js TEST/MEMFILLTEST.cepr TEST/MEMFILLTEST DEPENDENCIES/OLDFILL.cpl.json DEPENDENCIES/LOCTIMER.cpl.json DEPENDENCIES/FILE.cpl.json
node toolchain/compile_cepr_rc3.js DEPENDENCIES/OLDSEQ.cepr DEPENDENCIES/OLDSEQ
node toolchain/compile_cepr_rc3.js TEST/SEQFIX.cepr TEST/SEQFIX_OLD
node toolchain/compile_cepr_rc4.js TEST/SEQFIX.cepr TEST/SEQFIX
node toolchain/compile_cepr_rc4.js TEST/SEQTEST.cepr TEST/SEQTEST DEPENDENCIES/OLDSEQ.cpl.json DEPENDENCIES/LOCTIMER.cpl.json DEPENDENCIES/FILE.cpl.json
node toolchain/compile_cepr_rc4.js DEPENDENCIES/OLDTEXT.cepr DEPENDENCIES/OLDTEXT
node toolchain/compile_cepr_rc4.js TEST/TEXTFIX.cepr TEST/TEXTFIX_OLD
node toolchain/compile_cepr.js TEST/TEXTFIX.cepr TEST/TEXTFIX
node toolchain/compile_cepr.js TEST/TEXTPRIMTEST.cepr TEST/TEXTPRIMTEST DEPENDENCIES/OLDTEXT.cpl.json DEPENDENCIES/LOCTIMER.cpl.json DEPENDENCIES/FILE.cpl.json
# RC6 consolidation: retain RC5 compiler, combine all four tests.
python3 sim/build_combined.py
node toolchain/compile_cepr.js TEST/COMPILERTEST.cepr TEST/COMPILERTEST DEPENDENCIES/OLDCOPY.cpl.json DEPENDENCIES/OLDFILL.cpl.json DEPENDENCIES/OLDSEQ.cpl.json DEPENDENCIES/OLDTEXT.cpl.json DEPENDENCIES/LOCTIMER.cpl.json DEPENDENCIES/FILE.cpl.json
