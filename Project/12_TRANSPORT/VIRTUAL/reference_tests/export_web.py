"""Create a deployment-only directory; no Python or test fixtures in output."""
import argparse,hashlib,re,shutil
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
B=ROOT/'browser'
def runtime_assets(root):
 pages=['index.html','search_index.html']
 assets=set(pages+['virtual_cpu.js','virtual_debug.js','virtual_worker.js','pcm_worklet.js','manifest.webmanifest','mobile.css','icons/icon-192.png','icons/icon-512.png'])
 for page in pages:
  assets.update(x.split('?')[0] for x in re.findall(r'<script\s+src="([^"]+)"', (root/page).read_text()))
 for folder in ('bundled','virtual_images'):
  assets.update(p.relative_to(root).as_posix() for p in (root/folder).glob('*.bin'))
 return sorted(assets)
def precache(root):
 import json
 files={name:hashlib.sha256((root/name).read_bytes()).hexdigest() for name in runtime_assets(root)}
 revision=hashlib.sha256(json.dumps(files,sort_keys=True).encode()+(root/'sw.js').read_bytes()).hexdigest()
 data={'version':'1.0.0-rc2-'+revision,'files':files}
 (root/'precache.js').write_text('const CEPR_PRECACHE = '+json.dumps(data,indent=2)+';\n')
 return len(files)
def export(out):
 out=Path(out).resolve()
 if out.exists():raise FileExistsError(f'Choose a new directory: {out}')
 assets=runtime_assets(B)+['sw.js']
 for name in assets:
  src=B/name; assert src.is_file(),name
  dest=out/name;dest.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(src,dest)
 p=out/'index.html';s=p.read_text();s=s.replace('<option value="tcp">VIRTUAL / Local TCP (Python)</option>','').replace('Virtual machine · Python or browser JavaScript backend · no FPGA required','Virtual machine · browser JavaScript backend · no FPGA required');p.write_text(s)
 precache(out)
 (out/'SHA256SUMS.txt').write_text(''.join(f'{hashlib.sha256(p.read_bytes()).hexdigest()}  {p.relative_to(out).as_posix()}\n' for p in sorted(out.rglob('*')) if p.is_file()))
 return len(assets)+1
if __name__=='__main__':
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('destination');a=p.parse_args();print('Exported',export(a.destination),'runtime files plus checksums')
