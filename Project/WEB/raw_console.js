/* Streamed UTF-8 raw monitor, ANSI CSI stripping for readable transcript. */
(function(root,factory){const api=factory();if(typeof module==='object'&&module.exports)module.exports=api;else root.RawConsole=api;})(typeof globalThis!=='undefined'?globalThis:this,function(){'use strict';
let decoder=new TextDecoder('utf-8'),buf='',esc='';
const limit=250000;
function stripANSI(text){let result='';for(const c of text){if(esc){esc+=c;if(esc.length>50){esc='';continue}if(esc.length===2&&c!=='['){esc='';continue}if(esc.length>2&&c>='@'&&c<='~'){if(esc==='\x1b[2J'||esc==='\x1b[H'){if(esc==='\x1b[2J')buf=''}esc=''}continue}if(c==='\x1b'){esc=c;continue}result+=c}return result}
function append(data){const el=typeof document==='undefined'?null:document.getElementById('rawConsole');let text=stripANSI(decoder.decode(data,{stream:true}));if(!text)return;buf+=(text.replace(/\r\n/g,'\n').replace(/\r/g,'\n'));if(buf.length>limit)buf=buf.slice(-limit);if(el){el.textContent=buf;el.scrollTop=el.scrollHeight}}
function clear(){buf='';esc='';decoder=new TextDecoder('utf-8');if(typeof document!=='undefined'){const el=document.getElementById('rawConsole');if(el)el.textContent=''}}
function text(){return buf}
return{append,clear,text};
});
