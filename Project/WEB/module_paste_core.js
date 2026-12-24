(function(root,factory){
  const api=factory(typeof module==='object'&&module.exports?require('./data_core.js'):root.DataCore);
  if(typeof module==='object'&&module.exports) module.exports=api;
  else root.ModulePasteCore=api;
})(typeof globalThis!=='undefined'?globalThis:this,function(D){
  'use strict';
  if(!D) throw new Error('DataCore is required');
  const EP_DATA=0x04, OP_BEGIN=0x01, OP_CHUNK=0x02, OP_COMMIT=0x03, OP_ABORT=0x04;
  // Tang Nano 20K has 8 MiB SDRAM; the OS will validate its actual free arena.
  const MAX_MODULE_BYTES=8*1024*1024;
  function sum16(bytes){let s=0;for(const b of bytes)s=(s+b)&0xffff;return s}
  function parse(text){
    const normalized=String(text??'').replace(/\r\n?/g,'\n').trim();
    const split=normalized.indexOf('\n');
    const first=(split<0?normalized:normalized.slice(0,split)).trim();
    const body=split<0?'':normalized.slice(split+1);
    const m=/^LOAD\s+(\d+)\s+(0x[0-9a-f]{1,4}|\d+)\s*$/i.exec(first);
    if(!m)return null;
    const declared=Number(m[1]),expected=Number(m[2]);
    if(!Number.isInteger(declared)||declared<=0||declared>MAX_MODULE_BYTES)throw new Error('PASTE LOAD byte count is outside 1..8 MiB');
    if(!Number.isInteger(expected)||expected<0||expected>0xffff)throw new Error('PASTE LOAD SUM16 is invalid');
    const compact=body.replace(/\s+/g,'');
    if(!compact)throw new Error('PASTE has LOAD header but no HEX body');
    if(/[^0-9a-f]/i.test(compact))throw new Error('PASTE HEX body contains non-hex characters');
    if(compact.length&1)throw new Error('PASTE HEX body has an odd number of digits');
    if(compact.length!==declared*2)throw new Error(`PASTE byte count mismatch: header ${declared}, body ${compact.length/2}`);
    const bytes=new Uint8Array(compact.length/2);
    for(let i=0;i<bytes.length;i++)bytes[i]=parseInt(compact.slice(i*2,i*2+2),16);
    if(bytes.length!==declared)throw new Error(`PASTE byte count mismatch: header ${declared}, body ${bytes.length}`);
    const actual=sum16(bytes);
    if(actual!==expected)throw new Error(`PASTE SUM16 mismatch: header 0x${expected.toString(16).padStart(4,'0')}, body 0x${actual.toString(16).padStart(4,'0')}`);
    return {declared,expected,bytes,crc32:D.crc32(bytes)>>>0,command:`LOAD ${declared} 0x${expected.toString(16).toUpperCase().padStart(4,'0')}`};
  }
  // Binary file upload is deliberately a thin adapter: the same LOAD/SEND DATA
  // handshake, CHUNK/RESUME, COMMIT and CRC32 path is used for .bin and PASTE.
  function fromBinary(input){
    const bytes=input instanceof Uint8Array?input:new Uint8Array(input);
    if(bytes.length<16||bytes.length>MAX_MODULE_BYTES)throw new Error('module BIN byte count is outside 16..8 MiB');
    const magic=String.fromCharCode(...bytes.subarray(0,4));
    if(magic!=='CPM5'&&magic!=='CPM6')throw new Error('BIN is not a CPM5 or CPM6 executable');
    const version=D.u16(bytes,4);
    if(version!==(magic==='CPM6'?6:5))throw new Error('BIN module format version mismatch');
    if(magic==='CPM6'){
      if(bytes.length<32)throw new Error('CPM6 header too short');
      if(D.u32(bytes,8)!==bytes.length)throw new Error('CPM6 embedded image size mismatch');
    }else{
      if(bytes.length>0xffff||D.u16(bytes,12)!==bytes.length)throw new Error('CPM5 embedded image size mismatch');
    }
    const expected=sum16(bytes);
    return {declared:bytes.length,expected,bytes,crc32:D.crc32(bytes)>>>0,format:magic,
      command:`LOAD ${bytes.length} 0x${expected.toString(16).toUpperCase().padStart(4,'0')}`};
  }
  function put16(a,v){a.push(v&255,(v>>>8)&255)}
  function put32(a,v){a.push(v&255,(v>>>8)&255,(v>>>16)&255,(v>>>24)&255)}
  function beginFrame(id,total){const p=[];put16(p,id);put32(p,total>>>0);return D.buildFrame(EP_DATA,OP_BEGIN,p)}
  function chunkFrame(id,offset,bytes){bytes=bytes instanceof Uint8Array?bytes:Uint8Array.from(bytes||[]);if(bytes.length<1||bytes.length>249)throw new Error('DATA CHUNK data must be 1..249 bytes');const p=[];put16(p,id);put32(p,offset>>>0);return D.buildFrame(EP_DATA,OP_CHUNK,[...p,...bytes])}
  function commitFrame(id,crc){const p=[];put16(p,id);put32(p,crc>>>0);return D.buildFrame(EP_DATA,OP_COMMIT,p)}
  function abortFrame(id){const p=[];put16(p,id);return D.buildFrame(EP_DATA,OP_ABORT,p)}
  function plan(text,id=1,chunkSize=224){
    const p=parse(text);if(!p)return null;if(!Number.isInteger(id)||id<1||id>65535)throw new Error('transfer id must be 1..65535');if(!Number.isInteger(chunkSize)||chunkSize<1||chunkSize>249)throw new Error('chunkSize must be 1..249');
    const chunks=[];for(let off=0;off<p.bytes.length;off+=chunkSize)chunks.push({offset:off,bytes:p.bytes.slice(off,Math.min(p.bytes.length,off+chunkSize))});
    return {...p,id,chunkSize,chunks,begin:beginFrame(id,p.bytes.length),commit:commitFrame(id,p.crc32)};
  }
  return {EP_DATA,OP_BEGIN,OP_CHUNK,OP_COMMIT,OP_ABORT,MAX_MODULE_BYTES,sum16,parse,fromBinary,beginFrame,chunkFrame,commitFrame,abortFrame,plan};
});
