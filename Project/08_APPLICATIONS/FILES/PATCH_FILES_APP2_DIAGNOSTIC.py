#!/usr/bin/env python3
"""Add failure-only reasons to FILES after the APP2 shim is patched."""
from pathlib import Path
here=Path(__file__).parent
p=here/'FILES.asm';src=p.read_text()
base='cmd_run_app_return:\n    JZ R2,cmd_run_app_accepted\n    LEA A0,app_request_error\n    MOV A1,#ABI_WRITE\n    LEA A2,cmd_run_app_failed\n    JMP A1\n'
assert src.count(base)==1, 'Run PATCH_FILES_APP2.py first'
src=src.replace(base,(here/'APP2_DIAG_HANDLER.asmfrag').read_text(),1)
assert src.count('module_end:')==1
src=src.replace('module_end:', (here/'APP2_DIAG_MESSAGES.asmfrag').read_text()+'\nmodule_end:',1)
p.write_text(src)
