import hashlib, http.client, ssl, tempfile, threading, unittest
from pathlib import Path
import mobile_server as m
from mobile import live_assets

class ServerTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls): cls.assets=live_assets()
    def run_server(self, cert=None,key=None,ca=None,client=None):
        server=m.make_server('127.0.0.1',0,self.assets,client,cert,key)
        worker=threading.Thread(target=server.serve_forever,daemon=True); worker.start()
        self.addCleanup(worker.join,2); self.addCleanup(server.server_close); self.addCleanup(server.shutdown)
        if cert: return http.client.HTTPSConnection('127.0.0.1',server.server_port,context=ssl.create_default_context(cafile=str(ca)),timeout=5)
        return http.client.HTTPConnection('127.0.0.1',server.server_port,timeout=5)
    def request(self,c,path,method='GET'):
        c.request(method,path); r=c.getresponse(); return r.status,r.read(),r.getheader('Content-Type')
    def test_http_all_assets(self):
        c=self.run_server(); self.addCleanup(c.close)
        self.assertEqual(len(self.assets),97)
        for name,(data,mime) in self.assets.items():
            with self.subTest(name=name): self.assertEqual(self.request(c,'/'+name),(200,data,mime))
        self.assertEqual(self.request(c,'/')[1],self.assets['launch.html'][0])
        self.assertEqual(self.request(c,'/sw.js','HEAD')[0:2],(200,b''))
    def test_no_private_files(self):
        c=self.run_server(); self.addCleanup(c.close)
        for path in ['/../mobile_server.py','/%2e%2e/mobile_server.py','/tls-local/server-key.pem','/bundled/','/SHA256SUMS.txt','/06_WEB/CURRENT_BROWSER/bridge_server.py','/08_APPLICATIONS/FILES/FILES.bin','/bundled/UNKNOWN.bin','/virtual_images/UNKNOWN.bin','/ws']:
            with self.subTest(path=path): self.assertEqual(self.request(c,path)[0],404)
        self.assertEqual(self.request(c,'/index.html','POST')[0],501)
    def test_client_restriction(self):
        c=self.run_server(client='127.0.0.2'); self.addCleanup(c.close)
        self.assertEqual(self.request(c,'/')[0],403)
    def test_tls_all_assets(self):
        with tempfile.TemporaryDirectory() as tmp:
            folder=Path(tmp)/'tls'; fingerprint=m.create_tls('127.0.0.1',folder)
            self.assertEqual(hashlib.sha256((folder/'CePrUgna_TEST_CA.cer').read_bytes()).hexdigest(),fingerprint)
            self.assertEqual(set(x.name for x in folder.iterdir()),{'CePrUgna_TEST_CA.cer','ca.pem','server.pem','server-key.pem'})
            c=self.run_server(folder/'server.pem',folder/'server-key.pem',folder/'ca.pem'); self.addCleanup(c.close)
            for name,(data,mime) in self.assets.items():
                with self.subTest(name=name): self.assertEqual(self.request(c,'/'+name),(200,data,mime))
    def test_private_addresses(self):
        for ip in ('192.168.1.2','10.0.0.1','172.16.0.1','127.0.0.1'): self.assertEqual(m.local_ip(ip),ip)
        for ip in ('8.8.8.8','0.0.0.0','169.254.0.1'):
            with self.assertRaises(ValueError): m.local_ip(ip)
if __name__=='__main__': unittest.main(verbosity=2)
