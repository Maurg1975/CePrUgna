"""Create disposable fixture layout for unchanged Virtual 1.0.0 reference tests."""
from catalog import HERE, BROWSER, inventory,export
from pathlib import Path
import shutil,sys
out=Path(sys.argv[1]).resolve();out.mkdir();export(out/'browser');shutil.copytree(HERE/'reference_tests',out/'tests');shutil.copytree(HERE/'vm',out/'vm');p=out/'vm/machine.py';s=p.read_text(encoding="utf-8").replace("from catalog import resolve_asset\nFW = resolve_asset('virtual_images/serial_loader.bin').read_bytes()\nOS = resolve_asset('virtual_images/CePrUgna_OS_Shell_v0.16.0_DYNAMIC_REGISTRY_RC1.bin').read_bytes()","FW = (ROOT / 'images/serial_loader.bin').read_bytes()\nOS = (ROOT / 'images/CePrUgna_OS_Shell_v0.16.0_DYNAMIC_REGISTRY_RC1.bin').read_bytes()");p.write_text(s,encoding="utf-8")
items,aliases=inventory()
for x in items:
 d=out/'modules'/('games' if x['category']=='Games' else '')/(x['name']+'.bin');d.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(aliases[x['path']],d)
for url,p in aliases.items():
 if url.startswith('virtual_images/'):
  d=out/'images'/p.name;d.parent.mkdir(exist_ok=True);shutil.copyfile(p,d)
# tests use some non-runtime JS files and historical tests
for p in BROWSER.rglob('*'):
 if p.is_file() and p.suffix=='.js' and not (out/'browser'/p.relative_to(BROWSER)).exists():
  d=out/'browser'/p.relative_to(BROWSER);d.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(p,d)
