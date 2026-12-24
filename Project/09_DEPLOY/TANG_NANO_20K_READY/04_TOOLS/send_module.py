#!/usr/bin/env python3
"""Install a CePrUgna OS module through the shell LOAD handshake.

The utility intentionally waits for the target's ``SEND HEX`` response before
transmitting the hexadecimal payload.  This avoids the RX overrun race that can
occur when a complete LOAD+payload text file is pasted into a terminal at once.
"""
from __future__ import annotations

import argparse
import sys
import time
from pathlib import Path

BAUD = 115200
PROMPT = b"cepr> "
SEND_HEX = b"SEND HEX\r\n"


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


def write_stdout(data: bytes) -> None:
    if data:
        sys.stdout.buffer.write(data)
        sys.stdout.buffer.flush()


def main() -> int:
    ap = argparse.ArgumentParser(
        description="CePrUgna OS module uploader (LOAD / SEND HEX handshake)"
    )
    ap.add_argument("port", help="serial port, e.g. COM4 or /dev/ttyUSB0")
    ap.add_argument("module", type=Path, help="CePrUgna OS module .bin")
    ap.add_argument("--timeout", type=float, default=8.0,
                    help="protocol timeout in seconds (default: 8)")
    ap.add_argument("--chunk", type=int, default=64,
                    help="hex characters per transmitted chunk (default: 64)")
    ap.add_argument("--pause-ms", type=float, default=1.0,
                    help="pause between chunks in milliseconds (default: 1.0)")
    ns = ap.parse_args()

    if ns.chunk < 2:
        ap.error("--chunk must be at least 2")
    if ns.pause_ms < 0:
        ap.error("--pause-ms cannot be negative")

    try:
        import serial
    except ImportError:
        print("pyserial is required: python -m pip install pyserial", file=sys.stderr)
        return 2

    payload = ns.module.read_bytes()
    if not payload:
        print("error: empty module", file=sys.stderr)
        return 2
    if len(payload) > 0xFFFF:
        print("error: module length exceeds LOAD's 16-bit length field", file=sys.stderr)
        return 2

    checksum = sum16(payload)
    command = f"LOAD {len(payload)} 0x{checksum:04X}\r".encode("ascii")
    hex_payload = payload.hex().upper().encode("ascii")

    try:
        with serial.Serial(ns.port, BAUD, bytesize=8, parity="N", stopbits=1,
                           timeout=0.05, write_timeout=ns.timeout) as ser:
            time.sleep(0.10)
            ser.reset_input_buffer()

            print(f"CePrUgna module: {ns.module.name}")
            print(f"{len(payload)} bytes, SUM16=0x{checksum:04X}")
            print("Requesting LOAD...")
            ser.write(command)
            ser.flush()

            first = read_until_token(ser, SEND_HEX, ns.timeout)
            write_stdout(first)
            if b"ERR " in first:
                return 1

            print("Handshake received; sending payload...")
            delay = ns.pause_ms / 1000.0
            for off in range(0, len(hex_payload), ns.chunk):
                ser.write(hex_payload[off:off + ns.chunk])
                ser.flush()
                if delay:
                    time.sleep(delay)
            ser.write(b"\r")
            ser.flush()

            final = read_until_token(ser, PROMPT, ns.timeout)
            write_stdout(final)
            if b"ERR " in final or b"NOT LOADED" in final:
                return 1
            if b"LOADED" not in final:
                print("warning: prompt returned without an explicit LOADED response",
                      file=sys.stderr)
                return 1

            print("Module installed. Close this utility and reopen your terminal if desired.")
            return 0
    except TimeoutError as e:
        print(f"protocol error: {e}", file=sys.stderr)
        return 1
    except Exception as e:
        print(f"serial error: {e}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    raise SystemExit(main())
