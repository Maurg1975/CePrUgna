#!/usr/bin/env python3
"""Execute the delivered OS binary and original modules in the ISA model.
Run: python3 04_TESTS/validate_flows.py
No timing, FPGA synthesis, physical UART or TCP throughput claim is made.
"""
import hashlib,json,struct,time,subprocess,sys
import harness as h
from harness import *

RESULTS=[];TRACES=[]
def case(name,fn):
    start=time.monotonic();fn()
    RESULTS.append({'test':name,'result':'PASS','seconds':round(time.monotonic()-start,3)})
    print('PASS',name,flush=True)

def call(c,m,name,r0=0,a0=0):
    c.pc=SYMS[name];c.r[0]=r0;c.a[0]=a0;c.a[2]=0x1F000;c.a[3]=0x1FF00
    run(c,lambda:c.pc==0x1F000)

def identity():
    assert IMAGE==(ROOT/'02_TARGET/CePrUgna_OS_Shell_v0.16.0_DYNAMIC_REGISTRY_RC1.bin').read_bytes()
    for i,n in enumerate(['abi_and','abi_or','abi_xor','abi_not','abi_shl','abi_mul','abi_div','abi_mod',
                          'abi_putc','abi_write','abi_parse16','abi_print16','abi_getc','abi_get_abi_info',
                          'abi_parse32','abi_print32','abi_send','abi_recv','abi_getkey','abi_readline']):
        assert SYMS[n]==0x10080+i*4,(n,SYMS[n])
    for r in json.loads((FIX/'PROVENANCE.json').read_text()):
        assert hashlib.sha256((FIX/r['file']).read_bytes()).hexdigest()==r['sha256']
    assert len(IMAGE)+len(module('CONSOLEFIX'))+1<0xF000
    # Large module capacity is verified on the current SDRAM CPM1 profile separately.

def raw_and_link(lane):
    c,m=boot()
    m.feed(b'ECHO raw\r\n',lane);wait_prompt(c,m,lane)
    assert b'raw\r\n> ' in m.bytes(lane)
    load(c,m,'U32ADDTEST',lane)
    m.feed(command('U32ADDTEST RUN'),lane);wait_prompt(c,m,lane)
    assert b'40000\r\n39995' in m.bytes(lane)
    enter(c,m,lane)
    m.feed(command('ECHO Caffè €',True),lane);wait_prompt(c,m,lane,True)
    assert text(m.bytes(lane)).count('Caffè €')==2
    assert not m.bytes('tcp' if lane=='uart' else 'uart')
    m.clear();m.feed(command('TERMCLEAR',True),lane);wait_prompt(c,m,lane,True)
    ops=[(f.endpoint,f.opcode) for f in frames(m.bytes(lane))]
    assert ops.count((3,8))==1 and (3,2) in ops
    m.clear();m.feed(CLOSE,lane);wait_prompt(c,m,lane)
    assert m.bytes(lane)==ACK+b'> '
    enter(c,m,lane)
    m.feed(command('RAW',True),lane);run(c,lambda:m.bytes(lane).endswith(CLOSE))
    m.clear();m.feed(ACK,lane);wait_prompt(c,m,lane)
    assert m.bytes(lane)==b'> ' and word(m,'console_backend_link')==0

def platform_fixtures():
    # Isolated interpreter process: the CPM1 test changes the MMIO clock and firmware model.
    subprocess.run([sys.executable,str(Path(__file__).resolve().with_name('test_platform_fixtures.py'))],check=True)

