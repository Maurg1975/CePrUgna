"""Recreate the single HTML file and the two technical documents."""
from pathlib import Path
import subprocess,sys
here=Path(__file__).resolve().parent
for script in ('02_TOOLCHAIN/generate_manual.py','11_BUILD/legal.py','11_BUILD/port/make.py'):
    subprocess.run([sys.executable,'-B',str(here/script)],cwd=here,check=True)
