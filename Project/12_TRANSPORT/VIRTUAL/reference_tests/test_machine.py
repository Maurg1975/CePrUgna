#!/usr/bin/env python3
"""Deterministic VM memory/boot tests (no physical timing claim)."""
import sys,unittest
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from vm.machine import Memory, Machine, FW, OS, UART, TIMER
class MachineTests(unittest.TestCase):
 def test_rom_readonly(self):
  m=Memory(); self.assertEqual(bytes(m[i] for i in range(len(FW))),FW); v=m[0];m[0]=v^255;self.assertEqual(m[0],v)
 def test_ram_boundaries(self):
  m=Memory()
  for i,a in enumerate((0xf000,0xffff,0x10000,0x1ffff,0x1000000,0x17fffff)):
   m[a]=i+1;self.assertEqual(m[a],i+1)
  for i,a in enumerate((0xf000,0xffff,0x10000,0x1ffff,0x1000000,0x17fffff)):self.assertEqual(m[a],i+1)
  for a in (0x20000,0xffffff,0x1800000):m[a]=255;self.assertEqual(m[a],0)
 def test_uart(self):
  m=Memory();self.assertEqual(m[UART+2],2);m.rx.extend(b'AB');self.assertEqual(m[UART+2],27);self.assertEqual(m[UART],65);self.assertEqual(m[UART],66);self.assertEqual(m[UART+2],26);m[UART]=67;self.assertEqual(m.tx,b'C');m[UART+4]=4;self.assertEqual(m[UART+2],2)
 def test_isolation(self):
  a,b=Memory(),Memory();a[0x1000000]=42;a.rx.append(1);a[UART]=9;self.assertEqual(b[0x1000000],0);self.assertFalse(b.rx);self.assertFalse(b.tx)
 def test_real_boot(self):
  v=Machine();self.assertEqual(v.mem.app[:len(OS)],OS);v.boot();self.assertIn(b'CePrUgna OS 0.16.0',v.mem.tx);self.assertTrue(v.mem.tx.endswith(b'> '));self.assertFalse(v.cpu.ill_count)
if __name__=='__main__':unittest.main(verbosity=2)