def validate_before_close():
    c,m=boot();enter(c,m);load(c,m,'VECTORLAB',link=True)
    for cmd in ['VECTORLAB MISSING','VECTORLAB RUN 1','MISSING RUN','VECTORLAB "RUN"']:
        m.clear();m.feed(command(cmd,True));wait_prompt(c,m,link=True)
        assert CLOSE not in m.bytes() and word(m,'console_backend_link')==1
    m.clear();m.feed(command('VECTORLAB RUN',True));run(c,lambda:m.bytes().endswith(CLOSE))
    releases=len([e for e in m.events if e[0]=='release'])
    # Invalid ACK payload, an unrelated frame and bad checksum are not barriers.
    bad=bytearray(ACK);bad[-1]^=1
    m.clear();m.feed(lp.encode_frame(0,2,b'X')+lp.utf8_fragment(b'ABOUT\n')+bytes(bad))
    run(c,lambda:not m.pending() and c.pc==SYMS['uart_getc_raw_wait'])
    assert m.bytes()==b'' and word(m,'console_backend_link')==1
    assert len([e for e in m.events if e[0]=='release'])==releases
    # Fragmented ACK, including header/body boundary. No early raw prelude.
    for b in ACK[:-1]:
        m.feed(bytes([b]));run(c,lambda:not m.pending() and c.pc in (SYMS['uart_getc_raw_wait'],SYMS['link_recv_capture_wait']))
        assert not m.bytes()
    m.feed(ACK[-1:]);run(c,lambda:m.bytes().endswith(lp.encode_frame(5,9,b'')))
    assert m.bytes()==SUSPEND+b'OK VECTOR LINK 2\r\n'+lp.encode_frame(5,9,b'')
    assert len([e for e in m.events if e[0]=='release'])==releases
    recover_break(c,m);assert word(m,'module_count')==1

def vectors_and_raster(lane):
    c,m=boot();enter(c,m,lane)
    for name in ['VECTORLAB','RASTERLAB','TERMLAB']:load(c,m,name,lane,True)
    for name,ep,op,payload,marker in [
        ('VECTORLAB',5,9,bytes.fromhex('0008040003000300'),b'OK VECTOR LINK 2\r\n'),
        ('RASTERLAB',6,7,struct.pack('<HHBB',640,480,7,0),b'OK RASTER LINK 2\r\n'),
        ('TERMLAB',3,10,CAP[8:-2],b'OK TERMINAL LINK 1\r\n')]:
        if not word(m,'console_backend_link'):enter(c,m,lane)
        m.feed(command(name+' RUN',True),lane);run(c,lambda:m.bytes(lane).endswith(CLOSE))
        TRACES.append({'lane':lane,'phase':'shell_close_before_'+name,'wire':m.bytes(lane).hex()})
        m.clear();m.feed(ACK,lane);run(c,lambda:m.bytes(lane).endswith(lp.encode_frame(ep,op,b'')))
        assert m.bytes(lane)==SUSPEND+marker+lp.encode_frame(ep,op,b''),m.bytes(lane)
        initial=lp.encode_frame(ep,op,b'');m.clear()
        reply_op={3:11,5:10,6:8}[ep]
        m.feed(lp.encode_frame(ep,reply_op,payload)+ACK,lane)
        run(c,lambda:m.bytes(lane).endswith(RESUME+GETCAP),20_000_000)
        assert m.bytes(lane).endswith(CLOSE+RESUME+GETCAP),m.bytes(lane)[-100:]
        wire=initial+m.bytes(lane)[:-len(RESUME+GETCAP)];fs=frames(wire)
        assert all(f.endpoint in (0,ep) for f in fs)
        assert word(m,'console_backend_link')==1 and word(m,'module_count')==3
        TRACES.append({'lane':lane,'phase':name,'wire':wire.hex()})
        m.clear();m.feed(CAP,lane);wait_prompt(c,m,lane,True)
        assert m.bytes(lane)==lp.encode_frame(3,1,b'\n')+FRAME_PROMPT
        TRACES.append({'lane':lane,'phase':'shell_resume_after_'+name,'wire':m.bytes(lane).hex()})
        m.clear()
    m.feed(command('ECHO after endpoints',True),lane);wait_prompt(c,m,lane,True)
    TRACES.append({'lane':lane,'phase':'shell_after_endpoints','wire':m.bytes(lane).hex()})
    assert 'after endpoints' in text(m.bytes(lane))

