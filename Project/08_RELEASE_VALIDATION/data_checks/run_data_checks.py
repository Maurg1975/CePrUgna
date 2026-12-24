#!/usr/bin/env python3
"""Rebuild DATATX probes and execute real OS/module code against the client receiver."""
from pathlib import Path
import argparse,subprocess,sys
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[1]
def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--complete',type=Path,required=True,help='Extracted Complete Suite 1.9.2 STABLE')
    p.add_argument('--output',type=Path,default=ROOT/'output/data_checks')
    a=p.parse_args();out=a.output.resolve();out.mkdir(parents=True,exist_ok=True)
    subprocess.run(['node',str(HERE/'build_probes.js'),str(out/'probes')],check=True)
    subprocess.run([sys.executable,str(HERE/'test_data_runtime.py'),str(a.complete.resolve()),str(out/'probes'),str(out/'data_runtime.json')],check=True)
    print('PASS software validation; physical hardware and real browser rendering not exercised')
if __name__=='__main__':main()
