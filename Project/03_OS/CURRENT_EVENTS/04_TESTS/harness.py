"""Functional ISA execution with deterministic UART/TCP context MMIO.

TX is instant and FIFOs are unbounded: this is NOT an electrical/timing model.
The context model checks software routing/release ordering, not RTL correctness.
"""
from pathlib import Path
from collections import deque
import sys, struct, zlib
ROOT=Path(__file__).resolve().parent.parent
sys.path.insert(0,str(ROOT/'03_TOOLS'))
import cpu16r4a32_isa3 as isa
import link_protocol as lp

(ROOT/'04_TESTS/results').mkdir(exist_ok=True)
FIX=ROOT/'04_TESTS/fixtures'
FW=(FIX/'serial_loader.bin').read_bytes()
IMAGE,SYMS,_=isa.assemble(ROOT/'01_SOURCE/CePrUgna_OS_Shell_v0.16.0_DYNAMIC_REGISTRY_RC1.asm',image_base=0x10000,image_limit=0xF000)
UART=0xFFFFFF00;TIMER=0xFFFFFF10
FRAME_PROMPT=lp.encode_frame(3,1,b'> ')
CLOSE=lp.system_close();ACK=lp.system_close_ack()
SUSPEND=b'OK LINK SUSPEND 1\r\n';RESUME=b'\r\nOK LINK RESUME 1\r\n';GETCAP=lp.encode_frame(3,10,b'')
CAP=lp.encode_frame(3,11,struct.pack('<HHBHHHBHBBHB',80,60,1,16,1,1,1,1,8,8,256,1))

class Memory:
    def __init__(self):
        self.ws=bytearray(0x1000);self.app=bytearray(0x10000);self.sdram=bytearray(8*1024*1024)
        self.rx={'uart':deque(),'tcp':deque()};self.tx={'uart':bytearray(),'tcp':bytearray()}
        self.active=None;self.last='tcp';self.events=[];self.overrun=False;self.break_cause=False
        self.timer=0;self.latched=0;self.steps=0
    def acquire(self):
        if self.active is None:
            other='tcp' if self.last=='uart' else 'uart'
            for lane in (other,self.last):
                if self.rx[lane]:
                    self.active=lane;self.events.append(('acquire',lane,self.steps));break
    def __getitem__(self,a):
        a&=0xFFFFFFFF
        if 0x01000000<=a<0x01800000:return self.sdram[a-0x01000000]
        if a<0xF000:return FW[a] if a<len(FW) else 0
        if a<0x10000:return self.ws[a-0xF000]
        if a<0x20000:return self.app[a-0x10000]
        if a==UART:
            self.acquire();return self.rx[self.active].popleft() if self.active and self.rx[self.active] else 0
        if a==UART+2:
            self.acquire()
            return 2|(1 if self.active and self.rx[self.active] else 0)|(4 if self.overrun else 0)|(8 if self.active else 0)|(16 if self.active=='tcp' else 0)
        if a==UART+4:return (1 if self.overrun else 0)|(2 if self.break_cause else 0)
        if a==TIMER+2:
            self.timer=(self.timer+1)&65535;self.latched=self.timer;return self.latched&255
        if a==TIMER+3:return self.latched>>8
        return 0
    def __setitem__(self,a,v):
        a&=0xFFFFFFFF;v&=255
        if 0x01000000<=a<0x01800000:self.sdram[a-0x01000000]=v
        elif 0xF000<=a<0x10000:self.ws[a-0xF000]=v
        elif 0x10000<=a<0x20000:self.app[a-0x10000]=v
        elif a==UART:
            for lane in ([self.active] if self.active else ['uart','tcp']):self.tx[lane].append(v)
        elif a==UART+4:
            if v&1:self.overrun=False
            if v&2:self.break_cause=False
            if v&4:
                self.events.append(('release',self.active,self.steps))
                if self.active:self.last=self.active
                self.active=None
    def feed(self,b,lane='uart'):self.rx[lane].extend(b)
    def clear(self):
        for b in self.tx.values():b.clear()
    def bytes(self,lane='uart'):return bytes(self.tx[lane])
    def pending(self):return any(self.rx.values())

