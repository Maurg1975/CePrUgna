'use strict';
const fs=require('fs'),path=require('path'),assert=require('assert');
const root=path.resolve(__dirname,'..'),sdkdir=path.join(root,'06_ENDPOINT_SDK');
const SDK=require(path.join(sdkdir,'cepr_sdk_core_v0.5.0_EVENTS_RC1.js'));
const L=require(path.join(sdkdir,'cepr_lang_core_v0.17.3_STABLE.js'))(SDK);
const BASE=require('./reference/cepr_sdk_core_v0.3.23_OUTPUT_BATCH_RC1.js');
const BL=require('./reference/cepr_lang_core_v0.15.7_OUTPUT_BATCH_RC1.js')(BASE);
const project='MODULE EPTEST\nVERSION 0 1 0\nCOMMAND RUN RUN\n';
function build(source,lang=L,sdk=SDK){const c=lang.compile(project,source,[]);return sdk.buildModule(c.sdkProject,c.assemblySource,[])}
const pre='ARRAY BUF BYTE 4 0\nVAR ST U16 0\nVAR GOT U16 0\n';
const body=s=>pre+'DEFINE RUN\n'+s+'\nRETURN\nEND\n';
for(const s of ['ENDPOINT TRANSMIT 0 1 BUF 0 ST','ENDPOINT TRANSMIT 4 1 BUF 0 ST','ENDPOINT TRANSMIT 256 1 BUF 0 ST','ENDPOINT TRANSMIT 5 256 BUF 0 ST','ENDPOINT TRANSMIT 5 1 BUF 5 ST','ENDPOINT RECEIVE 5 1 BUF 4 ST ST','ENDPOINT RECEIVE 5 1 BUF 4 GOT GOT'])assert.throws(()=>build(body(s)),/ENDPOINT/);
assert.throws(()=>build(body('ENDPOINT TRANSMIT 5 9 BUF 0 ST\nSTREAM SEND BUF 0 ST')),/both raw STREAM/);
console.log('PASS: compiler bounds, reserved endpoints, destination aliases and mixed STREAM/ENDPOINT rejection');
// Local arrays/scalars and variable counts execute on the actual CPU in the
// companion suite, with guard storage adjacent to the array.
const probe=`DEFINE RUN
    ARRAY BUF BYTE 4 77
    VAR N U16 5
    VAR ST U16 99
    VAR GOT U16 99
    ENDPOINT TRANSMIT 5 1 BUF N ST
    PRINT ST 10
    NL
    ENDPOINT RECEIVE 5 10 BUF N GOT ST
    PRINT GOT 10
    NL
    PRINT ST 10
    NL
    SET N 0
    ENDPOINT TRANSMIT 5 9 BUF N ST
    PRINT ST 10
    NL
    RETURN
END
`;
const b=build(probe);assert.deepStrictEqual(b.requiredAbi,{major:0,minor:8,features:0x20f});
fs.writeFileSync(path.join(__dirname,'fixtures/EPTEST.cepr'),probe);
fs.writeFileSync(path.join(__dirname,'fixtures/EPTEST.project'),project);
fs.writeFileSync(path.join(__dirname,'fixtures/EPTEST.bin'),Buffer.from(b.bytes));
console.log('PASS: ABI 0.8 / feature 0x0200 and compiled local-buffer probe');
const originals=fs.readdirSync(path.join(__dirname,'fixtures')).filter(n=>n.endsWith('.cepr')&&n!=='EPTEST.cepr');
const comparisons=[];
for(const name of originals){
  const src=fs.readFileSync(path.join(__dirname,'fixtures',name),'utf8');
  if(!/^DEFINE RUN\s*$/m.test(src))continue;
  // These fixtures have no external package requirement. Unsupported game
  // libraries are intentionally excluded from this compiler-only comparison;
  // the unmodified game binaries are exercised by the OS regression suite.
  let old;try{old=build(src,BL,BASE)}catch(e){if(/unknown compiler operation|unknown namespace|unknown library/.test(e.message))continue;throw e}
  const now=build(src);assert(Buffer.from(now.bytes).equals(Buffer.from(old.bytes)),name);
  comparisons.push(name);
}
assert(comparisons.length>=8,comparisons.length);
fs.writeFileSync(path.join(__dirname,'results/compiler_endpoints.json'),JSON.stringify({result:'PASS',legacy_byte_identical:comparisons,negative_cases:8},null,2)+'\n');
console.log('PASS: '+comparisons.length+' legacy modules compile byte-identically with both toolchains');
