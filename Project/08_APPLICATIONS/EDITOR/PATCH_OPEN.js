'use strict';
// CPM6 compiler emits exact arity; add a checked optional-argument shim.
const fs=require('fs'),sdk=require('../../02_TOOLCHAIN/CORE/cepr_sdk_core_v0.5.0_EVENTS_RC1.js');
let s=fs.readFileSync('EDITOR.asm','utf8');
function replace(a,b){if(s.split(a).length!==2)throw Error('missing or duplicated patch anchor: '+a);s=s.replace(a,b);}
replace('    .word 1, 1\n    .dword sig_open-module_base','    .word 0, 1\n    .dword sig_open-module_base');
replace('cmd_open:\n    ADD A3,#-16','cmd_open:\n    JZ R0,cmd_open_interactive\n    ADD A3,#-16');
replace('cmd_new:\n','cmd_open_interactive:\n    ADD A3,#-4\n    MOV [A3],A2\n    CALL A2,cepl_editor_fn_open_id\n    MOV A2,[A3]\n    ADD A3,#4\n    RET A2\n\ncmd_new:\n');
replace('sig_open: .byte 0x4F,0x50,0x45,0x4E,0x20,0x3C,0x75,0x33,0x32,0x3E,0x00','sig_open: .byte 0x4F,0x50,0x45,0x4E,0x20,0x5B,0x75,0x33,0x32,0x5D,0x00');
const r=sdk.assemble(s);fs.writeFileSync('EDITOR.asm',s);fs.writeFileSync('EDITOR.bin',Buffer.from(r.bytes));console.log('Optional OPEN shim assembled:',r.bytes.length);
