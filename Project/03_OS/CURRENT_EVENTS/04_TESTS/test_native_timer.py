#!/usr/bin/env python3
"""Execute actual OS binary in ISA3 model; independent virtual MMIO clock.
Not cycle-accurate RTL or a claim of real-hardware acceptance.
"""
import json, random, struct, time
from pathlib import Path
import harness as h

# Same physically accepted CPM1 SDRAM map used by stack regression.
fw=bytearray(h.FW)
fw[0x60:0x80]=struct.pack('<HHHHIIHHIIHH',0x5043,0x314D,1,2,0x01000000,0x01800000,1,0,0x0001F000,0x00020000,2,0)
h.FW=bytes(fw)
BaseMemory=h.Memory
class ClockMemory(BaseMemory):
    def __init__(self):
        super().__init__();self.clock_us=0;self.tick_us=0;self.bus_word=0
        self.scripted_words=[]
    def __getitem__(self,a):
        if h.TIMER<=a<h.TIMER+4:
            if a%2==0:
                now=(self.clock_us+self.steps*self.tick_us)&0xffffffff
                self.bus_word=(now>>(16 if a==h.TIMER+2 else 0))&65535
                if self.scripted_words:self.bus_word=self.scripted_words.pop(0)
            return (self.bus_word>>(8 if a%2 else 0))&255
        return super().__getitem__(a)
h.Memory=ClockMemory

STOP=0x1F000;BUF=0x1F100;SP=0x1FE00
def setup(link=True):
    c,m=h.boot();m.steps=0
    if link:h.put16(m,h.SYMS['console_backend_link'],1)
    return c,m
def invoke(c,m,name,ep=0,op=0,n=255,data=b'',wire=b'',limit=300000):
    for i in range(260):m[BUF+i]=0xa5
    for i,b in enumerate(data):m[BUF+i]=b
    c.pc=h.SYMS[name];c.r[:]=[ep,op,n,0];c.a[0]=BUF;c.a[2]=STOP;c.a[3]=SP
    m.clear();m.feed(wire);before=m.steps
    h.run(c,lambda:c.pc==STOP,limit)
    assert c.a[2]==STOP and c.a[3]==SP,(name,c.a)
    return c.r[:],bytes(m[BUF+i] for i in range(260)),m.steps-before
def send(c,m,op,data=b'',expect=0):
    r,_,_=invoke(c,m,'abi_event_send',8,op,len(data),data)
    assert r[2]==expect,r
    assert not m.bytes() and not m.bytes('tcp'),'native TIMER leaked onto transport'
def await_(c,m,n=255,wire=b''):
    r,b,_=invoke(c,m,'abi_event_next',n=n,wire=wire)
    return r,b[:r[3]]
def status(c,m,ev,id=0,code=0,seq=0,missed=0):
    r,b=await_(c,m)
    assert r==[8,6,0,10],r
    assert b==struct.pack('<BBBBIH',id,ev,code,0,seq,missed),b.hex()
def arm(c,m,id=0,mode=0,delay=1,period=0):
    send(c,m,3,struct.pack('<BBII',id,mode,delay,period));status(c,m,1,id)
def prep(c,m):
    r,_,steps=invoke(c,m,'nt_prepare');return r[0],steps
def get32(m,key):return h.get32(m,h.SYMS[key])
def put32(m,key,v):
    for i,b in enumerate(struct.pack('<I',v&0xffffffff)):m[h.SYMS[key]+i]=b
def slot(m,id):
    p=h.SYMS['nt_slots']+id*16
    return h.get16(m,p),h.get32(m,p+2),h.get32(m,p+6),h.get32(m,p+10)

def arithmetic():
    c,m=setup();rng=random.Random(731)
    for ms in [0,1,20,65,66,133,1000,32768,60000]+[rng.randrange(60001) for _ in range(30)]:
        invoke(c,m,'nt_ms',ep=ms)
        assert get32(m,'nt_value')==ms*1000,(ms,get32(m,'nt_value'))
    counts=[]
    for a,d in [(0,20000),(20000,20000),(2147483647,20000),(2147483647,60000000)]+[(rng.randrange(2**31),rng.randrange(20,60001)*1000) for _ in range(90)]:
        put32(m,'nt_elapsed',a);put32(m,'nt_divisor',d)
        _,_,steps=invoke(c,m,'nt_divide');counts.append(steps)
        assert (get32(m,'nt_quotient'),get32(m,'nt_remainder'))==divmod(a,d),(a,d)
    assert max(counts)<2500,max(counts)
    m.scripted_words=[0,0,1,1,7,1]
    invoke(c,m,'nt_now');assert get32(m,'nt_clock')==65543 and not m.scripted_words

def capabilities():
    for link in [True,False]:
        c,m=setup(link);send(c,m,1)
        r,b=await_(c,m)
        assert r==[8,2,0,12] and b==struct.pack('<BBBBHHI',0,2,8,7,1,20,60000)
        r,_,_=invoke(c,m,'abi_get_abi_info');assert r[1]>=11 and r[3]&0x800,r

