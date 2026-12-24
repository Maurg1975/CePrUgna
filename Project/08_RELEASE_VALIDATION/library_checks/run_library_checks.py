#!/usr/bin/env python3
"""Repeat compilation and software runtime checks from the unchanged input archives."""
from pathlib import Path, PurePosixPath
import argparse,hashlib,subprocess,sys,zipfile

ROOT=Path(__file__).resolve().parents[2]
HERE=Path(__file__).resolve().parent

def extract(archive,dest,expected):
    assert hashlib.sha256(archive.read_bytes()).hexdigest()==expected,str(archive)
    dest.mkdir(parents=True,exist_ok=True)
    with zipfile.ZipFile(archive) as z:
        assert z.testzip() is None
        for name in z.namelist():
            p=PurePosixPath(name);assert not p.is_absolute() and '..' not in p.parts
        z.extractall(dest)
    return next(p for p in dest.iterdir() if p.is_dir())

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--games',type=Path,required=True,help='Original Games Suite 0.8.0 STABLE ZIP')
    p.add_argument('--complete',type=Path,required=True,help='Extracted Complete Suite 1.9.0 STABLE')
    p.add_argument('--output',type=Path,default=ROOT/'output/library_checks')
    args=p.parse_args();out=args.output.resolve();out.mkdir(parents=True,exist_ok=True)
    ds=extract(ROOT/'09_LIBRARIES/CePrUgna_DS_v1.1.0_STABLE_package.zip',out/'inputs/ds',
               '1d860a8b1d0cd029734fcfcad30a001b2628bfe6a5078ada5535eb24770c469e')
    games=extract(args.games.resolve(),out/'inputs/games',
                  'dfe9e676bfe08d7199da1b2b086d90e8a4085a3dd24870ad89fbeea0aadc1b5d')
    complete=args.complete.resolve()
    def run(*command):subprocess.run([str(x) for x in command],check=True)
    run('node',HERE/'audit_libraries.js',ROOT,ds,games,out/'audit')
    run(sys.executable,HERE/'test_current_runtime.py',complete,out/'audit',out/'libraries_runtime.json')
    run('node',HERE/'build_probes.js',out/'probes')
    run(sys.executable,HERE/'test_vector_runtime.py',complete,out/'probes',out/'vector_runtime.json')
    run('node',HERE/'replay_vector.js',complete,out/'vector_runtime.json',out/'vector_replay.json')
    print('PASS library compilation, selected runtime tests, typed STORE and VECTOR integration')

if __name__=='__main__':main()
