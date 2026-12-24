#!/usr/bin/env python3
"""Rebuild PCM probes and execute the ISA/receiver tests (no native audio output)."""
from pathlib import Path
import argparse,subprocess,sys
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[1]
def main():
 p=argparse.ArgumentParser(description=__doc__)
 p.add_argument('--complete',type=Path,required=True,help='Extracted Complete Suite 1.9.2 STABLE')
 p.add_argument('--output',type=Path,default=ROOT/'output/pcm_checks')
 a=p.parse_args();out=a.output.resolve();out.mkdir(parents=True,exist_ok=True)
 def run(*cmd):subprocess.run([str(x) for x in cmd],check=True)
 run('node',HERE/'build_probes.js',out/'probes')
 run('node',HERE/'test_host.js',a.complete.resolve(),out/'pcm_host.json')
 run('node',HERE/'test_pcm_stream.js',out/'pcm_stream.json')
 run('node',HERE/'test_pcm_timing.js',out/'pcm_timing.json')
 run(sys.executable,HERE/'test_pcm_runtime.py',a.complete.resolve(),out/'probes',out/'pcm_runtime.json')
 print('PASS software validation; native audio, real browser and physical Tang not exercised')
if __name__=='__main__':main()
