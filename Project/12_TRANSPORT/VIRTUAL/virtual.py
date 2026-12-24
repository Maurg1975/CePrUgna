#!/usr/bin/env python3
"""Local-only CePrUgna Virtual TCP + unchanged browser bridge."""
import argparse
import select
import socket
import socketserver
import sys
import threading
import webbrowser
from pathlib import Path
from vm.machine import Machine

ROOT = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT.parents[1]/'06_WEB'/'CURRENT_BROWSER'))
import bridge_server as bridge
from bridge_diagnostics import Diagnostics

class VirtualTCP(socketserver.TCPServer):
    allow_reuse_address = True

class Session(socketserver.BaseRequestHandler):
    def handle(self):
        sock = self.request
        sock.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)
        sock.setblocking(False)
        vm = Machine(reference=self.server.reference_cpu)
        pending = bytearray()
        try:
            vm.boot()
            print('VM boot OK; fresh session', flush=True)
            while not self.server.stop.is_set():
                # Backpressure at the socket boundary; no wire bytes discarded.
                readers = [sock] if len(vm.mem.rx) < 262144 else []
                if vm.mem.tx:
                    pending.extend(vm.mem.tx); vm.mem.tx.clear()
                r, w, _ = select.select(readers, [sock] if pending else [], [], 0)
                if r:
                    try: data = sock.recv(16384)
                    except BlockingIOError: data = None
                    if data == b'': break
                    if data: vm.mem.rx.extend(data)
                if w:
                    try: n = sock.send(pending)
                    except BlockingIOError: n = 0
                    del pending[:n]
                if len(pending) >= 262144:
                    self.server.stop.wait(.001); continue
                if not vm.mem.rx and vm.cpu.pc == 0x102a3:
                    # Raw shell blocking input: no instruction-visible clock side effect.
                    self.server.stop.wait(.002); continue
                for _ in range(4096):
                    vm.step()
                    if len(vm.mem.tx) >= 2048: break
                    if not vm.mem.rx and vm.cpu.pc == 0x102a3: break
                # Yield to bridge/browser threads without artificially pacing each instruction.
                self.server.stop.wait(.0001)
        except (OSError, RuntimeError) as exc:
            print(f'VM session ended: {exc}', flush=True)
        finally:
            print(f'VM closed; retired={vm.cpu.retired}', flush=True)

def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--port', type=int, default=8766)
    p.add_argument('--tcp-port', type=int, default=5053)
    p.add_argument('--no-browser', action='store_true')
    p.add_argument('--reference-cpu', action='store_true', help='Use original ISA interpreter for diagnosis')
    args = p.parse_args()
    with VirtualTCP(('127.0.0.1', args.tcp_port), Session) as tcp, bridge.Server(('127.0.0.1', args.port), bridge.Handler) as http:
        tcp.stop = threading.Event()
        tcp.reference_cpu = args.reference_cpu
        http.tcp_host, http.tcp_port = '127.0.0.1', tcp.server_address[1]
        http.diagnostics = Diagnostics(str(ROOT/'logs/bridge.log'))
        worker = threading.Thread(target=tcp.serve_forever, daemon=True)
        worker.start()
        url = f'http://127.0.0.1:{http.server_port}'
        print(f'CePrUgna Unified 2.9.0 NAV RC3 / Virtual — {url}; TCP {http.tcp_port}', flush=True)
        if not args.no_browser: webbrowser.open(url+"/launch.html?backend=virtual")
        try: http.serve_forever()
        except KeyboardInterrupt: pass
        finally:
            tcp.stop.set(); tcp.shutdown(); worker.join(); http.diagnostics.close()

if __name__ == '__main__': main()
