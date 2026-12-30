"""Verify the extracted release without changing the user archive."""
from pathlib import Path
import base64,hashlib,html,json,re
import xml.etree.ElementTree as ET
here=Path(__file__).resolve().parent
root=here.parent
def digest(b):return hashlib.sha256(b).hexdigest()
def check(value,why):
    if not value:raise SystemExit('FAIL '+why)
def read(p):return (here/p).read_text(encoding='utf-8')
def verify_uart(ui,rel):
    selector=re.search(r'<select id="transport">(.*?)</select>',ui,re.S)
    check(selector and re.findall(r'<option value="([^"]+)"',selector[1])==['virtual','uart'],'connection options')
    check('tcp_bridge.py' not in ui and 'new WebSocket(' not in ui,'standalone client')
    board=here/rel['hardware']['project']
    design=ET.parse(board)
    check(design.find('Device').get('pn')=='GW2AR-LV18QN88C8/I7','Tang Nano 20K device')
    files=[f.get('path') for f in design.findall('FileList/File') if f.get('enable')=='1']
    expected={'rtl/'+p.name for p in (board.parent/'rtl').glob('*.v')} | {'uart.cst','uart.sdc'}
    check(len(files)==len(expected)==16 and set(files)==expected and
          'rtl/tangnano20k_uart_top.v' in files,'UART project inputs')
    pins=re.findall(r'IO_LOC\s+"([^"]+)"\s+(\d+)',read(board.parent/'uart.cst'))
    check(sorted(pins)==[('Clock','4'),('KEY_S2','87'),('LED0','15'),('UART_RX','70'),('UART_TX','69')],'UART pins')
    check((board.parent/'tests/SDRAMCHECK_v0.1.0_RC1.bin').read_bytes()==
          (here/'08_APPLICATIONS/SDRAMCHECK_v0.1.0_STABLE/SDRAMCHECK_v0.1.0_RC1.bin').read_bytes(),'SDRAMCHECK')
    print('PASS Virtual + USB, Gowin UART project, pins and diagnostic')
def verify():
    hashes=read('SHA256SUMS.txt').splitlines()
    for line in hashes:
        expected,name=line.split('  ',1)
        p=root/name
        check(p.is_file() and digest(p.read_bytes())==expected,name)
    print('PASS SHA-256',len(hashes))
    rel=json.loads(read('RELEASE_MANIFEST.json'))
    for name,value in {**rel['accepted_files'],**rel.get('translated_ui',{})}.items():
        check(digest((here/name).read_bytes())==value,name)
    client=(root/'CePrUgna.html').read_bytes()
    check(digest(client)==rel['runtime']['sha256'],'client')
    ui=client.decode()
    check(rel['release'] in ui.split('</title>',1)[0] and rel['release'] in read('WEB/manifest.webmanifest'),'release labels')
    verify_uart(ui,rel)
    check(not re.search(r'<script src=|<img [^>]*src="(?!data:)|<link [^>]*href="(?!data:)',ui),'local resources')
    check('id="pvFull"' not in ui and 'id="pvStart"' in ui and 'id="drawer"' in ui,'unique client')
    embedded=json.loads(re.search(r'const binaries=(.*?);\n',ui)[1])
    catalog=json.loads(read('catalog_sources.json'))
    modules=json.loads(read('WEB/bundled_modules.js').split('const modules=',1)[1].split(';root.CePrBundledModules',1)[0])
    sources={m['name']:m for m in catalog['modules']}
    check(len(modules)==len(sources)==rel['runtime']['modules']==35 and
          len(catalog['images'])==rel['runtime']['images']==2,'catalog')
    paths=dict(catalog['images'])
    for item in modules:
        source=sources[item['name']]
        paths[item['path']]=source['source']
        check(all(item.get(k)==v for k,v in source.items() if k!='source'),item['name']+' metadata')
        check((here/source['source']).stat().st_size==item['size'],item['name']+' size')
        check(rel['runtime_sha256'][item['path']]==item['sha256'],item['name'])
    for name,value in rel['standalone_modules'].items():
        check(rel['runtime_sha256'].get('bundled/'+name)==value,name+' standalone')
    check(embedded.keys()==paths.keys()==rel['runtime_sha256'].keys(),'embedded binaries')
    for name,src in paths.items():
        b=base64.b64decode(embedded[name],validate=True)
        check(b==(here/'WEB'/name).read_bytes()==(here/src).read_bytes() and digest(b)==rel['runtime_sha256'][name],src)
    print('PASS 35 modules + 2 boot images (English HELLO included)')
    page=read('WEB/licenze.html').split('<main>')[1].split('</main>')[0]
    check(page in ui and (root/'LICENSE').read_bytes()==(here/'LICENSE').read_bytes(),'licences')
    for n in ('LICENSE','NOTICE','02_HARDWARE/NOTICE.txt','WEB/ATTRIBUZIONE_MUSICA.txt','11_BUILD/port/Apache.txt','LICENSES/MIT.txt','LICENSES/LicenseRef-CePrUgna-Brand.txt','LICENSES/CC-BY-4.0.txt','LICENSES/CERN-OHL-P-2.0.txt'):
        check(html.escape(read(n).strip()) in page,n)
    print('PASS notices and licences')
    print('PASS',rel['release'])
if __name__=='__main__':verify()
