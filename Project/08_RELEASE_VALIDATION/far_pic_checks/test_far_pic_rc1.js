#!/usr/bin/env node
'use strict';
const fs=require('node:fs'),path=require('node:path'),os=require('node:os'),assert=require('node:assert/strict'),cp=require('node:child_process');
const sdk=require('../../02_TOOLCHAIN/CORE/cepr_sdk_core_v0.5.0_EVENTS_RC1.js');
const cases=[];
function runCase(name,src,expected,entry='entry',exit='done'){
 const asm=sdk.assemble(src);
 // The existing SDK PIC audit forbids nonzero .org for standard modules.
 // These flat CPU fixtures use sparse .org only to place code/data far away.
 // Identical execution traces at different load bases prove relocation.
 assert.throws(()=>sdk.auditPIC(src),/\.org must be zero/);
 assert(asm.farRelaxations.length>0,name+': expected relaxation');
 cases.push({name,bytes:Buffer.from(asm.bytes).toString('base64'),symbols:asm.symbols,relaxations:asm.farRelaxations,expected,entry,exit});
}
const far=0x11000, data=0x22000;
function bad(src,re){assert.throws(()=>sdk.assemble(src),e=>re.test(e.message),src);}
// Safety: existing assembler does not change by default, and opt-in must validate scratch safety.
bad('JMP far\n.org 70000\nfar: RET A2',/relative target out of range/);
bad('.far_scratch A3\nJMP far\n.org 70000\nfar: RET A2',/stack pointer/);
bad('.far_scratch A1\nCALL A1,far\n.org 70000\nfar: RET A1',/link register/);
bad('.far_scratch A1\nMOV [+far],A1\n.org 70000\nfar: .byte 0,0,0,0',/source/);
bad('.far_scratch A0\n.far_scratch A1\nJMP far\n.org 70000\nfar: RET A2',/conflicting/);
bad('.far_scratch A1\nJMP far\n.org 0x100000\nfar: RET A2\n__CEPR_FAR_7_ANCHOR: .byte 0',/reserved/);
assert.equal(sdk.auditPIC('.far_scratch A1\nentry: LEA A0,entry\nRET A2').status,'PASS');
const near='entry: MOV R0,#1\nJZ R0,far\nCALL A2,far\nLEA A0,far\nJMP far\nfar: RET A2';
assert.deepEqual(Buffer.from(sdk.assemble('.far_scratch A1\n'+near).bytes),Buffer.from(sdk.assemble(near).bytes));
assert.equal(sdk.assemble('.far_scratch A1\n'+near).farRelaxations.length,0);
runCase('jz_true',`.far_scratch A1\nentry: MOV R0,#0\nJZ R0,far\nMOV R1,#0x1111\nJMP done\n.org ${far}\nfar: MOV R1,#0x2222\ndone: RET A2`,{r1:0x2222,visited:'far'});
runCase('jz_false',`.far_scratch A1\nentry: MOV R0,#1\nJZ R0,far\nMOV R1,#0x1111\nJMP done\n.org ${far}\nfar: MOV R1,#0x2222\ndone: RET A2`,{r1:0x1111,notVisited:'far'});
runCase('call_far',`.far_scratch A1\nentry: CALL A2,far\nafter: MOV R0,#0x77\nJMP done\n.org ${far}\nfar: MOV R1,#0x42\nRET A2\ndone: RET A2`,{r0:0x77,r1:0x42,visited:'far',visited2:'after'});
runCase('lea_far',`.far_scratch A1\nentry: LEA A0,far_data\nJMP done\n.org ${data}\nfar_data: .byte 0x11,0x22,0x33,0x44\ndone: RET A2`,{a0symbol:'far_data'});
runCase('pcread_far',`.far_scratch A1\nentry: MOV A0,[+far_data]\nJMP done\n.org ${data}\nfar_data: .byte 0x11,0x22,0x33,0x44\ndone: RET A2`,{a0:0x44332211});
runCase('pcwrite_far',`.far_scratch A1\nentry: LEA A0,store\nMOV [+far_store],A0\nJMP done\n.org ${data}\nfar_store: .byte 0,0,0,0\nstore: .byte 1,2,3,4\ndone: RET A2`,{memoryPointer:'far_store',pointee:'store'});
runCase('backward_jmp',`.far_scratch A1\nentry: MOV R0,#0x55\nJMP done\n.org ${far}\nback: JMP entry\ndone: RET A2`,{r0:0x55,visited:'entry'},'back');
// Multiple long references before a forward label cause re-layout and must stabilize.
runCase('relax_cascade',`.far_scratch A1\nentry: JMP second\nfirst: JZ R0,far\nsecond: JMP first\n.org ${far}\nfar: MOV R1,#0xBEEF\ndone: RET A2`,{r1:0xBEEF,visited:'far'});
// End-to-end PIC audit on a real flat image without sparse .org directives.
const flatPadding='0,'.repeat(70000)+'0';
const flatPIC=`.far_scratch A1\nentry: JZ R0,far\nJMP done\npad: .byte ${flatPadding}\nfar: MOV R1,#0xABCD\ndone: RET A2`;
assert.equal(sdk.auditPIC(flatPIC).status,'PASS');
const audited=sdk.assemble(flatPIC);
assert(audited.bytes.length>70000 && audited.farRelaxations.length>0);
assert.deepEqual(Buffer.from(audited.bytes),Buffer.from(sdk.assemble(flatPIC,{farScratch:'A1'}).bytes));
// A 1 MiB distant LEA demonstrates that ISA 3.0 can reach beyond 128 KiB.
runCase('one_meg_lea',`.far_scratch A1\nentry: LEA A0,far_data\nJMP done\n.org 1048576\nfar_data: .byte 0,0,0,0\ndone: RET A2`,{a0symbol:'far_data'});
const tmp=fs.mkdtempSync(path.join(os.tmpdir(),'cepr-far-pic-'));
try{
 fs.writeFileSync(path.join(tmp,'cases.json'),JSON.stringify(cases));
 const result=cp.execFileSync('python3',[path.join(__dirname,'test_far_pic_runtime.py'),path.join(tmp,'cases.json')],{encoding:'utf8',maxBuffer:1e6});
 console.log(result.trim());
 console.log(JSON.stringify({result:'PASS',runtime_cases:cases.length,locations:3,safety_rejections:6,near_byte_identity:true,relaxations:cases.map(x=>[x.name,x.relaxations.length])},null,2));
} finally {fs.rmSync(tmp,{recursive:true,force:true});}
