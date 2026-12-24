#!/usr/bin/env python3
"""Compare a DATADEMO download with the exact expected bytes (no dependencies)."""
import argparse,hashlib,json,zlib
from pathlib import Path
def main():
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('file',type=Path);a=p.parse_args()
    if a.file.stat().st_size!=1024:p.exit(1,'FAIL: expected exactly 1024 bytes\n')
    data=a.file.read_bytes();expected=bytes((19+73*i)%256 for i in range(1024))
    ok=data==expected
    print(json.dumps(dict(result='PASS' if ok else 'FAIL',bytes=len(data),crc32=f'{zlib.crc32(data):08X}',sha256=hashlib.sha256(data).hexdigest()),indent=2))
    return 0 if ok else 1
if __name__=='__main__':raise SystemExit(main())
