"""Live/export equivalence, real launcher entry point, no overwrite and runtime-only routes."""
from pathlib import Path
import hashlib, json, os, subprocess, sys, tempfile, urllib.request
from mobile import live_assets, export_mobile, catalog
import mobile_server

def main():
    runtime=live_assets()
    assert len(runtime)==97
    items,aliases=catalog.inventory();assert len(items)==33 and len(aliases)==35
    for name,p in aliases.items():assert runtime[name][0]==p.read_bytes(),name
    with tempfile.TemporaryDirectory() as tmp:
        t=Path(tmp);w=t/'web';m=t/'mobile'
        catalog.export(w);export_mobile(m)
        assert mobile_server.verified_assets(w)==runtime==mobile_server.verified_assets(m/'web')
        assert {p.relative_to(w).as_posix() for p in w.rglob('*') if p.is_file()}==set(runtime)|{'SHA256SUMS.txt'}
        for fn,dest in ((catalog.export,w),(export_mobile,m)):
            try:fn(dest)
            except FileExistsError:pass
            else:raise AssertionError('Existing destination accepted')
        print('PASS 97 direct/exported web/mobile assets, 35 canonical binaries, no overwrite',flush=True)
        # Invoke actual standalone and unified entrypoints with their normal defaults except bind and port.
        for script in (Path(__file__).with_name('mobile.py'),m/'mobile_server.py'):
            child=subprocess.Popen([sys.executable,'-u',str(script),'--bind','127.0.0.1','--port','0'],stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True,env=dict(os.environ,PYTHONDONTWRITEBYTECODE='1'))
            try:
                for line in child.stdout:
                    if 'Open on your phone:' in line:
                        url=line.split('Open on your phone: ',1)[1].strip();break
                else:raise AssertionError('Server did not start')
                with urllib.request.urlopen(url,timeout=5) as res:assert res.read()==runtime['launch.html'][0]
                with urllib.request.urlopen(url.replace('launch.html','bundled/HELLO.bin'),timeout=5) as res:assert res.read()==runtime['bundled/HELLO.bin'][0]
            finally:child.terminate();child.wait(timeout=5)
        print('PASS real unified and exported mobile server CLI launch',flush=True)
    assert not (catalog.BROWSER/'bundled').exists() and not (catalog.BROWSER/'virtual_images').exists()
    print('PASS no duplicate runtime directories in Unified')
if __name__=='__main__':main()
