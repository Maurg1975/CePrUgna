#!/usr/bin/env python3
"""CePrUgna API Catalog v0.1.1 RC1, stdlib-only, read-only scanner."""
import argparse
import collections
import hashlib
import html
import json
import os
from pathlib import Path
import re
import sys
import zipfile

VERSION = '0.1.1 RC1'
SUITE_TAG = '2.5.21'
IDENT = re.compile(r'^[A-Z_][A-Z0-9_]{0,30}$')
TYPES = {'VOID','BYTE','U16','S16','U32','STR'}
PARAM_TYPES = TYPES - {'VOID'}
RELEASE_RE = re.compile(r'^(.*?)_v(\d+)\.(\d+)\.(\d+)(?:_([A-Z0-9]+(?:_[A-Z0-9]+)*))?$', re.I)

class CatalogError(Exception):
    pass


def fail_at(path, line, detail):
    raise CatalogError(f'{path}:{line}: {detail}')


def _ident(token, path, ln, role):
    name = token.upper()
    if not IDENT.fullmatch(name):
        fail_at(path, ln, f'invalid {role} identifier: {token!r}')
    return name


def _lines(data):
    for ln, original in enumerate(data.decode('utf-8-sig').splitlines(), 1):
        stripped = original.split(';', 1)[0].strip()
        if stripped:
            yield ln, stripped.split(), original


def project_info(text, path):
    identity = None
    version = None
    module_format = None
    publics = []
    uses = []
    commands = []
    for ln, terms, raw in _lines(text):
        tag = terms[0].upper()
        if tag in ('LIBRARY','MODULE'):
            if len(terms) != 2 or identity is not None:
                fail_at(path, ln, 'expected one LIBRARY <namespace> or MODULE <name>')
            identity = {'kind':tag, 'namespace':_ident(terms[1],path,ln,'namespace')}
        elif tag == 'VERSION':
            if len(terms) != 4 or version is not None or not all(t.isdecimal() for t in terms[1:]):
                fail_at(path, ln, 'VERSION requires three numbers')
            version = '.'.join(str(int(t)) for t in terms[1:])
        elif tag == 'FORMAT':
            if len(terms) != 2 or terms[1].upper() not in ('CPM5', 'CPM6') or module_format is not None:
                fail_at(path, ln, 'FORMAT CPM5 or FORMAT CPM6 (once)')
            module_format = terms[1].upper()
        elif tag == 'PUBLIC':
            if len(terms) not in (2,3):
                fail_at(path,ln,'PUBLIC <operation> [function]')
            publics.append({'name':_ident(terms[1],path,ln,'public operation'), 'function':_ident(terms[2] if len(terms)==3 else terms[1],path,ln,'public function'), 'project_line':ln})
        elif tag == 'USE':
            if len(terms) < 3:
                fail_at(path,ln,'USE requires a namespace and version requirement')
            uses.append({'namespace':_ident(terms[1],path,ln,'dependency namespace'), 'requirement':' '.join(terms[2:])})
        elif tag == 'COMMAND':
            commands.append({'line':ln,'parts':terms[1:]})
        else:
            fail_at(path,ln,f'unknown project directive {tag}')
    if not identity or not version:
        raise CatalogError(f'{path}: missing LIBRARY/MODULE or VERSION')
    if identity['kind'] == 'LIBRARY' and module_format == 'CPM6':
        raise CatalogError(f'{path}: FORMAT CPM6 applies only to MODULE projects, not reusable libraries')
    if identity['kind'] == 'LIBRARY' and commands:
        raise CatalogError(f'{path}: LIBRARY must not declare COMMAND')
    if identity['kind'] == 'LIBRARY':
        seen = set()
        for item in publics:
            if item['name'] in seen:
                fail_at(path,item['project_line'],f'duplicate PUBLIC operation {item["name"]}')
            seen.add(item['name'])
        seen = set()
        for item in uses:
            if item['namespace'] == identity['namespace']:
                raise CatalogError(f'{path}: library imports itself: {item["namespace"]}')
            if item['namespace'] in seen:
                raise CatalogError(f'{path}: duplicate USE {item["namespace"]}')
            seen.add(item['namespace'])
    return {**identity,'version':version,'format':module_format or 'CPM5','uses':uses,'publics':publics}


