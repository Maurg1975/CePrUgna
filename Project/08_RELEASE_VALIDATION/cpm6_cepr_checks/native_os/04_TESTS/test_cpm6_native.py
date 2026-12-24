from pathlib import Path
import sys,struct
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'03_TOOLS'))
import cpu16r4a32_isa3 as isa
import harness as h
I,S,_=isa.assemble(ROOT/'01_SOURCE/OS_CPM6_NATIVE_RC1.asm',image_base=0x10000,image_limit=0xF000)
IMAGE=(ROOT/'04_TESTS/fixtures/PIC128_CPM6.bin').read_bytes()

def put(m,a,data):
 for i,v in enumerate(data):m[a+i]=v

def put16(m,a,v):put(m,a,struct.pack('<H',v&65535))
def put32(m,a,v):put(m,a,struct.pack('<I',v&0xffffffff))
def get16(m,a):return m[a]|(m[a+1]<<8)
def get32(m,a):return get16(m,a)|(get16(m,a+2)<<16)
def new(base=0x01004000,image=IMAGE):
 c=isa.CPU16R4A32(); c.mem=h.Memory(); put(c.mem,0x10000,I)
 put(c.mem,base,image)
 put32(c.mem,S['load_base_addr'],base)
 put32(c.mem,S['load_size'],len(image))
 put32(c.mem,S['module_next_addr'],base)
 put32(c.mem,S['platform_module_limit'],0x01800000)
 c.a[3]=0x1ff00
 return c

def invoke(c,name,*,a1=None,cap=2000000):
 stop=0x7FFF0000;c.pc=S[name];c.a[2]=stop
 if a1 is not None:c.a[1]=a1
 startsp=c.a[3]
 for i in range(cap):
  if c.pc==stop:
   assert c.a[3]==startsp,(name,'stack leak',hex(c.a[3]),hex(startsp))
   return i
  c.step()
  if c.fault_lock or c.ill_count:raise AssertionError((name,'fault',hex(c.pc)))
 raise AssertionError((name,'timeout',hex(c.pc),c.r,c.a))

def run():
 for base in [0x01004000,0x01520000,0x017DC000]:
  c=new(base)
  n=invoke(c,'validate_module',a1=base)
  print('validate',hex(base),n,c.r,'fmt',get16(c.mem,S['load_module_format']),flush=True)
  assert c.r[0]==0,hex(c.r[0])
  print('descriptor',hex(get32(c.mem,S['load_descriptor_ptr'])),'namespace',hex(get32(c.mem,S['load_namespace_ptr'])))
  n=invoke(c,'register_module',a1=base)
  print('register',hex(base),n,'count',get16(c.mem,S['dynamic_count']))
  n=invoke(c,'register_module_name',a1=base)
  print('module',n,'count',get16(c.mem,S['module_count']))
  assert get32(c.mem,S['module_table'])!=0
  assert get32(c.mem,S['dynamic_table']+4)==base+0x100
  # Dispatch the actual far-PIC handler through the OS namespace registry.
  put(c.mem,0x1D000,b'PIC128\0');put(c.mem,0x1D100,b'RUN\0')
  put32(c.mem,S['argv_table'],0x1D000)
  put32(c.mem,S['argv_table']+4,0x1D100)
  put16(c.mem,S['current_argc'],2)
  n=invoke(c,'dispatch_command',cap=500000)
  print('dispatch',hex(base),n, 'regs',c.r,flush=True)
  assert c.r[2]==0xA55A and c.r[3]==0x1234
  assert get16(c.mem,base+0x22004)==0x1234
  print('PASS',hex(base))
if __name__=='__main__':run()
