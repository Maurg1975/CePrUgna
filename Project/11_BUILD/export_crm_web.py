"""Export exactly the local client, adding installation and offline support."""
from pathlib import Path
import hashlib,json,sys,shutil
project=Path(__file__).resolve().parents[1]
def export(folder):
    folder=Path(folder)
    if folder.exists() and any(folder.iterdir()):
        raise SystemExit('Choose an empty folder for the website export.')
    folder.mkdir(parents=True,exist_ok=True)
    (folder/'icons').mkdir()
    manifest=json.loads((project/'WEB/manifest.webmanifest').read_text(encoding='utf-8'))
    files=['manifest.webmanifest']+[i['src'] for i in manifest['icons']]
    for name in files:shutil.copyfile(project/'WEB'/name,folder/name)
    shutil.copyfile(project.parent/'CePrUgna.html',folder/'index.html')
    files.append('index.html')
    hashes={n:hashlib.sha256((folder/n).read_bytes()).hexdigest() for n in files}
    script=(project/'11_BUILD/offline.js').read_text(encoding='utf-8')
    (folder/'sw.js').write_bytes(('const files='+json.dumps(hashes)+';\n'+script).encode())
    return folder
if __name__=='__main__':
    dest=Path(sys.argv[1]) if len(sys.argv)>1 else project.parent.parent/'CePrUgnaWeb'
    print(export(dest).resolve())