def parse_signature(terms, path, ln):
    if not terms:
        fail_at(path, ln, 'DEFINE requires a function name')
    name = _ident(terms[0],path,ln,'function')
    rest = [s.upper() for s in terms[1:]]
    ret = 'VOID'
    if rest and rest[0] == 'SIGNATURE' and len(rest)>1 and rest[1] in ('RETURNS','PARAMS'):
        rest=rest[1:]
        if rest and rest[0] == 'RETURNS':
            if len(rest)<2 or rest[1] not in TYPES:
                fail_at(path,ln,'SIGNATURE RETURNS requires a supported return type')
            ret=rest[1]; rest=rest[2:]
        if rest:
            if rest[0]!='PARAMS':
                fail_at(path,ln,'SIGNATURE syntax requires PARAMS')
            rest=rest[1:]
    elif rest and rest[0] in TYPES:
        ret=rest[0]; rest=rest[1:]
    if len(rest)%2:
        fail_at(path,ln,f'malformed parameters of {name}: expected name/type pairs')
    params=[]; seen=set()
    for i in range(0,len(rest),2):
        pn=_ident(rest[i],path,ln,'parameter')
        typ=rest[i+1]
        if typ not in PARAM_TYPES:
            fail_at(path,ln,f'unsupported parameter type {typ} in {name}')
        if pn in seen:
            fail_at(path,ln,f'duplicate parameter {pn} in {name}')
        params.append({'name':pn,'type':typ})
        seen.add(pn)
    return name,ret,params


def source_functions(data,path):
    funcs={}
    for ln, terms, raw in _lines(data):
        if terms[0].upper()=='DEFINE':
            sig=terms[1:]
        elif len(terms)>=3 and terms[0].upper()=='FUNC' and terms[1].upper()=='DEFINE':
            sig=terms[2:]
        else:
            continue
        name,ret,params = parse_signature(sig,path,ln)
        if name in funcs:
            fail_at(path,ln,f'duplicate function {name}')
        funcs[name]={'name':name,'returns':ret,'params':params,'source_line':ln}
    return funcs


def _scan_blobs(records, devname):
    out=[]
    paths=sorted(n for n in records if '/09_LIBRARIES/' in '/'+n and n.endswith('.project'))
    for project in paths:
        # Only libraries shipped in the top-level 09_LIBRARIES tree.
        if not project.startswith('09_LIBRARIES/'):
            continue
        info=project_info(records[project],project)
        if info['kind']!='LIBRARY':
            continue
        source=project[:-len('.project')]+'.cepr'
        if source not in records and project.endswith('_LIB.project'):
            source = project[:-len('_LIB.project')]+'.cepr'
        if source not in records:
            raise CatalogError(f'{project}: missing corresponding .cepr source {source}')
        functions=source_functions(records[source],source)
        dirname=project.split('/')[1]
        match=RELEASE_RE.match(dirname)
        phase=match.group(5).upper() if match and match.group(5) else 'UNSPECIFIED'
        if match:
            ver=f'{int(match.group(2))}.{int(match.group(3))}.{int(match.group(4))}'
            if ver!=info['version']:
                raise CatalogError(f'{project}: folder version {ver} conflicts with VERSION {info["version"]}')
        exports=[]
        for item in info['publics']:
            name=item['function']
            if name not in functions:
                fail_at(project,item['project_line'],f'PUBLIC {item["name"]} points to missing DEFINE {name}')
            f=functions[name]
            signature=f'{info["namespace"]} {item["name"]}'+(' '+(' '.join(f'{p["name"]} {p["type"]}' for p in f['params'])) if f['params'] else '')+f' -> {f["returns"]}'
            exports.append({'operation':item['name'],'function':name,'returns':f['returns'], 'params':f['params'], 'signature':signature,'project_line':item['project_line'],'source_line':f['source_line']})
        out.append({'namespace':info['namespace'],'version':info['version'],'phase':phase,'project':project,'source':source,'source_sha256':hashlib.sha256(records[source]).hexdigest(),'uses':info['uses'],'exports':exports,'private_function_count':len(functions)-len(set(i['function'] for i in info['publics']))})
    if not out:
        raise CatalogError('No LIBRARY .project declarations found under 09_LIBRARIES/')
    dedup=set()
    for lib in out:
        key=lib['namespace'],lib['version']
        if key in dedup:
            raise CatalogError(f'multiple definitions for {key[0]} {key[1]}')
        dedup.add(key)
    for lib in out:
        lib['latest']=lib['version']==max((x['version'] for x in out if x['namespace']==lib['namespace']),key=version_tuple)
    return sorted(out,key=lambda x:(x['namespace'],version_tuple(x['version'])))


def version_tuple(v):
    return tuple(int(x) for x in v.split('.'))


