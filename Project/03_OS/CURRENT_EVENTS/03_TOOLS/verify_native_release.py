#!/usr/bin/env python3
"""Verify CePrUgna OS 0.16.0 STABLE from the release manifest (accepted RC1 image)."""
from pathlib import Path
import hashlib,json,subprocess,sys
root=Path(__file__).resolve().parents[1]
m=json.loads((root/'RELEASE_MANIFEST.json').read_text())
assert m['release']=='CePrUgna_OS_Shell_v0.16.0_DYNAMIC_REGISTRY_RC1' and m['abi']=='0.12'
assert m['status']=='STABLE' and m['physical_acceptance'] is True
for key,pathkey in [('os_binary_sha256','binary_path'),('source_sha256','source_path'),('symbol_sha256','symbol_path')]:
 assert hashlib.sha256((root/m[pathkey]).read_bytes()).hexdigest()==m[key],key
assert (root/m['binary_path']).stat().st_size==m['os_bytes']
subprocess.run([sys.executable,str(root/'03_TOOLS/build_os.py'),'--check'],check=True)
print('PASS OS 0.16.0 STABLE release manifest, source, bin and symbol map')
