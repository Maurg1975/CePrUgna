// CePr 0.17.7 TEXT RC5: bounded two-byte scans; RC4 MEM/SEQ unchanged.
'use strict';

function createCeprLang(CeprSDK){
  if(!CeprSDK) throw new Error('CeprSDK required');

  function ident(s, what='identifier'){
    s=String(s||'').toUpperCase();
    if(!/^[A-Z_][A-Z0-9_]{0,30}$/.test(s)) throw new Error(`invalid ${what} '${s}'`);
    return s;
  }
  function stripComment(line){
    line=String(line); let quoted=false;
    for(let i=0;i<line.length;i++){
      const c=line[i];
      if(c==='"'){
        if(quoted && line[i+1]==='"'){i++;continue;}
        quoted=!quoted; continue;
      }
      if(c===';' && !quoted) return line.slice(0,i).trim();
    }
    return line.trim();
  }
  function toks(line,ln){try{return CeprSDK.tokenizeSDK(line);}catch(e){throw new Error(`line ${ln}: ${e.message}`);}}
  function opKey(ns,op){return `${String(ns).toUpperCase()}.${String(op).toUpperCase()}`;}

  class Registry{
    constructor(){this.map=new Map();this.libs=new Map();this.byOperation=new Map();this.standardOwners=new Map();}
    addLibrary(lib){
      const ns=ident(lib.name,'namespace');
      if(this.libs.has(ns)) throw new Error(`duplicate compiler library ${ns}`);
      const standard=lib.standard!==false;
      const norm={name:ns,version:String(lib.version||'0.0.0'),description:String(lib.description||''),standard,ops:[]};
      for(const raw of lib.operations||[]){
        const op=ident(raw.name,'operation'),d={...raw,namespace:ns,name:op,standard};
        const k=opKey(ns,op); if(this.map.has(k)) throw new Error(`duplicate compiler operation ${k}`);
        if(standard){const owner=this.standardOwners.get(op);if(owner)throw new Error(`standard-library operation collision ${op}: ${owner} and ${ns}`);this.standardOwners.set(op,ns);}
        this.map.set(k,d); norm.ops.push(d);
        if(!this.byOperation.has(op))this.byOperation.set(op,[]);
        this.byOperation.get(op).push(d);
      }
      this.libs.set(ns,norm);return this;
    }
    get(ns,op){return this.map.get(opKey(ns,op));}
    candidates(op){return (this.byOperation.get(String(op).toUpperCase())||[]).slice();}
    resolveTokens(tokens,line){
      if(!tokens.length||tokens[0].quoted)throw new Error(`line ${line}: expected operation [arguments ...]`);
      const first=ident(tokens[0].value,'operation');
      // Explicit canonical form: NAMESPACE OPERATION args...
      if(this.libs.has(first)){
        if(tokens.length<2||tokens[1].quoted)throw new Error(`line ${line}: namespace ${first} requires an operation name`);
        const op=ident(tokens[1].value,'operation'),def=this.get(first,op);
        if(!def)throw new Error(`line ${line}: unknown compiler operation ${first} ${op}`);
        return{ns:first,op,def,args:tokens.slice(2),explicit:true};
      }
      // Short form: OPERATION args...; legal only when globally unambiguous.
      const found=this.candidates(first);
      if(!found.length)throw new Error(`line ${line}: unknown compiler operation ${first}`);
      if(found.length>1){
        const choices=found.map(d=>`${d.namespace} ${d.name}`).sort().join(', ');
        throw new Error(`line ${line}: ambiguous compiler operation ${first}; namespace required: ${choices}`);
      }
      const def=found[0];
      return{ns:def.namespace,op:def.name,def,args:tokens.slice(1),explicit:false};
    }
    list(){return Array.from(this.libs.values());}
  }

  // Scan DEFINE headers before parsing operations so calls may precede definitions.
  // The scan only determines VOID vs value-returning. The existing FUNC CALL
  // compiler remains the single type/arity/code-generation authority.
  function localFunctionHeaders(lines){
    const found=new Map(),valueTypes=new Set(['VOID','BYTE','U16','S16','U32','STR']);
    for(let i=0;i<lines.length;i++){
      const clean=stripComment(lines[i]);if(!clean)continue;
      const ts=toks(clean,i+1);
      if(!ts.length||ts[0].quoted)continue;
      const first=String(ts[0].value).toUpperCase();
      const offset=first==='DEFINE'?1:(first==='FUNC'&&ts[1]&&!ts[1].quoted&&String(ts[1].value).toUpperCase()==='DEFINE'?2:-1);
      if(offset<0||!ts[offset]||ts[offset].quoted)continue;
      const name=ident(ts[offset].value,'function');
      const after=ts.slice(offset+1).map(x=>x.quoted?null:String(x.value).toUpperCase());
      let ret='VOID';
      if(after[0]==='SIGNATURE'&&after[1]==='RETURNS'&&valueTypes.has(after[2]))ret=after[2];
      else if(valueTypes.has(after[0]))ret=after[0];
      // Duplicate DEFINE and invalid signatures are diagnosed by declareFunction.
      if(!found.has(name))found.set(name,{ret,line:i+1});
    }
    return found;
  }

  function parseSource(source,registry){
    const root={type:'root',children:[],line:0},stack=[root];
    const lines=String(source||'').replace(/\r/g,'').split('\n');
    const locals=localFunctionHeaders(lines);
    for(let i=0;i<lines.length;i++){
      const ln=i+1,clean=stripComment(lines[i]); if(!clean)continue;
      const t=toks(clean,ln); if(!t.length)continue;
      if(!t[0].quoted&&t[0].value.toUpperCase()==='END'){
        if(t.length>2||t.slice(1).some(x=>x.quoted))throw new Error(`line ${ln}: END takes at most one optional block tag`);
        if(stack.length===1)throw new Error(`line ${ln}: END without an open block`);
        if(t.length===2){const tag=ident(t[1].value,'END block tag'),top=stack[stack.length-1];if(tag!==top.op&&tag!==top.ns)throw new Error(`line ${ln}: END ${tag} does not match open block ${top.ns} ${top.op} from line ${top.line}`);}
        stack.pop();continue;
      }
      // Local functions use the same call shape as library operations:
      //   FEED dest args...   == CALL dest FEED args... (non-VOID)
      //   RESET args...       == CALL RESET args...      (VOID)
      // Only unclaimed names are eligible; standard operations and explicit
      // namespaces keep precedence. CALL remains the disambiguation escape.
      let resolved=t,implicitLocal=false;
      const head=t[0].quoted?null:String(t[0].value).toUpperCase();
      if(head&&locals.has(head)&&!registry.libs.has(head)&&registry.candidates(head).length===0){
        const meta=locals.get(head),call={value:'CALL',quoted:false},target={value:head,quoted:false};
        if(meta.ret==='VOID')resolved=[call,target,...t.slice(1)];
        else {
          if(t.length<2)throw new Error(`line ${ln}: local function ${head} returns ${meta.ret}; provide a destination or use CALL <dest> ${head}`);
          resolved=[call,t[1],target,...t.slice(2)];
        }
        implicitLocal=true;
      }
      const r=registry.resolveTokens(resolved,ln);
      const node={type:'op',ns:r.ns,op:r.op,args:r.args,line:ln,raw:lines[i],children:[],def:r.def,explicitNamespace:r.explicit,implicitLocal};
      stack[stack.length-1].children.push(node);if(r.def.block)stack.push(node);
    }
    if(stack.length!==1){const n=stack[stack.length-1];throw new Error(`line ${n.line}: block ${n.ns} ${n.op} is missing END`);}
    return root;
  }

  function parseProject(text){
    const p={kind:null,module:null,library:null,name:null,version:[0,3,0],format:5,formatSeen:false,uses:[],publics:[],commands:[]};
    const lines=String(text||'').replace(/\r/g,'').split('\n');
    for(let i=0;i<lines.length;i++){
      const ln=i+1,clean=stripComment(lines[i]);if(!clean)continue;const t=toks(clean,ln);if(!t.length)continue;
      if(t[0].quoted)throw new Error(`project line ${ln}: directive cannot be quoted`);const d=t[0].value.toUpperCase();
      if(d==='REM')continue;
      if(d==='FORMAT'){
        if(t.length!==2||t[1].quoted||!['CPM5','CPM6'].includes(t[1].value.toUpperCase())||p.formatSeen)throw new Error(`project line ${ln}: FORMAT CPM5 or FORMAT CPM6 (once)`);
        p.format=t[1].value.toUpperCase()==='CPM6'?6:5;p.formatSeen=true;continue;
      }
      if(d==='MODULE'){
        if(t.length!==2||t[1].quoted)throw new Error(`project line ${ln}: MODULE <name>`);
        if(p.kind)throw new Error(`project line ${ln}: choose exactly one of MODULE or LIBRARY`);
        p.kind='MODULE';p.module=ident(t[1].value,'module name');p.name=p.module;continue;
      }
      if(d==='LIBRARY'){
        if(t.length!==2||t[1].quoted)throw new Error(`project line ${ln}: LIBRARY <namespace>`);
        if(p.kind)throw new Error(`project line ${ln}: choose exactly one of MODULE or LIBRARY`);
        p.kind='LIBRARY';p.library=ident(t[1].value,'library namespace');p.name=p.library;continue;
      }
      if(d==='VERSION'){if(t.length!==4||t.slice(1).some(x=>x.quoted||!/^\d+$/.test(x.value)))throw new Error(`project line ${ln}: VERSION <major> <minor> <patch>`);p.version=t.slice(1).map(x=>Number(x.value));if(p.version.some(x=>x<0||x>65535))throw new Error(`project line ${ln}: version field out of range`);continue;}
      if(d==='USE'){
        if(t.length!==3||t[1].quoted||t[2].quoted)throw new Error(`project line ${ln}: USE <namespace> <major|major.minor.patch>`);
        const req=CeprSDK.parseUseRequirement(t[2].value,`project line ${ln}`);
        p.uses.push({name:ident(t[1].value,'USE namespace'),...req});continue;
      }
      if(d==='PUBLIC'){
        if(t.length<2||t.length>3||t.slice(1).some(x=>x.quoted))throw new Error(`project line ${ln}: PUBLIC <operation> [function]`);
        const op=ident(t[1].value,'public operation'),func=ident((t[2]||t[1]).value,'public function');p.publics.push({name:op,func});continue;
      }
      if(d==='COMMAND'){
        if(t.length!==3||t[1].quoted||t[2].quoted)throw new Error(`project line ${ln}: COMMAND <shell-name> <function>`);
        p.commands.push({name:ident(t[1].value,'command name'),func:ident(t[2].value,'function name')});continue;
      }
      throw new Error(`project line ${ln}: unsupported directive ${t[0].value}`);
    }
    if(!p.kind)throw new Error('MODULE or LIBRARY name is required');
    if(p.kind==='MODULE'&&!p.commands.length)throw new Error('MODULE project requires at least one COMMAND');
    if(p.kind==='LIBRARY'&&p.format===6)throw new Error('FORMAT CPM6 applies only to MODULE projects, not reusable libraries');
    if(p.kind==='LIBRARY'&&p.commands.length)throw new Error('LIBRARY project cannot declare COMMAND; expose functions with PUBLIC');
    if(p.kind==='MODULE'&&p.publics.length)throw new Error('MODULE project cannot declare PUBLIC; use COMMAND for Shell exports');
    const useSeen=new Set();for(const u of p.uses){if(useSeen.has(u.name))throw new Error(`duplicate USE ${u.name}`);if(u.name===p.name)throw new Error(`USE ${u.name}: project cannot import itself`);useSeen.add(u.name);}
    const seen=new Set();for(const c of p.commands){if(seen.has(c.name))throw new Error(`duplicate COMMAND ${c.name}`);seen.add(c.name);}
    const pubSeen=new Set();for(const x of p.publics){if(pubSeen.has(x.name))throw new Error(`duplicate PUBLIC ${x.name}`);pubSeen.add(x.name);}
    return p;
  }

  // Standalone .cepr metadata is accepted only at top level. Blank the metadata
  // lines rather than deleting them: all compiler errors retain their source line.
  // Legacy .project-only programs follow the original compiler path unchanged.
  function splitSourceMetadata(source){
    const lines=String(source||'').replace(/\r/g,'').split('\n'),decls=[];
    const blocks=[];
    const kinds=new Set(['MODULE','LIBRARY','VERSION','FORMAT','USE','COMMAND','PUBLIC']);
    const out=lines.slice();
    for(let i=0;i<lines.length;i++){
      const clean=stripComment(lines[i]);if(!clean)continue;
      const ts=toks(clean,i+1);if(!ts.length||ts[0].quoted)continue;
      const first=String(ts[0].value).toUpperCase();
      if(kinds.has(first)){
        if(blocks.length)throw new Error(`line ${i+1}: ${first} declaration must be at top level (outside DEFINE/IF/WHILE)`);
        decls.push({line:i+1,text:clean});out[i]='';continue;
      }
      if(first==='END'){if(blocks.length)blocks.pop();continue;}
      let op=first;
      if((first==='FUNC'||first==='FLOW')&&ts[1]&&!ts[1].quoted)op=String(ts[1].value).toUpperCase();
      if(op==='DEFINE'||op==='IF'||op==='WHILE')blocks.push({line:i+1,op});
    }
    return{source:out.join('\n'),decls};
  }
  // Canonical declarations are stored in the .cepr unit. A legacy .project may
  // provide declarations that are absent in the unit, but may not contradict it.
  function mergeProjectMetadata(projectText,sourceMetadata){
    const records=[];
    const add=(text,origin,line)=>{
      const ts=toks(text,line);
      if(!ts.length||ts[0].quoted)return;
      const op=String(ts[0].value).toUpperCase();if(op==='REM')return;
      const parts=ts.map(t=>t.quoted?'"'+t.value+'"':String(t.value).toUpperCase());
      const key=op==='MODULE'||op==='LIBRARY'?'KIND':op==='VERSION'||op==='FORMAT'?op:
        (op==='COMMAND'||op==='PUBLIC'||op==='USE')?op+' '+(parts[1]||''):op+' '+line+' '+origin;
      const existing=records.find(r=>r.key===key);
      if(existing){
        if(existing.parts.join('\u0000')!==parts.join('\u0000'))
          throw new Error(`conflicting ${op} declaration: ${existing.origin} line ${existing.line} (${existing.text}) vs ${origin} line ${line} (${text})`);
        return;
      }
      records.push({key,parts,origin,line,text});
    };
    // Validate the original project independently when complete, so old users
    // retain diagnostics with accurate original project line numbers.
    if(String(projectText||'').trim()){
      const lines=String(projectText).replace(/\r/g,'').split('\n');
      for(let i=0;i<lines.length;i++){const text=stripComment(lines[i]);if(text)add(text,'project',i+1);}
    }
    for(const r of sourceMetadata.decls)add(r.text,'source',r.line);
    return records.map(r=>r.text).join('\n')+'\n';
  }

  function cloneRegistry(base){
    const out=new Registry();
    for(const l of base.list())out.addLibrary({name:l.name,version:l.version,description:l.description,standard:l.standard,operations:l.ops.map(o=>({...o}))});
    return out;
  }

  function chooseImportedPackage(store,req){
    try{return CeprSDK.chooseLibrary(store,req.name,req);}catch(e){
      throw new Error(String(e.message).replace(/^missing library /,'missing CePr library '));
    }
  }

  function registerImportedLibrary(reg,pkg){
    if(reg.libs.has(pkg.name))throw new Error(`USE ${pkg.name}: namespace conflicts with a compiler library`);
    const operations=Object.values(pkg.functions).map(fn=>({name:fn.name,clobbersLink:true,compile(ctx,node){compileExternalCall(ctx,node,pkg.name,fn);}}));
    reg.addLibrary({name:pkg.name,version:pkg.version,description:`Imported CePr/SDK library ${pkg.name} ${pkg.version}`,standard:false,operations});
  }

  function registryForProject(project,libraryPackages){
    const reg=cloneRegistry(registry),store=(libraryPackages||[]).map(CeprSDK.normalizePackage),selected=[];
    for(const u of project.uses){const pkg=chooseImportedPackage(store,u);selected.push(pkg);registerImportedLibrary(reg,pkg);}
    return{registry:reg,selected};
  }

  function subtreeClobbersLink(node){const c=node.def?.clobbersLink;if(typeof c==='function'?c(node):c)return true;for(const x of node.children||[])if(subtreeClobbersLink(x))return true;return false;}

  class Context{
    constructor(project,registry){
      this.project=project;this.registry=registry;this.consts=new Map();this.vars=new Map();this.arrays=new Map();this.funcs=new Map();this.runtimeUses=new Map();
      this.symbolPrefix=`cepl_${String(project.name).toLowerCase()}`;
      this.lines=[];this.labelCounter=0;this.currentFunction=null;this.currentFunctionEnd=null;this.currentScope=null;this.scopeStack=[];this.scopeByNode=new Map();this.scopes=[];this.strings=[];this.stringMap=new Map();this.loopRegStack=[];this.stackBias=0;this.readOccurrences=0;this.needsReadHelper=false;
      this.stats={sourceOperations:0,blocks:0,conditions:0,compilerLibraries:new Set(),runtimeLibraries:new Set(),peepholeRemoved:0,directAbiCalls:0,branchFusions:0};
    }
    emit(...xs){for(const x of xs)if(x!==''&&x!=null)this.lines.push(String(x));}
    label(prefix){return `${this.symbolPrefix}_${prefix}_${this.labelCounter++}`;}
    useCompiler(ns){this.stats.compilerLibraries.add(ns);}
    enterScope(scope){if(!scope)return;this.scopeStack.push(scope);this.currentScope=scope;}
    leaveScope(){if(!this.scopeStack.length)throw new Error('internal: scope stack underflow');this.scopeStack.pop();this.currentScope=this.scopeStack[this.scopeStack.length-1]||null;}
    scopeFor(node){return this.scopeByNode.get(node)||null;}
    nearestAllocScope(node){if(!this.currentScope||!this.currentScope.allocatable)throw new Error(`line ${node.line}: declaration requires an allocatable scope`);return this.currentScope;}
    scopedSymbol(name){name=String(name).toUpperCase();for(let s=this.currentScope;s;s=s.parent){if(s.scalars?.has(name))return s.scalars.get(name);if(s.arrays?.has(name))return s.arrays.get(name);}return null;}
    literalU16(tok,node){
      if(tok.quoted)return null;const raw=String(tok.value),name=raw.toUpperCase();
      if(this.consts.has(name)){const c=this.consts.get(name);if(c.type==='BYTE'||c.type==='U16')return c.value;return null;}
      let v=null;if(/^0x[0-9a-f]+$/i.test(raw))v=parseInt(raw,16);else if(/^\d+$/.test(raw))v=parseInt(raw,10);if(v==null)return null;if(v<0||v>65535)throw new Error(`line ${node.line}: U16 literal ${raw} out of range`);return v;
    }
    literalByte(tok,node){const v=this.literalU16(tok,node);if(v==null)return null;if(v>255)throw new Error(`line ${node.line}: BYTE literal ${tok.value} out of range`);return v;}
    tryLiteralU16(tok,node){try{return this.literalU16(tok,node);}catch(_){return null;}}
    literalS16(tok,node){
      if(tok.quoted)return null;const raw=String(tok.value),name=raw.toUpperCase();
      if(this.consts.has(name)){const c=this.consts.get(name);if(c.type==='S16')return c.value; if(c.type==='BYTE')return c.value; return null;}
      let v=null;if(/^-?\d+$/.test(raw))v=parseInt(raw,10);else if(/^0x[0-9a-f]+$/i.test(raw)){const x=parseInt(raw,16);if(x<=0x7FFF)v=x;}
      if(v==null)return null;if(v<-32768||v>32767)throw new Error(`line ${node.line}: S16 literal ${raw} out of range`);return v;
    }
    literalWord16(tok,node){
      const sv=this.literalS16(tok,node);if(sv!=null)return sv&0xFFFF;
      return this.literalU16(tok,node);
    }
    literalU32(tok,node){
      if(tok.quoted)return null;const raw=String(tok.value),name=raw.toUpperCase();
      if(this.consts.has(name)){const c=this.consts.get(name);if(c.type==='U32')return c.value;return null;}
      let v=null;if(/^0x[0-9a-f]+$/i.test(raw))v=parseInt(raw,16);else if(/^\d+$/.test(raw))v=Number(raw);if(v==null)return null;if(v<0||v>0xFFFFFFFF)throw new Error(`line ${node.line}: U32 literal ${raw} out of range`);return v>>>0;
    }
    signed16(tok,node){if(tok.quoted)throw new Error(`line ${node.line}: expected signed 16-bit offset`);const s=tok.value;let v=null;if(/^-?\d+$/.test(s))v=parseInt(s,10);else if(/^0x[0-9a-f]+$/i.test(s))v=parseInt(s,16);if(v==null||v<-32768||v>32767)throw new Error(`line ${node.line}: offset ${s} out of signed 16-bit range`);return v;}
    symbolInfo(name,node){name=ident(name,'symbol');const scoped=this.scopedSymbol(name);if(scoped)return scoped;if(this.currentFunction?.paramMap?.has(name))return this.currentFunction.paramMap.get(name);if(this.vars.has(name))return this.vars.get(name);if(this.arrays.has(name))return this.arrays.get(name);if(this.consts.has(name))return this.consts.get(name);throw new Error(`line ${node.line}: unknown symbol ${name}`);}
    varInfo(name,node){const v=this.symbolInfo(name,node);if(v.kind==='array')throw new Error(`line ${node.line}: ${v.name} is an array, not a scalar`);if(v.kind==='const')throw new Error(`line ${node.line}: ${v.name} is constant and not writable`);return v;}
    valueType(tok,node){
      if(tok.quoted)return 'STR';const raw=String(tok.value);
      if(/^-\d+$/.test(raw)){const v=Number(raw);if(!Number.isFinite(v)||v<-32768)throw new Error(`line ${node.line}: signed literal ${raw} out of S16 range`);return 'S16';}
      if(/^0x[0-9a-f]+$/i.test(raw)||/^\d+$/.test(raw)){const v=Number(raw);if(!Number.isFinite(v)||v<0||v>0xFFFFFFFF)throw new Error(`line ${node.line}: numeric literal ${raw} out of range`);return v<=65535?'U16':'U32';}
      const n=ident(tok.value,'value');if(this.consts.has(n))return this.consts.get(n).type;if(this.arrayByName(n))return 'U32';return this.varInfo(n,node).type;
    }
    addrOfStorage(v,areg){if(v.kind==='param'||v.kind==='local'||(v.kind==='array'&&v.local)){this.emit(`    MOV ${areg},A3`);const off=(v.offset||0)+this.stackBias;if(off)this.emit(`    ADD ${areg},#${off}`);}else this.emit(`    LEA ${areg},${v.label}`);}
    stackStorageOffset(v,extra=0){if(v.kind!=='param'&&v.kind!=='local')return null;const off=(v.offset||0)+this.stackBias+extra;return off>=0&&off<=32767?off:null;}
    emitStackLoad(v,reg,extra=0){const off=this.stackStorageOffset(v,extra);if(off==null)return false;this.emit(off===0?`    MOV ${reg},[A3]`:`    MOV ${reg},[A3+${off}]`);this.stats.stackRelativeLoads=(this.stats.stackRelativeLoads||0)+1;return true;}
    emitStackStore(v,reg,extra=0){const off=this.stackStorageOffset(v,extra);if(off==null)return false;this.emit(off===0?`    MOV [A3],${reg}`:`    MOV [A3+${off}],${reg}`);this.stats.stackRelativeStores=(this.stats.stackRelativeStores||0)+1;return true;}
    loadU16(tok,reg,node,addrReg='A0'){
      const lit=this.literalU16(tok,node);if(lit!=null){this.emit(`    MOV ${reg},#${lit}`);return;}
      if(tok.quoted)throw new Error(`line ${node.line}: expected U16/BYTE value`);const n=ident(tok.value,'value');if(this.consts.has(n))throw new Error(`line ${node.line}: constant ${n} is not U16/BYTE`);const v=this.varInfo(n,node);if(v.type!=='U16'&&v.type!=='BYTE')throw new Error(`line ${node.line}: ${v.name} is not U16/BYTE`);if(this.emitStackLoad(v,reg))return;this.addrOfStorage(v,addrReg);this.emit(`    MOV ${reg},[${addrReg}]`);
    }
    loadS16(tok,reg,node,addrReg='A0'){
      const lit=this.literalS16(tok,node);if(lit!=null){this.emit(`    MOV ${reg},#${lit}`);return;}
      if(tok.quoted)throw new Error(`line ${node.line}: expected S16/BYTE value`);const n=ident(tok.value,'value');
      if(this.consts.has(n)){const c=this.consts.get(n);if(c.type==='S16'||c.type==='BYTE'){this.emit(`    MOV ${reg},#${c.value}`);return;}throw new Error(`line ${node.line}: constant ${n} is not S16/BYTE`);}
      const v=this.varInfo(n,node);if(v.type!=='S16'&&v.type!=='BYTE')throw new Error(`line ${node.line}: ${v.name} is not S16/BYTE`);if(this.emitStackLoad(v,reg))return;this.addrOfStorage(v,addrReg);this.emit(`    MOV ${reg},[${addrReg}]`);
    }
    loadWord16(tok,reg,node,addrReg='A0'){
      const lit=this.literalWord16(tok,node);if(lit!=null){this.emit(`    MOV ${reg},#${lit}`);return;}
      if(tok.quoted)throw new Error(`line ${node.line}: expected 16-bit value`);const n=ident(tok.value,'value');if(this.consts.has(n)){const c=this.consts.get(n);if(['BYTE','U16','S16'].includes(c.type)){this.emit(`    MOV ${reg},#${c.value}`);return;}throw new Error(`line ${node.line}: ${n} is not a 16-bit scalar`);}const v=this.varInfo(n,node);if(!['BYTE','U16','S16'].includes(v.type))throw new Error(`line ${node.line}: ${v.name} is not a 16-bit scalar`);if(this.emitStackLoad(v,reg))return;this.addrOfStorage(v,addrReg);this.emit(`    MOV ${reg},[${addrReg}]`);
    }
    loadByte(tok,reg,node,addrReg='A0'){
      const lit=this.literalByte(tok,node);if(lit!=null){this.emit(`    MOV ${reg},#${lit}`);return;}
      if(tok.quoted)throw new Error(`line ${node.line}: expected BYTE value`);const n=ident(tok.value,'value');if(this.consts.has(n)){const c=this.consts.get(n);if(c.type!=='BYTE')throw new Error(`line ${node.line}: ${n} is not BYTE`);this.emit(`    MOV ${reg},#${c.value}`);return;}const v=this.varInfo(n,node);if(v.type!=='BYTE')throw new Error(`line ${node.line}: ${v.name} is not BYTE`);if(this.emitStackLoad(v,reg))return;this.addrOfStorage(v,addrReg);this.emit(`    MOV ${reg},[${addrReg}]`);
    }
    storeU16(name,reg,node,addrReg='A0'){const v=this.varInfo(name,node);if(v.type!=='U16'&&v.type!=='BYTE')throw new Error(`line ${node.line}: ${v.name} is not U16/BYTE`);if(this.emitStackStore(v,reg))return;this.addrOfStorage(v,addrReg);this.emit(`    MOV [${addrReg}],${reg}`);}
    storeS16(name,reg,node,addrReg='A0'){const v=this.varInfo(name,node);if(v.type!=='S16')throw new Error(`line ${node.line}: ${v.name} is not S16`);if(this.emitStackStore(v,reg))return;this.addrOfStorage(v,addrReg);this.emit(`    MOV [${addrReg}],${reg}`);}
    loadU32(tok,areg,node){
      const lit=this.literalU32(tok,node);if(lit!=null){this.emit(`    MOV ${areg},#${lit}`);return;}
      if(tok.quoted)throw new Error(`line ${node.line}: expected U32 value`);const n=ident(tok.value,'value');
      const ar=this.arrayByName(n);if(ar){this.addrOfStorage(ar,areg);return;}
      if(this.consts.has(n))throw new Error(`line ${node.line}: constant ${n} is not U32`);
      const v=this.varInfo(n,node);if(v.type!=='U32')throw new Error(`line ${node.line}: ${v.name} is not U32`);const tmp=areg==='A0'?'A1':'A0';this.addrOfStorage(v,tmp);this.emit(`    MOV ${areg},[${tmp}]`);
    }
    storeU32(name,areg,node){const v=this.varInfo(name,node);if(v.type!=='U32')throw new Error(`line ${node.line}: ${v.name} is not writable U32`);const tmp=areg==='A0'?'A1':'A0';this.addrOfStorage(v,tmp);this.emit(`    MOV [${tmp}],${areg}`);}
    loadU32Words(tok,lowReg,highReg,node,addrReg='A0'){
      const lit=this.literalU32(tok,node);if(lit!=null){this.emit(`    MOV ${lowReg},#${lit&0xFFFF}`,`    MOV ${highReg},#${(lit>>>16)&0xFFFF}`);return;}
      if(tok.quoted)throw new Error(`line ${node.line}: expected U32 value`);const n=ident(tok.value,'value'),ar=this.arrayByName(n);
      if(ar){this.addrOfStorage(ar,addrReg);this.emit('    ADD A3,#-4');this.stackBias+=4;this.emit(`    MOV [A3],${addrReg}`,`    MOV ${lowReg},[A3]`,`    MOV ${highReg},[A3+2]`,'    ADD A3,#4');this.stackBias-=4;return;}
      const v=this.varInfo(n,node);if(v.type!=='U32')throw new Error(`line ${node.line}: ${v.name} is not U32`);const off=this.stackStorageOffset(v);if(off!=null&&off<=32765){this.emit(off===0?`    MOV ${lowReg},[A3]`:`    MOV ${lowReg},[A3+${off}]`,`    MOV ${highReg},[A3+${off+2}]`);this.stats.stackRelativeLoads=(this.stats.stackRelativeLoads||0)+2;return;}this.addrOfStorage(v,addrReg);this.emit(`    MOV ${lowReg},[${addrReg}]`,`    MOV ${highReg},[${addrReg}+2]`);
    }
    storeU32Words(name,lowReg,highReg,node,addrReg='A0'){const v=this.varInfo(name,node);if(v.type!=='U32')throw new Error(`line ${node.line}: ${v.name} is not writable U32`);const off=this.stackStorageOffset(v);if(off!=null&&off<=32765){this.emit(off===0?`    MOV [A3],${lowReg}`:`    MOV [A3+${off}],${lowReg}`,`    MOV [A3+${off+2}],${highReg}`);this.stats.stackRelativeStores=(this.stats.stackRelativeStores||0)+2;return;}this.addrOfStorage(v,addrReg);this.emit(`    MOV [${addrReg}],${lowReg}`,`    MOV [${addrReg}+2],${highReg}`);}
    emitAddUnsigned16ToAddr(areg,reg,tmp='R2',thr='R3'){
      const low=this.label('addr_u16_low'),done=this.label('addr_u16_done');this.emit(`    MOV ${tmp},${reg}`,`    MOV ${thr},#0x8000`,`    LT ${tmp},${thr}`,`    JZ ${tmp},${low}`,`    ADD ${areg},${reg}`,`    JMP ${done}`,`${low}:`,`    ADD ${reg},#-32768`,`    ADD ${areg},#16384`,`    ADD ${areg},#16384`,`    ADD ${areg},${reg}`,`${done}:`);
    }
    loadString(tok,areg,node){
      if(tok.quoted){const l=this.stringLiteral(tok.value);this.emit(`    LEA ${areg},${l}`);return;}
      const n=ident(tok.value,'text');if(this.consts.has(n)){const c=this.consts.get(n);if(c.type!=='STR')throw new Error(`line ${node.line}: ${n} is not STR`);const l=this.stringLiteral(c.value);this.emit(`    LEA ${areg},${l}`);return;}
      const ar=this.arrayByName(n);if(ar){if(ar.type!=='BYTE')throw new Error(`line ${node.line}: ${n} is not a BYTE text buffer`);this.addrOfStorage(ar,areg);return;}
      const v=this.varInfo(n,node);if(v.type==='U32'){this.loadU32(tok,areg,node);return;}if(v.type!=='STR')throw new Error(`line ${node.line}: ${v.name} is not STR/U32/BYTE-array text`);const tmp=areg==='A0'?'A1':'A0';this.addrOfStorage(v,tmp);this.emit(`    MOV ${areg},[${tmp}]`);
    }
    loadTextAddress(tok,areg,node){
      // TEXTCOPY/COMPARE need both address registers: preserve the other one.
      // Dereference scalar STR/U32 storage through the requested register itself.
      if(!tok.quoted){
        const n=ident(tok.value,'text');
        if(!this.consts.has(n)&&!this.arrayByName(n)){
          const v=this.varInfo(n,node);
          if(v.type==='STR'||v.type==='U32'){
            this.addrOfStorage(v,areg);this.emit(`    MOV ${areg},[${areg}]`);return;
          }
        }
      }
      this.loadString(tok,areg,node);
    }
    emitLoadByte(areg,outReg='R0',scratch='R1'){if(outReg===scratch)throw new Error('internal byte load register conflict');this.emit(`    MOV ${outReg},[${areg}]`,`    MOV ${scratch},#0x00FF`,`    NAND ${outReg},${scratch}`,`    NAND ${outReg},${outReg}`);}
    emitStoreByte(areg,valueReg='R0',scratch1='R1',scratch2='R2'){if(new Set([valueReg,scratch1,scratch2]).size!==3)throw new Error('internal byte store register conflict');this.emit(`    MOV ${scratch1},[${areg}]`,`    MOV ${scratch2},#0xFF00`,`    NAND ${scratch1},${scratch2}`,`    NAND ${scratch1},${scratch1}`,`    NAND ${scratch1},${scratch1}`,`    NAND ${valueReg},${valueReg}`,`    NAND ${scratch1},${valueReg}`,`    MOV [${areg}],${scratch1}`,`    NAND ${valueReg},${valueReg}`);}
    storeString(name,areg,node){const v=this.varInfo(name,node);if(v.type!=='STR')throw new Error(`line ${node.line}: ${v.name} is not writable STR`);const tmp=areg==='A0'?'A1':'A0';this.addrOfStorage(v,tmp);this.emit(`    MOV [${tmp}],${areg}`);}
    loadAddress(tok,areg,node){
      if(tok.quoted)throw new Error(`line ${node.line}: expected address`);const n=ident(tok.value,'address'),ar=this.arrayByName(n);if(ar){this.addrOfStorage(ar,areg);return;}const v=this.symbolInfo(n,node);if(v.kind==='const'){if(v.type!=='U32')throw new Error(`line ${node.line}: ${n} is not an address/U32`);this.emit(`    MOV ${areg},#${v.value}`);return;}if(v.type!=='U32')throw new Error(`line ${node.line}: ${n} is not an address/U32`);this.loadU32(tok,areg,node);
    }
    arrayByName(name){name=String(name).toUpperCase();for(let s=this.currentScope;s;s=s.parent)if(s.arrays?.has(name))return s.arrays.get(name);return this.arrays.get(name)||null;}
    arrayFromToken(tok){if(!tok||tok.quoted)return null;return this.arrayByName(tok.value);}
    arrayElemSize(array){return array.type==='BYTE'?1:array.type==='U32'?4:2;}
    arrayIndexLiteral(array,tok,node){const idx=this.literalU16(tok,node);if(idx==null)return null;if(idx>=array.count)throw new Error(`line ${node.line}: array index ${idx} out of range for ${array.name}[${array.count}]`);if(idx>32767)throw new Error(`line ${node.line}: array index ${idx} exceeds current R4A32 indexed-address range`);return idx;}
    loadArrayElementAddress(array,indexTok,areg,node,indexReg='R0'){
      const idx=this.arrayIndexLiteral(array,indexTok,node),size=this.arrayElemSize(array);this.addrOfStorage(array,areg);
      if(idx!=null){if(idx===0)return;const off=idx*size;if(off<=32767){this.emit(`    ADD ${areg},#${off}`);return;}this.emit(`    MOV ${indexReg},#${idx}`);for(let k=0;k<size;k++)this.emit(`    ADD ${areg},${indexReg}`);return;}
      if(indexTok.quoted)throw new Error(`line ${node.line}: array index must be U16/BYTE`);const t=this.valueType(indexTok,node);if(t!=='U16'&&t!=='BYTE')throw new Error(`line ${node.line}: array index must be U16/BYTE`);if(array.count>32768)throw new Error(`line ${node.line}: dynamic indexing of ${array.name} requires at most 32768 elements`);this.loadU16(indexTok,indexReg,node,areg==='A0'?'A1':'A0');for(let k=0;k<size;k++)this.emit(`    ADD ${areg},${indexReg}`);
    }
    staticMemOffset(baseTok,indexTok,node){const a=this.arrayFromToken(baseTok);if(a){const idx=this.arrayIndexLiteral(a,indexTok,node);if(idx==null)return null;const off=idx*this.arrayElemSize(a);return off<=32767?off:null;}try{return this.signed16(indexTok,node);}catch(_){return null;}}
    typeCompatible(expected,tok,node){
      if(expected==='BYTE'){const lit=this.literalByte(tok,node);if(lit!=null)return true;return !tok.quoted&&this.valueType(tok,node)==='BYTE';}
      if(expected==='U16'){const lit=this.literalU16(tok,node);if(lit!=null)return true;const t=this.valueType(tok,node);return t==='U16'||t==='BYTE';}
      if(expected==='S16'){const lit=this.literalS16(tok,node);if(lit!=null)return true;const t=this.valueType(tok,node);return t==='S16'||t==='BYTE';}
      if(expected==='U32'){if(this.literalU32(tok,node)!=null)return true;return !tok.quoted&&this.valueType(tok,node)==='U32';}
      if(expected==='STR'){return this.valueType(tok,node)==='STR';}
      return false;
    }
    loadTyped(tok,type,node,rreg='R3',areg='A0'){
      if(type==='BYTE')this.loadByte(tok,rreg,node,areg==='A0'?'A1':'A0');
      else if(type==='U16')this.loadU16(tok,rreg,node,areg==='A0'?'A1':'A0');
      else if(type==='S16')this.loadS16(tok,rreg,node,areg==='A0'?'A1':'A0');
      else if(type==='U32')this.loadU32(tok,areg,node);
      else if(type==='STR')this.loadString(tok,areg,node);
      else throw new Error(`line ${node.line}: unsupported value type ${type}`);
    }
    storeTyped(name,type,node,rreg='R0',areg='A0'){
      const d=this.varInfo(name,node);if(type==='BYTE'||type==='U16'){if(d.type!==type&&!(type==='BYTE'&&d.type==='U16'))throw new Error(`line ${node.line}: return ${type} cannot be stored in ${d.type}`);this.storeU16(d.name,rreg,node,'A1');return;}
      if(type==='S16'){if(d.type!=='S16')throw new Error(`line ${node.line}: return S16 requires S16 destination`);this.storeS16(d.name,rreg,node,'A1');return;}
      if(type==='U32'){if(d.type!=='U32')throw new Error(`line ${node.line}: return U32 requires U32 destination`);this.storeU32(d.name,areg,node);return;}
      if(type==='STR'){if(d.type!=='STR')throw new Error(`line ${node.line}: return STR requires STR destination`);this.storeString(d.name,areg,node);return;}
      throw new Error(`line ${node.line}: unsupported return type ${type}`);
    }
    stringLiteral(text){text=String(text);if(this.stringMap.has(text))return this.stringMap.get(text);const label=`${this.symbolPrefix}_str_${this.strings.length}`;this.strings.push({label,text});this.stringMap.set(text,label);return label;}
    directAbi(service,setup=[]){const after=this.label('abi_after');this.emit(...setup,`    MOV A1,#${service}`,`    LEA A2,${after}`,'    JMP A1',`${after}:`);this.stats.directAbiCalls++;}
    resolveCondition(tokens,node){const r=this.registry.resolveTokens(tokens,node.line);if(!r.def.condition)throw new Error(`line ${node.line}: ${r.ns} ${r.op} is not a condition operation`);return r;}
    emitFalseBranch(tokens,node,falseLabel){const r=this.resolveCondition(tokens,node);this.useCompiler(r.ns);this.stats.conditions++;const cn={...node,ns:r.ns,op:r.op,args:r.args,def:r.def};if(r.def.compileFalseBranch){r.def.compileFalseBranch(this,cn,falseLabel);this.stats.branchFusions++;return;}r.def.compileCondition(this,cn);this.emit(`    JZ R0,${falseLabel}`);}
    compileNode(node){this.useCompiler(node.ns);this.stats.sourceOperations++;if(node.def.block)this.stats.blocks++;const scope=this.scopeFor(node);if(scope)this.enterScope(scope);try{if(node.def.compile)node.def.compile(this,node);else throw new Error(`line ${node.line}: ${node.ns} ${node.op} has no compiler`);}finally{if(scope)this.leaveScope();}}
    sameBare(a,b){return !!a&&!!b&&!a.quoted&&!b.quoted&&String(a.value).toUpperCase()===String(b.value).toUpperCase();}
    noteFused(nodes){for(const n of nodes){this.useCompiler(n.ns);this.stats.sourceOperations++;if(n.def?.block)this.stats.blocks++;}this.stats.localFusions=(this.stats.localFusions||0)+1;}
    nodeReferences(node,name){name=String(name).toUpperCase();for(const a of node.args||[]){if(!a.quoted&&String(a.value).toUpperCase()===name)return true;}for(const c of node.children||[])if(this.nodeReferences(c,name))return true;return false;}
    freeLoopReg(){for(const r of ['R2','R3'])if(!this.loopRegStack.includes(r))return r;return null;}
    writtenSymbol(node,name){name=String(name).toUpperCase();if(node.ns==='FUNC'&&node.op==='CALL')return true;if(node.ns==='ASM')return true;if((node.ns==='DATA'&&node.op==='SET')||(node.ns==='MATH'&&['ADD','SUB','MUL','DIV','MOD'].includes(node.op))||(node.ns==='MEM'&&node.op==='LOAD')){if(node.args[0]&&!node.args[0].quoted&&String(node.args[0].value).toUpperCase()===name)return true;}for(const c of node.children||[])if(this.writtenSymbol(c,name))return true;return false;}
    complementKey(args,node){let r;try{r=this.resolveCondition(args,node);}catch(_){return null;}if(r.ns!=='CMP')return null;const op=r.op,a=r.args[0],b=r.args[1];
      if(op==='NZ'&&r.args.length===1&&!a.quoted)return {kind:'ZERO',name:ident(a.value),sense:'NZ',symbols:[ident(a.value)]};
      if((op==='EQ'||op==='NE')&&r.args.length===2){const z0=this.tryLiteralU16(a,node),z1=this.tryLiteralU16(b,node);if(z0===0&&!b.quoted)return {kind:'ZERO',name:ident(b.value),sense:op==='EQ'?'Z':'NZ',symbols:[ident(b.value)]};if(z1===0&&!a.quoted)return {kind:'ZERO',name:ident(a.value),sense:op==='EQ'?'Z':'NZ',symbols:[ident(a.value)]};if(!a.quoted&&!b.quoted&&/^[A-Za-z_][A-Za-z0-9_]*$/.test(a.value)&&/^[A-Za-z_][A-Za-z0-9_]*$/.test(b.value))return {kind:'PAIR',a:ident(a.value),b:ident(b.value),sense:op,symbols:[ident(a.value),ident(b.value)]};}
      return null;}
    areComplements(a,b){if(!a||!b||a.kind!==b.kind)return false;if(a.kind==='ZERO')return a.name===b.name&&a.sense!==b.sense;if(a.kind==='PAIR')return a.a===b.a&&a.b===b.b&&((a.sense==='EQ'&&b.sense==='NE')||(a.sense==='NE'&&b.sense==='EQ'));return false;}
    tryCompileComplementaryIf(nodes,i){const a=nodes[i],b=nodes[i+1];if(!(a&&b&&a.ns==='FLOW'&&a.op==='IF'&&b.ns==='FLOW'&&b.op==='IF'))return 0;if([...(a.children||[]),...(b.children||[])].some(n=>n.ns==='FLOW'&&n.op==='ELSE'))return 0;const ka=this.complementKey(a.args,a),kb=this.complementKey(b.args,b);if(!this.areComplements(ka,kb))return 0;for(const sym of ka.symbols)for(const c of a.children||[])if(this.writtenSymbol(c,sym))return 0;
      this.noteFused([a,b]);this.useCompiler('CMP');this.stats.conditions+=2;this.stats.complementFusions=(this.stats.complementFusions||0)+1;const els=this.label('if_else'),end=this.label('if_pair_end');this.emitFalseBranch(a.args,a,els);this.compileChildren(a.children);this.emit(`    JMP ${end}`,`${els}:`);this.compileChildren(b.children);this.emit(`${end}:`);return 2;}
    tryCompileCountedLoop(nodes,i){
      const init=nodes[i],w=nodes[i+1];if(!(init&&w&&init.ns==='DATA'&&init.op==='SET'&&w.ns==='FLOW'&&w.op==='WHILE'))return 0;
      if(init.args.length!==2||init.args[0].quoted)return 0;const v=ident(init.args[0].value,'loop variable'),iv=this.tryLiteralU16(init.args[1],init);if(iv==null)return 0;
      let cond;try{cond=this.resolveCondition(w.args,w);}catch(_){return 0;}if(cond.ns!=='CMP'||cond.op!=='LT'||cond.args.length!==2||!this.sameBare(cond.args[0],init.args[0]))return 0;
      const limit=cond.args[1];const kids=w.children||[];if(!kids.length)return 0;const inc=kids[kids.length-1];if(!(inc.ns==='MATH'&&inc.op==='ADD'&&inc.args.length===2&&this.sameBare(inc.args[0],init.args[0])))return 0;
      const step=this.tryLiteralU16(inc.args[1],inc);if(step==null||step===0||step>32767)return 0;
      for(const k of kids.slice(0,-1))if(this.nodeReferences(k,v))return 0;
      if(subtreeClobbersLink(w))return 0;const reg=this.freeLoopReg();if(!reg)return 0;
      const d=this.varInfo(v,init);if(d.type!=='U16')return 0;
      this.noteFused([init,w,inc]);this.useCompiler('CMP');this.stats.conditions++;this.stats.branchFusions++;this.stats.countedLoops=(this.stats.countedLoops||0)+1;
      const start=this.label('count_begin'),end=this.label('count_end');this.emit(`    MOV ${reg},#${iv}`,`${start}:`,`    MOV R0,${reg}`);this.loadU16(limit,'R1',w,'A0');this.emit('    LT R0,R1',`    JZ R0,${end}`);
      this.storeU16(v,reg,init,'A0');this.loopRegStack.push(reg);this.compileChildren(kids.slice(0,-1));this.loopRegStack.pop();this.loadU16({value:v,quoted:false},reg,init,'A0');this.emit(`    ADD ${reg},#${step}`,`    JMP ${start}`,`${end}:`);this.storeU16(v,reg,init,'A0');return 2;
    }
    tryCompileAt(nodes,i){
      const n=nodes[i];
      // Generic reduction fusion:
      // DATA SET ACC 0; (MEM LOAD TMP BASE OFF; MATH ADD ACC TMP)+
      // Keep ACC in R0 and the base address in A0, preserving the visible final
      // values of both ACC and TMP at the end of the fused run.
      if(n?.ns==='DATA'&&n.op==='SET'&&n.args.length===2&&!n.args[0].quoted&&this.tryLiteralU16(n.args[1],n)===0){
        const acc=ident(n.args[0].value,'accumulator'); let j=i+1,groups=[];let tmp=null,base=null;
        while(j+1<nodes.length){const a=nodes[j],b=nodes[j+1];
          if(!(a.ns==='MEM'&&a.op==='LOAD'&&b.ns==='MATH'&&b.op==='ADD'))break;
          if(a.args.length!==3||b.args.length!==2||a.args[0].quoted||b.args[0].quoted)break;
          const t=ident(a.args[0].value,'temporary'),d=ident(b.args[0].value,'accumulator');
          if(d!==acc||!this.sameBare(b.args[1],a.args[0])||t===acc)break;
          const bs=!a.args[1].quoted?ident(a.args[1].value,'address'):null;if(!bs)break;const ba=this.arrayFromToken(a.args[1]);if(ba&&ba.type!=='U16')break;
          if(this.staticMemOffset(a.args[1],a.args[2],a)==null)break;
          if(tmp===null){tmp=t;base=bs;}else if(tmp!==t||base!==bs)break;
          const dv=this.varInfo(acc,n),tv=this.varInfo(tmp,a);if(dv.type!=='U16'||tv.type!=='U16')break;
          groups.push({load:a,add:b});j+=2;
        }
        if(groups.length>=2){
          this.noteFused([n,...groups.flatMap(g=>[g.load,g.add])]);
          this.emit('    MOV R0,#0');
          this.loadAddress(groups[0].load.args[1],'A0',groups[0].load);
          for(const g of groups){const off=this.staticMemOffset(g.load.args[1],g.load.args[2],g.load);this.emit(off===0?'    MOV R1,[A0]':`    MOV R1,[A0${off>=0?'+':''}${off}]`,'    ADD R0,R1');}
          this.storeU16(acc,'R0',n,'A1');
          this.storeU16(tmp,'R1',groups[groups.length-1].load,'A1');
          return j-i;
        }
      }
      // Consecutive stores to the same base and from the same value: materialize
      // base/value only once. This is useful for table initialization in general.
      if(n?.ns==='MEM'&&n.op==='STORE'&&n.args.length===3){
        const storeArray=this.arrayFromToken(n.args[0]);if(storeArray&&storeArray.type!=='U16')return 0;
        // Raw STORE width follows the value type. Only U16 can use 16-bit fusion.
        if(!storeArray&&this.valueType(n.args[2],n)!=='U16')return 0;
        let j=i+1,run=[n];while(j<nodes.length){const x=nodes[j];if(!(x.ns==='MEM'&&x.op==='STORE'&&x.args.length===3&&this.sameBare(x.args[0],n.args[0])&&((x.args[2].quoted===n.args[2].quoted)&&String(x.args[2].value).toUpperCase()===String(n.args[2].value).toUpperCase())))break;if(this.staticMemOffset(x.args[0],x.args[1],x)==null)break;run.push(x);j++;}
        if(run.length>=2){const firstOff=this.staticMemOffset(n.args[0],n.args[1],n);if(firstOff!=null){this.noteFused(run);this.loadAddress(n.args[0],'A0',n);this.loadU16(n.args[2],'R0',n,'A1');for(const x of run){const off=this.staticMemOffset(x.args[0],x.args[1],x);this.emit(off===0?'    MOV [A0],R0':`    MOV [A0${off>=0?'+':''}${off}],R0`);}return run.length;}}
      }
      // U32/address SET immediately followed by an immediate ADD to the same
      // destination: avoid storing and reloading the intermediate pointer.
      if(n?.ns==='DATA'&&n.op==='SET'&&i+1<nodes.length){const b=nodes[i+1];if(b.ns==='MATH'&&b.op==='ADD'&&n.args.length===2&&b.args.length===2&&!n.args[0].quoted&&!b.args[0].quoted&&ident(n.args[0].value)===ident(b.args[0].value)){
        const d=this.varInfo(n.args[0].value,n),lit=this.tryLiteralU16(b.args[1],b);if(d.type==='U32'&&lit!=null&&lit<=32767){this.noteFused([n,b]);this.loadU32(n.args[1],'A0',n);if(lit)this.emit(`    ADD A0,#${lit}`);this.storeU32(d.name,'A0',n);return 2;}
      }}
      return 0;
    }
    compileChildren(nodes){for(let i=0;i<nodes.length;){let used=this.tryCompileComplementaryIf(nodes,i);if(!used)used=this.tryCompileCountedLoop(nodes,i);if(!used)used=this.tryCompileAt(nodes,i);if(used){i+=used;continue;}this.compileNode(nodes[i]);i++;}}
  }

  const registry=new Registry();

  registry.addLibrary({name:'DATA',version:'0.13.0',standard:true,description:'Typed data with BYTE/U16/S16/U32/STR scalars and BYTE/U16/S16/U32 arrays. VAR/ARRAY bind to the nearest allocatable compiler-library scope.',operations:[
    {name:'CONST',topLevel:true,compile(){throw new Error('internal: DATA CONST compiled after declaration pass');}},
    {name:'VAR',scopeDeclare(ctx,node,scope){const d=parseVarDecl(ctx,node,'local');allocateScoped(ctx,scope,d,node,'scalar');},compile(ctx,node){const scope=ctx.nearestAllocScope(node);if(node.args.length<1||node.args[0].quoted)throw new Error(`line ${node.line}: DATA VAR <name> <type> <initial>`);const name=ident(node.args[0].value,'local variable'),v=scope.scalars?.get(name);if(!v)throw new Error(`line ${node.line}: scoped VAR ${name} was not declared`);if(v.type==='BYTE'||v.type==='U16'){ctx.loadU16({value:String(v.init),quoted:false},'R0',node,'A0');ctx.storeU16(name,'R0',node,'A1');}else if(v.type==='S16'){ctx.loadS16({value:String(v.init),quoted:false},'R0',node,'A0');ctx.storeS16(name,'R0',node,'A1');}else if(v.type==='U32'){ctx.emit(`    MOV A0,#${v.init>>>0}`);ctx.storeU32(name,'A0',node);}else if(v.type==='STR'){ctx.emit('    MOV A0,#0');ctx.storeString(name,'A0',node);}}},
    {name:'ARRAY',scopeDeclare(ctx,node,scope){const d=parseArrayDecl(ctx,node,'local');allocateScoped(ctx,scope,d,node,'array');},compile(ctx,node){const scope=ctx.nearestAllocScope(node);if(node.args.length<1||node.args[0].quoted)throw new Error(`line ${node.line}: DATA ARRAY <name> <BYTE|U16|S16|U32> <count> [initial]`);const name=ident(node.args[0].value,'local array'),a=scope.arrays?.get(name);if(!a)throw new Error(`line ${node.line}: scoped ARRAY ${name} was not declared`);ctx.addrOfStorage(a,'A0');ctx.emit(`    MOV R1,#${a.count}`);const loop=ctx.label('local_fill'),done=ctx.label('local_fill_done');if(a.type==='BYTE'){ctx.emit(`    MOV R0,#${a.init}`,`${loop}:`,`    JZ R1,${done}`);ctx.emitStoreByte('A0','R0','R2','R3');ctx.emit('    ADD A0,#1','    ADD R1,#-1',`    JMP ${loop}`,`${done}:`);}else if(a.type==='U32'){ctx.emit(`    MOV A1,#${a.init>>>0}`,`${loop}:`,`    JZ R1,${done}`,'    MOV [A0],A1','    ADD A0,#4','    ADD R1,#-1',`    JMP ${loop}`,`${done}:`);}else{ctx.emit(`    MOV R2,#${a.init}`,`${loop}:`,`    JZ R1,${done}`,'    MOV [A0],R2','    ADD A0,#2','    ADD R1,#-1',`    JMP ${loop}`,`${done}:`);}}},
    {name:'SET',compile(ctx,node){
      if(!ctx.currentFunction)throw new Error(`line ${node.line}: DATA SET must be inside a function`);if(node.args.length!==2||node.args[0].quoted)throw new Error(`line ${node.line}: DATA SET <dest> <value>`);
      const d=ctx.varInfo(node.args[0].value,node);if(!node.args[1].quoted&&/^[A-Za-z_][A-Za-z0-9_]*$/.test(node.args[1].value)&&ident(node.args[1].value,'value')===d.name)return;
      if(d.type==='BYTE'){if(!ctx.typeCompatible('BYTE',node.args[1],node))throw new Error(`line ${node.line}: BYTE assignment requires BYTE or 0..255 literal`);ctx.loadByte(node.args[1],'R0',node,'A0');ctx.storeU16(d.name,'R0',node,'A1');return;}
      if(d.type==='U16'){ctx.loadU16(node.args[1],'R0',node,'A0');ctx.storeU16(d.name,'R0',node,'A1');return;}
      if(d.type==='S16'){if(!ctx.typeCompatible('S16',node.args[1],node))throw new Error(`line ${node.line}: S16 assignment requires S16/BYTE or signed literal`);ctx.loadS16(node.args[1],'R0',node,'A0');ctx.storeS16(d.name,'R0',node,'A1');return;}
      if(d.type==='U32'){ctx.loadU32(node.args[1],'A0',node);ctx.storeU32(d.name,'A0',node);return;}
      if(d.type==='STR'){ctx.loadString(node.args[1],'A0',node);ctx.storeString(d.name,'A0',node);return;}
      throw new Error(`line ${node.line}: unsupported DATA SET type ${d.type}`);
    }}
  ]});

  registry.addLibrary({name:'MATH',version:'0.13.0',standard:true,description:'Type-directed integer arithmetic. U16/S16 use 16-bit wrap semantics; U32 ADD/SUB are full-width; signed MUL/DIV/MOD reuse Base ABI unsigned primitives with sign normalization.',operations:[
    {name:'ADD',compile(ctx,node){
      if(node.args.length!==2||node.args[0].quoted)throw new Error(`line ${node.line}: MATH ADD <dest> <value>`);const d=ctx.varInfo(node.args[0].value,node);
      if(d.type==='U16'){ctx.addrOfStorage(d,'A0');ctx.emit('    MOV R0,[A0]');const lit=ctx.literalU16(node.args[1],node);if(lit!=null)ctx.emit(`    ADD R0,#${lit}`);else{ctx.loadU16(node.args[1],'R1',node,'A1');ctx.emit('    ADD R0,R1');}ctx.emit('    MOV [A0],R0');return;}
      if(d.type==='S16'){ctx.addrOfStorage(d,'A0');ctx.emit('    MOV R0,[A0]');const lit=ctx.literalS16(node.args[1],node);if(lit!=null)ctx.emit(`    ADD R0,#${lit}`);else{ctx.loadS16(node.args[1],'R1',node,'A1');ctx.emit('    ADD R0,R1');}ctx.emit('    MOV [A0],R0');return;}
      if(d.type==='U32'){
        const slit=ctx.literalS16(node.args[1],node),t=ctx.valueType(node.args[1],node);
        if(slit!=null||t==='S16'||t==='BYTE'||t==='U16'){
          if(slit==null){if(t==='S16'||t==='BYTE')ctx.loadS16(node.args[1],'R1',node,'A0');else ctx.loadU16(node.args[1],'R1',node,'A0');}
          ctx.addrOfStorage(d,'A1');ctx.emit('    MOV A0,[A1]');
          if(slit!=null){if(slit)ctx.emit(`    ADD A0,#${slit}`);}else if(t==='S16'||t==='BYTE')ctx.emit('    ADD A0,R1');else ctx.emitAddUnsigned16ToAddr('A0','R1','R2');ctx.emit('    MOV [A1],A0');return;
        }
        if(t!=='U32')throw new Error(`line ${node.line}: U32 ADD requires U32/U16/S16/BYTE-compatible operand`);
        ctx.addrOfStorage(d,'A0');ctx.emit('    ADD A3,#-4');ctx.stackBias+=4;ctx.loadU32Words(node.args[1],'R1','R2',node,'A1');ctx.emit('    MOV [A3],R2','    MOV R0,[A0]','    MOV R2,R0','    ADD R0,R1','    MOV R3,R0','    LT R3,R2','    MOV R2,[A0+2]','    MOV R1,[A3]','    ADD R2,R1','    ADD R2,R3','    MOV [A0],R0','    MOV [A0+2],R2','    ADD A3,#4');ctx.stackBias-=4;return;
      }
      throw new Error(`line ${node.line}: MATH ADD destination must be U16, S16 or U32`);
    }},
    {name:'SUB',compile(ctx,node){
      if(node.args.length!==2||node.args[0].quoted)throw new Error(`line ${node.line}: MATH SUB <dest> <value>`);const d=ctx.varInfo(node.args[0].value,node);
      if(d.type==='U16'){ctx.addrOfStorage(d,'A0');ctx.emit('    MOV R0,[A0]');const lit=ctx.literalU16(node.args[1],node);if(lit!=null&&lit<=32768){if(lit)ctx.emit(`    ADD R0,#${-lit}`);}else{ctx.loadU16(node.args[1],'R1',node,'A1');ctx.emit('    SUB R0,R1');}ctx.emit('    MOV [A0],R0');return;}
      if(d.type==='S16'){ctx.addrOfStorage(d,'A0');ctx.emit('    MOV R0,[A0]');const lit=ctx.literalS16(node.args[1],node);if(lit!=null&&lit!==-32768)ctx.emit(`    ADD R0,#${-lit}`);else{ctx.loadS16(node.args[1],'R1',node,'A1');ctx.emit('    SUB R0,R1');}ctx.emit('    MOV [A0],R0');return;}
      if(d.type==='U32'){
        const slit=ctx.literalS16(node.args[1],node),t=ctx.valueType(node.args[1],node);
        if(slit!=null&&slit!==-32768){ctx.addrOfStorage(d,'A1');ctx.emit('    MOV A0,[A1]');if(slit)ctx.emit(`    ADD A0,#${-slit}`);ctx.emit('    MOV [A1],A0');return;}
        if(t==='S16'){ctx.loadS16(node.args[1],'R1',node,'A0');ctx.addrOfStorage(d,'A1');ctx.emit('    MOV A0,[A1]','    MOV R2,R1','    MOV R3,#0x8000','    LT R2,R3');const neg=ctx.label('u32_sub_s16_neg'),sdone=ctx.label('u32_sub_s16_done');ctx.emit(`    JZ R2,${neg}`,'    MOV R2,#0','    SUB R2,R1','    ADD A0,R2',`    JMP ${sdone}`,`${neg}:`,'    MOV R2,#0','    SUB R2,R1');ctx.emitAddUnsigned16ToAddr('A0','R2','R0','R3');ctx.emit(`${sdone}:`,'    MOV [A1],A0');return;}
        if(t==='U16'||t==='BYTE'){ctx.loadU16(node.args[1],'R1',node,'A1');ctx.addrOfStorage(d,'A0');ctx.emit('    MOV R0,[A0]','    MOV R2,R0','    MOV R3,R2','    LT R3,R1','    SUB R0,R1','    MOV R2,[A0+2]','    SUB R2,R3','    MOV [A0],R0','    MOV [A0+2],R2');return;}
        if(t!=='U32')throw new Error(`line ${node.line}: U32 SUB requires U32/U16/S16/BYTE-compatible operand`);
        ctx.addrOfStorage(d,'A0');ctx.emit('    ADD A3,#-4');ctx.stackBias+=4;
        ctx.loadU32Words(node.args[1],'R1','R2',node,'A1');ctx.emit('    MOV [A3],R2','    MOV R0,[A0]','    MOV R2,R0','    MOV R3,R2','    LT R3,R1','    SUB R0,R1','    MOV R2,[A0+2]','    MOV R1,[A3]','    SUB R2,R1','    SUB R2,R3','    MOV [A0],R0','    MOV [A0+2],R2','    ADD A3,#4');ctx.stackBias-=4;return;
      }
      throw new Error(`line ${node.line}: MATH SUB destination must be U16, S16 or U32`);
    }},
    {name:'MUL',clobbersLink:true,compile(ctx,node){if(node.args.length!==2||node.args[0].quoted)throw new Error(`line ${node.line}: MATH MUL <dest> <value>`);const d=ctx.varInfo(node.args[0].value,node);if(d.type==='U16'){const lit=ctx.tryLiteralU16(node.args[1],node);if(lit!=null){ctx.addrOfStorage(d,'A0');if(lit===0){ctx.emit('    MOV R0,#0','    MOV [A0],R0');ctx.stats.constantMulLowered=(ctx.stats.constantMulLowered||0)+1;return;}if(lit===1){ctx.stats.constantMulLowered=(ctx.stats.constantMulLowered||0)+1;return;}ctx.emit('    MOV R0,[A0]');if((lit&(lit-1))===0){let shifts=0,v=lit;while(v>1){shifts++;v>>>=1;}for(let i=0;i<shifts;i++)ctx.emit('    ADD R0,R0');ctx.emit('    MOV [A0],R0');ctx.stats.constantMulLowered=(ctx.stats.constantMulLowered||0)+1;return;}ctx.emit('    MOV R1,R0','    MOV R0,#0');let v=lit>>>0,bit=0;while(v){if(v&1)ctx.emit('    ADD R0,R1');v>>>=1;if(v)ctx.emit('    ADD R1,R1');bit++;}ctx.emit('    MOV [A0],R0');ctx.stats.constantMulLowered=(ctx.stats.constantMulLowered||0)+1;return;}ctx.loadU16(node.args[0],'R0',node,'A0');ctx.loadU16(node.args[1],'R1',node,'A1');ctx.directAbi('ABI_MUL');ctx.storeU16(d.name,'R0',node,'A0');return;}if(d.type!=='S16')throw new Error(`line ${node.line}: MUL destination must be U16/S16`);if(!ctx.typeCompatible('S16',node.args[1],node))throw new Error(`line ${node.line}: signed MUL requires S16/BYTE operand`);ctx.loadS16(node.args[0],'R0',node,'A0');ctx.loadS16(node.args[1],'R1',node,'A1');ctx.emit('    ADD A3,#-4');ctx.stackBias+=4;const l0=ctx.label('smul_l0'),l1=ctx.label('smul_l1'),n1=ctx.label('smul_n1'),after=ctx.label('smul_sign');ctx.emit('    MOV R3,#0x8000','    MOV R2,R0','    LT R2,R3',`    JZ R2,${l0}`,'    MOV R2,#0',`    JMP ${l1}`,`${l0}:`,'    MOV R2,#1','    MOV R3,#0','    SUB R3,R0','    MOV R0,R3',`${l1}:`,'    MOV [A3],R2','    MOV R3,#0x8000','    MOV R2,R1','    LT R2,R3',`    JZ R2,${n1}`,`    JMP ${after}`,`${n1}:`,'    MOV R2,[A3]','    MOV R3,#1','    SUB R3,R2','    MOV [A3],R3','    MOV R2,#0','    SUB R2,R1','    MOV R1,R2',`${after}:`);ctx.directAbi('ABI_MUL');const pos=ctx.label('smul_pos');ctx.emit('    MOV R2,[A3]',`    JZ R2,${pos}`,'    MOV R1,#0','    SUB R1,R0','    MOV R0,R1',`${pos}:`);ctx.storeS16(d.name,'R0',node,'A0');ctx.emit('    ADD A3,#4');ctx.stackBias-=4;}},
    {name:'DIV',clobbersLink:true,compile(ctx,node){compileDivMod(ctx,node,'DIV');}},
    {name:'MOD',clobbersLink:true,compile(ctx,node){compileDivMod(ctx,node,'MOD');}}
  ]});

  function compileDivMod(ctx,node,kind){
    // RC: status is optional ONLY when the divisor is provably non-zero at compile time.
    // Never silently hide a possible division-by-zero status from a dynamic divisor.
    const hasStatus=node.args.length===3;
    if((node.args.length!==2&&!hasStatus)||node.args[0].quoted||(hasStatus&&node.args[2].quoted))throw new Error(`line ${node.line}: MATH ${kind} <dest> <value> [status]; status is mandatory for a possibly-zero divisor`);
    const d=ctx.varInfo(node.args[0].value,node);
    let st=null;
    if(hasStatus){st=ctx.varInfo(node.args[2].value,node);if(st.type!=='U16'&&st.type!=='BYTE')throw new Error(`line ${node.line}: ${kind} status must be U16/BYTE`);if(d.name===st.name)throw new Error(`line ${node.line}: ${kind} result and status destinations must differ`);}
    const literal=(d.type==='S16'?ctx.literalS16(node.args[1],node):ctx.tryLiteralU16(node.args[1],node));
    if(!hasStatus&&(literal===null||literal===0))throw new Error(`line ${node.line}: ${kind} without status requires a non-zero compile-time divisor; use ${kind} <dest> <value> <status> for a variable or zero divisor`);
    // U16 division/remainder by powers of two can run entirely on the ISA,
    // so avoid a costly runtime OS ABI call and provide status=0 when requested.
    if(d.type==='U16'&&literal!=null&&literal>0&&(literal&(literal-1))===0){
      if(kind==='DIV'){
        ctx.loadU16(node.args[0],'R0',node,'A0');
        let n=literal;while(n>1){ctx.emit('    SHR R0');n>>>=1;}
      }else{
        if(literal===1)ctx.emit('    MOV R0,#0');
        else{ctx.loadU16(node.args[0],'R0',node,'A0');ctx.emit(`    MOV R1,#${literal-1}`,'    NAND R0,R1','    NAND R0,R0');}
      }
      ctx.storeU16(d.name,'R0',node,'A0');
      if(st){ctx.emit('    MOV R2,#0');ctx.storeU16(st.name,'R2',node,'A1');}
      return;
    }
    if(d.type==='U16'){ctx.loadU16(node.args[0],'R0',node,'A0');ctx.loadU16(node.args[1],'R1',node,'A1');ctx.directAbi(kind==='DIV'?'ABI_DIV':'ABI_MOD');ctx.storeU16(d.name,'R0',node,'A0');if(st)ctx.storeU16(st.name,'R2',node,'A1');return;}
    if(d.type!=='S16'||!ctx.typeCompatible('S16',node.args[1],node))throw new Error(`line ${node.line}: ${kind} destination/operand must both be U16 or signed S16/BYTE-compatible`);
    ctx.loadS16(node.args[0],'R0',node,'A0');ctx.loadS16(node.args[1],'R1',node,'A1');ctx.emit('    ADD A3,#-4');ctx.stackBias+=4;const lhsPos=ctx.label('sdiv_lhs_pos'),lhsDone=ctx.label('sdiv_lhs_done'),rhsPos=ctx.label('sdiv_rhs_pos'),rhsDone=ctx.label('sdiv_rhs_done');ctx.emit('    MOV R3,#0x8000','    MOV R2,R0','    LT R2,R3',`    JZ R2,${lhsPos}_neg`,'    MOV R2,#0',`    JMP ${lhsDone}`,`${lhsPos}_neg:`,'    MOV R2,#1','    MOV R3,#0','    SUB R3,R0','    MOV R0,R3',`${lhsDone}:`,'    MOV [A3+2],R2','    MOV [A3],R2','    MOV R3,#0x8000','    MOV R2,R1','    LT R2,R3',`    JZ R2,${rhsPos}_neg`,`    JMP ${rhsDone}`,`${rhsPos}_neg:`,'    MOV R2,[A3]','    MOV R3,#1','    SUB R3,R2','    MOV [A3],R3','    MOV R2,#0','    SUB R2,R1','    MOV R1,R2',`${rhsDone}:`);ctx.directAbi(kind==='DIV'?'ABI_DIV':'ABI_MOD');ctx.emit('    MOV R3,R2');const signDone=ctx.label('sdiv_sign_done');ctx.emit(kind==='DIV'?'    MOV R2,[A3]':'    MOV R2,[A3+2]',`    JZ R2,${signDone}`,'    MOV R1,#0','    SUB R1,R0','    MOV R0,R1',`${signDone}:`);ctx.storeS16(d.name,'R0',node,'A0');if(st)ctx.storeU16(st.name,'R3',node,'A1');ctx.emit('    ADD A3,#4');ctx.stackBias-=4;
  }

  registry.addLibrary({name:'BIT' ,version:'0.13.0',standard:true,description:'Type-directed bit operations over BYTE/U16/S16/U32. S16 shifts are logical bit shifts; BYTE results are masked to 8 bits.',operations:[
    {name:'NAND',compile(ctx,node){compileBitBinary(ctx,node,'NAND');}},
    {name:'NOT',compile(ctx,node){compileBitUnary(ctx,node,'NOT');}},
    {name:'AND',compile(ctx,node){compileBitBinary(ctx,node,'AND');}},
    {name:'OR',compile(ctx,node){compileBitBinary(ctx,node,'OR');}},
    {name:'XOR',compile(ctx,node){compileBitBinary(ctx,node,'XOR');}},
    {name:'SHL',compile(ctx,node){compileBitUnary(ctx,node,'SHL');}},
    {name:'SHR',compile(ctx,node){compileBitUnary(ctx,node,'SHR');}}
  ]});

  function bitLoadForType(ctx,type,tok,reg,node,addrReg){if(type==='BYTE'){if(!ctx.typeCompatible('BYTE',tok,node))throw new Error(`line ${node.line}: BYTE bit operation requires BYTE operand`);ctx.loadByte(tok,reg,node,addrReg);}else if(type==='U16'){if(!ctx.typeCompatible('U16',tok,node))throw new Error(`line ${node.line}: U16 bit operation requires U16/BYTE operand`);ctx.loadU16(tok,reg,node,addrReg);}else if(type==='S16'){if(!ctx.typeCompatible('S16',tok,node))throw new Error(`line ${node.line}: S16 bit operation requires S16/BYTE operand`);ctx.loadS16(tok,reg,node,addrReg);}else throw new Error(`line ${node.line}: unsupported 16-bit bit type ${type}`);}
  function bitMaskByte(ctx,reg,scratch){ctx.emit(`    MOV ${scratch},#0x00FF`,`    NAND ${reg},${scratch}`,`    NAND ${reg},${reg}`);}
  function bit16Apply(ctx,op,a,b=null,tmp='R2'){
    if(op==='NAND')ctx.emit(`    NAND ${a},${b}`);else if(op==='AND')ctx.emit(`    NAND ${a},${b}`,`    NAND ${a},${a}`);else if(op==='OR')ctx.emit(`    NAND ${a},${a}`,`    NAND ${b},${b}`,`    NAND ${a},${b}`);else if(op==='XOR')ctx.emit(`    MOV ${tmp},${a}`,`    NAND ${tmp},${b}`,`    NAND ${a},${tmp}`,`    NAND ${b},${tmp}`,`    NAND ${a},${b}`);
  }
  function compileBitBinary(ctx,node,op){if(node.args.length!==2||node.args[0].quoted)throw new Error(`line ${node.line}: BIT ${op} <dest> <value>`);const d=ctx.varInfo(node.args[0].value,node);if(d.type==='U32'){if(!ctx.typeCompatible('U32',node.args[1],node))throw new Error(`line ${node.line}: U32 ${op} requires U32 operand`);ctx.loadU32Words(node.args[0],'R0','R1',node,'A0');ctx.loadU32Words(node.args[1],'R2','R3',node,'A1');if(op==='XOR'){ctx.emit('    ADD A3,#-4');ctx.stackBias+=4;ctx.emit('    MOV [A3],R1','    MOV [A3+2],R3');bit16Apply(ctx,'XOR','R0','R2','R1');ctx.emit('    MOV R1,[A3]','    MOV R2,[A3+2]');bit16Apply(ctx,'XOR','R1','R2','R3');ctx.emit('    ADD A3,#4');ctx.stackBias-=4;}else{bit16Apply(ctx,op,'R0','R2','R3');bit16Apply(ctx,op,'R1','R3','R2');}ctx.storeU32Words(d.name,'R0','R1',node,'A0');return;}if(!['BYTE','U16','S16'].includes(d.type))throw new Error(`line ${node.line}: ${op} destination must be BYTE/U16/S16/U32`);ctx.addrOfStorage(d,'A0');ctx.emit('    MOV R0,[A0]');bitLoadForType(ctx,d.type,node.args[1],'R1',node,'A1');bit16Apply(ctx,op,'R0','R1','R2');if(d.type==='BYTE')bitMaskByte(ctx,'R0','R2');ctx.emit('    MOV [A0],R0');}
  function compileBitUnary(ctx,node,op){if(node.args.length!==1||node.args[0].quoted)throw new Error(`line ${node.line}: BIT ${op} <dest>`);const d=ctx.varInfo(node.args[0].value,node);if(d.type==='U32'){ctx.loadU32Words(node.args[0],'R0','R1',node,'A0');if(op==='NOT')ctx.emit('    NAND R0,R0','    NAND R1,R1');else if(op==='SHL'){const no=ctx.label('u32_shl_no_carry'),done=ctx.label('u32_shl_done');ctx.emit('    MOV R2,R0','    MOV R3,#0x8000','    LT R2,R3','    ADD R0,R0','    ADD R1,R1',`    JZ R2,${no}` ,`    JMP ${done}`,`${no}:`,'    ADD R1,#1',`${done}:`);}else if(op==='SHR'){const no=ctx.label('u32_shr_no_carry'),done=ctx.label('u32_shr_done');ctx.emit('    MOV R2,R1','    SHR R1','    MOV R3,R1','    ADD R3,R3','    SUB R2,R3','    SHR R0',`    JZ R2,${no}`,'    ADD R0,#0x8000',`${no}:`);}ctx.storeU32Words(d.name,'R0','R1',node,'A0');return;}if(!['BYTE','U16','S16'].includes(d.type))throw new Error(`line ${node.line}: ${op} destination must be BYTE/U16/S16/U32`);ctx.addrOfStorage(d,'A0');ctx.emit('    MOV R0,[A0]');if(op==='NOT')ctx.emit('    NAND R0,R0');else if(op==='SHL')ctx.emit('    ADD R0,R0');else ctx.emit('    SHR R0');if(d.type==='BYTE')bitMaskByte(ctx,'R0','R1');ctx.emit('    MOV [A0],R0');}

  registry.addLibrary({name:'CMP',version:'0.13.0',standard:true,description:'Type-directed EQ/NE/LT/GT/GE/LE/NZ conditions. S16 uses signed ordering; U32 ordering uses the full 32-bit value.',operations:[
    {name:'LT',condition:true,compileCondition(ctx,node){if(node.args.length!==2)throw new Error(`line ${node.line}: CMP LT <a> <b>`);const ta=ctx.valueType(node.args[0],node),tb=ctx.valueType(node.args[1],node);if(ta==='U32'||tb==='U32'){if(!ctx.typeCompatible('U32',node.args[0],node)||!ctx.typeCompatible('U32',node.args[1],node))throw new Error(`line ${node.line}: U32 LT requires U32-compatible operands`);ctx.loadU32Words(node.args[0],'R0','R1',node,'A0');ctx.loadU32Words(node.args[1],'R2','R3',node,'A1');const heq=ctx.label('u32_lt_heq'),done=ctx.label('u32_lt_done');ctx.emit('    MOV R2,R1','    SUB R2,R3',`    JZ R2,${heq}`,'    LT R1,R3','    MOV R0,R1',`    JMP ${done}`,`${heq}:`);ctx.loadU32Words(node.args[1],'R2','R3',node,'A1');ctx.emit('    LT R0,R2',`${done}:`);return;}const signed=ta==='S16'||tb==='S16';if(signed){if(!ctx.typeCompatible('S16',node.args[0],node)||!ctx.typeCompatible('S16',node.args[1],node))throw new Error(`line ${node.line}: signed LT requires S16/BYTE-compatible operands`);ctx.loadS16(node.args[0],'R0',node,'A0');ctx.loadS16(node.args[1],'R1',node,'A1');ctx.emit('    ADD R0,#0x8000','    ADD R1,#0x8000','    LT R0,R1');}else{ctx.loadWord16(node.args[0],'R0',node,'A0');ctx.loadWord16(node.args[1],'R1',node,'A1');ctx.emit('    LT R0,R1');}},compileFalseBranch(ctx,node,f){this.compileCondition(ctx,node);ctx.emit(`    JZ R0,${f}`);}},
    // Structural comparison aliases. These retain CMP LT's type-directed unsigned,
    // signed-S16 and full-U32 behavior, without adding CPU instructions.
    {name:'GT',condition:true,compileCondition(ctx,node){compileOrderAlias(ctx,node,'GT');},compileFalseBranch(ctx,node,f){compileOrderAlias(ctx,node,'GT');ctx.emit(`    JZ R0,${f}`);}},
    {name:'GE',condition:true,compileCondition(ctx,node){compileOrderAlias(ctx,node,'GE');},compileFalseBranch(ctx,node,f){compileOrderAlias(ctx,node,'GE');ctx.emit(`    JZ R0,${f}`);}},
    {name:'LE',condition:true,compileCondition(ctx,node){compileOrderAlias(ctx,node,'LE');},compileFalseBranch(ctx,node,f){compileOrderAlias(ctx,node,'LE');ctx.emit(`    JZ R0,${f}`);}},
    {name:'EQ',condition:true,compileCondition(ctx,node){compileEqNe(ctx,node,true);},compileFalseBranch(ctx,node,f){compileEqNeFalse(ctx,node,true,f);}},
    {name:'NE',condition:true,compileCondition(ctx,node){compileEqNe(ctx,node,false);},compileFalseBranch(ctx,node,f){compileEqNeFalse(ctx,node,false,f);}},
    {name:'NZ',condition:true,compileCondition(ctx,node){if(node.args.length!==1)throw new Error(`line ${node.line}: CMP NZ <value>`);if(ctx.valueType(node.args[0],node)==='U32'){ctx.loadU32Words(node.args[0],'R0','R1',node,'A0');ctx.emit('    NAND R0,R0','    NAND R1,R1','    NAND R0,R1');}else ctx.loadWord16(node.args[0],'R0',node,'A0');},compileFalseBranch(ctx,node,f){this.compileCondition(ctx,node);ctx.emit(`    JZ R0,${f}`);}}
  ]});

  function compileOrderAlias(ctx,node,relation){
    if(node.args.length!==2)throw new Error(`line ${node.line}: CMP ${relation} <a> <b>`);
    const reversed=relation==='GT'||relation==='LE';
    const args=reversed?[node.args[1],node.args[0]]:node.args;
    // Reuse the existing LT compiler so signed and U32 semantics cannot drift.
    registry.get('CMP','LT').compileCondition(ctx,{...node,op:'LT',args});
    if(relation==='GE'||relation==='LE')ctx.emit('    MOV R1,#1','    SUB R1,R0','    MOV R0,R1');
  }

  function compileEqNe(ctx,node,wantEq){if(node.args.length!==2)throw new Error(`line ${node.line}: CMP ${wantEq?'EQ':'NE'} <a> <b>`);const ta=ctx.valueType(node.args[0],node),tb=ctx.valueType(node.args[1],node);if(ta==='U32'||tb==='U32'){if(!ctx.typeCompatible('U32',node.args[0],node)||!ctx.typeCompatible('U32',node.args[1],node))throw new Error(`line ${node.line}: U32 ${wantEq?'EQ':'NE'} requires U32-compatible operands`);ctx.loadU32Words(node.args[0],'R0','R1',node,'A0');ctx.loadU32Words(node.args[1],'R2','R3',node,'A1');ctx.emit('    SUB R0,R2','    SUB R1,R3','    NAND R0,R0','    NAND R1,R1','    NAND R0,R1');const z=ctx.label('u32_eq_zero'),done=ctx.label('u32_eq_done');ctx.emit(`    JZ R0,${z}`,`    MOV R0,#${wantEq?0:1}`,`    JMP ${done}`,`${z}:`,`    MOV R0,#${wantEq?1:0}`,`${done}:`);return;}ctx.loadWord16(node.args[0],'R0',node,'A0');ctx.loadWord16(node.args[1],'R1',node,'A1');ctx.emit('    SUB R0,R1');const z=ctx.label('eqne_zero'),done=ctx.label('eqne_done');ctx.emit(`    JZ R0,${z}`,`    MOV R0,#${wantEq?0:1}`,`    JMP ${done}`,`${z}:`,`    MOV R0,#${wantEq?1:0}`,`${done}:`);}

  function compileEqNeFalse(ctx,node,wantEq,f){
    if(node.args.length!==2)throw new Error(`line ${node.line}: CMP ${wantEq?'EQ':'NE'} <a> <b>`);const ta=ctx.valueType(node.args[0],node),tb=ctx.valueType(node.args[1],node);if(ta==='U32'||tb==='U32'){compileEqNe(ctx,node,wantEq);ctx.emit(`    JZ R0,${f}`);return;}
    if(ctx.sameBare(node.args[0],node.args[1])){if(!wantEq)ctx.emit(`    JMP ${f}`);return;}
    const a0=ctx.tryLiteralU16(node.args[0],node),a1=ctx.tryLiteralU16(node.args[1],node);if(a0!=null&&a1!=null){const truth=wantEq?(a0===a1):(a0!==a1);if(!truth)ctx.emit(`    JMP ${f}`);return;}
    let val=null;if(a1===0)val=node.args[0];else if(a0===0)val=node.args[1];if(val){ctx.loadWord16(val,'R0',node,'A0');if(wantEq){const t=ctx.label('eq_zero_true');ctx.emit(`    JZ R0,${t}`,`    JMP ${f}`,`${t}:`);}else ctx.emit(`    JZ R0,${f}`);return;}
    ctx.loadWord16(node.args[0],'R0',node,'A0');ctx.loadWord16(node.args[1],'R1',node,'A1');ctx.emit('    SUB R0,R1');if(wantEq){const t=ctx.label('eq_true');ctx.emit(`    JZ R0,${t}`,`    JMP ${f}`,`${t}:`);}else ctx.emit(`    JZ R0,${f}`);
  }

  registry.addLibrary({name:'FLOW',version:'0.9.0',standard:true,description:'General IF/ELSE/WHILE block expansion; condition semantics remain delegated.',operations:[
    {name:'IF',block:true,compile(ctx,node){if(!ctx.currentFunction)throw new Error(`line ${node.line}: FLOW IF must be inside a function`);const marks=(node.children||[]).map((x,i)=>x.ns==='FLOW'&&x.op==='ELSE'?i:-1).filter(i=>i>=0);if(marks.length>1)throw new Error(`line ${node.line}: IF contains more than one ELSE`);if(!marks.length){const end=ctx.label('if_end');ctx.emitFalseBranch(node.args,node,end);ctx.compileChildren(node.children);ctx.emit(`${end}:`);return;}const k=marks[0],m=node.children[k];if(m.args.length)throw new Error(`line ${m.line}: ELSE takes no arguments`);const els=ctx.label('if_else'),end=ctx.label('if_end');ctx.emitFalseBranch(node.args,node,els);ctx.compileChildren(node.children.slice(0,k));ctx.emit(`    JMP ${end}`,`${els}:`);ctx.compileChildren(node.children.slice(k+1));ctx.emit(`${end}:`);}},
    {name:'ELSE',compile(ctx,node){throw new Error(`line ${node.line}: ELSE is valid only directly inside IF`);}},
    {name:'WHILE',block:true,compile(ctx,node){if(!ctx.currentFunction)throw new Error(`line ${node.line}: FLOW WHILE must be inside a function`);const start=ctx.label('while_begin'),end=ctx.label('while_end');ctx.emit(`${start}:`);ctx.emitFalseBranch(node.args,node,end);ctx.compileChildren(node.children);ctx.emit(`    JMP ${start}`,`${end}:`);}}
  ]});

  // MEM COPY: A0 destination, A1 source, R3 remaining. A2 is scratch;
  // caller's compiler-generated frame saves the link. All wide writes are RAM only.
  function emitCopyWide(ctx,backward,done){
    if(backward){
      for(const a of ['A0','A1']){ctx.emit('    MOV R2,R3');ctx.emitAddUnsigned16ToAddr(a,'R2','R0','R1');}
    }
    const chunk=()=>{if(backward)ctx.emit('    ADD A0,#-4','    ADD A1,#-4');ctx.emit('    MOV A2,[A1]','    MOV [A0],A2');if(!backward)ctx.emit('    ADD A0,#4','    ADD A1,#4');};
    for(const n of [16,4]){
      const loop=ctx.label('copy_wide'+n),body=ctx.label('copy_wide_body'),next=ctx.label('copy_wide_next');
      ctx.emit(`${loop}:`,'    MOV R0,R3',`    MOV R1,#${n}`,'    LT R0,R1',`    JZ R0,${body}`,`    JMP ${next}`,`${body}:`);
      for(let i=0;i<n/4;i++)chunk();
      ctx.emit(`    ADD R3,#-${n}`,`    JMP ${loop}`,`${next}:`);
    }
    const two=ctx.label('copy_wide_two'),one=ctx.label('copy_wide_one');
    ctx.emit('    MOV R0,R3','    MOV R1,#2','    LT R0,R1',`    JZ R0,${two}`,`    JMP ${one}`,`${two}:`);
    if(backward)ctx.emit('    ADD A0,#-2','    ADD A1,#-2');
    ctx.emit('    MOV R0,[A1]','    MOV [A0],R0','    ADD R3,#-2');
    if(!backward)ctx.emit('    ADD A0,#2','    ADD A1,#2');
    ctx.emit(`${one}:`,`    JZ R3,${done}`);
    if(backward)ctx.emit('    ADD A0,#-1','    ADD A1,#-1');
    ctx.emitLoadByte('A1','R0','R1');ctx.emitStoreByte('A0','R0','R1','R2');
    ctx.emit(`    JMP ${done}`);
  }
  // Conservative map guard. A raw range must stay in 0..0x1ffff or
  // 0x01000000..0x017fffff, including its last byte. Other addresses
  // keep precisely the historical byte-copy path (e.g. MMIO).
  function emitCopyRamGuard(ctx,off,legacy){
    const lo=off?`[A3+${off}]`:'[A3]',hi=`[A3+${off+2}]`;
    const lowBank=ctx.label('copy_ram_low'),last=ctx.label('copy_ram_last'),ok=ctx.label('copy_ram_ok');
    ctx.emit(`    MOV R0,${hi}`,'    MOV R1,R0','    MOV R2,#2','    LT R1,R2',`    JZ R1,${lowBank}_sdram`,`    JMP ${lowBank}`,`${lowBank}_sdram:`,
      '    MOV R1,R0','    MOV R2,#0x0100','    LT R1,R2',`    JZ R1,${lowBank}_upper`,`    JMP ${legacy}`,`${lowBank}_upper:`,
      '    MOV R1,R0','    MOV R2,#0x0180','    LT R1,R2',`    JZ R1,${legacy}`,'    ADD R0,#-0x017F',`    JZ R0,${last}`,`    JMP ${ok}`,`${lowBank}:`,
      '    ADD R0,#-1',`    JZ R0,${last}`,`    JMP ${ok}`,`${last}:`,
      `    MOV R0,${lo}`,'    NAND R0,R0','    MOV R1,R3','    ADD R1,#-1','    LT R0,R1',`    JZ R0,${ok}`,`    JMP ${legacy}`,`${ok}:`);
  }

  // One helper per compilation unit. A0/R3 and stacked A1 are input; no global scratch.
  // CPM6 far CALL relaxation uses A1 as scratch.
  // The raw entry preserves the historical direction and memory-map guard.
  function emitCopyHelper(ctx){
    if(!ctx.needsCopyRaw&&!ctx.needsCopyArray)return;
    const base=`${ctx.symbolPrefix}_helper_memcopy`,done=ctx.label('copy_helper_done');
    ctx.emit('; ---- shared MEM COPY helper ----');
    if(!ctx.needsCopyRaw){
      ctx.emit(`${base}_array:`,'    MOV A1,[A3]','    MOV [A3],A2');
      emitCopyWide(ctx,false,done);
      ctx.emit(`${done}:`,'    MOV A2,[A3]','    ADD A3,#4','    RET A2');return;
    }
      const legacy=ctx.label('copy_legacy'),mode=ctx.label('copy_mode'),cmp=ctx.label('copy_cmp'),cmpDone=ctx.label('copy_cmp_done'),
        forward=ctx.label('copy_forward'),back=ctx.label('copy_back'),floop=ctx.label('copy_floop'),bloop=ctx.label('copy_bloop'),
        fw=ctx.label('copy_fast_forward'),bw=ctx.label('copy_fast_back');
      if(ctx.needsCopyArray)ctx.emit(`${base}_array:`,'    MOV A1,[A3]','    MOV [A3],A2',`    JMP ${fw}`);
      ctx.emit(`${base}_raw:`,'    MOV A1,[A3]','    MOV [A3],A2','    ADD A3,#-12','    MOV [A3],A0','    MOV A2,A3','    ADD A2,#4','    MOV [A2],A1');
      emitCopyRamGuard(ctx,0,legacy);emitCopyRamGuard(ctx,4,legacy);
      ctx.emit('    MOV R0,#1',`    JMP ${mode}`,`${legacy}:`,'    MOV R0,#0',`${mode}:`,'    MOV [A3+8],R0',
        '    MOV A0,[A3]','    MOV A2,A3','    ADD A2,#4','    MOV A1,[A2]',
        '    MOV R0,[A3+2]','    MOV R1,[A3+6]','    MOV R2,R0','    SUB R2,R1',`    JZ R2,${cmp}_low`,
        '    LT R0,R1','    MOV R2,R0',`    JMP ${cmpDone}`,`${cmp}_low:`,
        '    MOV R0,[A3]','    MOV R1,[A3+4]','    LT R0,R1','    MOV R2,R0',`${cmpDone}:`,
        '    MOV R1,[A3+8]','    ADD A3,#12');
      ctx.emit(`    JZ R2,${back}`,`    JZ R1,${forward}`,`    JMP ${fw}`,`${back}:`,`    JZ R1,${bloop}_start`,`    JMP ${bw}`,
        `${fw}:`);emitCopyWide(ctx,false,done);ctx.emit(`${bw}:`);emitCopyWide(ctx,true,done);
      ctx.emit(`${forward}:`,`${floop}:`);ctx.emitLoadByte('A1','R0','R1');ctx.emitStoreByte('A0','R0','R1','R2');
      ctx.emit('    ADD A0,#1','    ADD A1,#1','    ADD R3,#-1',`    JZ R3,${done}`,`    JMP ${floop}`,`${bloop}_start:`,
        '    MOV R2,R3','    ADD R2,#-1');ctx.emitAddUnsigned16ToAddr('A0','R2','R0','R1');ctx.emit('    MOV R2,R3','    ADD R2,#-1');ctx.emitAddUnsigned16ToAddr('A1','R2','R0','R1');
      ctx.emit(`${bloop}:`);ctx.emitLoadByte('A1','R0','R1');ctx.emitStoreByte('A0','R0','R1','R2');
      ctx.emit('    ADD R3,#-1',`    JZ R3,${done}`,'    ADD A0,#-1','    ADD A1,#-1',`    JMP ${bloop}`,`${done}:`,'    MOV A2,[A3]','    ADD A3,#4','    RET A2');
  }

  // R1 counts elements, A0 destination, R0 BYTE or R2 word or A1 long.
  // Typed bounded arrays are RAM; explicit raw word ranges are guarded below.
  function emitFillWide(ctx,width,done,tail){
    if(width===1){
      ctx.emit('    MOV R2,R0');for(let i=0;i<8;i++)ctx.emit('    ADD R2,R2');ctx.emit('    ADD R2,R0');
    }
    if(width!==4){ctx.emit('    ADD A3,#-4','    MOV [A3],R2','    MOV [A3+2],R2','    MOV A1,[A3]','    ADD A3,#4');}
    for(const n of [16/width,4/width]){
      const loop=ctx.label('fill_wide_loop'),body=ctx.label('fill_wide_body'),next=ctx.label('fill_wide_next');
      ctx.emit(`${loop}:`,'    MOV R3,R1',`    MOV R2,#${n}`,'    LT R3,R2',`    JZ R3,${body}`,`    JMP ${next}`,`${body}:`);
      for(let i=0;i<n*width/4;i++)ctx.emit('    MOV [A0],A1','    ADD A0,#4');
      ctx.emit(`    ADD R1,#-${n}`,`    JMP ${loop}`,`${next}:`);
    }
    if(width===1){
      const one=ctx.label('fill_one');ctx.emit('    MOV R3,R1','    MOV R2,#2','    LT R3,R2',`    JZ R3,${one}_two`,`    JMP ${one}`,`${one}_two:`,'    MOV R2,R0');for(let i=0;i<8;i++)ctx.emit('    ADD R2,R2');ctx.emit('    ADD R2,R0','    MOV [A0],R2','    ADD A0,#2','    ADD R1,#-2',`${one}:`,`    JZ R1,${done}`);ctx.emitStoreByte('A0','R0','R2','R3');ctx.emit(`    JMP ${done}`);
    }else if(width===2){
      // Recover the original word without relying on A-register-to-R truncation.
      ctx.emit(`    JZ R1,${done}`,'    ADD A3,#-4','    MOV [A3],A1','    MOV R2,[A3]','    ADD A3,#4','    MOV [A0],R2',`    JMP ${done}`);
    }else ctx.emit(`    JMP ${done}`);
  }

  registry.addLibrary({name:'MEM',version:'0.13.0',standard:true,description:'Typed BYTE/U16/S16/U32 array and raw-memory access. COPY has memmove semantics and is safe for overlapping regions. FILL infers array width/length.',operations:[
    {name:'LOAD',compile(ctx,node){
      if(node.args.length!==3||node.args[0].quoted)throw new Error(`line ${node.line}: MEM LOAD <dest> <array/index | address/byte-offset>`);const d=ctx.varInfo(node.args[0].value,node),a=ctx.arrayFromToken(node.args[1]);
      if(a){ctx.loadArrayElementAddress(a,node.args[2],'A0',node,'R1');if(a.type==='BYTE'){if(d.type!=='BYTE'&&d.type!=='U16')throw new Error(`line ${node.line}: BYTE array LOAD requires BYTE or U16 destination (zero-extension)`);ctx.emitLoadByte('A0','R0','R1');ctx.storeU16(d.name,'R0',node,'A1');return;}if(a.type==='U16'||a.type==='S16'){if(d.type!==a.type)throw new Error(`line ${node.line}: ${a.type} array LOAD requires ${a.type} destination`);ctx.emit('    MOV R0,[A0]');if(a.type==='S16')ctx.storeS16(d.name,'R0',node,'A1');else ctx.storeU16(d.name,'R0',node,'A1');return;}if(a.type==='U32'){if(d.type!=='U32')throw new Error(`line ${node.line}: U32 array LOAD requires U32 destination`);ctx.emit('    MOV A1,[A0]');ctx.storeU32(d.name,'A1',node);return;}}
      const off=ctx.signed16(node.args[2],node);ctx.loadAddress(node.args[1],'A0',node);if(off)ctx.emit(`    ADD A0,#${off}`);if(d.type==='BYTE'){ctx.emitLoadByte('A0','R0','R1');ctx.storeU16(d.name,'R0',node,'A1');}else if(d.type==='U16'||d.type==='S16'){ctx.emit('    MOV R0,[A0]');if(d.type==='S16')ctx.storeS16(d.name,'R0',node,'A1');else ctx.storeU16(d.name,'R0',node,'A1');}else if(d.type==='U32'){ctx.emit('    MOV A1,[A0]');ctx.storeU32(d.name,'A1',node);}else throw new Error(`line ${node.line}: raw LOAD supports BYTE/U16/S16/U32 destinations`);
    }},
    {name:'STORE',compile(ctx,node){
      if(node.args.length!==3&&node.args.length!==4&&node.args.length!==5)throw new Error(`line ${node.line}: MEM STORE <array> <index> <value> [TRUNCATE | CHECKED <status>]`);const a=ctx.arrayFromToken(node.args[0]);
      const mode=node.args.length>=4&&!node.args[3].quoted?String(node.args[3].value).toUpperCase():null;
      if(node.args.length!==3&&(!a||a.type!=='BYTE'||!((node.args.length===4&&mode==='TRUNCATE')||(node.args.length===5&&mode==='CHECKED'&&!node.args[4].quoted))))throw new Error(`line ${node.line}: extended STORE requires BYTE ARRAY, TRUNCATE or CHECKED <status>`);
      let status=null;if(mode==='CHECKED'){status=ctx.varInfo(node.args[4].value,node);if(status.type!=='U16'&&status.type!=='BYTE')throw new Error(`line ${node.line}: checked STORE status must be U16/BYTE`);}

      if(a){if(a.type==='U32'){if(!ctx.typeCompatible('U32',node.args[2],node))throw new Error(`line ${node.line}: U32 array STORE requires U32 value`);ctx.loadArrayElementAddress(a,node.args[1],'A0',node,'R1');ctx.emit('    ADD A3,#-4');ctx.stackBias+=4;ctx.emit('    MOV [A3],A0');ctx.loadU32(node.args[2],'A1',node);ctx.emit('    MOV A0,[A3]','    ADD A3,#4');ctx.stackBias-=4;ctx.emit('    MOV [A0],A1');return;}ctx.loadArrayElementAddress(a,node.args[1],'A0',node,'R1');if(a.type==='BYTE'){
        if(mode==='TRUNCATE'){ // Deliberate low-eight-bit truncation, never implicit.
          ctx.loadU16(node.args[2],'R0',node,'A1');ctx.emit('    MOV R1,#0x00FF','    NAND R0,R1','    NAND R0,R0');ctx.emitStoreByte('A0','R0','R1','R2');
        }else if(mode==='CHECKED'){
          // Reject values outside [0,255] at runtime without modifying the byte.
          ctx.loadU16(node.args[2],'R0',node,'A1');const fail=ctx.label('byte_store_overflow'),done=ctx.label('byte_store_done');
          ctx.emit('    MOV R2,R0','    MOV R3,#256','    LT R2,R3',`    JZ R2,${fail}`);
          ctx.emitStoreByte('A0','R0','R1','R2');ctx.emit('    MOV R3,#0',`    JMP ${done}`,`${fail}:`,'    MOV R3,#1',`${done}:`);
          ctx.storeU16(status.name,'R3',node,'A1');
        }else{
          if(!ctx.typeCompatible('BYTE',node.args[2],node))throw new Error(`line ${node.line}: BYTE array STORE requires BYTE or 0..255 literal; for U16 use CHECKED <status> or explicit TRUNCATE`);
          ctx.loadByte(node.args[2],'R0',node,'A1');ctx.emitStoreByte('A0','R0','R1','R2');
        }
      }else if(a.type==='S16'){if(!ctx.typeCompatible('S16',node.args[2],node))throw new Error(`line ${node.line}: S16 array STORE requires S16/BYTE value`);ctx.loadS16(node.args[2],'R0',node,'A1');ctx.emit('    MOV [A0],R0');}else{ctx.loadU16(node.args[2],'R0',node,'A1');ctx.emit('    MOV [A0],R0');}return;}
      const off=ctx.signed16(node.args[1],node),t=ctx.valueType(node.args[2],node);if(t==='U32'){ctx.loadAddress(node.args[0],'A0',node);if(off)ctx.emit(`    ADD A0,#${off}`);ctx.emit('    ADD A3,#-4');ctx.stackBias+=4;ctx.emit('    MOV [A3],A0');ctx.loadU32(node.args[2],'A1',node);ctx.emit('    MOV A0,[A3]','    ADD A3,#4');ctx.stackBias-=4;ctx.emit('    MOV [A0],A1');}else{ctx.loadAddress(node.args[0],'A0',node);if(off)ctx.emit(`    ADD A0,#${off}`);if(t==='S16')ctx.loadS16(node.args[2],'R0',node,'A1');else if(t==='BYTE')ctx.loadByte(node.args[2],'R0',node,'A1');else ctx.loadU16(node.args[2],'R0',node,'A1');if(t==='BYTE')ctx.emitStoreByte('A0','R0','R1','R2');else ctx.emit('    MOV [A0],R0');}
    }},
    {name:'COPY',clobbersLink:true,compile(ctx,node){
      if(node.args.length!==2&&node.args.length!==3)throw new Error(`line ${node.line}: MEM COPY <dest-array> <source-array> | <dest-address> <source-address> <byte-count>`);let countTok=null,staticArrays=false;if(node.args.length===2){const da=ctx.arrayFromToken(node.args[0]),sa=ctx.arrayFromToken(node.args[1]);if(!da||!sa)throw new Error(`line ${node.line}: two-argument COPY requires ARRAY operands`);const db=da.count*ctx.arrayElemSize(da),sb=sa.count*ctx.arrayElemSize(sa);if(db<sb)throw new Error(`line ${node.line}: COPY destination ${da.name} is smaller than source ${sa.name}`);if(da.name===sa.name)return;countTok={value:String(sb),quoted:false};staticArrays=true;}else countTok=node.args[2];
      if(ctx.copyOccurrences<2||ctx.project.kind!=='MODULE'||ctx.project.format!==6){
      const done=ctx.label('copy_done');
      if(staticArrays){
        ctx.loadU16(countTok,'R3',node,'A0');ctx.loadAddress(node.args[0],'A0',node);ctx.loadAddress(node.args[1],'A1',node);
        emitCopyWide(ctx,false,done);ctx.emit(`${done}:`);return;
      }
      ctx.loadU16(countTok,'R3',node,'A0');
      const legacy=ctx.label('copy_legacy'),mode=ctx.label('copy_mode'),cmp=ctx.label('copy_cmp'),cmpDone=ctx.label('copy_cmp_done'),
        forward=ctx.label('copy_forward'),back=ctx.label('copy_back'),floop=ctx.label('copy_floop'),bloop=ctx.label('copy_bloop'),
        fw=ctx.label('copy_fast_forward'),bw=ctx.label('copy_fast_back');
      ctx.emit(`    JZ R3,${done}`,'    ADD A3,#-12');ctx.stackBias+=12;
      ctx.loadAddress(node.args[0],'A0',node);ctx.emit('    MOV [A3],A0');
      ctx.loadAddress(node.args[1],'A1',node);ctx.emit('    MOV A2,A3','    ADD A2,#4','    MOV [A2],A1');
      emitCopyRamGuard(ctx,0,legacy);emitCopyRamGuard(ctx,4,legacy);
      ctx.emit('    MOV R0,#1',`    JMP ${mode}`,`${legacy}:`,'    MOV R0,#0',`${mode}:`,'    MOV [A3+8],R0',
        '    MOV A0,[A3]','    MOV A2,A3','    ADD A2,#4','    MOV A1,[A2]',
        '    MOV R0,[A3+2]','    MOV R1,[A3+6]','    MOV R2,R0','    SUB R2,R1',`    JZ R2,${cmp}_low`,
        '    LT R0,R1','    MOV R2,R0',`    JMP ${cmpDone}`,`${cmp}_low:`,
        '    MOV R0,[A3]','    MOV R1,[A3+4]','    LT R0,R1','    MOV R2,R0',`${cmpDone}:`,
        '    MOV R1,[A3+8]','    ADD A3,#12');ctx.stackBias-=12;
      ctx.emit(`    JZ R2,${back}`,`    JZ R1,${forward}`,`    JMP ${fw}`,`${back}:`,`    JZ R1,${bloop}_start`,`    JMP ${bw}`,
        `${fw}:`);emitCopyWide(ctx,false,done);ctx.emit(`${bw}:`);emitCopyWide(ctx,true,done);
      ctx.emit(`${forward}:`,`${floop}:`);ctx.emitLoadByte('A1','R0','R1');ctx.emitStoreByte('A0','R0','R1','R2');
      ctx.emit('    ADD A0,#1','    ADD A1,#1','    ADD R3,#-1',`    JZ R3,${done}`,`    JMP ${floop}`,`${bloop}_start:`,
        '    MOV R2,R3','    ADD R2,#-1');ctx.emitAddUnsigned16ToAddr('A0','R2','R0','R1');ctx.emit('    MOV R2,R3','    ADD R2,#-1');ctx.emitAddUnsigned16ToAddr('A1','R2','R0','R1');
      ctx.emit(`${bloop}:`);ctx.emitLoadByte('A1','R0','R1');ctx.emitStoreByte('A0','R0','R1','R2');
      ctx.emit('    ADD R3,#-1',`    JZ R3,${done}`,'    ADD A0,#-1','    ADD A1,#-1',`    JMP ${bloop}`,`${done}:`);
        return;
      }
      const base=`${ctx.symbolPrefix}_helper_memcopy`;
      ctx.loadU16(countTok,'R3',node,'A0');
      if(staticArrays){
        ctx.needsCopyArray=true;
        ctx.loadAddress(node.args[0],'A0',node);ctx.loadAddress(node.args[1],'A1',node);
        ctx.emit('    ADD A3,#-4','    MOV [A3],A1',`    CALL A2,${base}_array`);return;
      }
      ctx.needsCopyRaw=true;
      const done=ctx.label('copy_done');
      ctx.emit(`    JZ R3,${done}`,'    ADD A3,#-4');ctx.stackBias+=4;
      ctx.loadAddress(node.args[0],'A0',node);ctx.emit('    MOV [A3],A0');
      ctx.loadAddress(node.args[1],'A1',node);ctx.emit('    MOV A0,[A3]','    ADD A3,#4');ctx.stackBias-=4;
      ctx.emit('    ADD A3,#-4','    MOV [A3],A1',`    CALL A2,${base}_raw`,`${done}:`);
    }},
    {name:'FILL',compile(ctx,node){
      if(node.args.length!==2&&node.args.length!==3)throw new Error(`line ${node.line}: MEM FILL <array> <value> | <address> <word-count> <value>`);const a=ctx.arrayFromToken(node.args[0]);let countTok,valueTok;if(node.args.length===2){if(!a)throw new Error(`line ${node.line}: two-argument FILL requires an ARRAY`);countTok={value:String(a.count),quoted:false};valueTok=node.args[1];}else{countTok=node.args[1];valueTok=node.args[2];}const loop=ctx.label('mem_fill'),done=ctx.label('mem_fill_done');
      const width=a&&a.type==='BYTE'?1:a&&a.type==='U32'?4:2;
      const known=ctx.literalU16(countTok,node),bounded=a&&known!=null&&known<=a.count&&known*width>=(width===1?16:64);
      if(width===4){ctx.loadU16(countTok,'R1',node,'A0');ctx.loadU32(valueTok,'A1',node);ctx.loadAddress(node.args[0],'A0',node);if(bounded){emitFillWide(ctx,width,done,loop);}ctx.emit(`${loop}:`,`    JZ R1,${done}`,'    MOV [A0],A1','    ADD A0,#4','    ADD R1,#-1',`    JMP ${loop}`,`${done}:`);return;}
      ctx.loadAddress(node.args[0],'A0',node);ctx.loadU16(countTok,'R1',node,'A1');
      if(width===1){ctx.loadByte(valueTok,'R0',node,'A1');if(bounded){ctx.emit('    MOV R2,R0','    MOV R3,#256','    LT R2,R3',`    JZ R2,${loop}`);emitFillWide(ctx,width,done,loop);}ctx.emit(`${loop}:`,`    JZ R1,${done}`);ctx.emitStoreByte('A0','R0','R2','R3');ctx.emit('    ADD A0,#1','    ADD R1,#-1',`    JMP ${loop}`,`${done}:`);return;}
      if(a&&a.type==='S16')ctx.loadS16(valueTok,'R2',node,'A1');else ctx.loadU16(valueTok,'R2',node,'A1');
      if(bounded){emitFillWide(ctx,width,done,loop);}else if(!a&&(known==null||(known>=32&&known<=32767))){
        // Guard the entire raw byte range. Counts >32767 words retain legacy.
        const legacy=ctx.label('fill_legacy'),wide=ctx.label('fill_ram');
        ctx.emit('    MOV R0,R1','    MOV R3,#32','    LT R0,R3',`    JZ R0,${wide}`,`    JMP ${loop}`,`${wide}:`,'    MOV R0,R1','    MOV R3,#0x8000','    LT R0,R3',`    JZ R0,${loop}`,
          '    ADD A3,#-8','    MOV [A3],A0','    MOV [A3+4],R1','    MOV [A3+6],R2','    MOV R3,R1','    ADD R3,R3');
        emitCopyRamGuard(ctx,0,legacy);
        ctx.emit('    MOV A0,[A3]','    MOV R1,[A3+4]','    MOV R2,[A3+6]','    ADD A3,#8');emitFillWide(ctx,width,done,loop);
        ctx.emit(`${legacy}:`,'    MOV A0,[A3]','    MOV R1,[A3+4]','    MOV R2,[A3+6]','    ADD A3,#8');
      }
      ctx.emit(`${loop}:`,`    JZ R1,${done}`,'    MOV [A0],R2','    ADD A0,#2','    ADD R1,#-1',`    JMP ${loop}`,`${done}:`);
    }}
  ]});

  // Bounded typed arrays only. Raw or unknown lengths keep historical reads.
  // R0 result, A0 source, R2 needle. BYTE loads four bytes once into A1,
  // then extracts lanes in stack scratch (ISA3 has no A-to-R lane extract).
  function emitSeqBounded(ctx,node,a,countTok,d,find){
    const n=ctx.literalU16(countTok,node);
    if(!a||n==null||n>a.count||n<16)return false;
    const byte=a.type==='BYTE',width=byte?1:2,group=4;
    const loop=ctx.label('seq_wide_loop'),tail=ctx.label('seq_wide_tail'),done=ctx.label('seq_wide_done');
    ctx.emit('    MOV R0,#0');
    if(byte){
      ctx.emit('    ADD A3,#-8',`    MOV R1,#${Math.floor(n/group)}`,'    MOV [A3+6],R1');
    }else ctx.emit(`    MOV R1,#${Math.floor(n/group)}`);
    const compare=()=>{
      ctx.emit('    SUB R3,R2');
      if(find)ctx.emit(`    JZ R3,${done}`,'    ADD R0,#1');
      else {const hit=ctx.label('seq_wide_hit'),next=ctx.label('seq_wide_next');ctx.emit(`    JZ R3,${hit}`,`    JMP ${next}`,`${hit}:`,'    ADD R0,#1',`${next}:`);}
    };
    ctx.emit(`${loop}:`);
    if(byte){
      ctx.emit('    MOV A1,[A0]','    MOV [A3],A1','    MOV R1,#255');
      for(let i=0;i<4;i++){
        ctx.emit(`    MOV R3,[A3${i?'+'+i:''}]`,'    NAND R3,R1','    NAND R3,R3');compare();
      }
      ctx.emit('    ADD A0,#4','    MOV R1,[A3+6]','    ADD R1,#-1','    MOV [A3+6],R1',`    JZ R1,${tail}`,`    JMP ${loop}`);
    }else{
      for(let i=0;i<4;i++){ctx.emit(`    MOV R3,[A0${i?'+'+(i*2):''}]`);compare();}
      ctx.emit('    ADD A0,#8','    ADD R1,#-1',`    JZ R1,${tail}`,`    JMP ${loop}`);
    }
    ctx.emit(`${tail}:`);
    if(byte)ctx.emit('    MOV R1,#255');
    for(let i=0;i<n%group;i++){
      ctx.emit(`    MOV R3,[A0${i?'+'+(i*width):''}]`);
      if(byte)ctx.emit('    NAND R3,R1','    NAND R3,R3');compare();
    }
    ctx.emit(`${done}:`);if(byte)ctx.emit('    ADD A3,#8');
    ctx.storeU16(d.name,'R0',node,'A1');return true;
  }

  registry.addLibrary({name:'SEQ',version:'0.2.0',standard:true,description:'General sequence algorithms over BYTE/U16/S16 arrays or explicit 16-bit address/count ranges. U32 arrays remain available through MEM operations; FIND returns the sequence length when no match exists.',operations:[
    {name:'SUM',compile(ctx,node){
      if(node.args.length!==2&&node.args.length!==3)throw new Error(`line ${node.line}: SEQ SUM <dest> <array> | <dest> <address> <word-count>`);if(node.args[0].quoted)throw new Error(`line ${node.line}: SUM destination must be U16`);const d=ctx.varInfo(node.args[0].value,node);const a=ctx.arrayFromToken(node.args[1]);if(a&&a.type==='U32')throw new Error(`line ${node.line}: SUM over U32 arrays is not part of SEQ 0.13; use explicit U32 arithmetic`);if(a&&a.type==='S16'){if(d.type!=='S16')throw new Error(`line ${node.line}: S16 SUM destination must be S16`);}else if(d.type!=='U16')throw new Error(`line ${node.line}: SUM destination must be U16`);let countTok;if(node.args.length===2){if(!a)throw new Error(`line ${node.line}: two-argument SUM requires an ARRAY`);countTok={value:String(a.count),quoted:false};}else countTok=node.args[2];ctx.loadAddress(node.args[1],'A0',node);ctx.loadU16(countTok,'R1',node,'A1');ctx.emit('    MOV R0,#0');const loop=ctx.label('seq_sum'),done=ctx.label('seq_sum_done');ctx.emit(`${loop}:`,`    JZ R1,${done}`);if(a&&a.type==='BYTE'){ctx.emitLoadByte('A0','R2','R3');ctx.emit('    ADD R0,R2','    ADD A0,#1');}else ctx.emit('    MOV R2,[A0]','    ADD R0,R2','    ADD A0,#2');ctx.emit('    ADD R1,#-1',`    JMP ${loop}`,`${done}:`);if(a&&a.type==='S16')ctx.storeS16(d.name,'R0',node,'A1');else ctx.storeU16(d.name,'R0',node,'A1');
    }},
    {name:'COUNT',compile(ctx,node){
      if(node.args.length!==3&&node.args.length!==4)throw new Error(`line ${node.line}: SEQ COUNT <dest> <array> <value> | <dest> <address> <word-count> <value>`);if(node.args[0].quoted)throw new Error(`line ${node.line}: COUNT destination must be U16`);const d=ctx.varInfo(node.args[0].value,node);if(d.type!=='U16')throw new Error(`line ${node.line}: COUNT destination must be U16`);const a=ctx.arrayFromToken(node.args[1]);if(a&&a.type==='U32')throw new Error(`line ${node.line}: COUNT over U32 arrays is not part of SEQ 0.13`);let countTok,valueTok;if(node.args.length===3){if(!a)throw new Error(`line ${node.line}: three-argument COUNT requires an ARRAY`);countTok={value:String(a.count),quoted:false};valueTok=node.args[2];}else{countTok=node.args[2];valueTok=node.args[3];}ctx.loadAddress(node.args[1],'A0',node);ctx.loadU16(countTok,'R1',node,'A1');if(a&&a.type==='BYTE')ctx.loadByte(valueTok,'R2',node,'A1');else if(a&&a.type==='S16')ctx.loadS16(valueTok,'R2',node,'A1');else ctx.loadU16(valueTok,'R2',node,'A1');if(emitSeqBounded(ctx,node,a,countTok,d,false))return;ctx.emit('    MOV R0,#0');const loop=ctx.label('seq_count'),skip=ctx.label('seq_count_skip'),done=ctx.label('seq_count_done');ctx.emit(`${loop}:`,`    JZ R1,${done}`);if(a&&a.type==='BYTE')ctx.emitLoadByte('A0','R3','R2');else ctx.emit('    MOV R3,[A0]');/* reload comparison value if BYTE because byte load uses R2 scratch */if(a&&a.type==='BYTE')ctx.loadByte(valueTok,'R2',node,'A1');ctx.emit('    SUB R3,R2',`    JZ R3,${skip}_hit`,`    JMP ${skip}`,`${skip}_hit:`,'    ADD R0,#1',`${skip}:`,a&&a.type==='BYTE'?'    ADD A0,#1':'    ADD A0,#2','    ADD R1,#-1',`    JMP ${loop}`,`${done}:`);ctx.storeU16(d.name,'R0',node,'A1');
    }},
    {name:'FIND',compile(ctx,node){
      if(node.args.length!==3&&node.args.length!==4)throw new Error(`line ${node.line}: SEQ FIND <dest-index> <array> <value> | <dest-index> <address> <word-count> <value>`);if(node.args[0].quoted)throw new Error(`line ${node.line}: FIND destination must be U16`);const d=ctx.varInfo(node.args[0].value,node);if(d.type!=='U16')throw new Error(`line ${node.line}: FIND destination must be U16`);const a=ctx.arrayFromToken(node.args[1]);if(a&&a.type==='U32')throw new Error(`line ${node.line}: FIND over U32 arrays is not part of SEQ 0.13`);let countTok,valueTok;if(node.args.length===3){if(!a)throw new Error(`line ${node.line}: three-argument FIND requires an ARRAY`);countTok={value:String(a.count),quoted:false};valueTok=node.args[2];}else{countTok=node.args[2];valueTok=node.args[3];}ctx.loadAddress(node.args[1],'A0',node);ctx.loadU16(countTok,'R1',node,'A1');if(a&&a.type==='BYTE')ctx.loadByte(valueTok,'R2',node,'A1');else if(a&&a.type==='S16')ctx.loadS16(valueTok,'R2',node,'A1');else ctx.loadU16(valueTok,'R2',node,'A1');if(emitSeqBounded(ctx,node,a,countTok,d,true))return;ctx.emit('    MOV R0,#0');const loop=ctx.label('seq_find'),found=ctx.label('seq_find_found'),done=ctx.label('seq_find_done');ctx.emit(`${loop}:`,`    JZ R1,${done}`);if(a&&a.type==='BYTE')ctx.emitLoadByte('A0','R3','R2');else ctx.emit('    MOV R3,[A0]');if(a&&a.type==='BYTE')ctx.loadByte(valueTok,'R2',node,'A1');ctx.emit('    SUB R3,R2',`    JZ R3,${found}`,a&&a.type==='BYTE'?'    ADD A0,#1':'    ADD A0,#2','    ADD R0,#1','    ADD R1,#-1',`    JMP ${loop}`,`${found}:`,`${done}:`);ctx.storeU16(d.name,'R0',node,'A1');
    }}
  ]});

  // A 16-bit load already reads two adjacent bytes on ISA3. Only consume
  // both when a statically sized BYTE array proves the entire word is inside
  // storage. On exhaustion resume the original NUL-terminated scan (the
  // language has no bounded LENGTH/COMPARE contract). No raw pointer changes.
  function textPairCount(ctx,tok){
    const a=ctx.arrayFromToken(tok);return a&&a.type==='BYTE'?Math.floor(a.count/2):0;
  }
  function emitTextLengthPairs(ctx,node,legacy,done){
    const pairs=textPairCount(ctx,node.args[1]);if(pairs<8)return;
    const loop=ctx.label('text_len_pair');
    ctx.emit(`    MOV R3,#${pairs}`,`${loop}:`,
      '    MOV R1,[A0]','    MOV R2,#0x00FF','    NAND R2,R1','    NAND R2,R2',`    JZ R2,${done}`,
      '    ADD R0,#1','    SUB R1,R2',`    JZ R1,${done}`,
      '    ADD R0,#1','    ADD A0,#2','    ADD R3,#-1',`    JZ R3,${legacy}`,`    JMP ${loop}`);
  }
  function emitTextComparePairs(ctx,node,legacy,done){
    const pairs=Math.min(textPairCount(ctx,node.args[1]),textPairCount(ctx,node.args[2]));if(pairs<8)return;
    const loop=ctx.label('text_cmp_pair'),equal=ctx.label('text_cmp_pair_equal'),zero=ctx.label('text_cmp_pair_zero');
    ctx.emit(`    MOV R3,#${pairs}`,`${loop}:`,
      '    MOV R0,[A0]','    MOV R1,[A1]','    MOV R2,R0','    SUB R2,R1',`    JZ R2,${equal}`,`    JMP ${legacy}`,
      `${equal}:`,'    MOV R2,#0x00FF','    NAND R2,R0','    NAND R2,R2',`    JZ R2,${zero}`,
      '    SUB R0,R2',`    JZ R0,${zero}`,'    ADD A0,#2','    ADD A1,#2','    ADD R3,#-1',`    JZ R3,${legacy}`,`    JMP ${loop}`,
      `${zero}:`,'    MOV R0,#0',`    JMP ${done}`);
  }

  registry.addLibrary({name:'TEXT',version:'0.1.0',standard:true,description:'Minimal byte-string operations over NUL-terminated text: byte length, bounded text copy, lexical compare, and typed numeric parse.',operations:[
    {name:'LENGTH',compile(ctx,node){if(node.args.length!==2||node.args[0].quoted)throw new Error(`line ${node.line}: TEXT LENGTH <dest-u16> <text>`);const d=ctx.varInfo(node.args[0].value,node);if(d.type!=='U16')throw new Error(`line ${node.line}: LENGTH destination must be U16`);ctx.loadTextAddress(node.args[1],'A0',node);ctx.emit('    MOV R0,#0');const loop=ctx.label('text_len'),done=ctx.label('text_len_done');emitTextLengthPairs(ctx,node,loop,done);ctx.emit(`${loop}:`);ctx.emitLoadByte('A0','R1','R2');ctx.emit(`    JZ R1,${done}`,'    ADD R0,#1','    ADD A0,#1',`    JMP ${loop}`,`${done}:`);ctx.storeU16(d.name,'R0',node,'A1');}},
    {name:'TEXTCOPY',compile(ctx,node){if(node.args.length!==3||node.args[0].quoted||node.args[2].quoted)throw new Error(`line ${node.line}: TEXT TEXTCOPY <byte-array-dest> <text> <status>`);const a=ctx.arrayFromToken(node.args[0]);if(!a||a.type!=='BYTE')throw new Error(`line ${node.line}: TEXTCOPY destination must be a BYTE ARRAY`);const st=ctx.varInfo(node.args[2].value,node);if(st.type!=='U16'&&st.type!=='BYTE')throw new Error(`line ${node.line}: TEXTCOPY status must be U16/BYTE`);ctx.loadAddress(node.args[0],'A0',node);ctx.loadTextAddress(node.args[1],'A1',node);ctx.emit(`    MOV R3,#${a.count}`);const loop=ctx.label('text_copy'),last=ctx.label('text_copy_last'),fit=ctx.label('text_copy_fit'),trunc=ctx.label('text_copy_trunc'),done=ctx.label('text_copy_done');ctx.emit(`    JZ R3,${trunc}`,`${loop}:`,'    MOV R2,R3','    ADD R2,#-1',`    JZ R2,${last}`);ctx.emitLoadByte('A1','R0','R2');ctx.emit(`    JZ R0,${fit}`);ctx.emitStoreByte('A0','R0','R1','R2');ctx.emit('    ADD A0,#1','    ADD A1,#1','    ADD R3,#-1',`    JMP ${loop}`,`${last}:`);ctx.emitLoadByte('A1','R0','R2');ctx.emit(`    JZ R0,${fit}`,`    JMP ${trunc}`,`${fit}:`,'    MOV R0,#0');ctx.emitStoreByte('A0','R0','R1','R2');ctx.emit('    MOV R0,#0',`    JMP ${done}`,`${trunc}:`,'    MOV R0,#0');ctx.emitStoreByte('A0','R0','R1','R2');ctx.emit('    MOV R0,#1',`${done}:`);ctx.storeU16(st.name,'R0',node,'A1');}},
    {name:'COMPARE',compile(ctx,node){if(node.args.length!==3||node.args[0].quoted)throw new Error(`line ${node.line}: TEXT COMPARE <dest-u16> <a> <b>`);const d=ctx.varInfo(node.args[0].value,node);if(d.type!=='U16')throw new Error(`line ${node.line}: COMPARE destination must be U16`);ctx.loadTextAddress(node.args[1],'A0',node);ctx.loadTextAddress(node.args[2],'A1',node);const loop=ctx.label('text_cmp'),same=ctx.label('text_cmp_same'),less=ctx.label('text_cmp_less'),greater=ctx.label('text_cmp_greater'),done=ctx.label('text_cmp_done');emitTextComparePairs(ctx,node,loop,done);ctx.emit(`${loop}:`);ctx.emitLoadByte('A0','R0','R2');ctx.emitLoadByte('A1','R1','R2');ctx.emit('    MOV R2,R0','    SUB R2,R1',`    JZ R2,${same}`,'    MOV R2,R0','    LT R2,R1',`    JZ R2,${greater}`,`${less}:`,'    MOV R0,#1',`    JMP ${done}`,`${greater}:`,'    MOV R0,#2',`    JMP ${done}`,`${same}:`,`    JZ R0,${done}`,'    ADD A0,#1','    ADD A1,#1',`    JMP ${loop}`,`${done}:`);ctx.storeU16(d.name,'R0',node,'A1');}},
    {name:'PARSE',clobbersLink:true,compile(ctx,node){if(node.args.length!==4||node.args[0].quoted||node.args[3].quoted)throw new Error(`line ${node.line}: TEXT PARSE <dest-u16/u32> <text> <base> <status>`);const d=ctx.varInfo(node.args[0].value,node),st=ctx.varInfo(node.args[3].value,node);if(!['U16','U32'].includes(d.type))throw new Error(`line ${node.line}: PARSE destination must be U16/U32`);if(st.type!=='U16'&&st.type!=='BYTE')throw new Error(`line ${node.line}: PARSE status must be U16/BYTE`);if(d.name===st.name)throw new Error(`line ${node.line}: PARSE value and status destinations must differ`);ctx.loadTextAddress(node.args[1],'A0',node);ctx.loadU16(node.args[2],'R1',node,'A1');if(d.type==='U16'){ctx.directAbi('ABI_PARSE16');ctx.storeU16(d.name,'R0',node,'A0');}else{ctx.directAbi('ABI_PARSE32');ctx.storeU32(d.name,'A0',node);}ctx.storeU16(st.name,'R2',node,'A1');}}
  ]});

  function argLayout(params,allowSpill=false){
    let r=0,a=0,s=0;
    return params.map(p=>{
      if(p.type==='BYTE'||p.type==='U16'||p.type==='S16'){
        if(r<=3)return {...p,cls:'R',reg:`R${r++}`};
        if(!allowSpill)throw new Error('function has too many 16-bit parameters for the register ABI (max 4)');
        return {...p,cls:'S',spill:s++};
      }
      if(p.type==='U32'||p.type==='STR'){
        if(a<=1)return {...p,cls:'A',reg:`A${a++}`};
        if(!allowSpill)throw new Error('function has too many U32/STR parameters for the register ABI (max 2)');
        return {...p,cls:'S',spill:s++};
      }
      throw new Error(`unsupported parameter type ${p.type}`);
    });
  }
  function spillBytes(layout){return layout.filter(p=>p.cls==='S').length*4;}


  function compileExternalCall(ctx,node,libName,fn){
    let dest=null,args=node.args;
    if(fn.ret!=='VOID'){
      if(args.length<1||args[0].quoted)throw new Error(`line ${node.line}: ${libName} ${fn.name} requires destination followed by ${fn.args.length} argument(s)`);
      dest=ident(args[0].value,'destination');args=args.slice(1);
    }
    if(args.length!==fn.args.length)throw new Error(`line ${node.line}: ${libName} ${fn.name} expects ${fn.args.length} argument(s)${fn.ret!=='VOID'?' after destination':''}`);
    for(let i=0;i<args.length;i++)if(!ctx.typeCompatible(fn.args[i],args[i],node))throw new Error(`line ${node.line}: argument ${i+1} for ${libName} ${fn.name} is not compatible with ${fn.args[i]}`);
    const layout=argLayout(fn.args.map((type,index)=>({name:`P${index}`,type,index}))),ac=layout.filter(p=>p.cls==='A').length;
    if(ac<=1){
      for(let i=0;i<layout.length;i++){const p=layout[i];if(p.cls!=='R')continue;ctx.loadU16(args[i],p.reg,node,'A0');}
      for(let i=0;i<layout.length;i++){const p=layout[i];if(p.cls!=='A')continue;if(p.type==='U32')ctx.loadU32(args[i],p.reg,node);else ctx.loadString(args[i],p.reg,node);}
      ctx.emit(`    ${libName} ${fn.name}${layout.length?' '+layout.map(x=>x.reg).join(' '):''}`);
    }else{
      const temp=4*args.length;if(temp){ctx.emit(`    ADD A3,#-${temp}`);ctx.stackBias+=temp;}
      for(let i=0;i<args.length;i++){const p=layout[i],off=4*i;if(p.cls==='R'){ctx.loadU16(args[i],'R3',node,'A0');ctx.emit('    MOV A2,A3');if(off)ctx.emit(`    ADD A2,#${off}`);ctx.emit('    MOV [A2],R3');}else{if(p.type==='U32')ctx.loadU32(args[i],'A0',node);else ctx.loadString(args[i],'A0',node);ctx.emit('    MOV A2,A3');if(off)ctx.emit(`    ADD A2,#${off}`);ctx.emit('    MOV [A2],A0');}}
      for(let i=0;i<layout.length;i++){const p=layout[i],off=4*i;ctx.emit('    MOV A2,A3');if(off)ctx.emit(`    ADD A2,#${off}`);ctx.emit(`    MOV ${p.reg},[A2]`);}ctx.emit(`    ${libName} ${fn.name}${layout.length?' '+layout.map(x=>x.reg).join(' '):''}`);if(temp){ctx.emit(`    ADD A3,#${temp}`);ctx.stackBias-=temp;}
    }
    ctx.stats.runtimeLibraries.add(libName);
    if(fn.ret!=='VOID')ctx.storeTyped(dest,fn.ret,node,'R0','A0');
  }

  registry.addLibrary({name:'FUNC',version:'0.11.0',standard:true,description:'Typed functions with register-first internal calls and transparent stack passing for excess parameters. DEFINE is an allocatable-scope provider; function semantics stay in FUNC while local DATA allocation is supplied through the generic scope contract.',operations:[
    {name:'DEFINE',block:true,scopeProvider:{kind:'function',allocatable:true,open(ctx,node){
      const name=ident(node.args[0]?.value,'function'),f=ctx.funcs.get(name);if(!f)throw new Error(`line ${node.line}: internal missing function declaration ${name}`);const layout=argLayout(f.params,true);f.needsLinkSave=(node.children||[]).some(subtreeClobbersLink)||layout.some(p=>p.cls==='A');const linkBytes=f.needsLinkSave?4:0;f.paramMap=new Map();for(let i=0;i<layout.length;i++)f.paramMap.set(layout[i].name,{...layout[i],kind:'param',offset:linkBytes+4*i});return{owner:f,startOffset:linkBytes+4*f.params.length};},close(ctx,node,scope){const f=scope.owner;f.frame=(scope.nextOffset+3)&~3;const hasSpills=argLayout(f.params,true).some(p=>p.cls==='S'),limit=hasSpills?32764:32768;if(f.frame>limit)throw new Error(`line ${node.line}: function ${f.name} stack frame ${f.frame} exceeds ${limit} bytes`);f.scope=scope;}},compile(ctx,node){
      if(ctx.currentFunction)throw new Error(`line ${node.line}: nested FUNC DEFINE is not supported`);const name=ident(node.args[0]?.value,'function'),f=ctx.funcs.get(name);if(!f)throw new Error(`line ${node.line}: internal missing function declaration ${name}`);const last=node.children?.[node.children.length-1];if(!last||last.ns!=='FUNC'||last.op!=='RETURN')throw new Error(`line ${node.line}: function ${name} must end with RETURN`);const layout=argLayout(f.params,true),scope=ctx.scopeFor(node);if(!scope)throw new Error(`line ${node.line}: internal missing allocatable scope for ${name}`);
      const prev=ctx.currentFunction,prevEnd=ctx.currentFunctionEnd,prevBias=ctx.stackBias;ctx.currentFunction=f;ctx.currentFunctionEnd=f.end;ctx.stackBias=0;ctx.emit(`${f.label}:`);
      // On CPM6, preflight the whole frame before changing the real SP.
      // 10-byte scratch lives on the module stack; the 4 KiB gap covers it
      // even at the exact stack floor. Keep R0 and A0, which may be arguments.
      if(f.frame&&ctx.project.kind==='MODULE'&&ctx.project.format===6){
        const ok=ctx.label('stack_frame_ok');
        ctx.emit('    ; CEPR_REQUIRES_ABI_0_10_STACK',
          '    ADD A3,#-14','    MOV [A3],A0',
          '    MOV A0,A3','    ADD A0,#4','    MOV [A0],A1',
          '    MOV [A3+8],R0','    MOV A0,A3','    ADD A0,#14',
          `    ADD A0,#-${f.frame}`,'    MOV A1,A3','    ADD A1,#10',
          '    MOV [A1],A0','    MOV R0,[A3+12]',
          '    ADD R0,#-0x017E',`    JZ R0,${ok}`,
          '    ADD R0,#-1',`    JZ R0,${ok}`,
          '    MOV A1,#ABI_STACK_ABORT','    JMP A1',
          `${ok}:`,'    MOV A0,[A3]','    MOV A1,A3','    ADD A1,#4',
          '    MOV A1,[A1]','    MOV R0,[A3+8]','    ADD A3,#14');
      }
      if(f.frame)ctx.emit(`    ADD A3,#-${f.frame}`);if(f.needsLinkSave)ctx.emit('    MOV [A3],A2');
      for(const p0 of layout){const p=f.paramMap.get(p0.name);if(p.cls==='R'){const off=p.offset;if(off===0)ctx.emit(`    MOV [A3],${p.reg}`);else ctx.emit(`    MOV [A3+${off}],${p.reg}`);}else if(p.cls==='A'){ctx.emit('    MOV A2,A3');if(p.offset)ctx.emit(`    ADD A2,#${p.offset}`);ctx.emit(`    MOV [A2],${p.reg}`);}}
      const spilled=layout.filter(p=>p.cls==='S');
      for(const p0 of spilled){const p=f.paramMap.get(p0.name),srcOff=4*p0.index;ctx.emit('    MOV A0,A3');if(f.frame)ctx.emit(`    ADD A0,#${f.frame}`);if(srcOff)ctx.emit(`    ADD A0,#${srcOff}`);ctx.emit(p.type==='U32'||p.type==='STR'?'    MOV A1,[A0]':'    MOV R3,[A0]','    MOV A0,A3');if(p.offset)ctx.emit(`    ADD A0,#${p.offset}`);ctx.emit(p.type==='U32'||p.type==='STR'?'    MOV [A0],A1':'    MOV [A0],R3');}
      ctx.compileChildren(node.children);ctx.emit(`${f.end}:`);if(f.needsLinkSave)ctx.emit('    MOV A2,[A3]');if(f.frame)ctx.emit(`    ADD A3,#${f.frame}`);ctx.emit('    RET A2');ctx.currentFunction=prev;ctx.currentFunctionEnd=prevEnd;ctx.stackBias=prevBias;
    }},
    {name:'RETURN',compile(ctx,node){if(!ctx.currentFunctionEnd)throw new Error(`line ${node.line}: FUNC RETURN outside function`);const f=ctx.currentFunction;if(f.ret==='VOID'){if(node.args.length)throw new Error(`line ${node.line}: VOID function RETURN takes no value`);}else{if(node.args.length!==1)throw new Error(`line ${node.line}: ${f.ret} function RETURN requires one value`);if(!ctx.typeCompatible(f.ret,node.args[0],node))throw new Error(`line ${node.line}: RETURN value is not compatible with ${f.ret}`);if(f.ret==='BYTE')ctx.loadByte(node.args[0],'R0',node,'A0');else if(f.ret==='U16')ctx.loadU16(node.args[0],'R0',node,'A0');else if(f.ret==='S16')ctx.loadS16(node.args[0],'R0',node,'A0');else if(f.ret==='U32')ctx.loadU32(node.args[0],'A0',node);else if(f.ret==='STR')ctx.loadString(node.args[0],'A0',node);}ctx.emit(`    JMP ${ctx.currentFunctionEnd}`);}},
    {name:'CALL',clobbersLink:true,compile(ctx,node){
      if(node.args.length<1||node.args[0].quoted)throw new Error(`line ${node.line}: FUNC CALL [dest] <name> [args ...]`);if(!ctx.currentFunction)throw new Error(`line ${node.line}: FUNC CALL outside function`);
      let f,dest=null,argStart=1;const first=ident(node.args[0].value,'call target');if(ctx.funcs.has(first)&&ctx.funcs.get(first).ret==='VOID'){f=ctx.funcs.get(first);}else{if(node.args.length<2||node.args[1].quoted)throw new Error(`line ${node.line}: non-VOID CALL requires destination and function name`);dest=first;const fn=ident(node.args[1].value,'function');f=ctx.funcs.get(fn);if(!f)throw new Error(`line ${node.line}: unknown function ${fn}`);if(f.ret==='VOID')throw new Error(`line ${node.line}: VOID function ${fn} must be called without destination`);argStart=2;}
      if(!f)throw new Error(`line ${node.line}: unknown function ${first}`);const args=node.args.slice(argStart);if(args.length!==f.params.length)throw new Error(`line ${node.line}: FUNC CALL ${f.name} expects ${f.params.length} argument(s)`);for(let i=0;i<args.length;i++)if(!ctx.typeCompatible(f.params[i].type,args[i],node))throw new Error(`line ${node.line}: argument ${i+1} for ${f.name} is not compatible with ${f.params[i].type}`);
      const layout=argLayout(f.params,true),ac=layout.filter(p=>p.cls==='A').length,spills=layout.filter(p=>p.cls==='S');
      if(!spills.length&&ac<=1){
        for(let i=0;i<layout.length;i++){const p=layout[i];if(p.cls!=='R')continue;if(p.type==='BYTE')ctx.loadByte(args[i],p.reg,node,'A0');else if(p.type==='S16')ctx.loadS16(args[i],p.reg,node,'A0');else ctx.loadU16(args[i],p.reg,node,'A0');}
        for(let i=0;i<layout.length;i++){const p=layout[i];if(p.cls!=='A')continue;if(p.type==='U32')ctx.loadU32(args[i],p.reg,node);else ctx.loadString(args[i],p.reg,node);}
        if(layout.some(a=>a.reg==='A1'))ctx.emit('    ; CEPR_FAR_A1_LIVE');
        ctx.emit(`    CALL A2,${f.label}`);
      }else if(!spills.length){
        const temp=4*args.length;if(temp){ctx.emit(`    ADD A3,#-${temp}`);ctx.stackBias+=temp;}
        for(let i=0;i<args.length;i++){const p=layout[i],off=4*i;if(p.cls==='R'){if(p.type==='BYTE')ctx.loadByte(args[i],'R3',node,'A0');else if(p.type==='S16')ctx.loadS16(args[i],'R3',node,'A0');else ctx.loadU16(args[i],'R3',node,'A0');ctx.emit('    MOV A2,A3');if(off)ctx.emit(`    ADD A2,#${off}`);ctx.emit('    MOV [A2],R3');}else{if(p.type==='U32')ctx.loadU32(args[i],'A0',node);else ctx.loadString(args[i],'A0',node);ctx.emit('    MOV A2,A3');if(off)ctx.emit(`    ADD A2,#${off}`);ctx.emit('    MOV [A2],A0');}}
        for(let i=0;i<layout.length;i++){const p=layout[i],off=4*i;ctx.emit('    MOV A2,A3');if(off)ctx.emit(`    ADD A2,#${off}`);ctx.emit(`    MOV ${p.reg},[A2]`);}if(layout.some(a=>a.reg==='A1'))ctx.emit('    ; CEPR_FAR_A1_LIVE');ctx.emit(`    CALL A2,${f.label}`);if(temp){ctx.emit(`    ADD A3,#${temp}`);ctx.stackBias-=temp;}
      }else{
        const temp=4*args.length;if(temp){ctx.emit(`    ADD A3,#-${temp}`);ctx.stackBias+=temp;}
        for(let i=0;i<args.length;i++){const p=layout[i],off=4*i;if(p.type==='BYTE')ctx.loadByte(args[i],'R3',node,'A0');else if(p.type==='U16')ctx.loadU16(args[i],'R3',node,'A0');else if(p.type==='S16')ctx.loadS16(args[i],'R3',node,'A0');else if(p.type==='U32')ctx.loadU32(args[i],'A0',node);else ctx.loadString(args[i],'A0',node);ctx.emit('    MOV A2,A3');if(off)ctx.emit(`    ADD A2,#${off}`);ctx.emit(p.type==='U32'||p.type==='STR'?'    MOV [A2],A0':'    MOV [A2],R3');}
        for(let i=0;i<layout.length;i++){const p=layout[i];if(p.cls==='S')continue;const off=4*i;ctx.emit('    MOV A2,A3');if(off)ctx.emit(`    ADD A2,#${off}`);ctx.emit(`    MOV ${p.reg},[A2]`);}
        if(layout.some(a=>a.reg==='A1'))ctx.emit('    ; CEPR_FAR_A1_LIVE');ctx.emit(`    CALL A2,${f.label}`);if(temp){ctx.emit(`    ADD A3,#${temp}`);ctx.stackBias-=temp;}
        ctx.stats.stackPassedArguments=(ctx.stats.stackPassedArguments||0)+spills.length;
      }
      if(f.ret!=='VOID')ctx.storeTyped(dest,f.ret,node,'R0','A0');
    }}
  ]});

  registry.addLibrary({name:'CONSOLE',version:'0.12.1',standard:true,description:'General console I/O over Base ABI 0.5. PRINT is typed; GETC is primitive input; READ performs canonical interactive line input with remote echo, BS/DEL editing and bounded NUL termination (status 0 OK, 1 truncated, 2 I/O).',operations:[
    {name:'WRITE',clobbersLink:true,compile(ctx,node){if(node.args.length!==1)throw new Error(`line ${node.line}: CONSOLE WRITE <text>`);ctx.loadString(node.args[0],'A0',node);ctx.directAbi('ABI_WRITE');}},
    {name:'LINE',clobbersLink:true,compile(ctx,node){if(node.args.length!==1||!node.args[0].quoted)throw new Error(`line ${node.line}: CONSOLE LINE currently requires quoted text`);const l=ctx.stringLiteral(node.args[0].value+'\n');ctx.directAbi('ABI_WRITE',[`    LEA A0,${l}`]);}},
    {name:'NL',clobbersLink:true,compile(ctx,node){if(node.args.length)throw new Error(`line ${node.line}: CONSOLE NL takes no arguments`);ctx.directAbi('ABI_PUTC',['    MOV R0,#0x000A']);}},
    {name:'PRINT',clobbersLink:true,compile(ctx,node){if(node.args.length!==2)throw new Error(`line ${node.line}: CONSOLE PRINT <numeric-value> <base>`);const t=ctx.valueType(node.args[0],node);ctx.loadU16(node.args[1],'R1',node,'A1');if(t==='BYTE'||t==='U16'){ctx.loadU16(node.args[0],'R0',node,'A0');ctx.directAbi('ABI_PRINT16');return;}if(t==='S16'){ctx.loadS16(node.args[0],'R0',node,'A0');ctx.emit('    ; CEPR_REQUIRES_ABI_0_7_SIGNED_PRINT16','    ADD R1,#0x8000');ctx.directAbi('ABI_PRINT16');return;}if(t==='U32'){ctx.loadU32(node.args[0],'A0',node);ctx.directAbi('ABI_PRINT32');return;}throw new Error(`line ${node.line}: PRINT supports BYTE/U16/S16/U32; use WRITE for STR`);}},
    {name:'PUTC',clobbersLink:true,compile(ctx,node){if(node.args.length!==1)throw new Error(`line ${node.line}: CONSOLE PUTC <byte/u16>`);ctx.loadU16(node.args[0],'R0',node,'A0');ctx.directAbi('ABI_PUTC');}},
    {name:'GETC',clobbersLink:true,compile(ctx,node){if(node.args.length!==2||node.args.some(a=>a.quoted))throw new Error(`line ${node.line}: CONSOLE GETC <byte-dest> <status-dest>`);const d=ctx.varInfo(node.args[0].value,node),st=ctx.varInfo(node.args[1].value,node);if(d.type!=='BYTE')throw new Error(`line ${node.line}: GETC destination must be BYTE`);if(st.type!=='U16'&&st.type!=='BYTE')throw new Error(`line ${node.line}: GETC status must be U16/BYTE`);if(d.name===st.name)throw new Error(`line ${node.line}: GETC byte and status destinations must differ`);ctx.directAbi('ABI_GETC');ctx.emit('    MOV R1,#0x00FF','    NAND R0,R1','    NAND R0,R0');ctx.storeU16(d.name,'R0',node,'A0');ctx.storeU16(st.name,'R2',node,'A1');}},
    {name:'READ',clobbersLink:true,compile(ctx,node){
      if(node.args.length!==2||node.args.some(a=>a.quoted))throw new Error(`line ${node.line}: CONSOLE READ <byte-array> <status-dest>`);const a=ctx.arrayFromToken(node.args[0]);if(!a||a.type!=='BYTE')throw new Error(`line ${node.line}: READ destination must be a BYTE ARRAY`);if(a.count<1||a.count>32768)throw new Error(`line ${node.line}: READ BYTE ARRAY size must be 1..32768`);const st=ctx.varInfo(node.args[1].value,node);if(st.type!=='U16'&&st.type!=='BYTE')throw new Error(`line ${node.line}: READ status must be U16/BYTE`);
      if(ctx.readOccurrences>=2){ctx.needsReadHelper=true;ctx.stats.readHelperCalls=(ctx.stats.readHelperCalls||0)+1;ctx.addrOfStorage(a,'A0');ctx.emit(`    MOV R0,#${a.count}`,`    CALL A2,${ctx.symbolPrefix}_helper_readline`);ctx.storeU16(st.name,'R0',node,'A1');return;}
      ctx.stats.inlineReadCalls=(ctx.stats.inlineReadCalls||0)+1;
      const loop=ctx.label('read_loop'),ioerr=ctx.label('read_ioerr'),lineend=ctx.label('read_lineend'),backspace=ctx.label('read_backspace'),full=ctx.label('read_full'),finish=ctx.label('read_finish');const temp=8;ctx.emit(`    ADD A3,#-${temp}`);ctx.stackBias+=temp;ctx.emit('    MOV R0,#0','    MOV [A3],R0','    MOV [A3+4],R0',`${loop}:`);ctx.directAbi('ABI_GETC');ctx.emit(`    JZ R2,${loop}_iook`,`    JMP ${ioerr}`,`${loop}_iook:`,'    MOV R1,#0x00FF','    NAND R0,R1','    NAND R0,R0','    MOV R1,R0','    ADD R1,#-10',`    JZ R1,${lineend}`,'    MOV R1,R0','    ADD R1,#-8',`    JZ R1,${backspace}`,'    MOV R1,R0','    ADD R1,#-127',`    JZ R1,${backspace}`,'    MOV R1,[A3]',`    ADD R1,#-${a.count-1}`,`    JZ R1,${full}`);
      ctx.addrOfStorage(a,'A0');ctx.emit('    MOV R1,[A3]','    ADD A0,R1');ctx.emitStoreByte('A0','R0','R1','R2');ctx.emit('    MOV R1,[A3]','    ADD R1,#1','    MOV [A3],R1');ctx.directAbi('ABI_PUTC');ctx.emit(`    JMP ${loop}`,`${backspace}:`,'    MOV R1,[A3]',`    JZ R1,${loop}`,'    ADD R1,#-1','    MOV [A3],R1');ctx.directAbi('ABI_PUTC',['    MOV R0,#0x0008']);ctx.directAbi('ABI_PUTC',['    MOV R0,#0x0020']);ctx.directAbi('ABI_PUTC',['    MOV R0,#0x0008']);ctx.emit(`    JMP ${loop}`,`${full}:`,'    MOV R1,#1','    MOV [A3+4],R1',`    JMP ${loop}`,`${ioerr}:`,'    MOV R1,#2','    MOV [A3+4],R1',`    JMP ${finish}`,`${lineend}:`);ctx.directAbi('ABI_PUTC',['    MOV R0,#0x000A']);ctx.emit(`${finish}:`);
      ctx.addrOfStorage(a,'A0');ctx.emit('    MOV R1,[A3]','    ADD A0,R1','    MOV R0,#0');ctx.emitStoreByte('A0','R0','R1','R2');ctx.emit('    MOV R0,[A3+4]');ctx.storeU16(st.name,'R0',node,'A0');ctx.emit(`    ADD A3,#${temp}`);ctx.stackBias-=temp;
    }}
  ]});

  // Base ABI 0.8. Unique operation names preserve all legacy short forms.
  registry.addLibrary({name:'ENDPOINT',version:'0.1.0',standard:true,
    description:'OS-owned LINK payloads. TRANSMIT/RECEIVE never open or close a session.',
    operations:['TRANSMIT','RECEIVE'].map(name=>({name,clobbersLink:true,compile(ctx,node){
      const receive=name==='RECEIVE', n=receive?6:5;
      if(node.args.length!==n||node.args.some(a=>a.quoted))throw new Error(`line ${node.line}: ENDPOINT ${name} <endpoint> <opcode> <byte-array> <count> ${receive?'<received-dest> ':''}<status-dest>`);
      const a=ctx.arrayFromToken(node.args[2]);
      if(!a||a.type!=='BYTE')throw new Error(`line ${node.line}: ENDPOINT buffer must be a BYTE ARRAY`);
      for(const i of [0,1,3]){
        const v=ctx.tryLiteralU16(node.args[i],node),t=ctx.valueType(node.args[i],node);
        if(v==null&&t!=='U16'&&t!=='BYTE')throw new Error(`line ${node.line}: ENDPOINT arguments must be U16/BYTE`);
        if(v!=null&&(v>255||(i===0&&(v<3||v===4))||(i===3&&v>a.count)))throw new Error(`line ${node.line}: ENDPOINT argument out of range or buffer bounds`);
      }
      const status=ctx.varInfo(node.args[n-1].value,node),got=receive?ctx.varInfo(node.args[4].value,node):null;
      for(const v of [status,got].filter(Boolean))if(!['U16','BYTE'].includes(v.type))throw new Error(`line ${node.line}: ENDPOINT destinations must be U16/BYTE`);
      if(got&&got.name===status.name)throw new Error(`line ${node.line}: ENDPOINT received and status destinations must differ`);
      const valid=ctx.label('endpoint_bounded'),done=ctx.label('endpoint_done');
      ctx.loadU16(node.args[0],'R0',node,'A1');
      ctx.loadU16(node.args[1],'R1',node,'A1');
      ctx.loadU16(node.args[3],'R2',node,'A1');
      // Runtime count validation is required even for arrays on the call stack.
      // The OS independently validates the wire maximum and reserved endpoints.
      ctx.emit(`    MOV R3,#${Math.min(255,a.count)}`,'    LT R3,R2',`    JZ R3,${valid}`,'    MOV R0,#0','    MOV R2,#1',`    JMP ${done}`,`${valid}:`);
      ctx.addrOfStorage(a,'A0');ctx.directAbi(receive?'ABI_EP_RECV':'ABI_EP_SEND');
      ctx.emit(`${done}:`);
      if(got)ctx.storeU16(got.name,'R0',node,'A1');
      ctx.storeU16(status.name,'R2',node,'A1');
    }}))});

  registry.addLibrary({name:'EVENT',version:'0.1.0',standard:true,description:'ABI 0.9 ordered LINK events and explicit input interest.',operations:['AWAIT','PUBLISH','INTEREST'].map(name=>({name,clobbersLink:true,compile(ctx,node){
    const x=node.args,rx=name==='AWAIT',interest=name==='INTEREST',n=interest?2:rx?6:5;
    if(x.length!==n||x.some(t=>t.quoted))throw Error(`line ${node.line}: invalid EVENT ${name} arguments`);
    const dest=(i)=>{const v=ctx.varInfo(x[i].value,node);if(!['U16','BYTE'].includes(v.type))throw Error(`line ${node.line}: EVENT destination must be U16/BYTE`);return v;};
    const ds=(rx?[2,3,4,5]:[n-1]).map(dest);
    if(new Set(ds.map(d=>d.name)).size!==ds.length)throw Error(`line ${node.line}: EVENT destinations must differ`);
    const arg=(i,max,min=0)=>{const t=ctx.valueType(x[i],node),v=ctx.tryLiteralU16(x[i],node);if(v==null&&!['U16','BYTE'].includes(t))throw Error(`line ${node.line}: EVENT argument must be U16/BYTE`);if(v!=null&&(v<min||v>max))throw Error(`line ${node.line}: EVENT argument out of range or buffer bounds`);return v;};
    if(interest){arg(0,3);ctx.loadU16(x[0],'R0',node,'A1');ctx.directAbi('ABI_EVENT_INTEREST');ctx.storeU16(ds[0].name,'R2',node,'A1');return;}
    const a=ctx.arrayFromToken(x[rx?0:2]);if(!a||a.type!=='BYTE')throw Error(`line ${node.line}: EVENT buffer must be a BYTE ARRAY`);
    arg(rx?1:3,Math.min(a.count,255));
    if(!rx){arg(0,255,3);arg(1,255);ctx.loadU16(x[0],'R0',node,'A1');ctx.loadU16(x[1],'R1',node,'A1');}
    ctx.loadU16(x[rx?1:3],'R2',node,'A1');
    const valid=ctx.label('event_bounded'),done=ctx.label('event_done');
    ctx.emit(`    MOV R3,#${Math.min(a.count,255)}`,'    LT R3,R2',`    JZ R3,${valid}`,'    MOV R0,#0','    MOV R1,#0','    MOV R3,#0','    MOV R2,#1',`    JMP ${done}`,`${valid}:`);
    ctx.addrOfStorage(a,'A0');ctx.directAbi(rx?'ABI_EVENT_NEXT':'ABI_EVENT_SEND');ctx.emit(`${done}:`);
    if(rx)for(const [i,r] of ['R0','R1','R3','R2'].entries())ctx.storeU16(ds[i].name,r,node,'A1');
    else ctx.storeU16(ds[0].name,'R2',node,'A1');
  }}))});

  registry.addLibrary({name:'STREAM',version:'1.0.0',standard:true,description:'Transparent explicit-length byte stream over Base ABI 0.5. Unlike CONSOLE, SEND/RECV never translate CR/LF, interpret NUL, echo or edit bytes.',operations:[
    {name:'SEND',clobbersLink:true,compile(ctx,node){
      if(node.args.length!==3||node.args.some(a=>a.quoted))throw new Error(`line ${node.line}: STREAM SEND <byte-array> <count> <status-dest>`);
      const a=ctx.arrayFromToken(node.args[0]);if(!a||a.type!=='BYTE')throw new Error(`line ${node.line}: SEND source must be a BYTE ARRAY`);
      const lit=ctx.tryLiteralU16(node.args[1],node);if(lit!=null&&lit>a.count)throw new Error(`line ${node.line}: SEND count ${lit} exceeds ${a.name}[${a.count}]`);
      const ct=ctx.valueType(node.args[1],node);if(lit==null&&ct!=='U16'&&ct!=='BYTE')throw new Error(`line ${node.line}: SEND count must be U16/BYTE`);
      const st=ctx.varInfo(node.args[2].value,node);if(st.type!=='U16'&&st.type!=='BYTE')throw new Error(`line ${node.line}: SEND status must be U16/BYTE`);
      ctx.loadU16(node.args[1],'R0',node,'A1');ctx.addrOfStorage(a,'A0');ctx.directAbi('ABI_SEND');ctx.storeU16(st.name,'R2',node,'A1');
    }},
    {name:'RECV',clobbersLink:true,compile(ctx,node){
      if(node.args.length!==4||node.args.some(a=>a.quoted))throw new Error(`line ${node.line}: STREAM RECV <byte-array> <count> <received-dest> <status-dest>`);
      const a=ctx.arrayFromToken(node.args[0]);if(!a||a.type!=='BYTE')throw new Error(`line ${node.line}: RECV destination must be a BYTE ARRAY`);
      const lit=ctx.tryLiteralU16(node.args[1],node);if(lit!=null&&lit>a.count)throw new Error(`line ${node.line}: RECV count ${lit} exceeds ${a.name}[${a.count}]`);
      const ct=ctx.valueType(node.args[1],node);if(lit==null&&ct!=='U16'&&ct!=='BYTE')throw new Error(`line ${node.line}: RECV count must be U16/BYTE`);
      const got=ctx.varInfo(node.args[2].value,node),st=ctx.varInfo(node.args[3].value,node);if(got.type!=='U16'&&got.type!=='BYTE')throw new Error(`line ${node.line}: RECV received count must be U16/BYTE`);if(st.type!=='U16'&&st.type!=='BYTE')throw new Error(`line ${node.line}: RECV status must be U16/BYTE`);if(got.name===st.name)throw new Error(`line ${node.line}: RECV received and status destinations must differ`);
      ctx.loadU16(node.args[1],'R0',node,'A1');ctx.addrOfStorage(a,'A0');ctx.directAbi('ABI_RECV');ctx.storeU16(got.name,'R0',node,'A0');ctx.storeU16(st.name,'R2',node,'A1');
    }}
  ]});



  // Dynamic Memory Extension ABI v0.1 language bridge.
  // Canonical CePr syntax is namespace-first, e.g. DYNMEM ALLOC PTR SIZE STATUS.
  // Every operation performs DMA1 discovery before executing an extension gateway.
  // STATUS=0xFFFF is reserved by this language bridge for "Memory ABI unavailable".
  function dynmemU16Dest(ctx,tok,node,what){if(tok.quoted)throw new Error(`line ${node.line}: ${what} destination must be U16/BYTE`);const v=ctx.varInfo(tok.value,node);if(v.type!=='U16'&&v.type!=='BYTE')throw new Error(`line ${node.line}: ${what} destination must be U16/BYTE`);return v;}
  function dynmemU32Dest(ctx,tok,node,what){if(tok.quoted)throw new Error(`line ${node.line}: ${what} destination must be U32`);const v=ctx.varInfo(tok.value,node);if(v.type!=='U32')throw new Error(`line ${node.line}: ${what} destination must be U32`);return v;}
  function dynmemGuard(ctx,node,missing){const word2=ctx.label('dynmem_magic2');ctx.emit('    MOV A0,#MEMABI_MAGIC_ADDR','    MOV R0,[A0]','    MOV R1,#0x4D44','    SUB R0,R1',`    JZ R0,${word2}`,`    JMP ${missing}`,`${word2}:`,'    MOV R0,[A0+2]','    MOV R1,#0x3141','    SUB R0,R1',`    JZ R0,${word2}_ok`,`    JMP ${missing}`,`${word2}_ok:`);}
  function dynmemUnavailable(ctx,node,u32s,u16s,status,done){ctx.emit('    MOV A0,#0');for(const v of u32s)ctx.storeU32(v.name,'A0',node);ctx.emit('    MOV R0,#0');for(const v of u16s)ctx.storeU16(v.name,'R0',node,'A1');ctx.emit('    MOV R2,#0xFFFF');ctx.storeU16(status.name,'R2',node,'A1');ctx.emit(`    JMP ${done}`);}
  function dynmemNormalizeA0(ctx,node,statusReg='R3'){const ok=ctx.label('dynmem_result_ok');ctx.emit(`    MOV ${statusReg},R2`,`    JZ R2,${ok}`,'    MOV A0,#0',`${ok}:`);}

  registry.addLibrary({name:'DYNMEM',version:'0.1.0',standard:true,description:'CePr bridge for Dynamic Memory Extension ABI v0.1. Canonical syntax uses DYNMEM <operation> ...; STATUS 0 means success and 0xFFFF means the DMA1 extension is absent.',operations:[
    {name:'INFO',clobbersLink:true,compile(ctx,node){
      if(node.args.length!==5||node.args.some(a=>a.quoted))throw new Error(`line ${node.line}: DYNMEM INFO <major> <minor> <features> <limits> <status>`);
      const ma=dynmemU16Dest(ctx,node.args[0],node,'INFO major'),mi=dynmemU16Dest(ctx,node.args[1],node,'INFO minor'),fe=dynmemU16Dest(ctx,node.args[2],node,'INFO features'),li=dynmemU16Dest(ctx,node.args[3],node,'INFO limits'),st=dynmemU16Dest(ctx,node.args[4],node,'INFO status');
      const missing=ctx.label('dynmem_info_missing'),done=ctx.label('dynmem_info_done');dynmemGuard(ctx,node,missing);ctx.directAbi('ABI_MEM_GET_INFO');ctx.storeU16(ma.name,'R0',node,'A0');ctx.storeU16(mi.name,'R1',node,'A0');ctx.storeU16(fe.name,'R2',node,'A0');ctx.storeU16(li.name,'R3',node,'A0');ctx.emit('    MOV R0,#0');ctx.storeU16(st.name,'R0',node,'A0');ctx.emit(`    JMP ${done}`,`${missing}:`);dynmemUnavailable(ctx,node,[],[ma,mi,fe,li],st,done);ctx.emit(`${done}:`);
    }},
    {name:'ALLOC',clobbersLink:true,compile(ctx,node){
      if(node.args.length!==3||node.args[0].quoted||node.args[2].quoted)throw new Error(`line ${node.line}: DYNMEM ALLOC <ptr-u32> <bytes> <status>`);const p=dynmemU32Dest(ctx,node.args[0],node,'ALLOC pointer'),st=dynmemU16Dest(ctx,node.args[2],node,'ALLOC status');const t=ctx.valueType(node.args[1],node);if(t!=='U16'&&t!=='BYTE')throw new Error(`line ${node.line}: ALLOC size must be U16/BYTE`);const missing=ctx.label('dynmem_alloc_missing'),done=ctx.label('dynmem_alloc_done');dynmemGuard(ctx,node,missing);ctx.loadU16(node.args[1],'R0',node,'A1');ctx.directAbi('ABI_MEM_ALLOC');dynmemNormalizeA0(ctx,node);ctx.storeU32(p.name,'A0',node);ctx.storeU16(st.name,'R3',node,'A1');ctx.emit(`    JMP ${done}`,`${missing}:`);dynmemUnavailable(ctx,node,[p],[],st,done);ctx.emit(`${done}:`);
    }},
    {name:'MARK',clobbersLink:true,compile(ctx,node){
      if(node.args.length!==2||node.args.some(a=>a.quoted))throw new Error(`line ${node.line}: DYNMEM MARK <token-u32> <status>`);const p=dynmemU32Dest(ctx,node.args[0],node,'MARK token'),st=dynmemU16Dest(ctx,node.args[1],node,'MARK status');const missing=ctx.label('dynmem_mark_missing'),done=ctx.label('dynmem_mark_done');dynmemGuard(ctx,node,missing);ctx.directAbi('ABI_MEM_MARK');dynmemNormalizeA0(ctx,node);ctx.storeU32(p.name,'A0',node);ctx.storeU16(st.name,'R3',node,'A1');ctx.emit(`    JMP ${done}`,`${missing}:`);dynmemUnavailable(ctx,node,[p],[],st,done);ctx.emit(`${done}:`);
    }},
    {name:'RELEASE',clobbersLink:true,compile(ctx,node){
      if(node.args.length!==2||node.args.some(a=>a.quoted))throw new Error(`line ${node.line}: DYNMEM RELEASE <frontier-u32> <status>`);const p=dynmemU32Dest(ctx,node.args[0],node,'RELEASE frontier'),st=dynmemU16Dest(ctx,node.args[1],node,'RELEASE status');const missing=ctx.label('dynmem_release_missing'),done=ctx.label('dynmem_release_done');dynmemGuard(ctx,node,missing);ctx.directAbi('ABI_MEM_RELEASE');dynmemNormalizeA0(ctx,node);ctx.storeU32(p.name,'A0',node);ctx.storeU16(st.name,'R3',node,'A1');ctx.emit(`    JMP ${done}`,`${missing}:`);dynmemUnavailable(ctx,node,[p],[],st,done);ctx.emit(`${done}:`);
    }},
    {name:'RESET',clobbersLink:true,compile(ctx,node){
      if(node.args.length!==1||node.args[0].quoted)throw new Error(`line ${node.line}: DYNMEM RESET <status>`);const st=dynmemU16Dest(ctx,node.args[0],node,'RESET status');const missing=ctx.label('dynmem_reset_missing'),done=ctx.label('dynmem_reset_done');dynmemGuard(ctx,node,missing);ctx.directAbi('ABI_MEM_RESET');ctx.storeU16(st.name,'R2',node,'A1');ctx.emit(`    JMP ${done}`,`${missing}:`);dynmemUnavailable(ctx,node,[],[],st,done);ctx.emit(`${done}:`);
    }},
    {name:'POOLCREATE',clobbersLink:true,compile(ctx,node){
      if(node.args.length!==5||node.args[0].quoted||node.args[1].quoted||node.args[4].quoted)throw new Error(`line ${node.line}: DYNMEM POOLCREATE <pool-u16> <base-u32> <block-size> <count> <status>`);const id=dynmemU16Dest(ctx,node.args[0],node,'POOLCREATE id'),base=dynmemU32Dest(ctx,node.args[1],node,'POOLCREATE base'),st=dynmemU16Dest(ctx,node.args[4],node,'POOLCREATE status');for(const [tok,what] of [[node.args[2],'block size'],[node.args[3],'count']]){const t=ctx.valueType(tok,node);if(t!=='U16'&&t!=='BYTE')throw new Error(`line ${node.line}: POOLCREATE ${what} must be U16/BYTE`);}const missing=ctx.label('dynmem_pc_missing'),done=ctx.label('dynmem_pc_done'),ok=ctx.label('dynmem_pc_ok');dynmemGuard(ctx,node,missing);ctx.loadU16(node.args[2],'R0',node,'A0');ctx.loadU16(node.args[3],'R1',node,'A1');ctx.directAbi('ABI_POOL_CREATE');ctx.emit('    MOV R3,R2',`    JZ R2,${ok}`,'    MOV R0,#0','    MOV A0,#0',`${ok}:`);ctx.storeU32(base.name,'A0',node);ctx.storeU16(id.name,'R0',node,'A1');ctx.storeU16(st.name,'R3',node,'A1');ctx.emit(`    JMP ${done}`,`${missing}:`);dynmemUnavailable(ctx,node,[base],[id],st,done);ctx.emit(`${done}:`);
    }},
    {name:'POOLGET',clobbersLink:true,compile(ctx,node){
      if(node.args.length!==3||node.args[0].quoted||node.args[2].quoted)throw new Error(`line ${node.line}: DYNMEM POOLGET <ptr-u32> <pool> <status>`);const p=dynmemU32Dest(ctx,node.args[0],node,'POOLGET pointer'),st=dynmemU16Dest(ctx,node.args[2],node,'POOLGET status');const t=ctx.valueType(node.args[1],node);if(t!=='U16'&&t!=='BYTE')throw new Error(`line ${node.line}: POOLGET pool id must be U16/BYTE`);const missing=ctx.label('dynmem_pg_missing'),done=ctx.label('dynmem_pg_done');dynmemGuard(ctx,node,missing);ctx.loadU16(node.args[1],'R0',node,'A1');ctx.directAbi('ABI_POOL_GET');dynmemNormalizeA0(ctx,node);ctx.storeU32(p.name,'A0',node);ctx.storeU16(st.name,'R3',node,'A1');ctx.emit(`    JMP ${done}`,`${missing}:`);dynmemUnavailable(ctx,node,[p],[],st,done);ctx.emit(`${done}:`);
    }},
    {name:'POOLFREE',clobbersLink:true,compile(ctx,node){
      if(node.args.length!==4||node.args[0].quoted||node.args[3].quoted)throw new Error(`line ${node.line}: DYNMEM POOLFREE <freed-u32> <pool> <ptr-u32> <status>`);const freed=dynmemU32Dest(ctx,node.args[0],node,'POOLFREE result'),st=dynmemU16Dest(ctx,node.args[3],node,'POOLFREE status');const t=ctx.valueType(node.args[1],node);if(t!=='U16'&&t!=='BYTE')throw new Error(`line ${node.line}: POOLFREE pool id must be U16/BYTE`);if(ctx.valueType(node.args[2],node)!=='U32')throw new Error(`line ${node.line}: POOLFREE pointer must be U32`);const missing=ctx.label('dynmem_pf_missing'),done=ctx.label('dynmem_pf_done');dynmemGuard(ctx,node,missing);ctx.loadU16(node.args[1],'R0',node,'A1');ctx.loadU32(node.args[2],'A0',node);ctx.directAbi('ABI_POOL_FREE');dynmemNormalizeA0(ctx,node);ctx.storeU32(freed.name,'A0',node);ctx.storeU16(st.name,'R3',node,'A1');ctx.emit(`    JMP ${done}`,`${missing}:`);dynmemUnavailable(ctx,node,[freed],[],st,done);ctx.emit(`${done}:`);
    }},
    {name:'POOLDESTROY',clobbersLink:true,compile(ctx,node){
      if(node.args.length!==3||node.args[0].quoted||node.args[2].quoted)throw new Error(`line ${node.line}: DYNMEM POOLDESTROY <limit-u32> <pool> <status>`);const lim=dynmemU32Dest(ctx,node.args[0],node,'POOLDESTROY limit'),st=dynmemU16Dest(ctx,node.args[2],node,'POOLDESTROY status');const t=ctx.valueType(node.args[1],node);if(t!=='U16'&&t!=='BYTE')throw new Error(`line ${node.line}: POOLDESTROY pool id must be U16/BYTE`);const missing=ctx.label('dynmem_pd_missing'),done=ctx.label('dynmem_pd_done');dynmemGuard(ctx,node,missing);ctx.loadU16(node.args[1],'R0',node,'A1');ctx.directAbi('ABI_POOL_DESTROY');dynmemNormalizeA0(ctx,node);ctx.storeU32(lim.name,'A0',node);ctx.storeU16(st.name,'R3',node,'A1');ctx.emit(`    JMP ${done}`,`${missing}:`);dynmemUnavailable(ctx,node,[lim],[],st,done);ctx.emit(`${done}:`);
    }}
  ]});

  registry.addLibrary({name:'ASM' ,version:'0.7.0',standard:true,description:'Explicit R4A32 escape hatch.',operations:[{name:'EMIT',clobbersLink:true,compile(ctx,node){if(node.args.length!==1||!node.args[0].quoted)throw new Error(`line ${node.line}: ASM EMIT requires one quoted R4A32 line`);ctx.emit('    '+node.args[0].value);}}]});

  function bytesDirective(text){const b=Array.from(new TextEncoder().encode(String(text)));b.push(0);return '.byte '+b.map(x=>'0x'+x.toString(16).toUpperCase().padStart(2,'0')).join(',');}
  function peephole(lines,stats){const out=[];for(let i=0;i<lines.length;i++){const line=lines[i],jm=line.match(/^\s*JMP\s+([A-Za-z_][A-Za-z0-9_]*)\s*$/i);if(jm){let j=i+1;while(j<lines.length&&!String(lines[j]).trim())j++;if(j<lines.length&&String(lines[j]).trim()===jm[1]+':'){stats.peepholeRemoved++;continue;}}out.push(line);}return out;}

  function declareConst(ctx,node){
    if(!(node.ns==='DATA'&&node.op==='CONST'))return false;if(node.args.length!==3||node.args[0].quoted||node.args[1].quoted)throw new Error(`line ${node.line}: DATA CONST <name> <BYTE|U16|U32|STR> <value>`);const name=ident(node.args[0].value,'constant'),type=node.args[1].value.toUpperCase();if(!['BYTE','U16','S16','U32','STR'].includes(type))throw new Error(`line ${node.line}: unsupported CONST type ${type}`);if(ctx.consts.has(name)||ctx.vars.has(name)||ctx.arrays.has(name))throw new Error(`line ${node.line}: duplicate data symbol ${name}`);let value;if(type==='STR'){if(!node.args[2].quoted)throw new Error(`line ${node.line}: STR constant requires quoted text`);value=node.args[2].value;}else if(type==='BYTE'){value=ctx.literalByte(node.args[2],node);if(value==null)throw new Error(`line ${node.line}: BYTE constant requires 0..255 literal`);}else if(type==='U16'){value=ctx.literalU16(node.args[2],node);if(value==null)throw new Error(`line ${node.line}: U16 constant requires literal`);}else if(type==='S16'){value=ctx.literalS16(node.args[2],node);if(value==null)throw new Error(`line ${node.line}: S16 constant requires -32768..32767 literal`);}else{value=ctx.literalU32(node.args[2],node);if(value==null)throw new Error(`line ${node.line}: U32 constant requires literal`);}ctx.consts.set(name,{name,type,kind:'const',value});return true;
  }
  function parseVarDecl(ctx,node,scope='global'){
    if(node.args.length!==3||node.args[0].quoted||node.args[1].quoted)throw new Error(`line ${node.line}: DATA VAR <name> <BYTE|U16|S16|U32|STR> <initial>`);const name=ident(node.args[0].value,'variable'),type=node.args[1].value.toUpperCase();if(!['BYTE','U16','S16','U32','STR'].includes(type))throw new Error(`line ${node.line}: unsupported VAR type ${type}`);let init;if(type==='BYTE'){init=ctx.literalByte(node.args[2],node);if(init==null)throw new Error(`line ${node.line}: BYTE initial value must be 0..255 literal`);}else if(type==='U16'){init=ctx.literalU16(node.args[2],node);if(init==null)throw new Error(`line ${node.line}: U16 initial value must be literal`);}else if(type==='S16'){init=ctx.literalS16(node.args[2],node);if(init==null)throw new Error(`line ${node.line}: S16 initial value must be -32768..32767 literal`);}else if(type==='U32'){init=ctx.literalU32(node.args[2],node);if(init==null)throw new Error(`line ${node.line}: U32 initial value must be literal`);}else{const z=ctx.literalU32(node.args[2],node);if(z!==0)throw new Error(`line ${node.line}: STR variable initial value must be 0; assign text at runtime with SET`);init=0;}return{name,type,kind:scope==='global'?'global':'local',init};
  }
  function parseArrayDecl(ctx,node,scope='global'){
    if(node.args.length<3||node.args.length>4||node.args[0].quoted||node.args[1].quoted)throw new Error(`line ${node.line}: DATA ARRAY <name> <BYTE|U16|S16|U32> <count> [initial]`);const name=ident(node.args[0].value,'array'),type=node.args[1].value.toUpperCase();if(!['BYTE','U16','S16','U32'].includes(type))throw new Error(`line ${node.line}: arrays support BYTE/U16/S16/U32`);const count=ctx.literalU16(node.args[2],node);if(count==null||count<1)throw new Error(`line ${node.line}: array count must be 1..65535`);let init=0;if(node.args[3]){if(type==='BYTE')init=ctx.literalByte(node.args[3],node);else if(type==='U16')init=ctx.literalU16(node.args[3],node);else if(type==='S16')init=ctx.literalS16(node.args[3],node);else init=ctx.literalU32(node.args[3],node);}if(init==null)throw new Error(`line ${node.line}: array initial value is out of range for ${type}`);return{name,type,kind:'array',count,init,local:scope!=='global'};
  }
  function declareTop(ctx,node){
    if(node.ns!=='DATA')return false;
    if(node.op==='VAR'){const v=parseVarDecl(ctx,node,'global');if(ctx.consts.has(v.name)||ctx.vars.has(v.name)||ctx.arrays.has(v.name))throw new Error(`line ${node.line}: duplicate data symbol ${v.name}`);v.label=`${ctx.symbolPrefix}_data_${v.name.toLowerCase()}`;ctx.vars.set(v.name,v);return true;}
    if(node.op==='ARRAY'){const a=parseArrayDecl(ctx,node,'global');if(ctx.consts.has(a.name)||ctx.vars.has(a.name)||ctx.arrays.has(a.name))throw new Error(`line ${node.line}: duplicate data symbol ${a.name}`);a.label=`${ctx.symbolPrefix}_array_${a.name.toLowerCase()}`;ctx.arrays.set(a.name,a);return true;}
    return false;
  }
  function allocateScoped(ctx,scope,d,node,kind){
    if(!scope||!scope.allocatable)throw new Error(`line ${node.line}: ${d.name} has no allocatable scope`);if(scope.paramNames?.has(d.name)||scope.scalars.has(d.name)||scope.arrays.has(d.name)||ctx.consts.has(d.name)||ctx.vars.has(d.name)||ctx.arrays.has(d.name))throw new Error(`line ${node.line}: scoped symbol ${d.name} conflicts with an existing symbol`);d.offset=scope.nextOffset;if(kind==='scalar'){scope.scalars.set(d.name,d);scope.nextOffset+=4;}else{scope.arrays.set(d.name,d);scope.nextOffset+=d.count*(d.type==='BYTE'?1:d.type==='U32'?4:2);scope.nextOffset=(scope.nextOffset+3)&~3;}
  }
  function prepareScopes(ctx,root){
    const walk=(nodes,parentScope)=>{for(const n of nodes||[]){let scope=parentScope;const sp=n.def?.scopeProvider;if(sp){const meta=sp.open?sp.open(ctx,n,parentScope)||{}:{};scope={id:ctx.scopes.length,kind:String(sp.kind||'scope'),allocatable:sp.allocatable!==false,parent:parentScope,node:n,owner:meta.owner||null,scalars:new Map(),arrays:new Map(),nextOffset:Number(meta.startOffset!=null?meta.startOffset:(parentScope?.nextOffset||0)),paramNames:new Set(meta.owner?.params?.map(p=>p.name)||[])};ctx.scopes.push(scope);ctx.scopeByNode.set(n,scope);}if(n.def?.scopeDeclare&&scope)n.def.scopeDeclare(ctx,n,scope);walk(n.children,scope);if(sp?.close)sp.close(ctx,n,scope);if(sp&&parentScope)parentScope.nextOffset=Math.max(parentScope.nextOffset,scope.nextOffset);}};walk(root.children,null);
  }

  function declareFunction(ctx,node){
    if(!(node.ns==='FUNC'&&node.op==='DEFINE'))return false;
    if(node.args.length<1||node.args[0].quoted)throw new Error(`line ${node.line}: FUNC DEFINE <name> [return-type] [param type ...] | FUNC DEFINE <name> SIGNATURE [RETURNS <type>] [PARAMS <param> <type> ...]`);
    const name=ident(node.args[0].value,'function');if(ctx.funcs.has(name))throw new Error(`line ${node.line}: duplicate function ${name}`);
    let rest=node.args.slice(1),ret='VOID';const types=new Set(['VOID','BYTE','U16','S16','U32','STR']);
    const word=i=>rest[i]&&!rest[i].quoted?String(rest[i].value).toUpperCase():null;
    if(word(0)==='SIGNATURE'&&(word(1)==='RETURNS'||word(1)==='PARAMS')){
      rest=rest.slice(1);
      if(word(0)==='RETURNS'){
        if(!word(1)||!types.has(word(1)))throw new Error(`line ${node.line}: RETURNS requires VOID, BYTE, U16, S16, U32 or STR`);
        ret=word(1);rest=rest.slice(2);
      }
      if(rest.length){
        if(word(0)!=='PARAMS')throw new Error(`line ${node.line}: SIGNATURE syntax is SIGNATURE [RETURNS <type>] [PARAMS <name> <type> ...]`);
        rest=rest.slice(1);
      }
    }else if(rest.length&&!rest[0].quoted&&types.has(rest[0].value.toUpperCase())){ret=rest[0].value.toUpperCase();rest=rest.slice(1);}
    if(rest.length%2)throw new Error(`line ${node.line}: function parameters are <name> <type> pairs`);
    const params=[];for(let i=0;i<rest.length;i+=2){if(rest[i].quoted||rest[i+1].quoted)throw new Error(`line ${node.line}: bad function parameter`);const pn=ident(rest[i].value,'parameter'),pt=rest[i+1].value.toUpperCase();if(!['BYTE','U16','S16','U32','STR'].includes(pt))throw new Error(`line ${node.line}: unsupported parameter type ${pt}`);if(params.some(p=>p.name===pn))throw new Error(`line ${node.line}: duplicate parameter ${pn}`);params.push({name:pn,type:pt,index:params.length});}
    const layout=argLayout(params,true),stage=params.length*4;if(stage>32764)throw new Error(`line ${node.line}: function ${name} requires ${stage} bytes to stage its parameters; maximum is 32764`);
    ctx.funcs.set(name,{name,label:`${ctx.symbolPrefix}_fn_${name.toLowerCase()}`,end:ctx.label(`fn_${name.toLowerCase()}_return`),params,ret});return true;
  }

  function sdkType(t){return t==='BYTE'||t==='S16'?'U16':t;}

  function emitReadHelper(ctx){
    if(!ctx.needsReadHelper)return;
    const p=ctx.symbolPrefix,fn=`${p}_helper_readline`,loop=`${fn}_loop`,iook=`${fn}_iook`,ioerr=`${fn}_ioerr`,lineend=`${fn}_lineend`,backspace=`${fn}_backspace`,full=`${fn}_full`,finish=`${fn}_finish`;
    ctx.stats.sharedReadHelpers=1;
    ctx.emit('','; ---- shared CONSOLE READ helper ----',`${fn}:`,'    ADD A3,#-20','    MOV [A3],A2','    MOV A1,A3','    ADD A1,#4','    MOV [A1],A0','    MOV R1,R0','    ADD R1,#-1','    MOV [A3+8],R1','    MOV R1,#0','    MOV [A3+12],R1','    MOV [A3+16],R1',`${loop}:`);
    ctx.emit('    MOV A1,#ABI_GETC',`    LEA A2,${loop}_abi_getc_after`,'    JMP A1',`${loop}_abi_getc_after:`,`    JZ R2,${iook}`,`    JMP ${ioerr}`,`${iook}:`,'    MOV R1,#0x00FF','    NAND R0,R1','    NAND R0,R0','    MOV R1,R0','    ADD R1,#-10',`    JZ R1,${lineend}`,'    MOV R1,R0','    ADD R1,#-8',`    JZ R1,${backspace}`,'    MOV R1,R0','    ADD R1,#-127',`    JZ R1,${backspace}`,'    MOV R1,[A3+12]','    MOV R2,[A3+8]','    SUB R1,R2',`    JZ R1,${full}`);
    ctx.emit('    MOV A0,A3','    ADD A0,#4','    MOV A0,[A0]','    MOV R1,[A3+12]','    ADD A0,R1','    MOV R1,[A0]','    MOV R2,#0xFF00','    NAND R1,R2','    NAND R1,R1','    NAND R1,R1','    NAND R0,R0','    NAND R1,R0','    MOV [A0],R1','    NAND R0,R0','    MOV R1,[A3+12]','    ADD R1,#1','    MOV [A3+12],R1','    MOV A1,#ABI_PUTC',`    LEA A2,${loop}_abi_putc_after`,'    JMP A1',`${loop}_abi_putc_after:`,`    JMP ${loop}`);
    ctx.emit(`${backspace}:`,'    MOV R1,[A3+12]',`    JZ R1,${loop}`,'    ADD R1,#-1','    MOV [A3+12],R1','    MOV R0,#0x0008','    MOV A1,#ABI_PUTC',`    LEA A2,${backspace}_abi1_after`,'    JMP A1',`${backspace}_abi1_after:`,'    MOV R0,#0x0020','    MOV A1,#ABI_PUTC',`    LEA A2,${backspace}_abi2_after`,'    JMP A1',`${backspace}_abi2_after:`,'    MOV R0,#0x0008','    MOV A1,#ABI_PUTC',`    LEA A2,${backspace}_abi3_after`,'    JMP A1',`${backspace}_abi3_after:`,`    JMP ${loop}`);
    ctx.emit(`${full}:`,'    MOV R1,#1','    MOV [A3+16],R1',`    JMP ${loop}`,`${ioerr}:`,'    MOV R1,#2','    MOV [A3+16],R1',`    JMP ${finish}`,`${lineend}:`,'    MOV R0,#0x000A','    MOV A1,#ABI_PUTC',`    LEA A2,${lineend}_abi_after`,'    JMP A1',`${lineend}_abi_after:`,`${finish}:`);
    ctx.emit('    MOV A0,A3','    ADD A0,#4','    MOV A0,[A0]','    MOV R1,[A3+12]','    ADD A0,R1','    MOV R0,#0','    MOV R1,[A0]','    MOV R2,#0xFF00','    NAND R1,R2','    NAND R1,R1','    NAND R1,R1','    NAND R0,R0','    NAND R1,R0','    MOV [A0],R1','    NAND R0,R0','    MOV R0,[A3+16]','    MOV A2,[A3]','    ADD A3,#20','    RET A2');
  }
  function countMemCopies(root){let n=0;const walk=xs=>{for(const x of xs||[]){if(x.ns==='MEM'&&x.op==='COPY'&&!(x.args.length===2&&!x.args[0].quoted&&!x.args[1].quoted&&x.args[0].value.toUpperCase()===x.args[1].value.toUpperCase()))n++;walk(x.children);}};walk(root.children);return n;}
  function countConsoleReads(root){let n=0;const walk=xs=>{for(const x of xs||[]){if(x.ns==='CONSOLE'&&x.op==='READ')n++;walk(x.children);}};walk(root.children);return n;}

  function compile(projectText,source,libraryPackages=[]){
    const embedded=splitSourceMetadata(source);
    const hasInline=embedded.decls.length>0;
    const effectiveProject=hasInline?mergeProjectMetadata(projectText,embedded):projectText;
    const effectiveSource=hasInline?embedded.source:source;
    const project=parseProject(effectiveProject),rr=registryForProject(project,libraryPackages),activeRegistry=rr.registry,ast=parseSource(effectiveSource,activeRegistry),ctx=new Context(project,activeRegistry);ctx.copyOccurrences=countMemCopies(ast);ctx.readOccurrences=countConsoleReads(ast);ctx.stats.readOccurrences=ctx.readOccurrences;
    for(const n of ast.children)if(n.ns==='DATA'&&n.op==='CONST')declareConst(ctx,n);
    for(const n of ast.children)if(n.ns==='DATA'&&(n.op==='VAR'||n.op==='ARRAY'))declareTop(ctx,n);
    for(const n of ast.children)if(n.ns==='FUNC'&&n.op==='DEFINE')declareFunction(ctx,n);
    prepareScopes(ctx,ast);
    for(const n of ast.children){if(n.ns==='DATA'&&(n.op==='CONST'||n.op==='VAR'||n.op==='ARRAY'))continue;if(!(n.ns==='FUNC'&&n.op==='DEFINE'))throw new Error(`line ${n.line}: only CONST, VAR, ARRAY and DEFINE are valid at top level`);ctx.compileNode(n);}
    for(const c of project.commands){const f=ctx.funcs.get(c.func);if(!f)throw new Error(`COMMAND ${c.name}: function ${c.func} is not defined`);if(f.params.length>2)throw new Error(`COMMAND ${c.name}: Module Format 5 SDK wrapper supports at most two parameters`);argLayout(f.params);if(f.params.some(p=>p.type==='BYTE'||p.type==='S16')||f.ret==='S16')throw new Error(`COMMAND ${c.name}: BYTE/S16 command values are internal-language only; expose them as U16 at the Shell boundary`);}
    for(const x of project.publics){const f=ctx.funcs.get(x.func);if(!f)throw new Error(`PUBLIC ${x.name}: function ${x.func} is not defined`);argLayout(f.params);if(f.params.some(p=>p.type==='BYTE'||p.type==='S16')||f.ret==='BYTE'||f.ret==='S16')throw new Error(`PUBLIC ${x.name}: BYTE/S16 are internal-language types; expose them as U16 at a library boundary`);}
    emitReadHelper(ctx);
    emitCopyHelper(ctx);
    if(ctx.strings.length){ctx.emit('','; ---- language string literals ----');for(const st of ctx.strings)ctx.emit(`${st.label}: ${bytesDirective(st.text)}`);}
    if(ctx.vars.size){ctx.emit('','; ---- language scalar data ----');for(const v of ctx.vars.values()){if(v.type==='BYTE'||v.type==='U16'||v.type==='S16')ctx.emit(`${v.label}: .word ${v.init}`);else ctx.emit(`${v.label}: .word ${v.init&0xFFFF},${(v.init>>>16)&0xFFFF}`);}}
    if(ctx.arrays.size){ctx.emit('','; ---- language arrays ----');for(const a of ctx.arrays.values()){if(a.type==='BYTE'){ctx.emit(`${a.label}: .byte ${Array(a.count).fill(a.init).join(',')}`);}else if(a.type==='U32'){const words=[];for(let i=0;i<a.count;i++)words.push(a.init&0xFFFF,(a.init>>>16)&0xFFFF);ctx.emit(`${a.label}: .word ${words.join(',')}`);}else{ctx.emit(`${a.label}: .word ${Array(a.count).fill(a.init).join(',')}`);}}}
    ctx.lines=peephole(ctx.lines,ctx.stats);const asmSource=ctx.lines.join('\n')+'\n';
    let sdkProject=`REM "Generated by CePrUgna Language 0.15.7 OUTPUT BATCH RC1 user-library profile"\nLIBRARY ${project.name}\nVERSION ${project.version.join(' ')}\n${project.kind==='MODULE'&&project.format===6?'FORMAT CPM6\n':''}`;
    for(const u of project.uses)sdkProject+=`USE ${u.name} ${CeprSDK.useRequirementText(u)}\n`;
    if(ctx.stats.compilerLibraries.has('DYNMEM'))sdkProject+='FIXED MEMABI_MAGIC_ADDR\n';
    if(project.kind==='MODULE'&&project.format===6)sdkProject+='FIXED ABI_STACK_ABORT\n';
    if(project.kind==='MODULE'){
      for(const c of project.commands){const f=ctx.funcs.get(c.func),api=`ENTRY_${c.name}`;sdkProject+=`PUBLIC ${api} ${f.label} ${sdkType(f.ret)}${f.params.map(p=>' '+sdkType(p.type)).join('')}\nCOMMAND ${c.name} ${project.name} ${api}\n`;}
    }else{
      for(const x of project.publics){const f=ctx.funcs.get(x.func);sdkProject+=`PUBLIC ${x.name} ${f.label} ${sdkType(f.ret)}${f.params.map(p=>' '+sdkType(p.type)).join('')}\n`;}
    }
    const libraryPackage=project.kind==='LIBRARY'?CeprSDK.normalizePackage(CeprSDK.makeLibraryPackage(sdkProject,asmSource)):null;
    const localVars=ctx.scopes.reduce((n,s)=>n+s.scalars.size,0),localArrays=ctx.scopes.reduce((n,s)=>n+s.arrays.size,0);const stat={...ctx.stats,compilerLibraries:Array.from(ctx.stats.compilerLibraries).sort(),runtimeLibraries:Array.from(ctx.stats.runtimeLibraries).sort(),constants:ctx.consts.size,variables:ctx.vars.size,arrays:ctx.arrays.size,localVariables:localVars,localArrays,allocatableScopes:ctx.scopes.filter(s=>s.allocatable).length,functions:ctx.funcs.size,stringLiterals:ctx.strings.length};return{project,ast,assemblySource:asmSource,sdkProject,libraryPackage,selectedLibraries:rr.selected,stats:stat,registry:activeRegistry};
  }
  return{compile,parseProject,parseSource,splitSourceMetadata,registry};
}

if(typeof module!=='undefined'&&module.exports)module.exports=createCeprLang;
if(typeof globalThis!=='undefined')globalThis.createCeprLang=createCeprLang;