def suite_records(path):
    """Read CePr sources from an extracted suite root or a suite ZIP."""
    p=Path(path)
    if p.is_dir():
        if not (p/'09_LIBRARIES').is_dir():
            raise CatalogError(f'{p}: no 09_LIBRARIES/ directory found')
        return {f.relative_to(p).as_posix():f.read_bytes() for f in (p/'09_LIBRARIES').rglob('*') if f.is_file() and f.suffix.lower() in ('.project','.cepr')},str(p)
    if p.is_file() and p.suffix.lower()=='.zip':
        try:
            with zipfile.ZipFile(p) as z:
                if z.testzip():
                    raise CatalogError(f'{p}: damaged ZIP member')
                names=z.namelist()
                prefixes=sorted({n[:n.index('09_LIBRARIES/')] for n in names if '09_LIBRARIES/' in n and n.endswith('.project')})
                # The top-level canonical tree takes precedence over frozen test workspaces.
                prefixes=[x for x in prefixes if not any(x!=y and x.startswith(y) for y in prefixes)]
                if len(prefixes)!=1:
                    raise CatalogError(f'{p}: expected one Development 09_LIBRARIES tree, found {len(prefixes)}')
                prefix=prefixes[0]
                return {n[len(prefix):]:z.read(n) for n in names if n.startswith(prefix+'09_LIBRARIES/') and n.endswith(('.project','.cepr'))},str(p)
        except zipfile.BadZipFile as exc:
            raise CatalogError(f'{p}: invalid ZIP: {exc}') from exc
    raise CatalogError(f'{p}: not an extracted Development Suite or ZIP')


def discover(explicit):
    if explicit:
        return Path(explicit).expanduser().resolve()
    locations=[]
    here=Path(__file__).resolve().parent
    for base in [Path.cwd(),here,here.parent,here.parent.parent]:
        if base not in locations:
            locations.append(base)
    for base in locations:
        if (base/'09_LIBRARIES').is_dir():
            return base
    for base in locations:
        for sv in ('2.5.13','2.5.12'):
            matches=sorted(f for f in base.glob(f'CePrUgna_Development_Suite_v{sv}_STABLE_CLEAN_SLIM*.zip') if f.is_file())
            if matches: return matches[0]
    raise CatalogError('Development Suite 2.5.13 or 2.5.12 not found. Put its ZIP beside this tool, or pass --suite "path\\to\\Development.zip"')


def build_data(suite):
    records, origin=suite_records(suite)
    libs=_scan_blobs(records,origin)
    return {'schema':'ceprugna.api-catalog.v1','generator':VERSION,'source_suite':Path(origin).name,'scope':'Unified Suite 09_LIBRARIES/*.project and corresponding .cepr', 'libraries':libs, 'summary':{'namespaces':len({x['namespace'] for x in libs}),'library_versions':len(libs),'public_operations_versions':sum(len(x['exports']) for x in libs),'latest_public_operations':sum(len(x['exports']) for x in libs if x['latest'])}}


def markdown(data):
    out=['# CePrUgna Library API Catalog', '',f'Generator: {VERSION} · Source: `{data["source_suite"]}`', '', 'Automatically extracted from `.project` `LIBRARY/PUBLIC/USE` and `.cepr` `DEFINE`. It documents **declared public APIs**, not runtime behavior or tested availability on hardware. No private `DEFINE` is exposed.', '',f'Namespaces: **{data["summary"]["namespaces"]}** · library versions: **{data["summary"]["library_versions"]}** · public operations across versions: **{data["summary"]["public_operations_versions"]}**.', '','## Libraries','', '| Namespace | Version | Phase | Public operations | Latest |','|---|---|---|---:|---|']
    for lib in data['libraries']:
        out.append(f'| {lib["namespace"]} | {lib["version"]} | {lib["phase"]} | {len(lib["exports"])} | {"yes" if lib["latest"] else "older"} |')
    for lib in data['libraries']:
        out.extend(['',f'## {lib["namespace"]} {lib["version"]} ({lib["phase"]})','',f'- Project: `{lib["project"]}`',f'- Source: `{lib["source"]}`',f'- Dependencies: {", ".join(x["namespace"]+" "+x["requirement"] for x in lib["uses"]) if lib["uses"] else "none declared"}',f'- Private functions excluded: {lib["private_function_count"]}', '', '| Public call signature | Implementation | Source line |','|---|---|---:|'])
        for exp in lib['exports']:
            out.append(f'| `{exp["signature"]}` | `{exp["function"]}` | {exp["source_line"]} |')
    out.extend(['','---','*Names and signatures are generated from source; no API semantics have been inferred.*',''])
    return '\n'.join(out)


