#!/usr/bin/env python3
"""Upload/run a CePrUgna R4A32 stable-map application and optionally become its terminal."""
from __future__ import annotations
import argparse
import os
import struct
import sys
import time
from pathlib import Path

MAGIC = b"CPR4"
BAUD = 115200
APP_BASE = 0x00010000
APP_MAX = 0xF000
ESCAPE = b"\x1d"  # Ctrl+]


def sum16(data: bytes) -> int:
    return sum(data) & 0xFFFF


def read_until_token(ser, token: bytes, timeout: float) -> bytes:
    deadline = time.monotonic() + timeout
    buf = bytearray()
    while time.monotonic() < deadline:
        chunk = ser.read(ser.in_waiting or 1)
        if chunk:
            buf.extend(chunk)
            if token in buf:
                return bytes(buf)
    raise TimeoutError(f"timeout waiting for {token!r}; received {bytes(buf)!r}")


def tail_after(data: bytes, token: bytes) -> bytes:
    i = data.find(token)
    return b"" if i < 0 else data[i + len(token):]


def write_stdout(data: bytes) -> None:
    if not data:
        return
    sys.stdout.buffer.write(data)
    sys.stdout.buffer.flush()


def terminal_bridge(ser, initial: bytes = b"") -> None:
    """Bidirectional terminal on the already-open serial port. Ctrl+] exits."""
    write_stdout(initial)
    print("\n[CePrUgna terminal: Ctrl+] to exit]", flush=True)

    if os.name == "nt":
        import msvcrt
        while True:
            n = ser.in_waiting
            if n:
                write_stdout(ser.read(n))
            if msvcrt.kbhit():
                ch = msvcrt.getch()
                if ch == ESCAPE:
                    break
                # Consume Windows extended-key second byte; do not send it.
                if ch in (b"\x00", b"\xe0"):
                    if msvcrt.kbhit():
                        msvcrt.getch()
                    continue
                ser.write(ch)
                ser.flush()
            time.sleep(0.002)
        return

    import select
    import termios
    import tty
    fd = sys.stdin.fileno()
    old = None
    try:
        if sys.stdin.isatty():
            old = termios.tcgetattr(fd)
            tty.setraw(fd)
        while True:
            n = ser.in_waiting
            if n:
                write_stdout(ser.read(n))
            r, _, _ = select.select([sys.stdin], [], [], 0.02)
            if r:
                ch = os.read(fd, 1)
                if not ch or ch == ESCAPE:
                    break
                ser.write(ch)
                ser.flush()
    finally:
        if old is not None:
            termios.tcsetattr(fd, termios.TCSADRAIN, old)


def run_loaded(ser, timeout: float, terminal: bool) -> int:
    # Drain old loader text; then request execution while this process already
    # owns the COM port, so no first application bytes can be lost.
    while ser.in_waiting:
        write_stdout(ser.read(ser.in_waiting))
    ser.write(b"R")
    ser.flush()
    response = read_until_token(ser, b"RUN\r\n", timeout)
    if b"ERR NOIMG\r\n" in response:
        write_stdout(response)
        return 1
    trailing = tail_after(response, b"RUN\r\n")
    print(f"Execution transferred to 0x{APP_BASE:08X}.")
    if terminal:
        terminal_bridge(ser, trailing)
    else:
        write_stdout(trailing)
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description="CePrUgna R4A32 stable-map serial uploader/terminal")
    ap.add_argument("port", help="serial port, e.g. COM4 or /dev/ttyUSB0")
    ap.add_argument("binary", nargs="?", type=Path, help="application segment assembled for base 0x00010000")
    ap.add_argument("--timeout", type=float, default=5.0, help="protocol timeout in seconds")
    ap.add_argument("--hold", action="store_true", help="upload but do not run; target waits for R (useful before opening PuTTY)")
    ap.add_argument("--run-only", action="store_true", help="run the valid image already preserved in target RAM")
    ap.add_argument("--no-terminal", action="store_true", help="run but do not stay as bidirectional terminal")
    ns = ap.parse_args()

    if ns.run_only and ns.binary is not None:
        ap.error("--run-only does not take a binary")
    if not ns.run_only and ns.binary is None:
        ap.error("binary is required unless --run-only is used")

    try:
        import serial
    except ImportError:
        print("pyserial is required: python -m pip install pyserial", file=sys.stderr)
        return 2

    payload = None
    if not ns.run_only:
        payload = ns.binary.read_bytes()
        if not payload:
            print("error: empty application image", file=sys.stderr)
            return 2
        if len(payload) > APP_MAX:
            print(f"error: image is {len(payload)} bytes; maximum is {APP_MAX} (0x{APP_MAX:04X})", file=sys.stderr)
            return 2

    try:
        with serial.Serial(ns.port, BAUD, bytesize=8, parity="N", stopbits=1,
                           timeout=0.05, write_timeout=ns.timeout) as ser:
            time.sleep(0.10)
            ser.reset_input_buffer()

            if ns.run_only:
                return run_loaded(ser, ns.timeout, not ns.no_terminal)

            checksum = sum16(payload)
            header = MAGIC + struct.pack("<HH", len(payload), checksum)
            print(f"CePrUgna upload -> 0x{APP_BASE:08X}: {len(payload)} bytes, SUM16=0x{checksum:04X}")
            print("If an application is currently running, press S2 once, then retry.")

            ser.write(header)
            ser.flush()
            response = read_until_token(ser, b"GO\r\n", ns.timeout)
            if b"ERR " in response:
                write_stdout(response)
                return 1

            ser.write(payload)
            ser.flush()
            response = read_until_token(ser, b"LOADED\r\n", ns.timeout)
            if b"ERR " in response:
                write_stdout(response)
                return 1
            print("Loader: checksum OK; image is resident and marked valid.")

            if ns.hold:
                print("Target is HOLDING before execution.")
                print("You can now close this program, open PuTTY on the same COM at 115200 8N1, and press R.")
                return 0

            return run_loaded(ser, ns.timeout, not ns.no_terminal)
    except TimeoutError as e:
        print(f"protocol error: {e}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    raise SystemExit(main())
