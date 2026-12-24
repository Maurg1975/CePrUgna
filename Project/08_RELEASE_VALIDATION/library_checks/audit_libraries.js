#!/usr/bin/env node
'use strict';
// Read-only compatibility audit of existing DS/Games packages with a supplied toolchain.
const fs=require('fs'),path=require('path'),crypto=require('crypto');
const [development,ds,games,outArg]=process.argv.slice(2);
if(!outArg)throw Error('Usage: node audit_libraries.js DevelopmentRoot DSRoot GamesRoot OutputDir');
const core=require(path.resolve(development,'02_TOOLCHAIN/editor_core.js'));
const out=path.resolve(outArg);fs.mkdirSync(out,{recursive:true});
const sha=b=>crypto.createHash('sha256').update(b).digest('hex');
function walk(p){return fs.readdirSync(p,{withFileTypes:true}).flatMap(e=>e.isDirectory()?walk(path.join(p,e.name)):[path.join(p,e.name)]).sort();}
const groups=[{name:'ds',root:path.resolve(ds)},{name:'games',root:path.resolve(games)}];
const libs=groups.flatMap(g=>walk(g.root).filter(p=>p.endsWith('.cpl.json')).map(p=>({group:g.name,path:path.relative(g.root,p),data:JSON.parse(fs.readFileSync(p,'utf8')),sha256:sha(fs.readFileSync(p))})));
const originals=core.normalizeLibraries(libs.map(l=>l.data));
const rebuilt=new Map(),libraryRows=[],moduleRows=[];
for(const g of groups){
 for(const p of walk(g.root).filter(p=>p.endsWith('.project')&&!p.endsWith('_sdk.project'))){
  const source=p.slice(0,-8)+'.cepr';
  if(!fs.existsSync(source))continue;
  const projectText=fs.readFileSync(p,'utf8');
  let parsed;
  try{parsed=core.parseProject(projectText);}catch(e){throw Error(p+': '+e.message);}
  const row={group:g.name,project:path.relative(g.root,p),source:path.relative(g.root,source),name:parsed.name};
  if(parsed.kind!=='LIBRARY'){moduleRows.push(row);continue;}
  try{
   const b=core.compile(projectText,fs.readFileSync(source,'utf8'),originals);
   const key=b.library.name+'@'+b.library.version;
   if(rebuilt.has(key))throw Error('Duplicate library source '+key);
   rebuilt.set(key,b.library);
   const old=originals.find(x=>x.name===b.library.name&&x.version===b.library.version);
   const signature=l=>Object.fromEntries(Object.entries(l.functions).map(([n,f])=>[n,{args:f.args,ret:f.ret,symbol:f.symbol,inline:f.inline}]));
   row.result='PASS';row.version=b.library.version;row.public_functions=Object.keys(b.library.functions).length;
   row.public_api_unchanged=!!old&&JSON.stringify(signature(old))===JSON.stringify(signature(b.library));
   row.assembly_identical=!!old&&old.source===b.library.source;
   row.generated_sha256=sha(b.libraryJSON);
   const rel=path.join('rebuilt_libraries',g.name,b.library.name+'.cpl.json');
   fs.mkdirSync(path.dirname(path.join(out,rel)),{recursive:true});fs.writeFileSync(path.join(out,rel),b.libraryJSON);row.artifact=rel;
  }catch(e){row.result='FAIL';row.error=e.message;}
  libraryRows.push(row);
 }
}
const current=originals.map(l=>rebuilt.get(l.name+'@'+l.version)||l);
for(const row of moduleRows){
 const g=groups.find(g=>g.name===row.group);
 try{
  const args=[fs.readFileSync(path.join(g.root,row.project),'utf8'),fs.readFileSync(path.join(g.root,row.source),'utf8')];
  const b=core.compile(...args,originals),n=core.compile(...args,current);
  row.result='PASS';row.bytes=b.bytes.length;row.abi=b.abi;row.fitsTarget=b.fitsTarget;row.warnings=b.warnings;
  row.sha256=sha(b.bytes);row.with_rebuilt_libraries_sha256=sha(n.bytes);
  row.rebuilt_libraries_binary_identical=row.sha256===row.with_rebuilt_libraries_sha256;
  const oldPath=path.join(g.root,row.project.replace(/\.project$/,'.bin'));
  if(fs.existsSync(oldPath)){row.historical_sha256=sha(fs.readFileSync(oldPath));row.historical_binary_identical=row.sha256===row.historical_sha256;}
  const rel=path.join('modules',row.group,row.project.replace(/\.project$/,'.bin'));
  fs.mkdirSync(path.dirname(path.join(out,rel)),{recursive:true});fs.writeFileSync(path.join(out,rel),Buffer.from(b.bytes));
  fs.writeFileSync(path.join(out,rel.replace(/\.bin$/,'_PASTE.txt')),b.paste);row.artifact=rel;
 }catch(e){row.result='FAIL';row.error=e.message;}
}
const unrebuilt=libs.filter(l=>!rebuilt.has(l.data.name+'@'+l.data.version)).map(l=>({group:l.group,path:l.path,name:l.data.name,version:l.data.version,reason:libraryRows.some(r=>r.name===l.data.name)?'Source rebuild failed; original CPL retained':'No matching CePr source/project pair; original CPL assembly retained'}));
const report={scope:'Offline normalization, source compilation, static linking and binary comparisons; no target execution in this report',toolchain:core.versions,library_count:libs.length,normalized_libraries:originals.length,original_libraries:libs.map(({data,...r})=>({...r,name:data.name,version:data.version,formatVersion:data.formatVersion})),libraries:libraryRows,assembly_only_libraries:unrebuilt,modules:moduleRows};
fs.writeFileSync(path.join(out,'compatibility.json'),JSON.stringify(report,null,2)+'\n');
console.log(JSON.stringify({libraries:libs.length,source_rebuilds:libraryRows.length,assembly_only:unrebuilt.map(x=>x.name),library_failures:libraryRows.filter(r=>r.result!=='PASS'),api_differences:libraryRows.filter(r=>!r.public_api_unchanged).map(r=>r.name),modules:moduleRows.length,module_failures:moduleRows.filter(r=>r.result!=='PASS'),oversized:moduleRows.filter(r=>r.fitsTarget===false).map(r=>({name:r.name,bytes:r.bytes})),changed_against_historical:moduleRows.filter(r=>r.historical_binary_identical===false).map(r=>r.name),changed_with_rebuilt_libraries:moduleRows.filter(r=>r.rebuilt_libraries_binary_identical===false).map(r=>r.name)},null,2));
if(libraryRows.some(r=>r.result!=='PASS')||moduleRows.some(r=>r.result!=='PASS'))process.exitCode=1;
