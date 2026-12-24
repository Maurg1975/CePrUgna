#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
node 08_RELEASE_VALIDATION/test_range_guards_rc1.js
node 08_RELEASE_VALIDATION/cpm6_cepr_checks/test_compiler_cpm6.js
node 08_RELEASE_VALIDATION/test_toolchain.js
printf 'PASS: JS SDK regressions. For native OS stack test unpack bundled OS and execute python3 04_TESTS/test_stack_cpm1.py\n'
