#!/usr/bin/env python3
"""Serve the unified canonical runtime over private LAN, or export a standalone mobile package."""
from pathlib import Path
import sys, shutil, argparse, mimetypes
import mobile_server
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'VIRTUAL'))
import catalog

def live_assets():
    return {name:(data,{'.js':'text/javascript','.webmanifest':'application/manifest+json','.bin':'application/octet-stream'}.get(Path(name).suffix) or mimetypes.guess_type(name)[0] or 'application/octet-stream') for name,data in catalog.web_payload().items()}

def export_mobile(out):
    out=Path(out).resolve()
    if out.exists(): raise FileExistsError('Destination must not exist: '+str(out))
    catalog.export(out/'web')
    for name in ('mobile_server.py','requirements-https.txt','START_MOBILE_HTTP.bat','START_MOBILE_HTTPS_TEST.bat','LEGGIMI_IT.md'):
        shutil.copyfile(HERE/name,out/name)
    catalog.checksums(out)
    return out

def main():
    if len(sys.argv)>1 and sys.argv[1]=='export':
        p=argparse.ArgumentParser(description='Export standalone mobile package')
        p.add_argument('destination',type=Path);a=p.parse_args(sys.argv[2:]);print('Exported:',export_mobile(a.destination))
    else:
        mobile_server.main(assets_loader=live_assets,tls_root=Path.home()/'.ceprugna-mobile-test')
if __name__=='__main__':
    try:main()
    except (OSError,ValueError,AssertionError) as e:raise SystemExit('ERROR: '+str(e))
