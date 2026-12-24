#!/usr/bin/env node
'use strict';
const fs=require('fs'),path=require('path'),os=require('os'),vm=require('vm'),assert=require('assert'),crypto=require('crypto'),cp=require('child_process');
const root=path.resolve(__dirname,'..'),core=require('../02_TOOLCHAIN/editor_core.js');
const read=p=>fs.readFileSync(path.join(root,p),'utf8');
const hash=b=>crypto.createHash('sha256').update(b).digest('hex');
const catalogContext={};vm.runInNewContext(read('02_TOOLCHAIN/examples_catalog.js'),catalogContext);
const catalog=JSON.parse(JSON.stringify(catalogContext.CEPR_EXAMPLES));
const expected=JSON.parse(read('06_EXAMPLES/EXPECTED_BUILDS.json'));
const accepted=JSON.parse(read('03_OS/CURRENT_EVENTS/07_MANAGED_MODULES/BUILD_REPORT.json'));
const current=JSON.parse(read('06_EXAMPLES/EXPECTED_BUILDS_0177.json'));
const audit=JSON.parse(read('08_RELEASE_VALIDATION/COMPILER_0.17.7_STABLE/CATALOG_REPORT_RC6.json'));
const sdk=require('../02_TOOLCHAIN/CORE/cepr_sdk_core_v0.5.0_EVENTS_RC1.js');
const old=require('./COMPILER_0.17.7_STABLE/toolchain/CORE/cepr_lang_core_v0.17.6_STABLE.js')(sdk);
assert.equal(catalog.length,30);
const tmp=fs.mkdtempSync(path.join(os.tmpdir(),'cepr-toolchain-'));
try {
  for(const example of catalog){
    assert.equal(read(example.sourcePath),example.source);
    assert.equal(read(example.projectPath),example.project);
    const result=core.compile(example.project,example.source,example.libraries);
    const exp=expected.find(e=>e.id===example.id);
    // The 0.17.6/0.17.7 audit used the original HELLO. The shipped English
    // example is verified separately against its RC2 binary and both CLIs.
    const historicalSource=example.id==='HELLO'?read('08_RELEASE_VALIDATION/fixtures/HELLO_original.cepr'):example.source;
    const prior=old.compile(example.project,historicalSource,example.libraries);
    const oldPayload=prior.project.kind==='LIBRARY'?JSON.stringify(prior.libraryPackage,null,2)+'\n':sdk.buildModule(prior.sdkProject,prior.assemblySource,example.libraries).bytes;
    const payload=result.bytes||result.libraryJSON;
    const cur=current.find(e=>e.id===example.id), delta=audit.find(e=>e.id===example.id);
    assert.equal(hash(oldPayload),exp.sha256,example.id+' historical hash');
    assert.equal(hash(payload),cur.sha256,example.id+' current hash');
    let auditedPayload=payload;
    if(example.id==='HELLO'){
      auditedPayload=core.compile(example.project,historicalSource,example.libraries).bytes;
      assert(Buffer.from(payload).equals(fs.readFileSync(path.join(root,'WEB/bundled/HELLO.bin'))));
      assert.equal(payload.length,cur.bytes);
    }
    assert.equal(oldPayload.length,delta.old_bytes);assert.equal(auditedPayload.length,delta.new_bytes);
    assert.equal(hash(auditedPayload)===hash(oldPayload),delta.identical,example.id+' audited identity');
    if(example.group==='LABS')assert.equal(hash(oldPayload),accepted.find(e=>e.module===example.id).sha256,example.id);
    const libraryPaths=example.libraries.map((lib,i)=>{const p=path.join(tmp,'lib-'+i+'.json');fs.writeFileSync(p,JSON.stringify(lib));return p;});
    const output=path.join(tmp,example.id);
    cp.execFileSync(process.execPath,[path.join(root,'02_TOOLCHAIN/compile_cepr.js'),path.join(root,example.projectPath),path.join(root,example.sourcePath),output,...libraryPaths]);
    assert.equal(fs.readFileSync(output+'.asm','utf8'),result.assembly);
    assert.equal(fs.readFileSync(output+'.sdk-project','utf8'),result.sdkProject);
    if(result.kind==='LIBRARY')assert.equal(fs.readFileSync(output+'.cpl.json','utf8'),result.libraryJSON);
    else {
      assert(fs.readFileSync(output+'.bin').equals(Buffer.from(result.bytes)));
      assert.equal(fs.readFileSync(output+'_PASTE.txt','utf8'),result.paste);
      const original=output+'-original';
      cp.execFileSync(process.execPath,[path.join(root,'02_TOOLCHAIN/CORE/compile_module.js'),path.join(root,example.projectPath),path.join(root,example.sourcePath),original,...libraryPaths]);
      assert(fs.readFileSync(original+'.bin').equals(Buffer.from(result.bytes)));
      assert.equal(fs.readFileSync(original+'_PASTE.txt','utf8'),result.paste);
    }
  }
  const project='MODULE CHECK\nVERSION 0 1 0\nCOMMAND RUN RUN\n';
  const pre='ARRAY B BYTE 4 0\nVAR ST U16 0\nVAR EP U16 0\nVAR OP U16 0\nVAR LEN U16 0\n';
  const build=s=>core.compile(project,pre+'DEFINE RUN\n'+s+'\nRETURN\nEND\n');
  const negatives=['STREAM SEND B 0 ST\nEVENT INTEREST 0 ST','ENDPOINT TRANSMIT 3 1 B 5 ST','EVENT PUBLISH 0 1 B 0 ST','EVENT INTEREST 4 ST','EVENT AWAIT B 4 EP OP LEN LEN'];
  for(const s of negatives)assert.throws(()=>build(s));
  const use=catalog.find(e=>e.id==='USEDOUBLE');assert.throws(()=>core.compile(use.project,use.source,[]),/missing/);
  assert.throws(()=>core.compile(use.project,use.source,[...use.libraries,...use.libraries]),/duplicata/);
  assert.deepEqual(build('EVENT AWAIT B 4 EP OP LEN ST').abi,{major:0,minor:9,features:0x60f});
  const report={result:'PASS',scope:'Compiler, CLI and packaged sources; no hardware or browser rendering',
    examples:catalog.length,historical_hashes:30,current_hashes:30,accepted_lab_binary_matches:9,identical_to_0176:25,changed_as_audited:5,module_cli_parity:21,library_roundtrips:9,negative_cases:7};
  console.log(JSON.stringify(report,null,2));
} finally {fs.rmSync(tmp,{recursive:true,force:true});}
