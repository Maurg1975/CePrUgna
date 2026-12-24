#!/usr/bin/env node
'use strict';
// CePrUgna Diagnostics 0.1.0 RC1: read-only validation using the unmodified 2.5.11 toolchain.
// No heuristic rewrites of error text, compiler output, assembly or binaries.
const fs=require('node:fs');
const path=require('node:path');
const crypto=require('node:crypto');
const sdk=require('./CORE/cepr_sdk_core_v0.5.0_EVENTS_RC1.js');
const language=require('./CORE/cepr_lang_core_v0.17.7_STABLE.js')(sdk);

const HELP=`CePrUgna Diagnostics 0.1.0 RC1 (Node.js)
Usage:
  node cepr_diagnostics.js cepr [PROGRAM.project] SOURCE.cepr [LIBRARY.cpl.json ...] [--json]
  node cepr_diagnostics.js asm SOURCE.asm [--json]
  node cepr_diagnostics.js sdk PROJECT.sdk-project SOURCE.asm [LIBRARY.cpl.json ...] [--json]

Read-only validation: does not write .bin, .asm or .sdk-project files.
The regular build command remains compile_cepr.js.
Exit status: 0 valid, 1 source/build error, 2 invocation or input-file error.
`;

const hints=[
  {re:/ambiguous compiler operation/i,code:'CEPR_AMBIGUOUS_OPERATION',text:'Write the qualified NAMESPACE OPERATION to select the library explicitly.'},
  {re:/unknown compiler operation/i,code:'CEPR_UNKNOWN_OPERATION',text:'Check the operation spelling and its namespace; compare with the library PUBLIC declarations.'},
  {re:/unknown symbol/i,code:'UNKNOWN_SYMBOL',text:'Check the identifier spelling and ensure it is declared or defined before use.'},
  {re:/missing (?:CePr )?library/i,code:'MISSING_LIBRARY',text:'Pass the required .cpl.json after the source file and verify the USE version.'},
  {re:/duplicate (?:PUBLIC|USE|COMMAND|LIBRARY|symbol|compiler)/i,code:'DUPLICATE_NAME',text:'Remove or rename the duplicate declaration; namespace operations must be unique.'},
  {re:/without an open block|is missing END|does not match open block/i,code:'BLOCK_MISMATCH',text:'Balance DEFINE/IF/LOOP blocks with their matching END statement.'},
  {re:/out of range|exceeds|refusing silent truncation/i,code:'OUT_OF_RANGE',text:'Use a value permitted by the operand type or instruction encoding.'},
  {re:/unsupported (?:op|instruction|MOV|ADD)|cannot parse|bad (?:MOV|ADD|JMP|JZ|CALL|LEA|RET|SHR)/i,code:'ASM_SYNTAX',text:'Check the ISA mnemonic, operand count and register class (R0-R3 or A0-A3).'},
  {re:/FORMAT CPM6|M5 image/i,code:'MODULE_FORMAT',text:'Check the target module format in the .project declaration.'},
  {re:/unknown .* operation|not a public library operation/i,code:'UNKNOWN_LIBRARY_OPERATION',text:'Check the library namespace, PUBLIC operation and USE declaration.'}
];
function hintFor(message){return hints.find(h=>h.re.test(message))||{code:'TOOLCHAIN_ERROR',text:null};}
function readFile(p){return fs.readFileSync(p,'utf8');}
function uniqueAsmLine(source,msg){
  // Only assign a location if the assembler echoed an exact, uniquely matching instruction.
  const m=msg.match(/(?:unsupported instruction|cannot parse|bad (?:ADD|MOV))\s+'([^']+)'/i);
  if(!m)return null;
  const expected=m[1].trim();
  const hits=[];
  source.replace(/\r/g,'').split('\n').forEach((raw,i)=>{
    const s=raw.split(';')[0].trim().replace(/^[A-Za-z_][A-Za-z0-9_]*:\s*/,'').trim();
    if(s===expected) hits.push(i+1);
  });
  return hits.length===1?hits[0]:null;
}
function position(mode,phase,message,projectPath,sourcePath,sourceText){
  let m=message.match(/\bproject line\s+(\d+)\b/i);
  if(m&&projectPath) return {file:projectPath,line:Number(m[1]),kind:'project'};
  if(m&&!projectPath)return null; // Generated project directives in standalone .cepr have no 1:1 project-line mapping.
  if(phase==='language'){
    m=message.match(/\bline\s+(\d+)\b/i);
    if(m) return {file:sourcePath,line:Number(m[1]),kind:'CePr source'};
  }
  if(phase==='assembler'){
    m=message.match(/\bline\s+(\d+)\b/i);
    const n=m?Number(m[1]):uniqueAsmLine(sourceText,message);
    if(n) return {file:sourcePath,line:n,kind:'assembler source'};
  }
  // SDK/linker lines may refer to expanded/generated code; never mislabel them as user source lines.
  return null;
}
function makeDiagnostic(mode,phase,error,projectPath,sourcePath,sourceText,projectText){
  const message=String(error?.message||error),hint=hintFor(message);
  const location=position(mode,phase,message,projectPath,sourcePath,sourceText);
  if(location){
    const text=(location.kind==='project'?projectText:sourceText).replace(/\r/g,'').split('\n');
    if(location.line>=1&&location.line<=text.length)location.sourceLine=text[location.line-1];
    else return {severity:'error',code:hint.code,phase,message,hint:hint.text,location:null};
  }
  return {severity:'error',code:hint.code,phase,message,hint:hint.text,location};
}
function run(mode,paths){
  const standalone=mode==='cepr'&&/\.cepr$/i.test(paths[0]||'');
  const projectPath=mode==='asm'||standalone?null:paths[0];
  const sourcePath=mode==='asm'||standalone?paths[0]:paths[1];
  const libraryPaths=mode==='asm'?[]:paths.slice(standalone?1:2);
  let projectText='',sourceText='';
  let phase='input';
  try{
    if(projectPath) projectText=readFile(projectPath);
    sourceText=readFile(sourcePath);
    const libraries=[];
    for(const libPath of libraryPaths){
      let raw;
      try{raw=JSON.parse(readFile(libPath));}
      catch(e){throw new Error(`library input ${libPath}: ${e.message}`);}
      libraries.push(raw);
    }
    phase='libraries';
    const normalized=libraries.map(sdk.normalizePackage);
    let bytes,kind,extra={};
    if(mode==='cepr'){
      phase='language';
      const c=language.compile(projectText,sourceText,normalized);
      kind=c.project.kind;
      if(kind==='LIBRARY'){
        // The language compiler has already validated and built this library package.
        const json=JSON.stringify(c.libraryPackage,null,2)+'\n';
        bytes=Buffer.from(json,'utf8');
        extra={artifact:'library .cpl.json',bytes:bytes.length};
      } else {
        phase='linker';
        const b=sdk.buildModule(c.sdkProject,c.assemblySource,normalized);
        bytes=Buffer.from(b.bytes);
        extra={artifact:'module .bin',bytes:bytes.length,format:b.format};
      }
    }else if(mode==='asm'){
      phase='assembler';
      const a=sdk.assemble(sourceText);
      bytes=Buffer.from(a.bytes);
      kind='ASSEMBLY';
      extra={artifact:'raw assembled bytes',bytes:bytes.length,symbols:Object.keys(a.symbols).length};
    }else{
      phase='linker';
      const b=sdk.buildModule(projectText,sourceText,normalized);
      bytes=Buffer.from(b.bytes);
      kind='SDK MODULE';
      extra={artifact:'module .bin',bytes:bytes.length,format:b.format};
    }
    return {result:'PASS',mode,kind,...extra,sha256:crypto.createHash('sha256').update(bytes).digest('hex'),diagnostics:[]};
  }catch(e){
    const diag=makeDiagnostic(mode,phase,e,projectPath,sourcePath,sourceText,projectText);
    return {result:'FAIL',mode,diagnostics:[diag],inputError:phase==='input'||/library input /.test(String(e.message))};
  }
}
function pretty(report){
  if(report.result==='PASS')return `PASS [${report.mode}] ${report.artifact}: ${report.bytes} bytes SHA256 ${report.sha256}`;
  const d=report.diagnostics[0];
  let s=`ERROR [${d.code}] (${d.phase}): ${d.message}`;
  if(d.location){
    const l=d.location;
    s+=`\n  at ${l.file}:${l.line} (${l.kind})`;
    if(l.sourceLine!==undefined) s+=`\n  ${String(l.line).padStart(4)} | ${l.sourceLine}`;
  }
  if(d.hint)s+=`\n  HINT: ${d.hint}`;
  if(d.phase==='linker')s+='\n  NOTE: linker line numbers may refer to generated/linked assembly, not the original source.';
  return s;
}
function main(argv){
  const json=argv.includes('--json');
  const args=argv.filter(a=>a!=='--json');
  if(args.length===0||args[0]==='--help'||args[0]==='-h'){
    process.stdout.write(HELP);return args.length?0:2;
  }
  const mode=args.shift();
  const valid=['cepr','asm','sdk'];
  if(!valid.includes(mode)||args.some(a=>a.startsWith('--'))||args.length<(mode==='asm'||(mode==='cepr'&&/\.cepr$/i.test(args[0]||''))?1:2)){
    process.stderr.write(HELP);return 2;
  }
  const report=run(mode,args);
  const output=json?JSON.stringify(report,null,2):pretty(report);
  (json?process.stdout:report.result==='PASS'?process.stdout:process.stderr).write(output+'\n');
  return report.result==='PASS'?0:report.inputError?2:1;
}
if(require.main===module)process.exitCode=main(process.argv.slice(2));
module.exports={run,pretty,makeDiagnostic};
