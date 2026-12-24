#!/bin/sh
set -eu
HERE=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
ROOT=$(CDPATH= cd -- "$HERE/../.." && pwd)
cd "$HERE"
node "$ROOT/02_TOOLCHAIN/compile_cepr.js" SEARCHCLI.project SEARCHCLI.cepr SEARCHCLI "$ROOT/09_LIBRARIES/SEARCH_v0.1.0_STABLE/SEARCH.cpl.json" "$ROOT/09_LIBRARIES/FILE_v0.5.5_STABLE/FILE.cpl.json"
