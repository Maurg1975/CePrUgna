#!/usr/bin/env python3
"""Relocate Module Format 5 metadata string block before cmd_run (postlink)."""
from pathlib import Path
import re,sys
if len(sys.argv)!=3:raise SystemExit('Usage: python postlink_metadata_front.py compiled.asm relocated.asm')
p=Path(sys.argv[1]);out=Path(sys.argv[2]);s=p.read_text();mark='; ---- module metadata strings ----\n'
assert s.count(mark)==1;start=s.index(mark);end=s.index('\nmodule_end:',start)
block=s[start:end]+'\n';rest=s[:start]+s[end:];m=re.search(r'(?m)^cmd_run:\n',rest);assert m
out.write_text(rest[:m.start()]+block+rest[m.start():]);print('PASS metadata front:',out)
