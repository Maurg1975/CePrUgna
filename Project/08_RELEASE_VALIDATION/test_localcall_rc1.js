#!/usr/bin/env node
'use strict';
const assert=require('node:assert/strict');
const fs=require('node:fs');
const cp=require('node:child_process');
const path=require('node:path');
const os=require('node:os');
const root=path.resolve(__dirname,'..');
const core=require('../02_TOOLCHAIN/editor_core.js');
const cli=path.join(root,'02_TOOLCHAIN/compile_cepr.js');
const bench=process.argv[2]||path.join(root,'08_RELEASE_VALIDATION/LOCALCALL_RC1/bench12_frozen');
let cases=0;
function build(s){return core.compile('',s);}
const metadata='MODULE TEST\nVERSION 1 0 0\nFORMAT CPM6\nCOMMAND RUN RUN\n';
function positive(src){const r=build(metadata+src);assert.ok(r.bytes.length>0);cases++;return r;}
function negative(src,match){assert.throws(()=>build(metadata+src),match);cases++;}

const short = 'VAR R U16 0\nDEFINE RUN\n  HELPER R 7\n  RETURN\nEND\nDEFINE HELPER U16 VALUE U16\n  RETURN VALUE\nEND\n';
const explicit = 'VAR R U16 0\nDEFINE RUN\n  CALL R HELPER 7\n  RETURN\nEND\nDEFINE HELPER U16 VALUE U16\n  RETURN VALUE\nEND\n';
assert.deepEqual(positive(short).bytes,positive(explicit).bytes,'binary parity on forward value-returning local calls');
const shortVoid='VAR R U16 0\nDEFINE RUN\n  DOSET 7\n  RETURN\nEND\nDEFINE DOSET VALUE U16\n  SET R VALUE\n  RETURN\nEND\n';
const expVoid='VAR R U16 0\nDEFINE RUN\n  CALL DOSET 7\n  RETURN\nEND\nDEFINE DOSET VALUE U16\n  SET R VALUE\n  RETURN\nEND\n';
assert.deepEqual(positive(shortVoid).bytes,positive(expVoid).bytes,'binary parity on VOID local calls');
const signature='VAR R U16 0\nDEFINE RUN\n  FOO R 5\n  RETURN\nEND\nDEFINE FOO SIGNATURE RETURNS U16 PARAMS VALUE U16\n  RETURN VALUE\nEND\n';
const signatureCanonical=signature.replace('FOO R 5','CALL R FOO 5');
assert.deepEqual(positive(signature).bytes,positive(signatureCanonical).bytes,'SIGNATURE RETURNS');
negative('DEFINE RUN\n  UNDEFINED 12\n  RETURN\nEND\n',/unknown compiler operation UNDEFINED/);
negative('VAR R U16 0\nDEFINE RUN\n  FOO R\n  RETURN\nEND\nDEFINE FOO U16 A U16\n  RETURN A\nEND\n',/expects 1 argument/);
negative('VAR R U16 0\nDEFINE RUN\n  FOO R 1 2\n  RETURN\nEND\nDEFINE FOO U16 A U16\n  RETURN A\nEND\n',/expects 1 argument/);
negative('DEFINE RUN\n  FOO\n  RETURN\nEND\nDEFINE FOO U16\n  RETURN 1\nEND\n',/provide a destination/);
// A local function named SET must remain reachable via explicit CALL; bare SET retains its standard meaning.
const collision='VAR R U16 0\nDEFINE RUN\n  CALL R SET 9\n  RETURN\nEND\nDEFINE SET U16 V U16\n  RETURN V\nEND\n';
positive(collision);
const collisionBare='VAR R U16 0\nDEFINE RUN\n  SET R 9\n  RETURN\nEND\nDEFINE SET U16 V U16\n  RETURN V\nEND\n';
positive(collisionBare);
// Do not silently translate bare calls to a known library operation.
negative('DEFINE RUN\n  FEED R 1\n  RETURN\nEND\n',/unknown compiler operation FEED/);
const temp=fs.mkdtempSync(path.join(os.tmpdir(),'cepr-localcalls-'));
let libraries=0,binaryEquals=0;
try {
  const originals=path.join(bench,'firstpass/cepr');
  const revisions=path.join(bench,'revision2/cepr');
  for(const name of ['NET16','B64UTIL','HEXUTIL']) {
    const out=path.join(temp,name);
    cp.execFileSync(process.execPath,[cli,path.join(originals,`${name}.project`),path.join(originals,`${name}.cepr`),out],{stdio:'pipe'});
    libraries++;
  }
  for(const name of ['B47','B48']) {
    const libs=['NET16',name==='B47'?'B64UTIL':'HEXUTIL'].map(x=>path.join(temp,x+'.cpl.json'));
    for(const [folder,suffix] of [[originals,'FIRST'],[revisions,'FIXED']]) {
      const out=path.join(temp,`${name}_${suffix}`);
      cp.execFileSync(process.execPath,[cli,path.join(folder,`${name}.project`),path.join(folder,`${name}.cepr`),out,...libs],{stdio:'pipe'});
    }
    const a=fs.readFileSync(path.join(temp,`${name}_FIRST.bin`)),b=fs.readFileSync(path.join(temp,`${name}_FIXED.bin`));
    assert.deepEqual(a,b,`${name} firstpass now binary-identical to historical revision2`);
    binaryEquals++;cases++;
  }
  console.log(JSON.stringify({status:'PASS',language:'0.17.6 LOCALCALL RC1',unit_checks:cases,libraries_built:libraries,benchmark_modules_binary_identical:binaryEquals,benchmark:'CePrBench 1.2 B47/B48 frozen firstpass vs revision2',hardware_tested:false},null,2));
} finally {fs.rmSync(temp,{recursive:true,force:true});}
