"""Private LAN test server for the unmodified CePrUgna web distribution."""
import argparse
import datetime as dt
import hashlib
import ipaddress
import mimetypes
import socket
import ssl
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from urllib.parse import unquote, urlsplit

ROOT = Path(__file__).resolve().parent
WEB = ROOT / 'web'
LAN = tuple(ipaddress.ip_network(x) for x in ('10.0.0.0/8','172.16.0.0/12','192.168.0.0/16','127.0.0.0/8'))

def local_ip(value):
    addr = ipaddress.IPv4Address(value)
    if not any(addr in net for net in LAN):
        raise ValueError('Use an IPv4 address on your private LAN (or loopback for tests).')
    return str(addr)

def detect_ip():
    with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as sock:
        sock.connect(('192.0.2.1', 9))  # routing lookup only; no payload sent
        return local_ip(sock.getsockname()[0])

def verified_assets(web=WEB):
    assets = {}
    for line in (web / 'SHA256SUMS.txt').read_text(encoding='utf-8').splitlines():
        sha, name = line.split('  ', 1)
        path = (web / name).resolve()
        if not path.is_relative_to(web.resolve()) or name in assets:
            raise ValueError('Invalid manifest entry: '+name)
        data = path.read_bytes()
        if hashlib.sha256(data).hexdigest() != sha:
            raise ValueError('Checksum mismatch: '+name)
        mime = {'.js':'text/javascript', '.webmanifest':'application/manifest+json', '.bin':'application/octet-stream'}.get(path.suffix) or mimetypes.guess_type(name)[0] or 'application/octet-stream'
        assets[name] = (data, mime)
    return assets

def create_tls(ip, folder):
    # The CA private key is deliberately never serialized. Only the server key is stored.
    from cryptography import x509
    from cryptography.hazmat.primitives import hashes, serialization
    from cryptography.hazmat.primitives.asymmetric import rsa
    from cryptography.x509.oid import NameOID, ExtendedKeyUsageOID
    folder.mkdir(parents=True, exist_ok=False)
    now = dt.datetime.now(dt.timezone.utc)
    ca_key = rsa.generate_private_key(public_exponent=65537,key_size=2048)
    key = rsa.generate_private_key(public_exponent=65537,key_size=2048)
    ca_name = x509.Name([x509.NameAttribute(NameOID.COMMON_NAME, 'CePrUgna MOBILE TEST '+now.strftime('%Y%m%d-%H%M%S'))])
    name = x509.Name([x509.NameAttribute(NameOID.COMMON_NAME, ip)])
    def builder(subject,issuer,pub):
        return (x509.CertificateBuilder().subject_name(subject).issuer_name(issuer).public_key(pub)
                .serial_number(x509.random_serial_number()).not_valid_before(now-dt.timedelta(minutes=5))
                .not_valid_after(now+dt.timedelta(days=7)))
    ca = (builder(ca_name,ca_name,ca_key.public_key()).add_extension(x509.BasicConstraints(ca=True,path_length=0),critical=True)
          .add_extension(x509.KeyUsage(False,False,False,False,False,True,True,False,False),critical=True)
          .add_extension(x509.SubjectKeyIdentifier.from_public_key(ca_key.public_key()),critical=False)
          .sign(ca_key,hashes.SHA256()))
    leaf = (builder(name,ca_name,key.public_key()).add_extension(x509.BasicConstraints(ca=False,path_length=None),critical=True)
            .add_extension(x509.SubjectAlternativeName([x509.IPAddress(ipaddress.IPv4Address(ip))]),critical=False)
            .add_extension(x509.KeyUsage(True,False,True,False,False,False,False,False,False),critical=True)
            .add_extension(x509.ExtendedKeyUsage([ExtendedKeyUsageOID.SERVER_AUTH]),critical=False)
            .add_extension(x509.AuthorityKeyIdentifier.from_issuer_public_key(ca_key.public_key()),critical=False)
            .sign(ca_key,hashes.SHA256()))
    del ca_key
    (folder/'CePrUgna_TEST_CA.cer').write_bytes(ca.public_bytes(serialization.Encoding.DER))
    (folder/'ca.pem').write_bytes(ca.public_bytes(serialization.Encoding.PEM))
    (folder/'server.pem').write_bytes(leaf.public_bytes(serialization.Encoding.PEM))
    key_path=folder/'server-key.pem'
    import os
    with os.fdopen(os.open(key_path,os.O_WRONLY|os.O_CREAT|os.O_EXCL,0o600),'wb') as f:
        f.write(key.private_bytes(serialization.Encoding.PEM,serialization.PrivateFormat.PKCS8,serialization.NoEncryption()))
    return ca.fingerprint(hashes.SHA256()).hex()