def get16(m,a):return m[a]|m[a+1]<<8
def put16(m,a,v):m[a]=v&255;m[a+1]=v>>8
def word(m,name):return get16(m,SYMS[name])
def get32(m,a):return sum(m[a+i]<<(8*i) for i in range(4))
def run(c,predicate,limit=12_000_000):
    for _ in range(limit):
        c.step();c.mem.steps+=1
        assert not c.fault_lock and not c.ill_count, f'CPU fault pc={c.pc:08x}'
        if predicate():return
    raise AssertionError(f'timeout pc={c.pc:08x}, tx={c.mem.bytes()[-150:]!r}, rx={[len(q) for q in c.mem.rx.values()]}')
def boot():
    m=Memory();m.app[:len(IMAGE)]=IMAGE;put16(m,0xF004,0xC3A5);m.break_cause=True
    c=isa.CPU16R4A32(FW);c.mem=m
    run(c,lambda:c.pc==SYMS['uart_getc_raw_wait'] and m.bytes().endswith(b'> '))
    m.clear();return c,m
def wait_prompt(c,m,lane='uart',link=False,limit=15_000_000):
    marker=FRAME_PROMPT if link else b'> '
    pc=SYMS['link_key_receive'] if link else SYMS['uart_getc_raw_wait']
    run(c,lambda:not m.rx[lane] and m.bytes(lane).endswith(marker) and c.pc==pc,limit)
def frames(data):
    # No silent dropping of unframed bytes: re-encoding must reproduce every byte.
    p=lp.LinkParser();fs=p.feed(data)
    assert p.buffered_bytes==0 and p.rejected_headers==0 and p.rejected_checksums==0
    assert b''.join(lp.encode_frame(f.endpoint,f.opcode,f.payload) for f in fs)==data
    return fs
def text(data):return b''.join(f.payload for f in frames(data) if (f.endpoint,f.opcode)==(3,1)).decode('utf-8')
def command(s,link=False):return lp.utf8_fragment(s.encode())+lp.key_down(0x28) if link else s.encode()+b'\r'
def enter(c,m,lane='uart'):
    m.clear();m.feed(b'LINKTERM\r'+CAP,lane);wait_prompt(c,m,lane,True)
    boundary=b'OK LINK TERMINAL 1\r\n';raw=m.bytes(lane)
    assert boundary in raw
    fs=frames(raw.split(boundary,1)[1])
    assert (3,10) in [(f.endpoint,f.opcode) for f in fs]
    assert not any((f.endpoint,f.opcode)==(3,8) for f in fs), 'Implicit terminal clear'
    assert word(m,'console_backend_link')==1
    m.clear()
def module(name):return next(FIX.glob(name+'_*.bin')).read_bytes()
def data_transfer(obj,crc=None):
    tid=0x1256
    wire=lp.encode_frame(4,1,struct.pack('<HI',tid,len(obj)))
    for off in range(0,len(obj),160):wire+=lp.encode_frame(4,2,struct.pack('<HI',tid,off)+obj[off:off+160])
    return wire+lp.encode_frame(4,3,struct.pack('<HI',tid,zlib.crc32(obj) if crc is None else crc))
def load(c,m,name,lane='uart',link=False):
    obj=module(name);m.clear()
    m.feed(command(f'LOAD {len(obj)} 0x{sum(obj)&65535:04X}',link),lane)
    if link:
        run(c,lambda:m.bytes(lane).endswith(lp.encode_frame(3,1,b'SEND DATA\n')))
        m.feed(data_transfer(obj),lane)
    else:
        run(c,lambda:m.bytes(lane).endswith(b'SEND HEX\r\n'))
        m.feed(obj.hex().encode(),lane)
    wait_prompt(c,m,lane,link,45_000_000)
    out=text(m.bytes(lane)) if link else m.bytes(lane).decode()
    assert 'LOADED '+name in out,out[-300:]
    m.clear()
def recover_break(c,m,lane='uart'):
    # Model external reset/BREAK cause: CPU executes the real resident loader.
    m.rx['uart'].clear();m.rx['tcp'].clear();m.overrun=False;m.break_cause=True;m.active=lane
    m.clear();c.pc=0;c.ie=False
    run(c,lambda:c.pc==SYMS['uart_getc_raw_wait'] and m.bytes(lane).endswith(b'> '))
    assert b'BREAK\r\n' in m.bytes(lane)
