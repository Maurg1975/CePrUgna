/* Debug controls: instruction boundary, non-destructive RAM inspection. */
(function(root){'use strict';
function integer(x,min,max){if(!Number.isInteger(x)||x<min||x>max)throw Error('out of range');return x;}
class Debugger{
 constructor(vm){this.vm=vm;this.paused=false;this.reason='';this.breakpoints=new Set();this.trace=[];this.tracing=false;this.skip=null;}
 snapshot(){return {paused:this.paused,reason:this.reason,cpu:this.vm.cpu.state(),breakpoints:[...this.breakpoints],trace:this.trace.slice(),rx:this.vm.mem.pending};}
 pause(reason='manual'){this.paused=true;this.reason=reason;}
 resume(){this.skip=this.reason==='breakpoint'?this.vm.cpu.pc:null;this.paused=false;this.reason='';}
 one(){const t=this.vm.step(this.tracing);if(this.tracing){this.trace.push(t);if(this.trace.length>256)this.trace.shift();}return t;}
 run(limit){if(this.paused)return;for(let i=0;i<limit;i++){const pc=this.vm.cpu.pc;if(this.breakpoints.has(pc)&&this.skip!==pc){this.pause('breakpoint');break;}if(!this.vm.mem.pending&&pc===0x102a3)break;this.skip=null;this.one();if(this.vm.mem.tx.length>=8192)break;}}
 command(c){switch(c.op){case 'pause':this.pause();break;case 'resume':this.resume();break;case 'step':if(!this.paused)throw Error('pause first');for(let i=0,n=integer(c.count??1,1,10000);i<n;i++)this.one();this.reason='step';break;case 'breakpoint':{const a=integer(c.address,0,0xffffffff);if(c.enabled){if(this.breakpoints.size>=256&&!this.breakpoints.has(a))throw Error('breakpoint limit');this.breakpoints.add(a);}else this.breakpoints.delete(a);break;}case 'trace':this.tracing=!!c.enabled;this.trace=[];break;case 'memory':{const a=integer(c.address,0,0xffffffff),n=integer(c.length,1,4096);if(a+n>0x100000000)throw Error('range wraps');return Array.from({length:n},(_,i)=>this.vm.mem.peek(a+i));}case 'state':break;default:throw Error('unknown debug command');}return this.snapshot();}
}
root.VirtualDebugger=Debugger;if(typeof module==='object')module.exports=Debugger;
})(globalThis);