def browser_html(data):
    elements=[]
    for lib in data['libraries']:
        key=f'{lib["namespace"]} {lib["version"]} {lib["phase"]}'
        entries=''.join('<tr data-query="'+html.escape((key+' '+e['signature']+' '+e['function']).lower(),quote=True)+'"><td><code>'+html.escape(e['signature'])+'</code></td><td><code>'+html.escape(e['function'])+'</code></td><td>'+str(e['source_line'])+'</td></tr>' for e in lib['exports'])
        uses=', '.join(html.escape(x['namespace']+' '+x['requirement']) for x in lib['uses']) or 'None declared'
        elements.append('<section class="library" data-latest="'+('yes' if lib['latest'] else 'no')+'" data-query="'+html.escape((key+' '+' '.join(x['signature'] for x in lib['exports'])).lower(),quote=True)+'"><details'+(' open' if lib['latest'] else '')+'><summary><strong>'+html.escape(lib['namespace'])+'</strong> <span class="version">v'+html.escape(lib['version'])+'</span> <small>'+html.escape(lib['phase'])+'</small> <span class="count">'+str(len(lib['exports']))+' operations</span></summary><div class="detail"><p><b>Project:</b> <code>'+html.escape(lib['project'])+'</code><br><b>Source:</b> <code>'+html.escape(lib['source'])+'</code><br><b>USE:</b> '+uses+'<br><b>Private DEFINE excluded:</b> '+str(lib['private_function_count'])+'</p><div class="scroll"><table><thead><tr><th>Public call signature</th><th>DEFINE function</th><th>Line</th></tr></thead><tbody>'+entries+'</tbody></table></div></div></details></section>')
    content='\n'.join(elements)
    style='''*{box-sizing:border-box}body{margin:0;background:#f7f8fa;color:#1d2530;font:15px/1.55 system-ui,-apple-system,Segoe UI,sans-serif}main{max-width:1130px;margin:0 auto;padding:42px 22px 80px}.top{border-bottom:1px solid #dbe1e8;padding-bottom:20px;margin-bottom:22px}h1{font-size:31px;margin:0 0 8px}p{margin:8px 0;color:#465468}.tools{display:flex;gap:14px;align-items:center;flex-wrap:wrap;margin-bottom:22px}.tools input{width:min(450px,100%);flex:1;padding:11px 14px;border:1px solid #b8c3d0;border-radius:9px;font:inherit}.tools label{display:flex;gap:7px;align-items:center}.library{margin:12px 0;background:white;border:1px solid #dce3eb;border-radius:12px;box-shadow:0 1px 3px #14203308}details summary{list-style:none;display:flex;gap:12px;align-items:center;cursor:pointer;padding:15px 18px}details summary::-webkit-details-marker{display:none}summary strong{font-size:18px;color:#123b62}.version,small{background:#eef2f7;color:#365068;border-radius:6px;padding:2px 7px}.count{margin-left:auto;color:#536273;font-size:13px}.detail{padding:0 18px 18px}.scroll{overflow:auto}table{width:100%;border-collapse:collapse;text-align:left}th,td{padding:8px 12px;border-bottom:1px solid #edf0f4;vertical-align:top}th{font-size:12px;color:#576375;background:#f8fafc;white-space:nowrap}code{font:13px/1.5 Consolas,ui-monospace,monospace;overflow-wrap:anywhere}.foot{font-size:13px;margin-top:24px;color:#627080}.muted{color:#647184}#empty{display:none;font-weight:600}a{color:#12507c}@media(prefers-color-scheme:dark){body{background:#141922;color:#e8edf5}.library{background:#1f2632;border-color:#364354}p{color:#c1cad7}.top{border-color:#354052}.tools input{background:#1c2430;color:#f0f4fb;border-color:#4b5b6b}summary strong{color:#aed9ff}.version,small{background:#2c4056;color:#cce3f5}.count,.foot,.muted{color:#b0becc}td,th{border-color:#303b49}th{background:#273240;color:#c4d0dc}}'''
    script='''const q=document.getElementById('q'),older=document.getElementById('older'),sections=[...document.querySelectorAll('.library')];function filter(){const term=q.value.toLowerCase().trim();let shown=0;for(const section of sections){const old=!older.checked&&section.dataset.latest!=='yes';const match=section.dataset.query.includes(term);section.hidden=old||!match;if(!section.hidden){shown++;if(term)section.querySelector('details').open=true}}document.getElementById('count').textContent=shown+' library versions displayed';document.getElementById('empty').style.display=shown?'none':'block'}q.addEventListener('input',filter);older.addEventListener('change',filter);filter();'''
    title='CePrUgna API Catalog '+VERSION
    return '<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>'+html.escape(title)+'</title><style>'+style+'</style></head><body><main><div class="top"><h1>CePrUgna Library API Catalog</h1><p>Generated from <code>'+html.escape(data['source_suite'])+'</code> — '+str(data['summary']['namespaces'])+' namespaces · '+str(data['summary']['public_operations_versions'])+' public exports across versions</p><p class="muted">Only APIs declared by source code are listed; this is not a hardware execution test. Private functions are excluded.</p></div><div class="tools"><input id="q" type="search" placeholder="Search namespace, operation, type…" aria-label="Search library APIs"><label><input id="older" type="checkbox">Show older versions</label><span id="count" class="muted"></span></div><p id="empty">No matching library APIs.</p>'+content+'<p class="foot">Read-only, offline. Source positions refer to paths inside the Development Suite. Generator '+VERSION+'.</p></main><script>'+script+'</script></body></html>'


