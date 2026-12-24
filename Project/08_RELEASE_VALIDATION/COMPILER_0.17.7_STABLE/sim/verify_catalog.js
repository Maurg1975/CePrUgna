const fs=require('fs'),vm=require('vm'),path=require('path'),root=process.argv[2];
const old=require(path.join(root,'02_TOOLCHAIN/editor_core.js')),next=require('../toolchain/editor_core.js');
const ctx={};vm.runInNewContext(fs.readFileSync(path.join(root,'02_TOOLCHAIN/examples_catalog.js'),'utf8'),ctx);
const results=[];for(const e of JSON.parse(JSON.stringify(ctx.CEPR_EXAMPLES))){
 let a,b;try{a=old.compile(e.project,e.source,e.libraries)}catch(err){results.push({id:e.id,status:'baseline_error',error:err.message});continue;}
 try{b=next.compile(e.project,e.source,e.libraries)}catch(err){results.push({id:e.id,status:'candidate_error',error:err.message});continue;}
 const aa=Buffer.from(a.bytes||a.libraryJSON),bb=Buffer.from(b.bytes||b.libraryJSON);results.push({id:e.id,status:'PASS',old_bytes:aa.length,new_bytes:bb.length,identical:aa.equals(bb),old_fits:a.fitsTarget,new_fits:b.fitsTarget});
}
console.log(JSON.stringify(results,null,2));if(results.some(x=>x.status==='candidate_error'||(x.old_fits===true&&x.new_fits===false)))process.exitCode=1;
