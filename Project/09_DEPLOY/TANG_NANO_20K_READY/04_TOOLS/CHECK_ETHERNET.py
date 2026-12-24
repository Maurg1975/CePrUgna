#!/usr/bin/env python3
"""Check the W5500 TCP listener (no OS upload, no browser)."""
import argparse, socket, sys

def main():
    ap=argparse.ArgumentParser(description='Probe CePrUgna TCP reachability')
    ap.add_argument('--host',default='192.168.1.250')
    ap.add_argument('--port',type=int,default=5052)
    ap.add_argument('--timeout',type=float,default=4.0)
    args=ap.parse_args()
    try:
        with socket.create_connection((args.host,args.port),timeout=args.timeout):
            print(f'TCP PASS: {args.host}:{args.port} accepts a connection.')
            print('This checks connectivity only, not OS, Shell or LINK correctness.')
            return 0
    except OSError as exc:
        print(f'TCP FAIL: {args.host}:{args.port}: {type(exc).__name__}: {exc}')
        print('Check current FPGA bitstream, W5500 SPI/power, IP/subnet and open sessions.')
        return 1
if __name__=='__main__':sys.exit(main())
