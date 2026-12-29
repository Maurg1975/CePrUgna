"""Generate the offline licence page and the fragment used by client."""
from pathlib import Path
from html import escape
root=Path(__file__).resolve().parents[1]
def text(n):
    return (root/n).read_text(encoding="utf-8").strip()
def notices():
    items=[
        ("NOTICE · Project credits","NOTICE"),
        ("Apache License 2.0 · CePrUgna software","LICENSE"),
        ("CERN-OHL-P 2.0 · Hardware notice","02_HARDWARE/NOTICE.txt"),
        ("CERN Open Hardware Licence 2.0 · Permissive","LICENSES/CERN-OHL-P-2.0.txt"),
        ("CC BY 4.0 · Documentation and musical material","LICENSES/CC-BY-4.0.txt"),
        ("Apache 2.0 · fake-indexeddb 6.2.4 · Jeremy Scheff","11_BUILD/port/Apache.txt"),
        ("MIT · @noble/hashes 1.8.0","LICENSES/MIT.txt"),
        ("Name, logo and mascot · Specific permissions (Italian original)","LICENSES/LicenseRef-CePrUgna-Brand.txt")]
    rows=''.join('<details><summary>'+escape(title)+'</summary><pre tabindex="0">'+escape(text(file))+'</pre></details>\n' for title,file in items)
    return '''<div class="cpRights" lang="en">
<p class="cpEdition">CEPRUGNA &nbsp; / &nbsp; UNIFIED 3.8.0 STABLE</p>
<h2>Use and distribution</h2>
<p>The original CePrUgna software is available under <b>Apache 2.0</b>. You may use, modify and redistribute it, including for commercial purposes. Keep the license and applicable notices, and mark any files you change.</p>
<dl>
<dt>Hardware · CERN-OHL-P 2.0</dt><dd>This covers the FPGA design, RTL and constraints. The firmware uses Apache 2.0.</dd>
<dt>Documentation · CC BY 4.0</dt><dd>Credit the CePrUgna Project, identify the source and license, and describe your changes. Sample programs use Apache 2.0.</dd>
<dt>Name and mascot</dt><dd>You may distribute the artwork in unmodified copies. Use distinct branding for your own edition. See the specific permissions below.</dd>
<dt>MusicDemo Christmas · CC BY 4.0</dt><dd>'''+escape(text("WEB/ATTRIBUZIONE_MUSICA.txt"))+''' The player code uses Apache 2.0.</dd>
<dt>Client dependencies</dt><dd>fake-indexeddb 6.2.4 by Jeremy Scheff (Apache 2.0) and @noble/hashes 1.8.0 by Paul Miller (MIT). The license texts and notices follow.</dd>
</dl><h2>Full texts and notices</h2>'''+rows+'</div>'
def page():
    return '''<!doctype html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Licenses and credits · CePrUgna 3.8.0 STABLE</title>
<link rel="icon" href="icons/mascot.svg" type="image/svg+xml">
<style>
:root{color-scheme:dark}body{margin:0 auto;max-width:760px;padding:24px clamp(16px,5vw,56px) 64px;background:#0b1015;color:#e3edf3;font:16px/1.55 system-ui,sans-serif}
header{display:flex;align-items:center;gap:12px;padding-bottom:20px;border-bottom:1px solid #293844}
h1{font-size:clamp(23px,4vw,32px);line-height:1.2;margin:0}
@media print{body{color:black;background:white}pre{max-height:none!important}details{break-before:page}}
'''+text("11_BUILD/rights.css")+'</style></head><body><header><img alt="" src="icons/mascot.svg" width="48" height="48"><h1>Licenses and credits</h1></header><main>'+notices()+'</main></body></html>\n'
if __name__=="__main__":
    (root/'WEB/licenze.html').write_bytes(page().encode('utf-8'))
