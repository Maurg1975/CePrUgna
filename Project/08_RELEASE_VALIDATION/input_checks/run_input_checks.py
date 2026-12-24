#!/usr/bin/env python3
"""Rebuild INPUT probes, generate host frames, execute the ISA and replay outputs."""
from pathlib import Path
import argparse,subprocess,sys
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[1]
def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--complete',type=Path,required=True,help='Extracted Complete Suite 1.9.1 STABLE')
    p.add_argument('--output',type=Path,default=ROOT/'output/input_checks')
    a=p.parse_args();out=a.output.resolve();out.mkdir(parents=True,exist_ok=True)
    def run(*cmd):subprocess.run([str(x) for x in cmd],check=True)
    run('node',HERE/'build_probes.js',out/'probes')
    run('node',HERE/'host_vectors.js',a.complete.resolve(),out/'input_host_vectors.json')
    run(sys.executable,HERE/'test_input_runtime.py',a.complete.resolve(),out/'probes',out/'input_host_vectors.json',out/'input_runtime.json')
    run('node',HERE/'replay_input.js',a.complete.resolve(),out/'input_runtime.json',out/'input_replay.json')
    print('PASS software validation; physical hardware and real browser not exercised')
if __name__=='__main__':main()
