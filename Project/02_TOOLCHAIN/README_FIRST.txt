CePrUgna Unified 3.5.0 STABLE — toolchain
CePr 0.17.7 STABLE; SDK 0.5.0 EVENTS RC1. CLI, standalone editor and integrated Browser Client use the current compiler. Main CORE contains only 0.17.7; historical differential tests retain their pinned references.
From Project (Node.js required):
node 02_TOOLCHAIN/compile_cepr.js program.cepr output/stem
node 02_TOOLCHAIN/compile_cepr.js program.project program.cepr output/stem [library.cpl.json ...]
node 02_TOOLCHAIN/CORE/compile_module.js program.project program.cepr output/stem
Canonical libraries: 09_LIBRARIES/. API catalog: API_CATALOG/README_FIRST.md.
Manual: ../11_GUIDE/MANUALE_CEPR.html (regenerate from Project: python 02_TOOLCHAIN/generate_manual.py).