def other_stream_owners():
    # Actual byte-identical modules, each loaded by the real loader. The scope is
    # owner transfer and original first output; endpoint behavior stays upstream.
    for name in ['DATALAB','POINTERLAB','GAMEPADLAB','AUDIOLAB','SOUNDLAB','SYNTHLAB','STREAMTEST','LINK']:
        c,m=boot();enter(c,m);load(c,m,name,link=True)
        cmd=name+(' OPEN 1' if name=='LINK' else ' RUN')
        m.feed(command(cmd,True));run(c,lambda:m.bytes().endswith(CLOSE))
        m.clear();m.feed(ACK)
        run(c,lambda:len(m.bytes())>0 and not m.pending() and c.pc==SYMS['uart_getc_raw_wait'],limit=6_000_000)
        observed=m.bytes();assert observed.startswith(SUSPEND)
        observed=observed[len(SUSPEND):];assert word(m,'console_backend_link')==0
        # Compare with an ordinary RAW invocation of exactly the same binary.
        cr,mr=boot();load(cr,mr,name);mr.feed(command(cmd))
        run(cr,lambda:len(mr.bytes())>len(cmd)+2 and not mr.pending() and cr.pc==SYMS['uart_getc_raw_wait'],limit=6_000_000)
        assert mr.bytes()==cmd.encode()+b'\r\n'+observed,(name,observed,mr.bytes())
        if name=='LINK':
            m.clear();m.feed(lp.utf8_fragment(b'test')+CLOSE)
            run(c,lambda:m.bytes().endswith(RESUME+GETCAP))
            assert m.bytes()==ACK+RESUME+GETCAP
            m.clear();m.feed(CAP);wait_prompt(c,m,link=True)
        else:recover_break(c,m)
        assert word(m,'module_count')==1

def data_abort_crc():
    c,m=boot();enter(c,m);load(c,m,'U32ADDTEST',link=True)
    before=word(m,'module_count');obj=module('CONSOLEFIX')
    m.clear();m.feed(command(f'LOAD {len(obj)} 0x{sum(obj)&65535:04X}',True)+data_transfer(obj,0))
    wait_prompt(c,m,link=True,limit=30_000_000)
    assert 'ERR DATA' in text(m.bytes()) and word(m,'module_count')==before
    m.clear();m.feed(command(f'LOAD {len(obj)} 0x{sum(obj)&65535:04X}',True)+lp.encode_frame(4,1,struct.pack('<HI',7,len(obj)))+CLOSE)
    wait_prompt(c,m)
    # Everything before ACK is LINK, then only RAW prompt. No phantom LOAD.
    fs=frames(m.bytes()[:-2]);assert fs[-1].endpoint==0 and fs[-1].opcode==2
    assert word(m,'module_count')==before and word(m,'link_data_active')==0
    m.clear();m.feed(command('U32ADDTEST RUN'));wait_prompt(c,m);assert b'40000' in m.bytes()

def break_cleanup_and_guard():
    c,m=boot();load(c,m,'U32ADDTEST');enter(c,m)
    for name in ['link_batch_enabled','link_batch_count','link_out_count','link_out_expected',
                 'link_data_active','link_data_next','link_rx_len','link_rx_pos','console_pending_valid',
                 'readline_pending_valid']:
        put16(m,SYMS[name],3)
    recover_break(c,m)
    for name in ['link_batch_enabled','link_batch_count','link_out_count','link_out_expected',
                 'link_data_active','link_data_next','link_rx_len','link_rx_pos','console_pending_valid',
                 'readline_pending_valid']:
        assert word(m,name)==0,name
    assert word(m,'module_count')==1
    # The old STREAM ABI still rejects raw I/O during resident LINK ownership.
    for name in ['abi_send','abi_recv']:
        c,m=boot();put16(m,SYMS['console_backend_link'],1);m.feed(b'ABC')
        call(c,m,name,r0=3,a0=0x1E000)
        assert c.r[0]==0 and c.r[2]==4 and not m.bytes() and list(m.rx['uart'])==list(b'ABC')
    # STREAM itself preserves arbitrary bytes, including LF/CR/NUL and CE50.
    c,m=boot();payload=b'\x00\x0a\x0d\xce\x50\xff';m.feed(payload)
    call(c,m,'abi_recv',r0=len(payload),a0=0x1E000)
    assert bytes(m.app[0xE000:0xE000+len(payload)])==payload and c.r[2]==0
    call(c,m,'abi_send',r0=len(payload),a0=0x1E000);assert m.bytes()==payload