def validation():
    c,m=setup()
    cases=[(1,b'x',255,1),(99,b'',255,7),(3,b'',255,1),(3,b'\2',2,1),
           (3,struct.pack('<BBII',8,0,1,0),8,2),(3,struct.pack('<BBII',0,2,1,0),0,3),
           (3,struct.pack('<BBII',0,0,0,0),0,4),(3,struct.pack('<BBII',0,0,60001,0),0,4),
           (3,struct.pack('<BBII',0,0,65536,0),0,4),(3,struct.pack('<BBII',0,0,1,1),0,5),
           (3,struct.pack('<BBII',0,1,1,19),0,5),(3,struct.pack('<BBII',0,1,1,60001),0,5),
           (3,struct.pack('<BBII',0,1,1,65536),0,5),(4,b'',255,1),(4,b'\10',8,2),(5,b'x',255,1)]
    for op,p,id,err in cases:
        send(c,m,op,p);status(c,m,0,id,err)
        assert not any(slot(m,i)[0] for i in range(8))
    arm(c,m,0,1,60000,60000)
    send(c,m,3,struct.pack('<BBII',0,1,1,20));status(c,m,0,0,6)
    assert slot(m,0)==(1,60000000,60000000,0)
    for ep,op,n in [(8,256,0),(8,1,256),(8,65535,0)]:
        r,_,_=invoke(c,m,'abi_event_send',ep,op,n);assert r[2]==1

def oneshot_rollover():
    for base in [0,65000,0xfffffff0,0xfff00000]:
        c,m=setup();m.clock_us=base;arm(c,m,delay=133)
        m.clock_us=(base+132999)&0xffffffff;assert prep(c,m)[0]==0
        m.clock_us=(base+133000)&0xffffffff;status(c,m,2,seq=1)
        assert slot(m,0)[0]==0 and prep(c,m)[0]==0

def periodic():
    c,m=setup();m.clock_us=0xffff0000;arm(c,m,mode=1,delay=1,period=20)
    base=m.clock_us
    for elapsed,seq,miss in [(1000,1,0),(21000,2,0),(1001000,51,48),(1001001,0,0),(1021000,52,0)]:
        m.clock_us=(base+elapsed)&0xffffffff
        if seq:status(c,m,2,seq=seq,missed=miss)
        else:assert prep(c,m)[0]==0
    m.clock_us=(base+2100001000)&0xffffffff
    status(c,m,2,seq=105001,missed=65535)
    assert slot(m,0)[1]==(base+2100021000)&0xffffffff
    # Continue beyond one complete COUNT wrap, servicing before half-range gaps.
    for k in range(1,5):
        m.clock_us=(base+2100001000+k*1000000000)&0xffffffff
        status(c,m,2,seq=105001+k*50000,missed=49999)

def retained_and_cancel():
    c,m=setup();send(c,m,1)
    r,b,_=invoke(c,m,'abi_event_next',n=11)
    assert r==[8,2,2,12] and b==b'\xa5'*260
    r,_,_=invoke(c,m,'abi_getc');assert r[2]==5
    r,_,_=invoke(c,m,'abi_ep_recv',5,10);assert r[2]==5
    r,b=await_(c,m);assert r==[8,2,0,12]
    arm(c,m);m.clock_us=1000
    r,b,_=invoke(c,m,'abi_event_next',n=9)
    assert r==[8,6,2,10] and b==b'\xa5'*260
    send(c,m,4,b'\0');status(c,m,3)
    assert prep(c,m)[0]==0
    arm(c,m);m.clock_us=2000
    invoke(c,m,'abi_event_next',n=0)
    # Reusing completed one-shot id invalidates a retained previous generation.
    arm(c,m);assert prep(c,m)[0]==0
    send(c,m,5);assert prep(c,m)[0]==0
    assert not any(slot(m,i)[0] for i in range(8))

def queue_backpressure():
    c,m=setup()
    for _ in range(16):send(c,m,1)
    send(c,m,3,struct.pack('<BBII',0,0,1,0),expect=6)
    assert slot(m,0)[0]==0
    for _ in range(16):assert await_(c,m)[0]==[8,2,0,12]
    arm(c,m)
    for _ in range(16):send(c,m,1)
    send(c,m,4,b'\0',expect=6);assert slot(m,0)[0]==1
    send(c,m,5);assert prep(c,m)[0]==0 and slot(m,0)[0]==0

def fairness():
    c,m=setup()
    for id in range(8):arm(c,m,id,1,1,20)
    m.clock_us=1000
    wire=b''.join(h.lp.encode_frame(7,99,bytes([i])) for i in range(8))
    seen=[]
    for i in range(16):
        r,b=await_(c,m,wire=wire if i==0 else b'');seen.append((r[0],b))
    assert [ep for ep,_ in seen]==[7,8]*8,seen
    assert [b[0] for ep,b in seen if ep==8]==list(range(8))
    # Remote spoof/stale TIMER response must never become a second source.
    wire=h.lp.encode_frame(8,6,b'x'*10)+h.lp.encode_frame(7,2,b'ok')
    r,b=await_(c,m,wire=wire);assert r==[7,2,0,2] and b==b'ok'

