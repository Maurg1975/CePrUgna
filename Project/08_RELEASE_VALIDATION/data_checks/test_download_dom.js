#!/usr/bin/env node
'use strict';
const path=require('path'),fs=require('fs'),assert=require('assert'),cp=require('child_process'),os=require('os');
const {JSDOM,VirtualConsole}=require('jsdom');
const root=path.resolve(__dirname,'../..'),base=path.join(root,'09_LIBRARIES/DATATX_v0.1.0_RC1');
(async()=>{
 const errors=[],vc=new VirtualConsole();vc.on('jsdomError',e=>errors.push(e.message));
 const dom=await JSDOM.fromFile(path.join(base,'CHECK_DATA.html'),{runScripts:'dangerously',virtualConsole:vc});
 const w=dom.window,input=w.document.getElementById('file'),out=w.document.getElementById('result');
 async function select(file){Object.defineProperty(input,'files',{configurable:true,value:file?[file]:[]});input.dispatchEvent(new w.Event('change'));await new Promise(r=>setTimeout(r,5));}
 const expected=fs.readFileSync(path.join(base,'READY/DATADEMO_EXPECTED.bin')),bad=Buffer.from(expected);bad[512]^=1;
 await select(new File([expected],'received.bin'));assert.equal(out.dataset.state,'ok');assert(out.textContent.includes('32289109'));
 await select(new File([bad],'corrupted.bin'));assert.equal(out.dataset.state,'error');assert(out.textContent.includes('offset 512'));
 await select(new File([expected.subarray(0,1023)],'truncated.bin'));assert.equal(out.dataset.state,'error');assert(out.textContent.includes('1023 byte'));
 await select(new File([Buffer.concat([expected,Buffer.from([0])])],'long.bin'));assert.equal(out.dataset.state,'error');
 let release;await select({name:'slow.bin',size:1024,arrayBuffer:()=>new Promise(resolve=>release=resolve)});
 await select(new File([bad],'newer.bin'));release(expected);await new Promise(r=>setTimeout(r,5));assert.equal(out.dataset.state,'error');assert(out.textContent.includes('offset 512'));
 await select(null);assert.equal(out.dataset.state,'idle');assert.deepEqual(errors,[]);w.close();
 const dir=fs.mkdtempSync(path.join(os.tmpdir(),'cepr-download-'));
 try{
  const run=b=>{const f=path.join(dir,'object.bin');fs.writeFileSync(f,b);return cp.spawnSync('python',[path.join(base,'verify_download.py'),f],{encoding:'utf8'});};
  assert.equal(run(expected).status,0);assert.equal(run(bad).status,1);assert.equal(run(expected.subarray(1)).status,1);
 }finally{fs.rmSync(dir,{recursive:true,force:true});}
 console.log(JSON.stringify({result:'PASS',scope:'jsdom file-selection simulation and Python verifier; native download/file dialog not exercised',checks:['exact object accepted','same-size corruption rejected','truncated and oversized rejected','stale async read ignored','selection cleared','Python accepts exact bytes and rejects corruption/truncation']},null,2));
})().catch(e=>{console.error(e.stack);process.exitCode=1;});
