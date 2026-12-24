/* CePrUgna_FILE v2 — native storage, directly descended from tested RC1.
 * Permanent stores: entries, blobs, metadata, relations, subjects. Archive allocator archive_state; derived search_index (schema 4).
 * Globally exported for the non-module Browser Client.
 */
(function(root){
'use strict';
/* CePrUgna_FILE_v2 RC1 — autonomous browser-only IndexedDB prototype.
 * Logical stores: entries, blobs, metadata, relations, subjects, archive_state; derived search_index.
 * No coupling to LINK, Tang, /browser provider or production UI.
 */
const DB_NAME = 'CePrUgna_FILE_CRM_BACKUP_RC1'; // Unified 3.3.0 archive, schema 4.
const DB_SCHEMA_VERSION = 4;
const PROVENANCE = new Set(['revision_of','built_from']);
const PERMANENT_STORES = ['entries','blobs','metadata','relations','subjects','archive_state'];
const hasSearchIndex = db => !!db.objectStoreNames?.contains('search_index');
const indexStores = (db, stores) => hasSearchIndex(db) ? [...stores, 'search_index'] : stores;
// Cache invalidation and generation change commit with the authoritative data.
function invalidateSearch(tx, id) {
  if (!tx.objectStoreNames?.contains('search_index')) return;
  const store=tx.objectStore('search_index');store.delete(id);store.put({entry_id:0,epoch:cryptoToken()});
}

class FileV2Error extends Error {
  constructor(code, message) { super(message); this.name = 'FileV2Error'; this.code = code; }
}
function ensure(test, code, message) { if (!test) throw new FileV2Error(code, message); }
const U32_MAX = 0xffffffff;
const utf8 = new TextEncoder();
function byteLength(s) { return utf8.encode(s).length; }
function validId(id) {
  ensure(Number.isSafeInteger(id) && id > 0 && id <= U32_MAX, 'BAD_ID', 'ID must be a positive U32');
  return id;
}
function validName(name) {
  ensure(typeof name === 'string' && name.length > 0 && !name.includes('\0') && byteLength(name) <= 160, 'BAD_NAME', 'Name must have 1–160 UTF-8 bytes');
  return name;
}
function validKey(key) {
  ensure(typeof key === 'string' && byteLength(key) > 0 && byteLength(key) <= 96 && !key.includes('\0'), 'BAD_KEY', 'Metadata key must have 1–96 UTF-8 bytes');
  return key;
}
function validType(type) {
  ensure(typeof type === 'string' && byteLength(type) > 0 && byteLength(type) <= 128 && !type.includes('\0'), 'BAD_TYPE', 'Relation type must have 1–128 UTF-8 bytes');
  return type;
}
function validValue(value) {
  ensure((typeof value === 'string' && !value.includes('\0')) || (typeof value === 'number' && Number.isFinite(value)), 'BAD_VALUE', 'Metadata values must be strings or finite numbers');
  ensure(byteLength(String(value)) <= 128, 'BAD_VALUE', 'Metadata value exceeds 128 UTF-8 bytes');
  return value;
}
function validBlob(data) {
  ensure(data instanceof Blob, 'BAD_BLOB', 'Binary content must be supplied as a Blob');
  ensure(Number.isSafeInteger(data.size) && data.size <= U32_MAX, 'BAD_SIZE', 'Blob exceeds U32 bytes');
  return data;
}
function validMetadataObject(metadata, allowInternal = false) {
  ensure(metadata && typeof metadata === 'object' && !Array.isArray(metadata), 'BAD_METADATA', 'Metadata must be a plain object');
  for (const [key, value] of Object.entries(metadata)) { validKey(key); validValue(value); ensure(allowInternal || !key.startsWith('_file.'), 'BAD_KEY', 'Reserved internal metadata'); }
  return metadata;
}
// Snapshot caller-owned inputs before the first await. Validate the actual snapshot.
function snapshotMetadata(metadata, allowInternal = false) {
  ensure(metadata && typeof metadata === 'object' && !Array.isArray(metadata), 'BAD_METADATA', 'Metadata must be an object');
  return validMetadataObject(Object.fromEntries(Object.entries(metadata)), allowInternal);
}
function validOffset(offset) {
  ensure(Number.isSafeInteger(offset) && offset >= 0 && offset <= U32_MAX, 'BAD_OFFSET', 'Offset must be U32');
  return offset;
}
// Subject normalization: Unicode NFC, lower case, collapse whitespace, preserve accents.
function validSubject(subject) {
  ensure(typeof subject === 'string', 'BAD_SUBJECT', 'Subject must be UTF-8 text');
  const normalized = subject.normalize('NFC').toLowerCase().replace(/\s+/gu, ' ').trim();
  ensure(normalized.length > 0 && !normalized.includes('\0') && byteLength(normalized) <= 128, 'BAD_SUBJECT', 'Subject must have 1–128 UTF-8 bytes');
  return normalized;
}
// RSAVE: validate and copy application input before opening a transaction.
function saveCatalog(csv='', links=[]) {
  ensure(typeof csv==='string' && byteLength(csv)<=248 && Array.isArray(links) && links.length<=8,
         'BAD_SIZE','Invalid catalog');
  const topics=[...new Set(csv.split(',').filter(x=>x.trim()).map(validSubject))];
  const edges=links.map(({type,target})=>{
    validType(type); validId(target);
    ensure(!PROVENANCE.has(type),'UNSUPPORTED','Reserved provenance');
    return {type,target};
  });
  return {topics,edges};
}
function writeCatalog(tx,when,id,catalog){
  for(const subject of catalog.topics)tx.objectStore('subjects').add({entry_id:id,subject});
  for(const {type,target} of catalog.edges){
    ensure(target<id,'NOT_FOUND','Expected an existing target');
    when(tx.objectStore('entries').getKey(target),key=>{
      ensure(key===target,'NOT_FOUND','Missing relation target');
      tx.objectStore('relations').add({source_id:id,type,target_id:target});
    });
  }
}
function idPrefix(id) { return IDBKeyRange.bound([id], [id + 1], false, true); }

/* Commit completion, not request success, determines whether an operation succeeded.
 * All requests / cursors in a transaction are scheduled synchronously or in
 * IndexedDB callbacks. We never await a non-IDB promise inside a transaction.
 */
function transaction(db, stores, mode, body) {
  return new Promise((resolve, reject) => {
    let tx;
    try {
      if (mode === 'readwrite') {
        try { tx = db.transaction(stores, mode, { durability: 'strict' }); }
        catch { tx = db.transaction(stores, mode); }
      } else tx = db.transaction(stores, mode);
    } catch (e) { reject(e); return; }
    let output;
    let reason;
    const set = value => { output = value; };
    const fail = error => {
      if (reason) return;
      reason = error;
      try { tx.abort(); } catch { /* Transaction already aborted */ }
    };
    const when = (request, callback) => {
      request.onsuccess = () => {
        try { callback(request.result); } catch (e) { fail(e); }
      };
    };
    tx.oncomplete = () => resolve(output);
    tx.onabort = () => reject(reason || tx.error || new FileV2Error('ABORT', 'Transaction aborted'));
    try { body(tx, set, fail, when); } catch (e) { fail(e); }
  });
}

// The sole durable allocator state belongs to the archive, not to a resource.
// Read and advance it in the same transaction as the publication.
function allocate(tx, when, record, done) {
  const state=tx.objectStore('archive_state');
  when(state.get('high_id'),row=>{
    ensure(row && Number.isSafeInteger(row.value) && row.value>=0 && row.value<=U32_MAX,'INTEGRITY','Invalid archive allocator');
    const id=validId(row.value+1);
    state.put({key:'high_id',value:id});
    when(tx.objectStore('entries').add({...record,id}),()=>done(id));
  });
}
class CePrUgnaFileV2 {
  constructor({ dbName = DB_NAME, indexedDB = globalThis.indexedDB } = {}) {
    ensure(typeof dbName === 'string' && (dbName === DB_NAME || dbName.startsWith(DB_NAME + '_')), 'BAD_DB', 'CRM backup RC1 requires an isolated database');
    ensure(indexedDB, 'NO_INDEXEDDB', 'IndexedDB unavailable; serve over HTTP localhost');
    this.dbName = dbName;
    this.indexedDB = indexedDB;
    this._opening = null;
  }

  async db() {
    if (!this._opening) {
      this._opening = new Promise((resolve, reject) => {
        const request = this.indexedDB.open(this.dbName, DB_SCHEMA_VERSION);
        request.onupgradeneeded = event => {
          const db = request.result;
          if (event.oldVersion !== 0 || db.objectStoreNames.length !== 0) {
            // Avoid silently converting an arbitrary existing database.
            request.transaction.abort();
            return;
          }
          const entries = db.createObjectStore('entries', { keyPath: 'id' });
          entries.createIndex('by_name', 'name', { unique: false });
          db.createObjectStore('blobs', { keyPath: 'entry_id' });
          const metadata = db.createObjectStore('metadata', { keyPath: ['entry_id', 'key'] });
          metadata.createIndex('by_key_value', ['key', 'value'], { unique: false });
          const relations = db.createObjectStore('relations', { keyPath: ['source_id', 'type', 'target_id'] });
          relations.createIndex('by_target_type', ['target_id', 'type'], { unique: false });
          const subjects = db.createObjectStore('subjects', { keyPath: ['entry_id', 'subject'] });
          subjects.createIndex('by_subject', 'subject', { unique: false });
          db.createObjectStore('archive_state', {keyPath:'key'}).add({key:'high_id',value:0});
          db.createObjectStore('search_index', {keyPath:'entry_id'});
        };
        request.onsuccess = () => {
          const db = request.result;
          if (db.objectStoreNames.length!==PERMANENT_STORES.length+1 || ![...PERMANENT_STORES,'search_index'].every(name => db.objectStoreNames.contains(name))) {
            db.close(); reject(new FileV2Error('BAD_SCHEMA', 'Database has an unexpected schema')); return;
          }
          db.onversionchange = () => { db.close(); this._opening = null; };
          resolve(db);
        };
        request.onerror = () => reject(request.error || new Error('Cannot open IndexedDB'));
        request.onblocked = () => reject(new FileV2Error('BLOCKED', 'Close other tabs using this database'));
      }).catch(e => { this._opening = null; throw e; });
    }
    return this._opening;
  }

  async close() {
    if (this._opening) { try { (await this._opening).close(); } finally { this._opening = null; } }
  }

  static deleteDatabase(dbName, indexedDB = globalThis.indexedDB) {
    ensure(dbName && dbName.startsWith(DB_NAME + '_'), 'BAD_DB', 'Only disposable FILE v2 test databases may be deleted');
    return new Promise((resolve, reject) => {
      const request = indexedDB.deleteDatabase(dbName);
      request.onsuccess = () => resolve();
      request.onerror = () => reject(request.error);
      request.onblocked = () => reject(new FileV2Error('BLOCKED', 'Close other tabs using the database'));
    });
  }

  // Create entry, optional Blob, and optional metadata in ONE transaction.
  async create(options = {}) { return this._createRecord(options, false); }

  async _createRecord({ name = null, data = null, metadata = {} } = {}, allowInternal = false, catalog=null) {
    validName(name);
    ensure(data === null || data instanceof Blob, 'BAD_BLOB', 'data must be a Blob or null');
    if (data !== null) validBlob(data);
    metadata = snapshotMetadata(metadata, allowInternal);
    const db = await this.db();
    const stores=['entries','blobs','metadata','archive_state'];
    if(catalog)stores.push('subjects','relations');
    return transaction(db, catalog?indexStores(db,stores):stores, 'readwrite', (tx, set, fail, when) => {
      const e = tx.objectStore('entries');
      const b = tx.objectStore('blobs');
      const m = tx.objectStore('metadata');
      const size = data ? data.size : 0;
      allocate(tx,when,{name,size},id => {
        validId(id);
        b.add({ entry_id: id, data: data ?? new Blob([]) });
        for (const [key, value] of Object.entries(metadata)) m.add({ entry_id: id, key, value });
        if(catalog){writeCatalog(tx,when,id,catalog);invalidateSearch(tx,id);}
        set({ id, name, size });
      });
    });
  }

  async list() {
    const db = await this.db();
    return transaction(db, ['entries'], 'readonly', (tx, set, fail, when) => {
      when(tx.objectStore('entries').getAll(), set);
    });
  }

  // Indexed, bounded native resource enumeration (ID cursor; no getAll).
  async listPage(afterId=0, limit=30) {
    ensure(Number.isInteger(afterId)&&afterId>=0&&afterId<=0xffffffff,'BAD_ID','Invalid cursor');
    ensure(Number.isInteger(limit)&&limit>=1&&limit<=30,'BAD_SIZE','Invalid page size');
    const db=await this.db();
    return transaction(db,['entries'],'readonly',(tx,set,fail)=>{
      const rows=[];
      const request=tx.objectStore('entries').openCursor(IDBKeyRange.lowerBound(afterId+1));
      request.onsuccess=()=>{try{
        const cur=request.result;
        if(!cur){set({rows,more:false});return}
        if(cur.value.id<=0xffffffff){
          if(rows.length===limit){set({rows,more:true});return}
          rows.push({id:cur.value.id,size:cur.value.size});
        }
        cur.continue();
      }catch(e){fail(e)}};
    });
  }

  // Key-only pages intentionally keep large metadata values out of LINK frames.
  async listMetadataKeysPage(id,afterKey='',limit=16,maxBytes=249) {
    validId(id);validKey(afterKey||'_');
    ensure(Number.isInteger(limit)&&limit>=1&&limit<=16,'BAD_SIZE','Invalid page size');
    const db=await this.db();
    const utf8=new TextEncoder();
    return transaction(db,['entries','metadata'],'readonly',(tx,set,fail,when)=>{
      when(tx.objectStore('entries').get(id),row=>{
        ensure(row,'NOT_FOUND','Resource not found');
        const keys=[];let used=0;
        const req=tx.objectStore('metadata').openCursor(idPrefix(id));
        req.onsuccess=()=>{try{
          const cur=req.result;
          if(!cur){set({keys,more:false});return}
          const key=cur.value.key;
          if(key>afterKey&&!key.startsWith('_file.')){
            const n=utf8.encode(key).length;
            ensure(n<=96,'UNSUPPORTED','Metadata key cannot fit native protocol');
            if(keys.length>=limit || used+1+n>maxBytes){
              ensure(keys.length>0,'UNSUPPORTED','Metadata key cannot fit LINK page');
              set({keys,more:true});return;
            }
            keys.push(key);used+=1+n;
          }
          cur.continue();
        }catch(e){fail(e)}};
      });
    });
  }

  // Native directional relation pages. Index order is (type, other resource ID).
  async relationPage(id,direction,afterType='',afterOther=0,limit=16,maxBytes=249) {
    validId(id);ensure(direction==='out'||direction==='in','BAD_RANGE','Invalid relation direction');
    ensure(typeof afterType==='string'&&byteLength(afterType)<=128,'BAD_TYPE','Invalid cursor type');
    ensure(Number.isInteger(afterOther)&&afterOther>=0&&afterOther<=0xffffffff,'BAD_ID','Invalid cursor ID');
    ensure(Number.isInteger(limit)&&limit>=1&&limit<=16,'BAD_SIZE','Invalid page size');
    const db=await this.db(),utf8=new TextEncoder();
    return transaction(db,['entries','relations'],'readonly',(tx,set,fail,when)=>{
      when(tx.objectStore('entries').get(id),row=>{
        ensure(row,'NOT_FOUND','Resource not found');
        const relations=tx.objectStore('relations');
        const index=direction==='out'?relations:relations.index('by_target_type');
        const rows=[];let used=0;
        const req=index.openCursor(idPrefix(id));
        req.onsuccess=()=>{try{
          const cur=req.result;
          if(!cur){set({rows,more:false});return}
          const r=cur.value,other=direction==='out'?r.target_id:r.source_id;
          if(r.type>afterType||(r.type===afterType&&other>afterOther)){
            const n=utf8.encode(r.type).length;
            ensure(n>0&&n<=128,'UNSUPPORTED','Relation type cannot fit native protocol');
            if(rows.length>=limit||used+5+n>maxBytes){
              ensure(rows.length>0,'UNSUPPORTED','Relation cannot fit LINK page');
              set({rows,more:true});return;
            }
            rows.push({other,type:r.type});used+=5+n;
          }
          cur.continue();
        }catch(e){fail(e)}};
      });
    });
  }

  // Range scanning uses the [key,value] index, but returns pages sorted by ID.
  // Since that index is ordered by value rather than ID, retain only the smallest
  // limit+1 matching IDs in memory. No schema change and no unbounded getAll.
  async findByMetadataRangePage(key,min,max,afterId=0,limit=32) {
    validKey(key);validValue(min);validValue(max);
    ensure(typeof min===typeof max&&indexedDBCompare(min,max)<=0,'BAD_RANGE','Invalid range');
    ensure(Number.isInteger(afterId)&&afterId>=0&&afterId<=0xffffffff,'BAD_ID','Invalid cursor');
    ensure(Number.isInteger(limit)&&limit>=1&&limit<=32,'BAD_SIZE','Invalid page size');
    const db=await this.db();
    return transaction(db,['metadata'],'readonly',(tx,set,fail)=>{
      const ids=[];
      const req=tx.objectStore('metadata').index('by_key_value').openCursor(IDBKeyRange.bound([key,min],[key,max]));
      req.onsuccess=()=>{try{
        const cur=req.result;
        if(!cur){set({ids:ids.slice(0,limit),more:ids.length>limit});return}
        const id=cur.value.entry_id;
        if(id>afterId&&id<=0xffffffff){
          let low=0,high=ids.length;while(low<high){const mid=(low+high)>>1;if(ids[mid]<id)low=mid+1;else high=mid}
          if(ids[low]!==id){ids.splice(low,0,id);if(ids.length>limit+1)ids.pop()}
        }
        cur.continue();
      }catch(e){fail(e)}};
    });
  }

  async get(id) {
    validId(id);
    const db = await this.db();
    return transaction(db, ['entries'], 'readonly', (tx, set, fail, when) => {
      when(tx.objectStore('entries').get(id), row => set(row ?? null));
    });
  }

  async findByName(name) {
    validName(name);
    const db = await this.db();
    return transaction(db, ['entries'], 'readonly', (tx, set, fail, when) => {
      when(tx.objectStore('entries').index('by_name').getAll(name), set);
    });
  }

  async rename(id, name) {
    validId(id); validName(name);
    const db = await this.db();
    return transaction(db, ['entries'], 'readwrite', (tx, set, fail, when) => {
      const store = tx.objectStore('entries');
      when(store.get(id), row => {
        ensure(row, 'NOT_FOUND', `Entry ${id} does not exist`);
        row.name = name;
        store.put(row);
        set(row);
      });
    });
  }

  async getBlob(id) {
    validId(id);
    const db = await this.db();
    return transaction(db, ['blobs'], 'readonly', (tx, set, fail, when) => {
      when(tx.objectStore('blobs').get(id), row => set(row ? row.data : null));
    });
  }

  async readRange(id, offset = 0, length = 192) {
    validId(id); validOffset(offset); validOffset(length);
    const blob = await this.getBlob(id);
    if (!blob) throw new FileV2Error('NO_BLOB', 'Entry has no binary content');
    return new Uint8Array(await blob.slice(offset, offset + length).arrayBuffer());
  }

  // Legacy direct mutation APIs deliberately fail closed.
  async replaceBlob() { throw new FileV2Error('IMMUTABLE', 'Use publication of a new resource'); }
  async writeRange() { throw new FileV2Error('IMMUTABLE', 'Use private staging and publication'); }
  async truncate() { throw new FileV2Error('IMMUTABLE', 'Use private staging and publication'); }

  async setMetadata(id, key, value, { textOnly = false } = {}) {
    validId(id); validKey(key); validValue(value);
    ensure(!key.startsWith('_file.'), 'BAD_KEY', 'Reserved internal metadata');
    const db = await this.db();
    return transaction(db, indexStores(db, ['entries', 'metadata']), 'readwrite', (tx, set, fail, when) => {
      when(tx.objectStore('entries').get(id), row => {
        ensure(row, 'NOT_FOUND', `Entry ${id} does not exist`);
        const store=tx.objectStore('metadata');
        const write=()=>{
          if (key==='content.type'||key==='content.charset') invalidateSearch(tx,id);
          store.put({ entry_id: id, key, value });
          set({ entry_id: id, key, value });
        };
        if(textOnly) when(store.get([id,key]), old=>{
          ensure(!old||typeof old.value==='string','CONFLICT','Numeric metadata is read-only');write();
        });
        else write();
      });
    });
  }

  async deleteMetadata(id, key) {
    validId(id); validKey(key);
    ensure(!key.startsWith('_file.'), 'BAD_KEY', 'Reserved internal metadata');
    const db = await this.db();
    return transaction(db, indexStores(db, ['entries','metadata']), 'readwrite', (tx, set, fail, when) => {
      when(tx.objectStore('entries').get(id), row=>{
        ensure(row,'NOT_FOUND',`Entry ${id} does not exist`);
        if (key==='content.type'||key==='content.charset') invalidateSearch(tx,id);
        tx.objectStore('metadata').delete([id,key]);set(true);
      });
    });
  }

  async listMetadata(id) {
    validId(id);
    const db = await this.db();
    return transaction(db, ['metadata'], 'readonly', (tx, set, fail, when) => {
      when(tx.objectStore('metadata').getAll(idPrefix(id)), set);
    });
  }

  // Public FILE query interface: string values, paginated by resource ID.
  // Uses the existing [key,value] index; no database schema migration.
  async getMetadata(id, key) {
    validId(id); validKey(key);
    const db = await this.db();
    return transaction(db, ['entries','metadata'], 'readonly', (tx,set,fail,when) => {
      when(tx.objectStore('entries').get(id), entry => {
        ensure(entry,'NOT_FOUND',`Entry ${id} not found`);
        when(tx.objectStore('metadata').get([id,key]), row => set(row ? row.value : null));
      });
    });
  }

  async findByMetadataPage(key, value, afterId=0, limit=32) {
    validKey(key); validValue(value);
    ensure(Number.isInteger(afterId)&&afterId>=0&&afterId<=0xffffffff,'BAD_ID','Invalid cursor');
    ensure(Number.isInteger(limit)&&limit>0&&limit<=32,'BAD_SIZE','Invalid page size');
    const db = await this.db();
    return transaction(db,['metadata'],'readonly',(tx,set,fail,when)=>{
      const result=[];
      const request=tx.objectStore('metadata').index('by_key_value').openCursor(IDBKeyRange.only([key,value]));
      request.onsuccess=()=>{
        try {
          const cursor=request.result;
          if(!cursor||result.length===limit){set(result);return;}
          const id=cursor.value.entry_id;
          if(id>afterId&&id<=0xffffffff)result.push(id);
          if(result.length===limit){set(result);return;}
          cursor.continue();
        } catch(e){fail(e)}
      };
    });
  }

  async findByMetadata(key, value) {
    validKey(key); validValue(value);
    const db = await this.db();
    return transaction(db, ['metadata'], 'readonly', (tx, set, fail, when) => {
      when(tx.objectStore('metadata').index('by_key_value').getAll([key, value]), rows => set(rows.map(x => x.entry_id)));
    });
  }

  async findByMetadataRange(key, min, max) {
    validKey(key); validValue(min); validValue(max);
    ensure(typeof min === typeof max && indexedDBCompare(min, max) <= 0, 'BAD_RANGE', 'Range bounds must have the same type, in ascending order');
    const db = await this.db();
    return transaction(db, ['metadata'], 'readonly', (tx, set, fail, when) => {
      const range = IDBKeyRange.bound([key, min], [key, max]);
      when(tx.objectStore('metadata').index('by_key_value').getAll(range), rows => set(rows.map(x => x.entry_id)));
    });
  }

  async addRelation(sourceId, type, targetId) {
    validId(sourceId); validId(targetId); validType(type);
    ensure(!PROVENANCE.has(type), 'UNSUPPORTED', 'Provenance is created only during publication');
    const db = await this.db();
    return transaction(db, ['entries', 'relations'], 'readwrite', (tx, set, fail, when) => {
      const entries = tx.objectStore('entries');
      when(entries.get(sourceId), source => {
        ensure(source, 'NOT_FOUND', `Source ${sourceId} does not exist`);
        when(entries.get(targetId), target => {
          ensure(target, 'NOT_FOUND', `Target ${targetId} does not exist`);
          const row = { source_id: sourceId, type, target_id: targetId };
          tx.objectStore('relations').add(row);
          set(row);
        });
      });
    });
  }

  async removeRelation(sourceId, type, targetId) {
    validId(sourceId); validId(targetId); validType(type);
    const db = await this.db();
    return transaction(db, ['relations'], 'readwrite', (tx, set) => {
      tx.objectStore('relations').delete([sourceId, type, targetId]); set(true);
    });
  }

  async relationsFrom(id) {
    validId(id);
    const db = await this.db();
    return transaction(db, ['relations'], 'readonly', (tx, set, fail, when) => {
      when(tx.objectStore('relations').getAll(idPrefix(id)), set);
    });
  }

  async relationsTo(id) {
    validId(id);
    const db = await this.db();
    return transaction(db, ['relations'], 'readonly', (tx, set, fail, when) => {
      when(tx.objectStore('relations').index('by_target_type').getAll(idPrefix(id)), set);
    });
  }

  // User-declared topics are authoritative catalog data, not disposable search tokens.
  async addSubject(id, subject) {
    validId(id); subject = validSubject(subject);
    const db = await this.db();
    return transaction(db, ['entries', 'subjects'], 'readwrite', (tx, set, fail, when) => {
      when(tx.objectStore('entries').get(id), entry => {
        ensure(entry, 'NOT_FOUND', `Resource ${id} not found`);
        tx.objectStore('subjects').add({entry_id:id, subject});
        set({entry_id:id, subject});
      });
    });
  }

  async removeSubject(id, subject) {
    validId(id); subject = validSubject(subject);
    const db = await this.db();
    return transaction(db, ['subjects'], 'readwrite', (tx, set) => {
      tx.objectStore('subjects').delete([id, subject]); set(true);
    });
  }

  async listSubjects(id) {
    validId(id); const db = await this.db();
    return transaction(db, ['subjects'], 'readonly', (tx, set, fail, when) => {
      when(tx.objectStore('subjects').getAll(idPrefix(id)), rows => set(rows.map(r => r.subject)));
    });
  }

  // Cursor is the exact last stored subject, not a new search term.
  async listSubjectsPage(id, after='', limit=16) {
    validId(id);
    ensure(typeof after==='string' && !after.includes('\0') && byteLength(after)<=128,'BAD_SUBJECT','Invalid cursor');
    ensure(Number.isInteger(limit)&&limit>=1&&limit<=16,'BAD_SIZE','Invalid subject page size');
    const db=await this.db();
    return transaction(db,['entries','subjects'],'readonly',(tx,set,fail,when)=>{
      when(tx.objectStore('entries').get(id),entry=>{
        ensure(entry,'NOT_FOUND','Resource not found');
        const subjects=[];let used=0;
        const range=IDBKeyRange.bound([id,after],[id+1],true,true);
        const request=tx.objectStore('subjects').openCursor(range);
        request.onsuccess=()=>{try{
          const cur=request.result;
          if(!cur){set({subjects,more:false});return;}
          const subject=cur.value.subject,n=byteLength(subject);
          ensure(n>=1&&n<=128,'INTEGRITY','Invalid stored subject');
          if(subjects.length===limit||used+1+n>249){set({subjects,more:true});return;}
          subjects.push(subject);used+=1+n;cur.continue();
        }catch(e){fail(e)}};
      });
    });
  }

  async findBySubjectPage(subject, afterId=0, limit=32) {
    subject=validSubject(subject);
    ensure(Number.isInteger(afterId)&&afterId>=0&&afterId<=U32_MAX,'BAD_ID','Invalid cursor ID');
    ensure(Number.isInteger(limit)&&limit>=1&&limit<=32,'BAD_SIZE','Invalid subject page size');
    const db=await this.db();
    return transaction(db,['subjects'],'readonly',(tx,set,fail)=>{
      const ids=[];
      const request=tx.objectStore('subjects').index('by_subject').openCursor(IDBKeyRange.only(subject));
      request.onsuccess=()=>{try{
        const cur=request.result;
        if(!cur){set({ids:ids.slice(0,limit),more:ids.length>limit});return;}
        const id=cur.value.entry_id;
        if(id>afterId){ids.push(id);if(ids.length>limit){set({ids:ids.slice(0,limit),more:true});return;}}
        cur.continue();
      }catch(e){fail(e)}};
    });
  }

  async deleteEntry(id) {
    validId(id);
    const db = await this.db();
    // RESTRICT: inspect BOTH directions and delete atomically, never cascade.
    // The readwrite transaction includes relations, so no other writer can add
    // a link between checking the constraint and committing the deletion.
    return transaction(db, indexStores(db, ['entries', 'blobs', 'metadata', 'relations', 'subjects']), 'readwrite', (tx, set, fail, when) => {
      const entries = tx.objectStore('entries');
      const metadata = tx.objectStore('metadata');
      const relations = tx.objectStore('relations');
      when(entries.get(id), row => {
        ensure(row, 'NOT_FOUND', `Entry ${id} does not exist`);
        let pending = 2;
        let hasOutgoing = false, hasIncoming = false;
        function checked() {
          if (--pending !== 0) return;
          ensure(!hasOutgoing && !hasIncoming, 'HAS_RELATIONS',
            `Resource #${id} has incoming or outgoing relations. Remove the relations before deleting it.`);
          invalidateSearch(tx,id);
          entries.delete(id);
          tx.objectStore('blobs').delete(id);
          when(metadata.openCursor(idPrefix(id)), function eraseMeta(cursor) {
            if (!cursor) return;
            cursor.delete();
            cursor.continue();
          });
          when(tx.objectStore('subjects').openCursor(idPrefix(id)), function eraseSubject(cursor) {
            if (!cursor) return;
            cursor.delete();
            cursor.continue();
          });
          set(true);
        }
        // Indexed lookups stop after the first match; no getAll() or scan.
        when(relations.getKey(idPrefix(id)), key => {
          hasOutgoing = key !== undefined;
          checked();
        });
        when(relations.index('by_target_type').getKey(idPrefix(id)), key => {
          hasIncoming = key !== undefined;
          checked();
        });
      });
    });
  }

  // Native FILE protocol: consistent snapshot of entry, binary data, and concurrency token.
  async fileSnapshot(id) {
    validId(id);
    const db = await this.db();
    return transaction(db, ['entries','blobs','metadata'], 'readonly', (tx,set,fail,when) => {
      let pending = 3, entry, value, stamp;
      function done() { if (--pending === 0) { ensure(entry,'NOT_FOUND',`Entry ${id} not found`); ensure(value instanceof Blob, 'NO_BLOB', 'Published entry has no Blob'); ensure(entry.size === value.size,'INTEGRITY','Size mismatch'); set({entry,blob:value,stamp:stamp??null}); } }
      when(tx.objectStore('entries').get(id), row=>{entry=row;done()});
      when(tx.objectStore('blobs').get(id), row=>{value=row?.data;done()});
      when(tx.objectStore('metadata').get([id, '_file.etag']), row=>{stamp=row?.value;done()});
    });
  }

  // Publish a private in-memory write session as a new immutable resource.
  // The internal metadata token detects conflicting writers even across browser tabs.
  async fileCommitCreate(name, data, metadata={}, save=null) {
    const catalog=save?saveCatalog(save.csv,save.links):null;
    if(catalog)ensure(name.trim().length>0,'BAD_NAME','Blank name');
    validName(name);validBlob(data);metadata=snapshotMetadata(metadata);
    ensure(data.size<=0xffffffff,'BAD_SIZE','FILE protocol uses 32-bit sizes');
    const record = await this._createRecord({name,data,metadata:{...metadata,'_file.etag':cryptoToken()}}, true, catalog);
    ensure(record.id<=0xffffffff,'BAD_ID','FILE protocol uses 32-bit IDs');
    return record;
  }
  async fileCommitEdit() {
    throw new FileV2Error('IMMUTABLE', 'Legacy edit cannot change a published resource');
  }

  // One transaction publishes bytes, metadata and the provenance edge.
  // No revision records or revision counters. Parent must exist at commit.
  async publishDerived({parentId, type, data, name=null, metadata={}, deletedKeys=[], save=null,buildInputs=[],valid=null}) {
    const catalog=save?saveCatalog('',save.links):null;
    buildInputs=buildInputs.map(x=>({id:validId(x.id),stamp:x.stamp}));
    if(buildInputs.length)ensure(type==='built_from','BAD_TYPE','Expected build');
    if(catalog)ensure(type==='revision_of','BAD_TYPE','Expected revision');
    validId(parentId); validBlob(data); validType(type);
    ensure(PROVENANCE.has(type), 'BAD_TYPE', 'Invalid provenance type');
    if(name!==null)validName(name);
    ensure(type==='revision_of'||name!==null,'BAD_NAME','Build requires explicit name');
    metadata=snapshotMetadata(metadata);
    ensure(Array.isArray(deletedKeys),'BAD_METADATA','Invalid deletion list');
    deletedKeys=[...deletedKeys];
    for(const key of deletedKeys){validKey(key);ensure(!key.startsWith('_file.'),'BAD_KEY','Reserved metadata key')}
    const db=await this.db();
    return transaction(db,indexStores(db,['entries','blobs','metadata','relations','archive_state','subjects']),'readwrite',(tx,set,fail,when)=>{
      const entries=tx.objectStore('entries'),m=tx.objectStore('metadata');
      // Verify every immutable input in the publication transaction.
      for(const input of buildInputs){
        when(entries.get(input.id),e=>ensure(e,'NOT_FOUND','Missing input '+input.id));
        when(m.get([input.id,'_file.etag']),t=>ensure((t?.value??null)===input.stamp,'CONFLICT','Changed input '+input.id));
      }
      when(entries.get(parentId),parent=>{
        ensure(parent,'NOT_FOUND','Parent does not exist');
        const inherited={};
        function publish(){
          for(const key of deletedKeys)delete inherited[key];
          const attributes={...inherited,...metadata,'_file.etag':cryptoToken()};
          const newName=name??parent.name;
          allocate(tx,when,{name:newName,size:data.size},id=>{
            if(valid)ensure(valid(),'CONFLICT','Session changed');
            validId(id);ensure(id>parentId,'INTEGRITY','Provenance must point to an older ID');
            tx.objectStore('blobs').add({entry_id:id,data});
            for(const [key,value] of Object.entries(attributes))m.add({entry_id:id,key,value});
            tx.objectStore('relations').add({source_id:id,type,target_id:parentId});
            for(const other of new Set(buildInputs.map(x=>x.id))){
              if(other!==parentId)tx.objectStore('relations').add({source_id:id,type:'built_from',target_id:other});
            }
            if(catalog){
              writeCatalog(tx,when,id,catalog);
              const subjects=tx.objectStore('subjects');
              when(subjects.openCursor(idPrefix(parentId)),function copy(cur){
                if(!cur)return;
                subjects.add({entry_id:id,subject:cur.value.subject});
                cur.continue();
              });
            }
            invalidateSearch(tx,id);
            set({id,name:newName,size:data.size});
          });
        }
        if(type!=='revision_of'){publish();return;}
        // Minimal inheritance: content type/charset only; no subjects or links.
        const keys=['content.type','content.charset'];
        if(catalog)keys.push('resource.description');
        let pending=keys.length;
        for(const key of keys)when(m.get([parentId,key]),row=>{if(row)inherited[key]=row.value;if(--pending===0)publish()});
      });
    });
  }

}

function cryptoToken() {
  const b = new Uint8Array(16);
  if (globalThis.crypto?.getRandomValues) globalThis.crypto.getRandomValues(b);
  else { for(let i=0;i<b.length;i++) b[i]=Math.floor(Math.random()*256); }
  return Array.from(b,x=>x.toString(16).padStart(2,'0')).join('');
}

// Compare identical-type metadata range limits without needing global indexedDB.cmp.
function indexedDBCompare(a, b) {
  if (typeof a === 'number') return a < b ? -1 : a > b ? 1 : 0;
  return a < b ? -1 : a > b ? 1 : 0;
}

root.CePrFileDB = Object.freeze({DB_NAME,DB_SCHEMA_VERSION,FileV2Error,CePrUgnaFileV2});
})(typeof globalThis !== 'undefined' ? globalThis : this);