def close_cross_and_peer():
    c,m=boot();enter(c,m);load(c,m,'VECTORLAB',link=True)
    m.feed(command('VECTORLAB RUN',True));run(c,lambda:m.bytes().endswith(CLOSE));m.clear()
    m.feed(b'ECHO peer\r','tcp');m.feed(CLOSE+ACK)
    run(c,lambda:m.bytes().endswith(lp.encode_frame(5,9,b'')))
    assert m.bytes().startswith(ACK+SUSPEND+b'OK VECTOR LINK 2\r\n')
    assert not m.bytes('tcp') and m.rx['tcp'] and m.active=='uart'
    m.clear();m.feed(lp.encode_frame(5,10,bytes.fromhex('0008040003000300'))+ACK)
    run(c,lambda:m.bytes().endswith(CLOSE+RESUME+GETCAP))
    assert not m.bytes('tcp') and m.rx['tcp'] and m.active=='uart'
    m.clear();m.feed(CAP);wait_prompt(c,m,link=True)
    assert not m.bytes('tcp') and m.active=='uart'
    m.clear();m.feed(command('RAW',True)+ACK)
    run(c,lambda:b'peer\r\n> ' in m.bytes('tcp') and not m.pending() and c.pc==SYMS['uart_getc_raw_wait'])
    assert m.bytes().endswith(CLOSE+b'> ')
    assert b'OK VECTOR' not in m.bytes('tcp')

def output_batch():
    c,m=boot();enter(c,m);load(c,m,'BATCHTEST',link=True)
    m.feed(command('BATCHTEST RUN',True));wait_prompt(c,m,link=True)
    fs=frames(m.bytes());assert CLOSE not in m.bytes()
    payloads=[f.payload for f in fs if (f.endpoint,f.opcode)==(3,1)]
    tail=[b'WRITE=',b'ciao 123',b'\n',b'S16=',b'-123',b'\n',b'HEX=',b'-0x007B',b'\n',b'> ']
    assert payloads[-len(tail):]==tail,payloads

def monitor():
    for link in (False,True):
        c,m=boot()
        if link:enter(c,m)
        load(c,m,'MON',link=link)
        m.feed(command('MON RUN',link))
        marker=lp.encode_frame(3,1,b'MON> ') if link else b'MON> '
        run(c,lambda:m.bytes().endswith(marker))
        assert CLOSE not in m.bytes()
        m.clear();m.feed(command('X',link));wait_prompt(c,m,link=link)
        out=text(m.bytes()) if link else m.bytes().decode()
        assert 'EXIT MON' in out and word(m,'console_backend_link')==int(link)


