/* Touch keyboard sends existing LINK INPUT/TEXT frames, not synthetic DOM events. */
(function(root){'use strict';
const codes={Escape:0x29,Tab:0x2b,Backspace:0x2a,Enter:0x28,Delete:0x4c,Home:0x4a,End:0x4d,Insert:0x49,PageUp:0x4b,PageDown:0x4e,ArrowLeft:0x50,ArrowRight:0x4f,ArrowUp:0x52,ArrowDown:0x51};
for(let i=1;i<=12;i++)codes['F'+i]=i===9?0x29:0x39+i;
function create(api){
 let busy=false;
 async function run(action){if(busy||!api.ready())throw Error('LINK input unavailable');busy=true;api.refresh();try{await action(api.epoch());}finally{busy=false;api.refresh();}}
 function lineText(value){const text=String(value);if(/[\u0000-\u001f\u007f]/.test(text)||new TextEncoder().encode(text).length>79)throw Error('Enter one line of at most 79 UTF-8 bytes.');return text+'\n';}
 return {get busy(){return busy;},key(code){if(!Object.hasOwn(codes,code))return Promise.reject(Error('Unknown key'));return run(epoch=>api.key(codes[code],epoch));},line(value){let text;try{text=lineText(value);}catch(e){return Promise.reject(e);}return run(epoch=>api.text(text,epoch));},text(value){const text=String(value);if(!text||/[\u0000-\u001f\u007f]/.test(text)||new TextEncoder().encode(text).length>79)return Promise.reject(Error('Enter one line of 1–79 UTF-8 bytes; use SEND LINE to submit prompts.'));return run(epoch=>api.text(text,epoch));}};
}
root.CePrTouchInput={create,codes:Object.freeze(codes)};
})(globalThis);
