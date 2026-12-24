#!/usr/bin/env python3
"""Physical Base ABI 0.5 raw-stream regression for CePrUgna OS 0.8.3.

Prerequisite: STREAMTEST_v0.1.0.bin is already loaded in the running OS shell.
The test proves that bytes which are special to CONSOLE remain unmodified in STREAM.

Tooling notes:
- v1.1.1 preserves STREAM payload bytes coalesced with the command echo.
- v1.1.2 also synchronizes to a fresh shell prompt before each normal run and
  verifies a second clean prompt after --recover, avoiding stale shell input.
"""
from __future__ import annotations
import argparse, sys, time

BAUD=115200
ECHO=b"STREAMTEST RUN\r\n"
TX_EXPECT=bytes([0x00,0x01,0x0A,0x0D,0x7F,0x80,0xFF])
RX_SEND=bytes([0x00,0x0D,0x0A,0xFF])
PROMPT=b"cepr> "

def read_until_split(ser,token,timeout):
    """Return (through_token, bytes_after_token_already_read).

    Serial drivers may coalesce the shell echo and the immediately following
    raw STREAM bytes into one read.  Never throw away the suffix.
    """
    deadline=time.monotonic()+timeout; out=bytearray()
    while time.monotonic()<deadline:
        b=ser.read(ser.in_waiting or 1)
        if b:
            out.extend(b)
            pos=out.find(token)
            if pos>=0:
                end=pos+len(token)
                return bytes(out[:end]),bytes(out[end:])
    raise TimeoutError(f"timeout waiting for {token!r}; got {bytes(out)!r}")

def read_exact_with_prefix(ser,n,timeout,prefix=b''):
    out=bytearray(prefix)
    if len(out)>n:
        return bytes(out[:n]),bytes(out[n:])
    deadline=time.monotonic()+timeout
    while len(out)<n and time.monotonic()<deadline:
        b=ser.read(n-len(out))
        if b: out.extend(b)
    if len(out)!=n: raise TimeoutError(f"wanted {n} bytes, got {bytes(out)!r}")
    return bytes(out),b''

def read_until(ser,token,timeout,prefix=b''):
    deadline=time.monotonic()+timeout; out=bytearray(prefix)
    while time.monotonic()<deadline:
        if token in out:return bytes(out)
        b=ser.read(ser.in_waiting or 1)
        if b: out.extend(b)
    raise TimeoutError(f"timeout waiting for {token!r}; got {bytes(out)!r}")


def sync_shell(ser,timeout):
    """Force an empty shell command and wait for a fresh prompt.

    This establishes a clean command boundary after reopening the serial port
    or after a recovery sequence. If STREAMTEST is still blocked in raw RECV,
    this intentionally times out and the caller should use --recover instead.
    """
    ser.write(b'\r');ser.flush()
    _through,spill=read_until_split(ser,PROMPT,timeout)
    # No bytes are expected after an idle shell prompt. Give the USB-UART driver
    # a brief chance to deliver a coalesced suffix, then discard stale input.
    time.sleep(.03)
    ser.reset_input_buffer()
    return spill

def main():
    ap=argparse.ArgumentParser(description="CePrUgna STREAM raw-byte physical regression")
    ap.add_argument('port',help='COM4 or /dev/ttyUSB0')
    ap.add_argument('--timeout',type=float,default=5.0)
    ap.add_argument('--recover',action='store_true',help='finish a STREAMTEST invocation left blocked in RECV by the old 1.1.0 helper')
    ns=ap.parse_args()
    try: import serial
    except ImportError:
        print('pyserial is required: python -m pip install pyserial',file=sys.stderr);return 2
    try:
        with serial.Serial(ns.port,BAUD,bytesize=8,parity='N',stopbits=1,timeout=.05,write_timeout=ns.timeout) as ser:
            time.sleep(.1);ser.reset_input_buffer()
            if ns.recover:
                ser.write(RX_SEND);ser.flush()
                tail=read_until(ser,PROMPT,ns.timeout)
                # Prove that the shell is really back at a clean line boundary;
                # this also flushes any stale parser/input state before exit.
                sync_shell(ser,ns.timeout)
                print('RECOVERED STREAMTEST pending RECV')
                print('RX sent :',RX_SEND.hex(' ').upper())
                print('Shell   : synchronized')
                return 0
            try:
                sync_shell(ser,ns.timeout)
            except TimeoutError as e:
                raise TimeoutError('shell prompt not synchronized; if a previous STREAMTEST is blocked in RECV, run with --recover') from e
            ser.write(b'STREAMTEST RUN\r');ser.flush()
            _echo,spill=read_until_split(ser,ECHO,ns.timeout)
            raw,spill=read_exact_with_prefix(ser,len(TX_EXPECT),ns.timeout,spill)
            if raw!=TX_EXPECT:
                print('FAIL TX:',raw.hex(' ').upper());return 1
            ser.write(RX_SEND);ser.flush()
            tail=read_until(ser,PROMPT,ns.timeout,spill)
            if b'ERR ' in tail:
                print('FAIL shell:',tail,file=sys.stderr);return 1
            print('PASS STREAM raw UART')
            print('TX exact:',raw.hex(' ').upper())
            print('RX sent :',RX_SEND.hex(' ').upper())
            return 0
    except Exception as e:
        print('FAIL:',e,file=sys.stderr);return 1

if __name__=='__main__': raise SystemExit(main())
