#!/bin/sh
set -eu
cd "$(dirname "$0")"
node ../../02_TOOLCHAIN/compile_cepr.js SEARCH.project SEARCH.cepr SEARCH