def find_library(data, identifier):
    ns,sep,version=identifier.upper().partition('@')
    libraries=[lib for lib in data['libraries'] if lib['namespace']==ns and (not sep or lib['version']==version)]
    if not libraries:
        raise CatalogError(f'No library {identifier!r}; run list to see available names')
    return max(libraries,key=lambda x:version_tuple(x['version']))


def run(args):
    src=discover(args.suite)
    data=build_data(src)
    if args.action=='list':
        for lib in data['libraries']:
            print(f'{lib["namespace"]:12} {lib["version"]:8} {lib["phase"]:11} {len(lib["exports"]):3} public  {"latest" if lib["latest"] else "older"}')
    elif args.action=='show':
        if not args.namespace:
            raise CatalogError('show requires a namespace, e.g. show FILE or show FILE READ')
        lib=find_library(data,args.namespace)
        print(f'{lib["namespace"]} v{lib["version"]} ({lib["phase"]})')
        print(f'  project: {lib["project"]}')
        print(f'  source:  {lib["source"]}')
        if args.operation:
            public=next((x for x in lib['exports'] if x['operation']==args.operation.upper()),None)
            if not public:
                raise CatalogError(f'{lib["namespace"]} {args.operation}: no PUBLIC operation')
            print(f'  {public["signature"]}\n  implementation: {public["function"]}  source line: {public["source_line"]}')
        else:
            for item in lib['exports']:
                print('  '+item['signature'])
    elif args.action=='check':
        s=data['summary']
        print(f'PASS: {s["library_versions"]} library versions, {s["namespaces"]} namespaces, {s["public_operations_versions"]} public exports; all PUBLIC targets resolve to source DEFINE')
    elif args.action=='build':
        dest=Path(args.output).expanduser().resolve()
        dest.mkdir(parents=True,exist_ok=True)
        payload={'API_CATALOG.json':json.dumps(data,indent=2,ensure_ascii=False)+'\n','API_CATALOG.md':markdown(data),'API_CATALOG.html':browser_html(data)}
        for name,content in payload.items():
            (dest/name).write_text(content,encoding='utf-8')
        s=data['summary']
        print(f'PASS: {s["namespaces"]} namespaces, {s["library_versions"]} versions, {s["public_operations_versions"]} exported operations')
        for filename in payload:
            print(f'  {dest/filename}')
    return 0


def main(argv=None):
    parser=argparse.ArgumentParser(description='Read-only CePrUgna .project/.cepr API catalog')
    parser.add_argument('action',choices=['build','list','show','check'],nargs='?',default='build')
    parser.add_argument('namespace',nargs='?',help='LIBRARY or LIBRARY@x.y.z (show)')
    parser.add_argument('operation',nargs='?',help='PUBLIC operation name (show)')
    parser.add_argument('--suite',help='Development Suite .zip or extracted root (auto-detected if omitted)')
    parser.add_argument('--output',default='API_CATALOG_RESULTS',help='output folder for build')
    args=parser.parse_args(argv)
    try:
        return run(args)
    except (CatalogError, UnicodeError, PermissionError, OSError) as exc:
        print('ERROR: '+str(exc),file=sys.stderr)
        return 2


if __name__=='__main__':
    sys.exit(main())
