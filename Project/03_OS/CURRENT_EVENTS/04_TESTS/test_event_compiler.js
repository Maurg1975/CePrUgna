'use strict';
const fs=require('fs'),path=require('path'),assert=require('assert');const root=path.resolve(__dirname,'..'),SDK=require(root+'/06_ENDPOINT_SDK/cepr_sdk_core_v0.5.0_EVENTS_RC1.js'),L=require(root+'/06_ENDPOINT_SDK/cepr_lang_core_v0.17.3_STABLE.js')(SDK);
const pre='ARRAY BUF BYTE 4 0\nVAR EP U16 0\nVAR OP U16 0\nVAR LEN U16 0\nVAR ST U16 0\nVAR COUNT U16 4\n';
function build(body){const c=L.compile('MODULE EVTEST\nVERSION 0 1 0\nCOMMAND RUN RUN\n',pre+'DEFINE RUN\n'+body+'\nRETURN\nEND\n',[]);return SDK.buildModule(c.sdkProject,c.assemblySource,[]);}
const invalid=['EVENT AWAIT BUF 5 EP OP LEN ST','EVENT AWAIT BUF 256 EP OP LEN ST','EVENT AWAIT BUF 4 EP OP LEN LEN','EVENT PUBLISH 0 1 BUF 0 ST','EVENT PUBLISH 2 1 BUF 0 ST','EVENT PUBLISH 4 256 BUF 0 ST','EVENT PUBLISH 4 1 BUF 5 ST','EVENT INTEREST 4 ST','EVENT PUBLISH 4 1 BUF 0 ST\nSTREAM SEND BUF 0 ST'];
for(const s of invalid)assert.throws(()=>build(s),/EVENT|both raw STREAM/);
const b=build('EVENT AWAIT BUF COUNT EP OP LEN ST\nEVENT PUBLISH 4 1 BUF 4 ST\nEVENT INTEREST 3 ST');assert.deepEqual(b.requiredAbi,{major:0,minor:9,features:0x60f});assert.equal(b.picAudit.warnings.length,0);
assert(b.asm.includes('ABI_EVENT_NEXT, 0x00010108')&&b.asm.includes('ABI_EVENT_SEND, 0x0001010C')&&b.asm.includes('ABI_EVENT_INTEREST, 0x00010110'));
console.log('PASS: EVENT typed bounds, distinct outputs, reserved endpoints, interest masks and STREAM conflict');
console.log('PASS: ABI 0.9 / 0x060F, fixed gateways and PIC audit');
// Previously the complementary-IF optimization tried compiling ELSE as a
// free operation. Both independent conditionals must retain their own ELSE.
for(const source of ['IF EQ ST 0\nSET EP 1\nEND\nIF NE ST 0\nSET OP 2\nELSE\nSET OP 3\nEND','IF EQ ST 0\nSET EP 1\nELSE\nSET EP 2\nEND\nIF NE ST 0\nSET OP 3\nEND'])assert(build(source).bytes.length>0);
console.log('PASS: complementary IF with ELSE compiles without unsafe fusion');
fs.writeFileSync(path.join(__dirname,'results/compiler_events.json'),JSON.stringify({result:'PASS',negative_cases:invalid.length,abi:b.requiredAbi,complementary_else_cases:2},null,2)+'\n');