def return_contract():
    # Raw origin has no suspension or resume; same original VECTOR machine code.
    c,m=boot();load(c,m,'VECTORLAB');m.feed(command('VECTORLAB RUN'))
    run(c,lambda:m.bytes().endswith(lp.encode_frame(5,9,b'')))
    assert SUSPEND not in m.bytes();m.clear()
    m.feed(lp.encode_frame(5,10,bytes.fromhex('0008040003000300'))+ACK)
    wait_prompt(c,m,limit=20_000_000)
    assert m.bytes().endswith(CLOSE+b'> ') and RESUME not in m.bytes()
    # Non-LINK STREAM output need not contain any line delimiters.
    c,m=boot();enter(c,m);load(c,m,'STREAMTEST',link=True)
    m.feed(command('STREAMTEST RUN',True)+ACK)
    run(c,lambda:m.bytes().endswith(SUSPEND+bytes.fromhex('00010a0d7f80ff')))
    m.clear();m.feed(b'abc\r')
    # Use four actual bytes (the fourth is CR).
    run(c,lambda:m.bytes().endswith(RESUME+GETCAP))
    assert m.bytes()==RESUME+GETCAP
    # Bad/zero geometry and malformed controls cannot complete the new session.
    m.clear();m.feed(lp.encode_frame(3,11,bytes(12))+lp.encode_frame(0,1,b'X'))
    run(c,lambda:not m.pending() and c.pc==SYMS['uart_getc_raw_wait'])
    assert not m.bytes() and word(m,'console_backend_link')==1
    m.feed(CAP);wait_prompt(c,m,link=True)
    assert m.bytes()==lp.encode_frame(3,1,b'\n')+FRAME_PROMPT
    # STREAM module console-only commands still round-trip by the header bit.
    load(c,m,'LINK',link=True);m.feed(command('LINK STATS',True)+ACK)
    run(c,lambda:m.bytes().endswith(RESUME+GETCAP))
    assert SUSPEND in m.bytes()
    m.clear();m.feed(CAP);wait_prompt(c,m,link=True)
    # CLOSE during resumed negotiation aborts it to RAW; no phantom re-entry.
    m.feed(command('LINK STATS',True)+ACK)
    run(c,lambda:m.bytes().endswith(RESUME+GETCAP));m.clear();m.feed(CLOSE)
    wait_prompt(c,m);assert m.bytes()==ACK+b'> '
    # BREAK discards a suspended caller by abandoning its stack.
    enter(c,m);m.feed(command('STREAMTEST RUN',True)+ACK)
    run(c,lambda:m.bytes().endswith(SUSPEND+bytes.fromhex('00010a0d7f80ff')))
    recover_break(c,m);assert word(m,'console_backend_link')==0
    m.clear();m.feed(command('ECHO after break'));wait_prompt(c,m)
    assert RESUME not in m.bytes() and b'after break\r\n> ' in m.bytes()

def main():
    case('RAW origin, non-LINK return, resume CAPS validation, helper command, CLOSE and BREAK',return_contract)
    case('Source/binary identity, fixed ABI and fixture integrity',identity)
    for lane in ('uart','tcp'):case('RAW / LINKTERM / UTF-8 / explicit clear / CLOSE / RAW command: '+lane,lambda lane=lane:raw_and_link(lane))
    case('Synthetic platform fixtures on UART/TCP: large load, console return, close, I/O and DATA abort',platform_fixtures)
    case('Validation before close; malformed and fragmented ACK; no premature handoff',validate_before_close)
    for lane in ('uart','tcp'):case('VECTORLAB -> RASTERLAB -> TERMLAB -> shell on '+lane,lambda lane=lane:vectors_and_raster(lane))
    case('All other declared STREAM owners: handoff versus raw byte identity',other_stream_owners)
    case('DATA CRC rejection and close during LOAD preserve registry',data_abort_crc)
    case('BREAK transient cleanup and STREAM ABI isolation/transparency',break_cleanup_and_guard)
    case('Crossed CLOSE and queued peer: owner pinned through return until explicit RAW',close_cross_and_peer)
    case('Output batching',output_batch)
    case('MON uses CONSOLE: RAW and LINK entry/exit preserve backend',monitor)
    out=ROOT/'04_TESTS/results';out.mkdir(exist_ok=True)
    (out/'validation.json').write_text(json.dumps({'scope':'functional ISA + software MMIO model','tests':RESULTS,
        'not_run':['FPGA synthesis','physical UART/TCP','RTL cycle/FIFO timing','browser UI end-to-end']},indent=2)+'\n')
    (out/'endpoint_traces.json').write_text(json.dumps(TRACES,indent=2)+'\n')
    print(f'{len(RESULTS)}/{len(RESULTS)} PASS',flush=True)

if __name__=='__main__':main()
