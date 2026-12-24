#!/usr/bin/env sh
set -eu
: "${CEPR_OS_TESTS:?Export CEPR_OS_TESTS as path to 03_OS/CURRENT_EVENTS/04_TESTS}"
cd "$(dirname "$0")"
for test in test_native_picker.py test_native_generic.py test_native_consumer.py test_native_empty.py test_native_empty_next.py test_native_cancel.py test_native_consumer_empty.py test_native_legacy.py test_native_u32.py; do
  python3 "$test"
done
