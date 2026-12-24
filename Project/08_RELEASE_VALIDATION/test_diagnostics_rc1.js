#!/usr/bin/env node
'use strict';
const fs=require('node:fs'), os=require('node:os'),path=require('node:path');
const assert=require('node:assert/strict');
const cp=require('node:child_process');
const crypto=require('node:crypto');
const root=path.resolve(__dirname,'..');
const tool=require('../02_TOOLCHAIN/cepr_diagnostics.js');
const core=require('../02_TOOLCHAIN/editor_core.js');
const sdk=require('../02_TOOLCHAIN/CORE/cepr_sdk_core_v0.5.0_EVENTS_RC1.js');
const tmp=fs.mkdtempSync(path.join(os.tmpdir(),'cepr-diagnostics-'));
let checks=0;
const pass=(name,fn)=>{fn();checks++;console.log('PASS '+name);};
const w=(name,txt)=>{const p=path.join(tmp,name);fs.writeFileSync(p,txt);return p;};
const project=w('DIAG.project','MODULE DIAG\nVERSION 0 1 0\nCOMMAND RUN RUN\n');
const src='DEFINE RUN\n    CONSOLE NL\n    RETURN\nEND\n';
const valid=w('DIAG.cepr',src);
try{
  pass('CePr valid -> same binary SHA256 as official compiler',()=>{
    const result=tool.run('cepr',[project,valid]);
    assert.equal(result.result,'PASS');
    assert.equal(result.sha256,crypto.createHash('sha256').update(Buffer.from(core.compile(fs.readFileSync(project,'utf8'),src).bytes)).digest('hex'));
  });
  pass('CePr unknown operation line and source excerpt',()=>{
    const r=tool.run('cepr',[project,w('bad-op.cepr','DEFINE RUN\n    MISSINGOP XYZ\n    RETURN\nEND\n')]);
    assert.equal(r.result,'FAIL');assert.equal(r.diagnostics[0].code,'CEPR_UNKNOWN_OPERATION');
    assert.equal(r.diagnostics[0].location.line,2);assert.match(r.diagnostics[0].location.sourceLine,/MISSINGOP/);
  });
  pass('CePr unknown symbol location',()=>{
    const r=tool.run('cepr',[project,w('bad-symbol.cepr','DEFINE RUN\n    CONSOLE PRINT NOT_DECLARED 10\n    RETURN\nEND\n')]);
    assert.equal(r.result,'FAIL');assert.match(r.diagnostics[0].message,/unknown symbol/);assert.equal(r.diagnostics[0].location.line,2);
  });
  pass('CePr project error correctly points at .project, not .cepr',()=>{
    const p=w('bad.project','MODULE DIAG\nMODULE DUP\nCOMMAND RUN RUN\n');
    const r=tool.run('cepr',[p,valid]);assert.equal(r.result,'FAIL');assert.equal(r.diagnostics[0].location.kind,'project');
    assert.equal(r.diagnostics[0].location.line,2);assert.match(r.diagnostics[0].location.sourceLine,/MODULE DUP/);
  });
  pass('CePr missing END',()=>{
    const r=tool.run('cepr',[project,w('missing-end.cepr','DEFINE RUN\n    RETURN\n')]);
    assert.equal(r.result,'FAIL');assert.equal(r.diagnostics[0].code,'BLOCK_MISMATCH');
  });
  pass('CePr missing library does not forge source line',()=>{
    const p=w('missinglib.project','MODULE M\nUSE MISSING 1\nCOMMAND RUN RUN\n');
    const r=tool.run('cepr',[p,valid]);assert.equal(r.result,'FAIL');assert.equal(r.diagnostics[0].code,'MISSING_LIBRARY');
    assert.equal(r.diagnostics[0].location,null);
  });
  pass('Assembler valid -> same bytes as SDK assembler',()=>{
    const text='start:\n  MOV R0,#7\n  RET A2\n';
    const a=w('ok.asm',text),r=tool.run('asm',[a]);
    assert.equal(r.result,'PASS');assert.equal(r.sha256,crypto.createHash('sha256').update(Buffer.from(sdk.assemble(text).bytes)).digest('hex'));
  });
  pass('Assembler unknown symbol line and code frame',()=>{
    const r=tool.run('asm',[w('bad-sym.asm','start:\n   JMP absent_label\n')]);
    assert.equal(r.result,'FAIL');assert.equal(r.diagnostics[0].code,'UNKNOWN_SYMBOL');assert.equal(r.diagnostics[0].location.line,2);
  });
  pass('Assembler duplicate symbol line',()=>{
    const r=tool.run('asm',[w('dup.asm','A:\n  RET A2\nA:\n  RET A2\n')]);
    assert.equal(r.result,'FAIL');assert.equal(r.diagnostics[0].code,'DUPLICATE_NAME');assert.equal(r.diagnostics[0].location.line,3);
  });
  pass('Assembler invalid instruction uniquely locatable',()=>{
    const r=tool.run('asm',[w('bad-op.asm','start:\n   WHATEVER R0,R1\n')]);
    assert.equal(r.result,'FAIL');assert.equal(r.diagnostics[0].code,'ASM_SYNTAX');assert.equal(r.diagnostics[0].location?.line,2);
  });
  pass('Assembler repeated bad instructions do not produce a guessed location',()=>{
    const r=tool.run('asm',[w('repeated.asm','start:\n   WHATEVER R0,R1\n   WHATEVER R0,R1\n')]);
    assert.equal(r.result,'FAIL');assert.equal(r.diagnostics[0].location,null);
  });
  pass('Assembler immediate overflow',()=>{
    const r=tool.run('asm',[w('overflow.asm','start:\n  MOV R0,#65536\n')]);
    assert.equal(r.result,'FAIL');assert.equal(r.diagnostics[0].code,'OUT_OF_RANGE');assert.equal(r.diagnostics[0].location.line,2);
  });
  pass('SDK mode valid module',()=>{
    const p=w('sdk.project','LIBRARY DIAG\nPUBLIC ENTRY_RUN main VOID\nCOMMAND RUN DIAG ENTRY_RUN\n');
    const s=w('sdk.asm','main:\n    RET A2\n');
    const r=tool.run('sdk',[p,s]);assert.equal(r.result,'PASS');assert.equal(r.sha256,crypto.createHash('sha256').update(Buffer.from(sdk.buildModule(fs.readFileSync(p,'utf8'),fs.readFileSync(s,'utf8'),[]).bytes)).digest('hex'));
  });
  pass('Missing input file gives input error',()=>{
    const r=tool.run('cepr',[path.join(tmp,'absent.project'),valid]);assert.equal(r.result,'FAIL');assert.equal(r.inputError,true);
  });
  pass('JSON CLI success exit and parse',()=>{
    const p=cp.spawnSync(process.execPath,[path.join(root,'02_TOOLCHAIN/cepr_diagnostics.js'),'cepr',project,valid,'--json'],{encoding:'utf8'});
    assert.equal(p.status,0);assert.equal(JSON.parse(p.stdout).result,'PASS');
  });
  pass('JSON CLI error exit and parse',()=>{
    const p=cp.spawnSync(process.execPath,[path.join(root,'02_TOOLCHAIN/cepr_diagnostics.js'),'asm',w('cli-bad.asm','foo:\n FOO R0,R1\n'),'--json'],{encoding:'utf8'});
    assert.equal(p.status,1);assert.equal(JSON.parse(p.stdout).result,'FAIL');
  });
  pass('CLI missing argument exit 2',()=>{
    const p=cp.spawnSync(process.execPath,[path.join(root,'02_TOOLCHAIN/cepr_diagnostics.js'),'asm'],{encoding:'utf8'});
    assert.equal(p.status,2);
  });
  pass('Diagnostic tool does not emit binaries into input directory',()=>{
    assert.equal(fs.readdirSync(tmp).filter(n=>/\.(?:bin|cpl\.json)$/.test(n)).length,0);
  });
  console.log(JSON.stringify({result:'PASS',checks,base:'2.5.11',scope:'read-only CePr / assembler / SDK diagnostics, static + actual toolchain',runtimeChanges:false},null,2));
}finally{fs.rmSync(tmp,{recursive:true,force:true});}
