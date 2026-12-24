/* Optional diagnostic download; no protocol frames or AUDIO processing changed. */
(function(){'use strict';
 const button=document.getElementById('exportMusicTrace');
 if(!button)return;
 button.addEventListener('click',()=>{
  try{
   const report=MusicRollingRC2.getTrace();
   const payload=JSON.stringify({...report,exportedAt:new Date().toISOString()},null,2);
   const url=URL.createObjectURL(new Blob([payload],{type:'application/json'}));
   const link=document.createElement('a');link.href=url;
   link.download='CePrUgna_MUSIC_Queue_Trace_v0.2.1.json';
   document.body.appendChild(link);link.click();link.remove();
   setTimeout(()=>URL.revokeObjectURL(url),10000);
  }catch(err){alert('Unable to export MUSIC TRACE: '+err);}
 });
})();
