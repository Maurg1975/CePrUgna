/* Browser storage retention is optional and never replaces an exported backup. */
(function(){'use strict';const button=document.getElementById('requestStorage'),status=document.getElementById('storageStatus'),storage=navigator.storage;
const report=(kept)=>status.textContent=kept?'Persistent storage granted for this origin. Export backups anyway.':'Persistent storage not granted. Export backups; browser may evict local data.';
if(!storage?.persist||!storage?.persisted){button.disabled=true;status.textContent='Persistent storage request unavailable. Export backups.';return;}
let requested=false;
storage.persisted().then(kept=>{if(!requested)report(kept);}).catch(()=>{if(!requested)status.textContent='Storage retention unknown. Export backups.';});
button.addEventListener('click',async()=>{if(button.disabled)return;requested=true;button.disabled=true;try{report(await storage.persist());}catch(e){status.textContent='Storage request failed. Export backups.';}finally{button.disabled=false;}});
})();