def raw_and_typed():
    c,m=setup(False);arm(c,m,delay=1);m.clock_us=1000
    m.feed(b'RAW BYTES\r');before=bytes(m.rx['uart'])
    status(c,m,2,seq=1);assert bytes(m.rx['uart'])==before
    r,b=await_(c,m);assert r==[0,0,4,0] and bytes(m.rx['uart'])==before
    c,m=setup();send(c,m,1)
    r,b,_=invoke(c,m,'abi_ep_recv',8,6,n=255);assert r[2]==5
    r,b,_=invoke(c,m,'abi_ep_recv',8,2,n=11);assert r[0]==12 and r[2]==2
    r,b,_=invoke(c,m,'abi_ep_recv',8,2);assert r[0]==12 and r[2]==0
    arm(c,m,delay=60000)
    r,b,_=invoke(c,m,'abi_ep_recv',8,6,wire=h.lp.encode_frame(2,1,b'abc'))
    assert r[2]==3

def lifecycle():
    for entry in ['event_release','console_session_reset']:
        c,m=setup();arm(c,m,mode=1,period=20);send(c,m,1)
        invoke(c,m,entry)
        assert h.word(m,'nt_pending')==h.word(m,'nt_q_count')==0
        assert not any(slot(m,i)[0] for i in range(8))
    c,m=setup();arm(c,m,mode=1,period=20)
    h.recover_break(c,m)
    assert not any(slot(m,i)[0] for i in range(8))

def compiled_modules():
    # Exact old TIMERLAB binary and library, plus native-aware source demo.
    root=h.ROOT/'09_NATIVE_TIMER'
    def mod(name):
        return (root/('legacy/TIMERLAB_v0.1.0_RC1.bin' if name=='TIMERLAB' else name+'.bin')).read_bytes()
    h.module=mod
    for lane in ['uart','tcp']:
        c,m=setup(False);h.enter(c,m,lane)
        for name in ['TIMERLAB','TIMEROSLAB']:
            h.load(c,m,name,lane,True)
            m.clear();m.steps=0;m.tick_us=5
            m.feed(h.command(name+' RUN',True),lane);h.wait_prompt(c,m,lane,True)
            out=h.text(m.bytes(lane))
            assert 'TIMER 0 FIRED (one-shot)' in out and 'TICK 22 SEQ 22 SKIPPED 0' in out,out
            assert name+' END' in out and 'ERR ' not in out,out
            assert not any(f.endpoint==8 for f in h.frames(m.bytes(lane)))
            assert not any(slot(m,i)[0] for i in range(8))
            m.tick_us=0
        m.clear();m.feed(h.command('TIMEROSLAB LEAVE',True),lane);h.wait_prompt(c,m,lane,True)
        assert 'OS MUST CLEAN TIMER 7' in h.text(m.bytes(lane))
        assert not any(slot(m,i)[0] for i in range(8)) and h.word(m,'nt_q_count')==0
        # CLOSE / overrun while native timer is armed and AWAIT is waiting.
        for cause in ['close','overrun','break']:
            if not h.word(m,'console_backend_link'):h.enter(c,m,lane)
            m.clear();m.feed(h.command('TIMEROSLAB RUN',True),lane)
            h.run(c,lambda:slot(m,0)[0]==1 and slot(m,1)[0]==1 and c.pc==h.SYMS['event_read'])
            if cause=='break':h.recover_break(c,m,lane)
            else:
                if cause=='close':m.feed(h.CLOSE,lane)
                else:m.overrun=True
                # Let the synthetic microsecond clock support overrun idle drain.
                m.tick_us=100;h.wait_prompt(c,m,lane,False);m.tick_us=0
            assert not any(slot(m,i)[0] for i in range(8)) and h.word(m,'nt_pending')==0
        # RAW native module: no incoming timer frames or timer browser runtime.
        h.load(c,m,'TIMERRAW',lane,False)
        m.clear();m.steps=0;m.tick_us=5
        m.feed(h.command('TIMERRAW RUN'),lane);h.wait_prompt(c,m,lane,False)
        assert b'TIMER RAW OK\r\n' in m.bytes(lane),m.bytes(lane)
        assert b'\xce\x50' not in m.bytes(lane)
        assert not any(slot(m,i)[0] for i in range(8))

results=[]
def case(name,fn):
    start=time.monotonic();fn()
    results.append(dict(test=name,result='PASS',seconds=round(time.monotonic()-start,3)))
    print('PASS',name,flush=True)
if __name__=='__main__':
    for fn in [arithmetic,capabilities,validation,oneshot_rollover,periodic,retained_and_cancel,queue_backpressure,fairness,raw_and_typed,lifecycle,compiled_modules]:case(fn.__name__,fn)
    (h.ROOT/'04_TESTS/results/native_timer.json').write_text(json.dumps(results,indent=2)+'\n')
