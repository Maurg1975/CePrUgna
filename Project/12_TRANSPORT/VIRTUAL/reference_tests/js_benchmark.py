"""Synthetic CPU loop, same 300,000 instructions as Python fast benchmark."""
import sys,time,statistics,subprocess
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1];sys.path.insert(0,str(ROOT))
from vm.machine import Machine
samples=[]
for _ in range(5):
 v=Machine();v.cpu.pc=0x1000000;v.cpu.a[0]=0x1001000;v.mem.sdram[:7]=bytes([0x51,1,0,0x70,0xf1,0xfc,0xff]);t=time.perf_counter()
 for i in range(300000):v.step()
 samples.append((time.perf_counter()-t)*1000);assert v.cpu.r[0]==34464 and v.mem.read16(0x1001000)==34464
js=subprocess.check_output(['node','-e',"const {Machine}=require('./browser/virtual_cpu.js'),fs=require('fs'),assert=require('assert');let t=[];for(let j=0;j<5;j++){let v=new Machine(new Uint8Array(fs.readFileSync('images/serial_loader.bin')),new Uint8Array(fs.readFileSync('images/CePrUgna_OS_Shell_v0.16.0_DYNAMIC_REGISTRY_RC1.bin')));v.cpu.pc=0x1000000;v.cpu.a[0]=0x1001000;v.mem.sdram.set([0x51,1,0,0x70,0xf1,0xfc,0xff]);let a=performance.now();for(let i=0;i<300000;i++)v.step();t.push(performance.now()-a);assert.equal(v.cpu.r[0],34464);assert.equal(v.mem.read16(0x1001000),34464);}console.log(JSON.stringify(t));"],cwd=ROOT,text=True)
import json
j=json.loads(js);p=statistics.median(samples);q=statistics.median(j);print(f'Python fast samples ms {samples}\nNode JS samples ms {j}\nMedian Python {p:.2f} ms; JS {q:.2f} ms; speedup {p/q:.2f}x; synthetic host dependent')