def handler_factory(assets, allowed_client=None):
    class Handler(BaseHTTPRequestHandler):
        def reply(self, body=True):
            if allowed_client and self.client_address[0] != allowed_client:
                self.send_error(403); return
            if not any(ipaddress.IPv4Address(self.client_address[0]) in net for net in LAN):
                self.send_error(403); return
            p=urlsplit(self.path)
            if p.scheme or p.netloc:
                self.send_error(400); return
            name=unquote(p.path).removeprefix('/') or 'launch.html'
            if name not in assets:
                self.send_error(404); return
            data,mime=assets[name]
            self.send_response(200)
            self.send_header('Content-Type',mime)
            self.send_header('Content-Length',str(len(data)))
            self.send_header('Cache-Control','no-store')
            self.send_header('X-Content-Type-Options','nosniff')
            self.end_headers()
            if body: self.wfile.write(data)
        def do_GET(self): self.reply()
        def do_HEAD(self): self.reply(False)
    return Handler

def make_server(ip,port,assets,client=None,cert=None,key=None):
    server=ThreadingHTTPServer((ip,port),handler_factory(assets,client))
    try:
        if cert:
            ctx=ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER)
            ctx.minimum_version=ssl.TLSVersion.TLSv1_2
            ctx.load_cert_chain(cert,key)
            server.socket=ctx.wrap_socket(server.socket,server_side=True)
        return server
    except BaseException:
        server.server_close(); raise

def main(assets_loader=verified_assets, tls_root=ROOT):
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--bind',help='Private IPv4 address of the PC; automatic by default')
    p.add_argument('--client',help='Optional: only allow this phone IPv4 address')
    p.add_argument('--port',type=int)
    mode=p.add_mutually_exclusive_group()
    mode.add_argument('--https-test',action='store_true',help='Create a temporary local test CA (explicit trust required on phone)')
    mode.add_argument('--cert',type=Path,help='Existing trusted certificate chain in PEM format')
    p.add_argument('--key',type=Path,help='Private key for --cert')
    a=p.parse_args()
    if bool(a.cert)!=bool(a.key): p.error('--cert and --key must be supplied together')
    ip=local_ip(a.bind) if a.bind else detect_ip()
    client=local_ip(a.client) if a.client else None
    assets=assets_loader()
    cert,key=a.cert,a.key
    if a.https_test:
        folder=tls_root/'tls-local'/dt.datetime.now(dt.timezone.utc).strftime('%Y%m%d-%H%M%S-%f')
        try: fingerprint=create_tls(ip,folder)
        except ImportError: p.error('Install cryptography first: python -m pip install cryptography')
        cert,key=folder/'server.pem',folder/'server-key.pem'
        print('Temporary CA (7 days):',folder/'CePrUgna_TEST_CA.cer')
        print('SHA256 fingerprint:',fingerprint)
        print('Only transfer the .cer to the phone. Remove its trust after the test. Never share the server key.')
    port=a.port if a.port is not None else (8443 if cert else 8767)
    with make_server(ip,port,assets,client,cert,key) as server:
        port=server.server_address[1]
        print(f'\n{len(assets)} verified original assets. Open on your phone: {"https" if cert else "http"}://{ip}:{port}/launch.html',flush=True)
        print('Private Wi-Fi only. No router port forwarding. Ctrl+C to stop.',flush=True)
        if not cert: print('HTTP: functional test only; PWA offline not supported over ordinary LAN HTTP.',flush=True)
        try: server.serve_forever()
        except KeyboardInterrupt: pass

if __name__=='__main__':
    try: main()
    except (OSError,ValueError) as e: raise SystemExit('ERROR: '+str(e))
