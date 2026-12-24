/* CePrUgna unframed BREAK/RAW boundary detector. LINK parser cannot consume RAW. */
(function(root,factory){const api=factory();if(typeof module==='object'&&module.exports)module.exports=api;else root.BreakRecoveryCore=api;})(typeof globalThis!=='undefined'?globalThis:this,function(){'use strict';
  class Detector{
    constructor(){this.reset()}
    reset(){this.tail=''}
    push(byte){
      // The OS prints LF BREAK LF, followed by the RAW > prompt.
      // Strip optional CRs to allow terminals that normalize LF to CRLF.
      const c=String.fromCharCode(byte&255);
      this.tail=(this.tail+c).slice(-32);
      if(/\r?\nBREAK\r?\n> $/.test(this.tail)){
        this.reset();return true;
      }
      return false;
    }
  }
  return{Detector};
});
