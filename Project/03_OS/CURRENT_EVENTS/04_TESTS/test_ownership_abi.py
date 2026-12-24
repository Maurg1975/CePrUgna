"""Fast integration probes: authentic ISA3 CPU, real OS, endpoint/event API."""
from pathlib import Path
import sys
SRC=Path(__file__).resolve().parent.parent/'01_SOURCE'/ 'CePrUgna_OS_Shell_v0.16.0_DYNAMIC_REGISTRY_RC1.asm'
BASE=Path(__file__).resolve().parent.parent
sys.path.insert(0,str(BASE/'04_TESTS'))
import harness as h
import validate_endpoints as ve
from cpu16r4a32_isa3 import assemble
h.IMAGE,h.SYMS,_=assemble(SRC,image_base=0x10000,image_limit=0xF000)
ve.SYMS=h.SYMS
name='shell_enter_release'
def enabled():
 c,m=h.boot();h.put16(m,h.SYMS['console_backend_link'],1);h.put16(m,h.SYMS['link_term_cols'],80)
 return c,m
K=h.lp.key_up
CAP=h.lp.encode_frame(5,10,bytes.fromhex('0008040003000300'))

def probe(label,frames,expected_status,expected_payload=None,expected_pending=None,service='abi_ep_recv'):
 c,m=enabled();h.put16(m,h.SYMS[name],0x28)
 ret,st,buf=ve.direct(c,m,service,5,10,capacity=64,wire=frames)
 assert st==expected_status,(label,ret,st,buf[:30])
 if expected_payload is not None:assert buf[:len(expected_payload)]==expected_payload,(label,buf[:20])
 if expected_pending is not None:assert h.word(m,name)==expected_pending,(label,h.word(m,name))
 print('PASS',label,'status',st,flush=True)
probe('matched shell ENTER KEY_UP discarded before endpoint response',K(0x28)+CAP,0,CAP[8:-2],0)
probe('unrelated KEY_UP preserved',K(0x29)+CAP,3,expected_pending=0x28)
probe('invalid KEY_UP size retained',h.lp.encode_frame(1,2,b'\x28')+CAP,3,expected_pending=0x28)
probe('ALL_KEYS_UP consumes shell-owned reset',h.lp.encode_frame(1,3,b'')+CAP,0,CAP[8:-2],0)
probe('module ENTER KEY_UP kept when no shell press pending',K(0x28),3,expected_pending=0) if False else None
c,m=enabled();ret,st,_=ve.direct(c,m,'abi_ep_recv',5,10,capacity=64,wire=K(0x28));assert st==3
print('PASS module ENTER KEY_UP kept if no shell press pending',flush=True)
# EVENT NEXT uses same receive gateway. The matching release must disappear,
# while a following arbitrary input event must be preserved intact.
c,m=enabled();h.put16(m,h.SYMS[name],0x28)
wire=K(0x28)+h.lp.key_down(0x29)
ret,st,buf=ve.direct(c,m,'abi_event_next',0,0,capacity=64,wire=wire)
assert (ret,st,c.r[1],c.r[3])==(1,0,1,2),(ret,st,c.r)
assert buf[:2]==b'\x29\0' and h.word(m,name)==0
print('PASS EVENT NEXT skips only shell Enter release; retains subsequent Escape DOWN',flush=True)
print('ALL ABI PROBES PASS')
# A running application may itself call ABI GETKEY: its ENTER must keep its
# matching release. The shell owns input only while its private read_line runs.
c,m=enabled()
# The boot helper is waiting inside Shell read_line; module dispatch has returned from it.
h.put16(m,h.SYMS['shell_reading'],0)
c.pc=h.SYMS['abi_getkey'];c.a[2]=0x1F000;c.a[3]=0x1FE00
m.feed(h.lp.key_down(0x28))
h.run(c,lambda:c.pc==0x1F000,limit=1000000)
assert c.r[0]==10 and h.word(m,name)==0,(c.r,h.word(m,name))
ret,st,buf=ve.direct(c,m,'abi_event_next',0,0,capacity=64,wire=K(0x28))
assert (ret,st,c.r[1],c.r[3])==(1,0,2,2),(ret,st,c.r)
assert buf[:2]==b'\x28\0'
print('PASS module ABI GETKEY consumes ENTER, but does not steal its KEY_UP',flush=True)
