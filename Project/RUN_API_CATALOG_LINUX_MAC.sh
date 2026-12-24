#!/bin/sh
set -eu
ROOT=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
python3 "$ROOT/02_TOOLCHAIN/API_CATALOG/api_catalog.py" build --suite "$ROOT" --output "$ROOT/results/API_CATALOG"
printf '%s\n' 'Open results/API_CATALOG/API_CATALOG.html in any browser.'
