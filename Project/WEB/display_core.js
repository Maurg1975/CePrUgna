/* CePrUgna DISPLAY endpoint v0.1 RC1 — generic CPU-owned presentation switch.
 * No automatic switching on text/vector/raster data. No program-specific names.
 * DISPLAY/SET endpoint 0x09 opcode 0x01: [view, flags] where
 *   view 0=TERMINAL, 1=VECTOR, 2=RASTER; flags bit0=request STATUS.
 * DISPLAY/STATUS endpoint 0x09 opcode 0x02: [status, view] where status 0=OK.
 * A fire-and-forget SET with flags=0 is suitable for a return-to-shell epilogue.
 */
(function(root,factory){
  const api=factory(typeof module==='object'&&module.exports?require('./terminal_core.js'):root.TerminalCore);
  if(typeof module==='object'&&module.exports)module.exports=api;
  else root.DisplayCore=api;
})(typeof globalThis!=='undefined'?globalThis:this,function(T){'use strict';
  const ENDPOINT=0x09,SET=0x01,STATUS=0x02;
  const VIEWS=Object.freeze(['terminal','vector','raster']);
  const STATUS_OK=0,STATUS_BAD_VIEW=1,STATUS_BAD_PAYLOAD=2;
  function process(frame){
    if(frame.endpoint!==ENDPOINT)return null;
    const p=frame.payload||[];
    if(frame.opcode!==SET)return{accepted:false,reason:'unknown opcode',view:null,response:null};
    const flags=p.length>=2?p[1]:0,ack=(flags&1)!==0;
    let status=STATUS_OK;
    if(p.length!==2||flags&~1)status=STATUS_BAD_PAYLOAD;
    else if(p[0]>=VIEWS.length)status=STATUS_BAD_VIEW;
    const view=status===STATUS_OK?VIEWS[p[0]]:null;
    // On invalid requests never alter the local view. The optional ACK is
    // deterministic and contains no application-specific semantics.
    const response=ack?T.buildFrame(ENDPOINT,STATUS,[status,status===STATUS_OK?p[0]:255]):null;
    return{accepted:status===STATUS_OK,view,status,response,reason:status===STATUS_OK?'':status===STATUS_BAD_VIEW?'invalid view':'invalid payload'};
  }
  return Object.freeze({ENDPOINT,SET,STATUS,VIEWS,STATUS_OK,STATUS_BAD_VIEW,STATUS_BAD_PAYLOAD,process});
});
