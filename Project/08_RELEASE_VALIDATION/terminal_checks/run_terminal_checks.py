#!/usr/bin/env python3
"""Rebuild TERMINAL/TEXT probes, execute the functional ISA and replay actual frames."""
from pathlib import Path
import argparse,subprocess,sys
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[1]
def main():
 p=argparse.ArgumentParser(description=__doc__)
 p.add_argument('--complete',type=Path,required=True,help='Extracted Complete Suite 1.9.1 RC1 (same OS/client as 1.9.0 STABLE)')
 p.add_argument('--output',type=Path,default=ROOT/'output/terminal_checks')
 a=p.parse_args();out=a.output.resolve();out.mkdir(parents=True,exist_ok=True)
 def run(*cmd):subprocess.run([str(x) for x in cmd],check=True)
 run('node',HERE/'build_probes.js',out/'probes')
 run(sys.executable,HERE/'test_terminal_runtime.py',a.complete.resolve(),out/'probes',out/'terminal_runtime.json')
 run('node',HERE/'replay_terminal.js',a.complete.resolve(),out/'terminal_runtime.json',out/'terminal_replay.json')
 print('PASS software validation; physical hardware and real browser not exercised')
if __name__=='__main__':main()
