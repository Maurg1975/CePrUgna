#!/usr/bin/env python3
"""Send the CePrUgna standalone UART BREAK sequence.

Sequence on RX: >= guard silence, 3 or more consecutive ESC bytes, >= guard silence.
Default guard is 600 ms, intentionally above the 500 ms hardware threshold.
Close PuTTY/other programs that hold the serial port before using this tool.
"""
from __future__ import annotations
import argparse
import sys
import time

BAUD = 115200


def main() -> int:
    ap = argparse.ArgumentParser(description='Send CePrUgna UART BREAK (3+ ESC with guard silence)')
    ap.add_argument('port', help='serial port, e.g. COM4 or /dev/ttyUSB0')
    ap.add_argument('--esc-count', type=int, default=3,
                    help='number of consecutive ESC bytes to send (default: 3; minimum: 3)')
    ap.add_argument('--guard-ms', type=float, default=600.0,
                    help='silence before/after ESC burst (default: 600 ms; hardware threshold is 500 ms)')
    ap.add_argument('--read-ms', type=float, default=1500.0,
                    help='read target output after BREAK (default: 1500 ms)')
    ns = ap.parse_args()
    if ns.esc_count < 3:
        ap.error('--esc-count must be >= 3')
    if ns.guard_ms < 500:
        ap.error('--guard-ms must be >= 500')
    if ns.read_ms < 0:
        ap.error('--read-ms cannot be negative')

    try:
        import serial
    except ImportError:
        print('pyserial is required: python -m pip install pyserial', file=sys.stderr)
        return 2

    guard = ns.guard_ms / 1000.0
    deadline_span = ns.read_ms / 1000.0
    try:
        with serial.Serial(ns.port, BAUD, bytesize=8, parity='N', stopbits=1,
                           timeout=0.05, write_timeout=2.0) as ser:
            # Do not transmit anything while establishing the leading guard interval.
            time.sleep(guard)
            ser.write(b'\x1b' * ns.esc_count)
            ser.flush()
            time.sleep(guard)

            deadline = time.monotonic() + deadline_span
            out = bytearray()
            while time.monotonic() < deadline:
                chunk = ser.read(ser.in_waiting or 1)
                if chunk:
                    out.extend(chunk)
            if out:
                sys.stdout.buffer.write(out)
                sys.stdout.buffer.flush()
            return 0
    except Exception as e:
        print(f'serial error: {e}', file=sys.stderr)
        return 1


if __name__ == '__main__':
    raise SystemExit(main())
