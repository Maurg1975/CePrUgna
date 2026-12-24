#!/usr/bin/env node
// Rebuild the current catalog and ready artifacts in memory, without modifying them.
'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm'),assert=require('assert'),crypto=require('crypto');
const root=path.resolve(__dirname,'../..'),core=require(path.join(root,'02_TOOLCHAIN/editor_core.js'));
const read=p=>fs.readFileSync(path.join(root,p),'utf8'),sha=b=>crypto.createHash('sha256').update(b).digest('hex');
const context={};vm.runInNewContext(read('02_TOOLCHAIN/examples_catalog.js'),context);
const catalog=JSON.parse(JSON.stringify(context.CEPR_EXAMPLES)),expected=JSON.parse(read('06_EXAMPLES/EXPECTED_BUILDS.json'));
assert.equal(core.versions.editor,'1.6.0 RC1');assert.equal(catalog.length,26);assert.equal(expected.length,26);
assert.equal(new Set(catalog.map(e=>e.id)).size,26);assert.equal(new Set(expected.map(e=>e.id)).size,26);
const compiler=JSON.parse(read('08_RELEASE_VALIDATION/results/sound_compiler.json'));
const ready={VECDEMO:'VECTOR',RASDEMO:'RASTER',TERMDEMO:'TERMINAL',INPUTDEMO:'INPUT',DATADEMO:'DATATX',SOUNDDEMO:'SOUND'};
let modules=0,libraries=0,readyChecked=0;
for(const e of catalog){
 assert.equal(read(e.sourcePath),e.source);assert.equal(read(e.projectPath),e.project);
 const b=core.compile(e.project,e.source,e.libraries),want=expected.find(x=>x.id===e.id);
 assert(want);assert.equal(sha(b.bytes||b.libraryJSON),want.sha256,e.id);assert.equal(b.kind,want.kind);assert.equal(b.name,want.name);
 if(b.kind==='MODULE'){modules++;assert.equal(b.bytes.length,want.bytes);assert.deepEqual(b.abi,want.abi);}else libraries++;
 if(ready[e.id]){
  const folder='09_LIBRARIES/'+ready[e.id]+'_v0.1.0_RC1/READY/'+e.id;
  assert(fs.readFileSync(path.join(root,folder+'.bin')).equals(Buffer.from(b.bytes)));
  assert.equal(read(folder+'_PASTE.txt'),b.paste);assert.equal(read(folder+'.asm'),b.assembly);assert.equal(read(folder+'.sdk-project'),b.sdkProject);
  const work=JSON.parse(read(folder+'.cepr-workspace.json'));
  assert.equal(work.project,e.project);assert.equal(work.source,e.source);assert.deepEqual(work.libraries,e.libraries);assert.deepEqual(work.toolchain,core.versions);
  readyChecked++;
 }
 if(e.id==='SOUND'){
  const base='09_LIBRARIES/SOUND_v0.1.0_RC1/SOUND';
  assert.equal(read(base+'.cpl.json'),b.libraryJSON);assert.equal(read(base+'.asm'),b.assembly);assert.equal(read(base+'.sdk-project'),b.sdkProject);
  assert.equal(Object.keys(b.library.functions).length,20);
  assert(!/EVENT\s+AWAIT|STREAM\s+(SEND|RECEIVE)|LINK\s+(OPEN|CLOSE)/.test(e.source.replace(/;[^\n]*/g,'')));
 }
 if(e.id==='SOUNDDEMO'){
  const row=compiler.probes.find(x=>x.name==='SOUNDDEMO');assert.equal(sha(b.bytes),row.sha256);assert.equal(b.bytes.length,row.bytes);
  assert.equal((e.source.replace(/;[^\n]*/g,'').match(/EVENT\s+AWAIT/g)||[]).length,1);
 }
}
assert.equal(modules,19);assert.equal(libraries,7);assert.equal(readyChecked,6);
const retained=JSON.parse(read('08_RELEASE_VALIDATION/results/retained_builds.json'));assert.equal(retained.builds.length,24);
assert.equal(retained.baseline,'1.12.0 STABLE');
for(const e of retained.builds)assert.deepEqual(expected.find(x=>x.id===e.id),e);
const probe=core.compile(read('08_RELEASE_VALIDATION/sound_checks/SNDPROBE.project'),read('08_RELEASE_VALIDATION/sound_checks/SNDPROBE.cepr'),[JSON.parse(read('09_LIBRARIES/SOUND_v0.1.0_RC1/SOUND.cpl.json'))]);
const probeRow=compiler.probes.find(x=>x.name==='SNDPROBE');
assert.equal(sha(probe.bytes),probeRow.sha256);assert.equal(probe.bytes.length,probeRow.bytes);
console.log('PASS current rebuild: 26 catalog entries; 24 unchanged builds; six ready demos; 20 SOUND exports; one AWAIT; compiled probe identity');
