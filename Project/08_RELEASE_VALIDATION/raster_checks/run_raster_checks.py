#!/usr/bin/env python3
"""Rebuild RASTER probes, execute the functional ISA model and replay its frames."""
from pathlib import Path
import argparse,subprocess,sys
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[1]

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--complete',type=Path,required=True,help='Extracted Complete Suite 1.9.0 STABLE')
    p.add_argument('--output',type=Path,default=ROOT/'output/raster_checks')
    args=p.parse_args();out=args.output.resolve();out.mkdir(parents=True,exist_ok=True)
    complete=args.complete.resolve()
    def run(*command):subprocess.run([str(x) for x in command],check=True)
    run('node',HERE/'build_probes.js',out/'probes')
    run(sys.executable,HERE/'test_raster_runtime.py',complete,out/'probes',out/'raster_runtime.json')
    run('node',HERE/'replay_raster.js',complete,out/'raster_runtime.json',out/'raster_replay.json')
    print('PASS RASTER software validation; physical hardware and browser UI not exercised')
if __name__=='__main__':main()
