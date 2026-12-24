"""CePrUgna Virtual RC1: functional ISA machine, not a cycle-accurate FPGA."""
from collections import deque
from pathlib import Path
from time import monotonic_ns
from . import cpu16r4a32_isa3 as isa
from .fast_cpu import FastCPU

ROOT = Path(__file__).resolve().parents[1]
from catalog import resolve_asset
FW = resolve_asset('virtual_images/serial_loader.bin').read_bytes()
OS = resolve_asset('virtual_images/CePrUgna_OS_Shell_v0.16.0_DYNAMIC_REGISTRY_RC1.bin').read_bytes()
UART = 0xffffff00
TIMER = 0xffffff10

class Memory:
    def __init__(self):
        self.ws = bytearray(0x1000)
        self.app = bytearray(0x10000)
        self.sdram = bytearray(8*1024*1024)
        self.rx = deque()
        self.tx = bytearray()
        self.active = False
        self.start = monotonic_ns()
        self.word = 0

    def __getitem__(self, a):
        a &= 0xffffffff
        if 0x01000000 <= a < 0x01800000: return self.sdram[a-0x01000000]
        if a < 0xf000: return FW[a] if a < len(FW) else 0
        if a < 0x10000: return self.ws[a-0xf000]
        if a < 0x20000: return self.app[a-0x10000]
        if a == UART:
            if self.rx:
                self.active = True
                return self.rx.popleft()
            return 0
        if a == UART+2:
            if self.rx: self.active = True
            return 2 | bool(self.rx) | (24 if self.active else 0)
        if TIMER <= a < TIMER+4:
            # Latch a 16-bit bus read, not each byte independently.
            if not a & 1:
                now = ((monotonic_ns()-self.start)//1000) & 0xffffffff
                self.word = (now >> (16 if a == TIMER+2 else 0)) & 0xffff
            return (self.word >> (8 if a & 1 else 0)) & 255
        return 0

    def __setitem__(self, a, v):
        a &= 0xffffffff; v &= 255
        if 0x01000000 <= a < 0x01800000: self.sdram[a-0x01000000] = v
        elif 0xf000 <= a < 0x10000: self.ws[a-0xf000] = v
        elif 0x10000 <= a < 0x20000: self.app[a-0x10000] = v
        elif a == UART: self.tx.append(v)
        elif a == UART+4 and v & 4: self.active = False

    def read16(self, a):
        a &= 0xffffffff
        if 0x10000 <= a <= 0x1fffe:
            i=a-0x10000; b=self.app; return b[i] | b[i+1]<<8
        if 0x1000000 <= a <= 0x17ffffe:
            i=a-0x1000000; b=self.sdram; return b[i] | b[i+1]<<8
        return isa.dec16(self,a)

    def read32(self, a):
        a &= 0xffffffff
        if 0x10000 <= a <= 0x1fffc:
            i=a-0x10000; b=self.app; return b[i] | b[i+1]<<8 | b[i+2]<<16 | b[i+3]<<24
        if 0x1000000 <= a <= 0x17ffffc:
            i=a-0x1000000; b=self.sdram; return b[i] | b[i+1]<<8 | b[i+2]<<16 | b[i+3]<<24
        return isa.dec32(self,a)

    def write16(self,a,v):
        a &= 0xffffffff; v &= 0xffff
        if 0x10000 <= a <= 0x1fffe:
            i=a-0x10000; b=self.app; b[i]=v&255; b[i+1]=v>>8
        elif 0x1000000 <= a <= 0x17ffffe:
            i=a-0x1000000; b=self.sdram; b[i]=v&255; b[i+1]=v>>8
        else: isa.wr16(self,a,v)

    def write32(self,a,v):
        a &= 0xffffffff; v &= 0xffffffff
        if 0x10000 <= a <= 0x1fffc:
            i=a-0x10000; self.app[i:i+4]=v.to_bytes(4,'little')
        elif 0x1000000 <= a <= 0x17ffffc:
            i=a-0x1000000; self.sdram[i:i+4]=v.to_bytes(4,'little')
        else: isa.wr32(self,a,v)

class Machine:
    def __init__(self, reference=False):
        self.mem = Memory()
        self.cpu = (isa.CPU16R4A32 if reference else FastCPU)(FW)
        self.reference = reference
        self.cpu.mem = self.mem
        # Equivalent to a preserved valid image followed by loader RUN.
        self.mem.app[:len(OS)] = OS
        self.mem.ws[4:6] = b'\xa5\xc3'
        self.mem.rx.append(ord('R'))

    def step(self):
        if self.reference: self.cpu.step()
        else: self.cpu.step(trace=False)
        if self.cpu.fault_lock or self.cpu.ill_count:
            raise RuntimeError(f'ISA fault at PC={self.cpu.pc:08x}, EPC={self.cpu.epc:08x}')

    def boot(self):
        for _ in range(2_000_000):
            self.step()
            if self.cpu.pc == 0x102a3 and self.mem.tx.endswith(b'> '):
                return
        raise RuntimeError('OS boot timeout')
