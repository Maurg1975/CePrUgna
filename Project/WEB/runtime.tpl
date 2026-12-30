<!DOCTYPE html>

<html lang="en"><head><meta charset="utf-8"/><meta content="width=device-width,initial-scale=1" name="viewport"/>
<title>CePrUgna Unified 3.9.0 STABLE</title>

<meta name="theme-color" content="#161c25"><link rel="icon" type="image/png" sizes="16x16" href="icons/tab-16.png"><link rel="icon" type="image/png" sizes="32x32" href="icons/tab-32.png"><link rel="icon" type="image/svg+xml" sizes="any" href="icons/mascot.svg"><link rel="apple-touch-icon" sizes="180x180" href="icons/apple-180.png"><link rel="stylesheet" href="mobile.css"><style>
:root{color-scheme:dark}*{box-sizing:border-box}body{background:#0d1117;color:#e5edf5;font:14px/1.5 system-ui,Segoe UI,sans-serif;margin:0}header{padding:18px 24px;background:#161c25;border-bottom:1px solid #344050}h1{margin:0;font-size:21px}.muted{color:#a2b1c3}.sub{margin:3px 0 0}main{width:min(100%,var(--client-max-width,1100px));margin:0 auto;padding:12px 20px 24px}.panel{background:#151c25;border:1px solid #303c4b;border-radius:9px;margin:12px 0;overflow:hidden}.panel h2{font-size:14px;margin:0;padding:10px 14px;border-bottom:1px solid #303c4b}.body{padding:12px 14px}.row{display:flex;gap:8px;align-items:center;flex-wrap:wrap;margin:7px 0}.grow{flex:1}button,select,input,textarea,.filebtn{font:inherit;color:#ecf3fb}button,select,input,.filebtn{border:1px solid #465568;border-radius:6px;padding:7px 11px;background:#222e3a}button,.filebtn{cursor:pointer}button:hover{background:#2e4051}button:disabled{opacity:.43;cursor:not-allowed}.primary{background:#214b6a}.danger{background:#542a31}.filebtn input{display:none}code{font-family:ui-monospace,Consolas,monospace}.small{font-size:12px}.screenwrap{background:black;padding:7px;overflow:auto}.screenstage{width:var(--display-width,640px);height:var(--display-height,480px);margin-inline:auto;display:flex;align-items:center;justify-content:center;outline:none}.screen{display:block;flex:none;width:var(--display-width,640px);height:var(--display-height,480px);max-width:none;max-height:none;image-rendering:pixelated;border:0}.screenstage .keysink{display:none}.raw{height:440px;overflow-y:auto;white-space:pre-wrap;overflow-wrap:anywhere;background:#05090d;border:1px solid #263341;border-radius:6px;padding:12px;color:#b8efd5;font:14px/1.38 ui-monospace,Consolas,monospace}#rawInput{background:#0b1118;border:1px solid #35485d;border-radius:6px;flex:1;min-width:180px;resize:vertical;padding:9px}#log{height:150px;overflow:auto;background:#080c12;border:1px solid #2b3644;border-radius:6px;padding:8px;white-space:pre-wrap;overflow-wrap:anywhere;font:11px/1.4 ui-monospace,Consolas,monospace}.kv{display:flex;gap:12px;flex-wrap:wrap;font:12px ui-monospace,Consolas,monospace}.kv span{color:#a7bdd2}.keysink{position:fixed;left:-1000px;top:-1000px;width:2px;height:2px;opacity:0}[hidden]{display:none!important} @media(max-width:720px){main{padding:8px}header{padding:15px}.raw{height:50vh}}

/* v0.7.16: presentation-only normal/advanced split */
body[data-ui-mode="normal"] .advanced-only{display:none!important}
.modebar{gap:12px;margin:12px 0;padding:8px 12px;border-radius:9px;background:#161f2b;border:1px solid #34445a}
.cpMascot{flex:none;display:inline-block;vertical-align:middle}
header h1 .cpMascot{margin-right:9px}
header h1 .muted{display:inline-block}
@media(max-width:540px){header h1 .muted{display:block;font-size:14px;margin-top:3px}}
.modebrand{font-weight:700;letter-spacing:.03em}
.modehint{font-size:12px}
.modebar button{font-size:12px;padding:7px 12px}
body[data-ui-mode="advanced"] .modebar{border-color:#4d7998}
body[data-ui-mode="advanced"] #uiModeToggle{background:#285073}
.settingsfold{border-top:1px solid #334155;margin-top:12px;padding-top:5px}
.settingsfold summary,.panel>summary{cursor:pointer;padding:11px 14px;font-weight:600;color:#dce6f2;list-style:revert}
.settingsfold summary{padding:10px 3px}
.settingsfold summary:hover,.panel>summary:hover{background:#223142}
.settingsfold>.body{border-top:1px solid #283647;padding:10px 12px}
.panel>summary{border-bottom:0}
.panel[open]>summary{border-bottom:1px solid #303c4b}
.quickbar{border:1px solid #304153;border-radius:9px;background:#151c25;padding:8px 12px;margin:12px 0}
#view{min-width:155px}
#uiModeToggle:focus-visible,.panel summary:focus-visible,.settingsfold summary:focus-visible{outline:2px solid #7cb7e6;outline-offset:2px}
@media(max-width:720px){.modehint{display:none}.modebar{gap:7px}.quickbar .filebtn{max-width:100%}}

/* v0.7.19: one permanent Fullscreen API element for RAW/TERMINAL/VECTOR/RASTER.
   Stages, canvases and keyboard sinks never move in the DOM. */
#displayHost:fullscreen{background:#000;margin:0;padding:0;border:0;border-radius:0;width:100vw;height:100vh;overflow:hidden;display:block}
#displayHost:fullscreen .panel:not([hidden]){margin:0;border:0;border-radius:0;height:100%;min-height:0;display:flex;flex-direction:column;background:#000}
#displayHost:fullscreen .panel h2,#displayHost:fullscreen .panel>.body.small.muted{display:none}
#displayHost:fullscreen .screenwrap{padding:0;overflow:auto;display:flex;flex:1;min-height:0;justify-content:center;align-items:center}
#displayHost:fullscreen .screenstage{background:#000;width:100%;height:100%;min-width:0;min-height:0;overflow:auto;position:relative;flex:none;align-items:safe center;justify-content:safe center}
#displayHost:fullscreen .screenstage .screen{width:var(--fullscreen-display-width,var(--display-width,640px));height:var(--fullscreen-display-height,var(--display-height,480px));border:0;cursor:none;flex:none}
#displayHost:fullscreen .screenstage .keysink{display:block;position:absolute;left:0;top:0;width:1px;height:1px;pointer-events:none}
#displayHost:fullscreen #rawPane{background:#071016}
#displayHost:fullscreen #rawPane>.body{flex:1;min-height:0;display:flex;flex-direction:column}
#displayHost:fullscreen #rawPane .raw{height:auto;flex:1;min-height:0}

/* v0.7.26: local FILE v2 Resource Browser (no schema or protocol changes). */
.file-query-controls input[type=text]{min-width:140px;max-width:310px;flex:1}
.file-query-controls input#fileMetaKey{min-width:120px;max-width:190px;flex:0.7}
.file-browser-grid{display:grid;grid-template-columns:minmax(0,1.15fr) minmax(0,1fr);gap:12px;margin:12px 0}
.file-browser-box{border:1px solid #354354;border-radius:7px;min-width:0;overflow:hidden}
.file-browser-heading{display:flex;justify-content:space-between;align-items:center;gap:8px;padding:10px 12px;background:#1c2733;border-bottom:1px solid #354354}
.file-results{min-height:105px;max-height:380px;overflow-y:auto;padding:5px}
.file-result{display:flex;width:100%;text-align:left;align-items:center;justify-content:space-between;gap:8px;border:1px solid transparent;border-radius:5px;padding:8px;background:transparent;color:inherit;cursor:pointer}
.file-result+.file-result{border-top:1px solid #273545}
.file-result:hover{background:#243545}
.file-result[aria-current="true"]{background:#24445e;border-color:#4b84ae}
.file-result-name{min-width:0;overflow-wrap:anywhere;font-weight:600}
.file-result-size{flex:none;color:#a2b1c3;font:11px ui-monospace,Consolas,monospace}
.file-pager{justify-content:space-between;padding:7px 9px;border-top:1px solid #354354}
.file-empty{padding:18px 12px;color:#a2b1c3;font-size:13px}
.file-details{padding:12px;min-height:145px;max-height:480px;overflow-y:auto;overflow-wrap:anywhere}
.file-details .file-detail-header{font-weight:600;margin-bottom:7px}
.file-details dl{display:grid;grid-template-columns:minmax(80px,1fr) minmax(0,2fr);gap:5px 10px;margin:5px 0 12px}
.file-details dt{color:#a2b1c3;font-size:12px;overflow-wrap:anywhere}
.file-details dd{margin:0;font:12px/1.5 ui-monospace,Consolas,monospace;overflow-wrap:anywhere}
.file-details h3{font-size:12px;margin:13px 0 6px;color:#dce6f2}
.file-meta-table{width:100%;border-collapse:collapse;font:12px/1.5 ui-monospace,Consolas,monospace;table-layout:fixed}
.file-meta-table td{padding:5px 6px;border-bottom:1px solid #2b3846;vertical-align:top;overflow-wrap:anywhere}
.file-meta-table td:first-child{width:40%;color:#bfd0df}
.file-detail-toolbar{display:flex;align-items:center;gap:9px;flex-wrap:wrap}
.file-relation-section{margin-top:14px;padding-top:3px;border-top:1px solid #354354}
.file-relation-list{display:flex;flex-direction:column;gap:3px}
.file-relation-item{width:100%;display:flex;align-items:center;justify-content:space-between;gap:8px;text-align:left;padding:7px 8px;background:transparent;border:1px solid #354354;border-radius:5px;color:inherit;cursor:pointer}
.file-relation-item:hover:not(:disabled){background:#243545}
.file-relation-item:disabled{opacity:.65;cursor:default}
.file-relation-name{min-width:0;overflow-wrap:anywhere;font-size:12px}
.file-relation-type{flex:none;max-width:45%;overflow-wrap:anywhere;color:#a2b1c3;font:11px ui-monospace,Consolas,monospace}
.file-relation-pager{display:flex;align-items:center;justify-content:space-between;gap:8px;margin-top:8px}
.file-relation-pager .small{flex:1;text-align:center}
.file-relation-pager button{font-size:11px}

@media(max-width:760px){.file-browser-grid{grid-template-columns:1fr}.file-query-controls input[type=text]{max-width:100%}}

/* v0.7.28: compact FILE workspace; advanced edits remain collapsed by default. */
.file-section-label{font-size:12px;font-weight:650;letter-spacing:.035em;color:#c3d4e4;margin:10px 0 6px}
.file-tool-section{border:1px solid #354354;border-radius:7px;margin-top:10px;overflow:hidden}
.file-tool-section>summary{padding:10px 12px;background:#1c2733;cursor:pointer;font-size:12px;font-weight:650;letter-spacing:.03em}
.file-tool-section>summary:hover{background:#243545}
.file-tool-body{padding:11px 12px}
.file-edit-group{border:0;border-top:1px solid #354354;margin:12px 0 0;padding:8px 0 0;min-width:0}
.file-edit-group legend{padding-right:8px;font-size:12px;font-weight:650;color:#c3d4e4}
.file-edit-group label{font-size:12px;color:#a2b1c3}
.file-edit-group input{flex:1;min-width:120px;max-width:270px}
.file-edit-group select{flex:none}
.file-edit-group button{font-size:12px}
.file-edit-group .row{gap:7px}
.file-edit-note{color:#a2b1c3;font-size:12px;line-height:1.5}
.file-edit-state{margin-top:8px;font-size:12px;overflow-wrap:anywhere}
.file-edit-controls:disabled{opacity:.6}
@media(max-width:760px){.file-edit-group input{max-width:100%}}

/* v0.7.31: separate single BLOB exchange from whole-database backup/restore. */
.file-package-tools{border-top:1px solid #354354;margin-top:13px;padding-top:10px}
.file-package-tools h3{font-size:12px;letter-spacing:.03em;color:#c3d4e4;margin:3px 0 7px}
.file-package-tools textarea{display:block;width:100%;min-height:64px;background:#131c26;border:1px solid #465568;color:#ecf3fb;border-radius:6px;padding:8px;font:12px/1.5 ui-monospace,Consolas,monospace;resize:vertical}
.file-restore-confirm{display:flex;align-items:center;gap:8px;margin:12px 0;color:#e6c3a3;font-size:12px;font-weight:600}.file-restore-confirm input{width:16px;height:16px;flex:none}
.file-package-message{font-size:12px;color:#b8cce0;white-space:pre-wrap;overflow-wrap:anywhere;margin:7px 0}
/* v0.7.32: keep whole-database operations apart from routine BLOB transfer. */
.file-package-tools{padding-top:0}
.file-package-tools>summary{padding:10px 0;cursor:pointer;font-size:12px;font-weight:650;letter-spacing:.03em;color:#c3d4e4}
.file-package-tools>summary:hover{color:#ecf3fb}
.file-package-tools>summary:focus-visible{outline:2px solid #7cb7e6;outline-offset:2px}
.file-database-body{padding:0 0 5px}
#devPanel input{width:100%;margin-bottom:10px}#devPanel .body{padding:10px}#devPanel button{margin:4px 5px 5px 0;overflow-wrap:anywhere;max-width:100%}#devStatus,#devOut{white-space:pre-wrap;overflow-wrap:anywhere;font-size:13px;margin:9px 0}#devLibs{font-size:13px}#devPanel summary{cursor:pointer}
</style></head><body data-ui-mode="normal"><main><p id="christmasReceiver" role="status"></p><div class="panel"><div class="body">
<div class="row"><button class="primary" id="guidedStart" type="button">START CEPRUGNA</button><span id="guidedStatus" role="status" class="small muted">Start a fresh virtual machine and open the Shell.</span></div><dialog id="guidedDialog" aria-label="Starting CePrUgna"><p id="guidedProgress" role="status">Starting…</p><p>Wait for the native OS confirmation. This operation has a timeout.</p></dialog><div class="row"><label for="transport">Transport</label><select id="transport"><option value="virtual" selected>Virtual · Browser</option><option value="uart">UART · USB serial</option><!--development-transport--></select><button class="primary" id="connect">CONNECT</button><button id="disconnect">DISCONNECT</button><span class="small muted" id="serialState">Not connected</span></div>
<div class="row" style="display:none"><button class="primary" id="bootOS">BOOT OS (CPR4)</button><input accept=".bin" aria-label="Select CePrUgna OS binary" hidden="" id="osFile" type="file"/><span class="small muted">Select the matching OS .bin image from your CePrUgna Suite. If the OS is already running, press the physical S2 button first.</span></div>
<div aria-live="polite" class="small muted" id="bootStatus" style="display:none">Bootstrap idle — BOOT OS opens a file picker each time; select the matching image from your Complete Suite.</div>
<div class="row"><button class="primary" id="enter">ENTER LINK SHELL</button><button class="advanced-only" id="runTermLab">TERMLAB RUN</button><button class="advanced-only" id="runVectorLab" title="RAW shortcut; in LINK Shell type the command on the terminal">VECTORLAB RUN</button><button class="advanced-only" id="runRasterLab" title="RAW shortcut; in LINK Shell type the command on the terminal">RASTERLAB RUN</button><button class="danger" id="close">CLOSE LINK</button><button style="display:none" class="danger" id="hardwareBreak" title="Manual recovery for a stale LINK session after browser close, or to interrupt a running program. Sends guarded 3×ESC; success requires an OS BREAK/RAW prompt. Does not reset loaded modules.">RECOVER / BREAK (3×ESC)</button><label for="view">View</label><select id="view"><option value="raw">RAW</option><option value="terminal">TERMINAL 80×30</option><option value="vector">VECTOR</option><option value="raster">RASTER</option></select><button id="fullscreen">FULLSCREEN</button></div>






<details class="settingsfold"><summary>DISPLAY SETTINGS <span class="muted small">· profiles, resolution, Pixel Perfect</span></summary><div class="body settingsbody"><div class="row"><label for="terminalProfile">TERMINAL FONT PROFILE (RC3)</label><select aria-label="Terminal font profile; choose before connecting" id="terminalProfile"><option value="80x30-8x16">80×30 · 8×16 · VGA 640×480 (original)</option><option value="80x30-16x32">80×30 · 16×32 · large characters</option><option value="80x30-24x48">80×30 · 24×48 · extra-large characters</option><option value="170x48-8x16">170×48 · 8×16 · 1366×768</option><option value="170x48-11x22">170×48 · 11×22 · Full HD</option><option value="170x48-15x30">170×48 · 15×30 · QHD</option><option value="170x48-22x44">170×48 · 22×44 · 4K</option></select><span class="small muted" id="terminalProfileInfo" role="status">Profile loading</span></div><div class="small muted">Choose the profile before CONNECT: CAPABILITIES change with the grid. Consolas is rasterized locally at each size; no font files are included. If Consolas is unavailable, the browser uses a fallback font. VECTOR and RASTER have independent profiles.</div><div class="row"><label for="vectorProfile">VECTOR RESOLUTION</label><select aria-label="Vector native pixel rendering resolution; choose before connecting" id="vectorProfile"><option value="640x480">640×480 · VGA · original</option><option value="1280x720">1280×720 · HD</option><option value="1366x768">1366×768</option><option value="1920x1080">1920×1080 · Full HD</option><option value="2560x1440">2560×1440 · QHD</option><option value="3840x2160">3840×2160 · 4K</option></select><span class="small muted" id="vectorProfileInfo" role="status">VECTOR loading</span></div><div class="small muted">VECTOR: normalized 16-bit coordinates and a persistent scene. CAPABILITIES are unchanged: maxItems, aspectX, aspectY, flags (8 bytes); no pixel resolution is sent in the protocol. Select the local surface before CONNECT. An existing scene is redrawn without retransmission.</div><div class="row"><label for="rasterProfile">RASTER RESOLUTION</label><select aria-label="Raster pixel surface resolution; choose before connecting" id="rasterProfile"><option value="640x480">640×480 · VGA · original</option><option value="1280x720">1280×720 · HD</option><option value="1366x768">1366×768</option><option value="1920x1080">1920×1080 · Full HD</option><option value="2560x1440">2560×1440 · QHD</option><option value="3840x2160">3840×2160 · 4K (high memory usage)</option></select><span class="small muted" id="rasterProfileInfo" role="status">RASTER loading</span></div><div class="small muted">RASTER: choose the logical surface before CONNECT. GET_CAPABILITIES reports the selected resolution in native pixels; no interpolation is used. Changing the profile clears only RASTER. The surface persists during LINK and after CLOSE. For 4K, fullscreen on a 4K monitor is recommended.</div><div class="row"><label for="displayScale">DISPLAY SCALE</label><select aria-label="Display scale (all graphical endpoints)" id="displayScale"><option value="auto">AUTO</option><option value="1">1×</option><option value="2">2×</option><option value="3">3×</option><option value="4">4×</option></select><span aria-live="polite" class="small muted" id="displayScaleInfo" role="status">Display scale loading</span></div></div></details></div></div>
<details id="devPanel" class="panel phelp" open><summary>DEV · Import and export</summary>
<div class="body">
<p>Import UTF-8 copies into this archive. Use C for source files, P → P for the project and P → A to add a library.</p>
<input id="devInput" type="file" multiple aria-label="Import source files, projects and libraries">
<button id="devExamples">Add 5 examples</button>
<div id="devStatus" role="status"></div>
<div id="devOut" aria-live="polite"></div>
<details><summary>Included libraries</summary><p id="devLibs"></p></details>
</div></details>
<details class="panel" id="filePanel"><summary>FILE CRM · Experimental Resource Browser</summary>
<div class="body">
  <div class="file-section-label">SEARCH RESOURCES</div>
  <div class="row file-query-controls">
    <label for="fileSearchMode">Search by</label>
    <select id="fileSearchMode" aria-label="Resource search mode">
      <option value="all">All resources (including history)</option>
      <option value="id">Resource ID</option>
      <option value="name">Name prefix</option>
      <option value="metadata">Metadata equals</option>
      <option value="combined">SEARCH · combined filters</option>
      <option value="expression">SEARCH · Boolean / full-text expression</option>
    </select>
    <input id="fileSearchValue" type="text" aria-label="Resource ID or name prefix" placeholder="Resource ID or name prefix" autocomplete="off" hidden disabled>
    <input id="fileMetaKey" type="text" aria-label="Metadata key" placeholder="Metadata key" maxlength="96" autocomplete="off" hidden disabled>
    <select id="fileMetaType" aria-label="Metadata value type" hidden disabled><option value="string">String</option><option value="number">Number</option></select>
    <input id="fileMetaValue" type="text" aria-label="Metadata value" placeholder="Exact metadata value" autocomplete="off" hidden disabled>
    <button id="fileSearch" class="primary" type="button" title="Run the selected indexed query again">REFRESH</button>
  </div>
  <div id="fileCombinedFields" hidden>
    <div class="row file-query-controls">
      <input id="fileSearchSubjects" type="text" aria-label="Subjects (one or more, separated by semicolons)" placeholder="Subjects (separate with ;)" autocomplete="off">
      <input id="fileSearchPackage" type="text" inputmode="numeric" aria-label="Package resource ID" placeholder="Package ID (optional)" autocomplete="off">
    </div>
    <p class="small muted">All supplied filters must match (AND). Name contains ignores case; subjects are normalized exact matches; metadata is exact and typed. Leave metadata key empty to omit that filter. Empty metadata value is valid with a key. For subject text containing a semicolon, use the JS API.</p>
  </div>
  <div id="fileExpressionHelp" hidden><p class="small muted">NOT &gt; AND &gt; OR. Use parentheses and explicit operators. Examples: <code>subject:"fpga" OR name:"report"</code>; <code>meta:"content.type"="text/plain" AND NOT subject:"obsolete"</code>; <code>package:55 AND id:60</code>. Strings use JSON quotes and escaping. Numbers without quotes. <code>content:"rete neurale" AND NOT name:"draft"</code>. Content: UTF-8 text/* only, up to 16 MiB per document; literal substring, NFC and lowercase. Other formats do not match content; NOT includes them. Large text may require narrowing the query. OR/NOT and content may scan catalog records.</p></div>
  <p class="small muted">25 per page · combined search uses existing indexes where possible; name-only combined search scans names.</p>
  <p class="small muted">Full-text uses the derived index when available. <a href="search_index.html" target="_blank" rel="noopener">INDEX MAINTENANCE / BENCHMARK</a></p>
  <div class="file-browser-grid">
    <section class="file-browser-box" aria-label="Resource results">
      <div class="file-browser-heading"><strong>RESOURCES</strong><span class="small muted" id="filePageInfo" aria-live="polite">Loading resources…</span></div>
      <div id="fileResults" class="file-results" role="list" aria-label="Resource results"></div>
      <div class="file-pager row">
        <button id="filePrev" type="button" disabled>PREVIOUS</button>
        <span class="small muted" id="filePageNumber">Page 1</span>
        <button id="fileNext" type="button" disabled>NEXT</button>
      </div>
    </section>
    <section class="file-browser-box" aria-label="Selected resource details">
      <div class="file-browser-heading"><strong>RESOURCE DETAILS</strong><div class="file-detail-toolbar"><span class="small muted" id="fileSelectionId">No selection</span><button id="fileHistoryBack" type="button" title="No previous resource" disabled>BACK TO PREVIOUS</button></div></div>
      <div id="fileDetails" class="file-details" aria-live="polite">Select a resource to inspect its metadata and relations.</div>
    </section>
  </div>
  <details class="file-tool-section" id="fileTransferTools">
    <summary>FILE CONTENT · IMPORT / EXPORT</summary>
    <div class="file-tool-body">
      <div class="row file-actions">
        <label class="filebtn">IMPORT FILE<input type="file" id="fileImport"></label>
        <button id="fileExport" type="button" disabled>EXPORT BLOB</button>
      </div>
      <p class="file-edit-note">Import creates a new resource; export saves only the selected BLOB.</p>
      <label class="file-edit-note"><input type="checkbox" id="catalogImportModified" checked> Use the file's reported last-modified date (uncheck if unknown or unreliable).</label>
      <label class="file-edit-note"><input type="checkbox" id="catalogTrustClock" autocomplete="off"> Trust this PC clock for BUILD outputs, original native creations and native content edits.</label>
      <p class="file-edit-note">Clock trust is session-only. Without it, an actual native content change removes a stale modification date; identical saves and renames preserve dates. Native CREATE does not infer dates.</p>
      <details class="file-package-tools" id="fileDatabaseTools">
        <summary>DATABASE · BACKUP / RESTORE</summary>
        <div class="file-database-body">
        <div class="row">
          <button id="fileDatabaseExport" type="button">EXPORT DATABASE</button><button id="requestStorage" type="button">REQUEST PERSISTENT STORAGE</button><span id="storageStatus" class="small muted" role="status">Keep separate backups of your resources.</span>
          <label class="filebtn">SELECT DATABASE BACKUP<input type="file" id="fileDatabasePick" accept=".json,.cepr-db.json,application/json"></label>
        </div>
        <p class="file-edit-note">Backups include files, binary data, metadata and relations. Restoring preserves IDs and replaces the entire archive.</p>
        <p id="fileDatabasePreview" class="file-package-message" aria-live="polite">Select a FILE database backup to validate and preview its contents.</p>
        <label class="file-restore-confirm"><input id="fileDatabaseConfirm" type="checkbox" disabled> I understand that restore REPLACES the ENTIRE current FILE database.</label>
        <div class="row"><button id="fileDatabaseImport" class="danger" type="button" disabled>RESTORE DATABASE (REPLACE)</button></div>
        <p id="fileDatabaseStatus" class="file-package-message" aria-live="polite">Back up the current database and disconnect the client and close other CePrUgna tabs before restoring. The backup is validated before the atomic replacement.</p>
        </div>
      </details>
    </div>
  </details>
  <details class="file-tool-section" id="fileManageTools">
    <summary>EDIT SELECTED RESOURCE · METADATA / RELATIONS</summary>
    <div class="file-tool-body">
      <div class="row"><strong class="small" id="fileEditSelection">No resource selected</strong></div>
      <fieldset id="fileEditControls" class="file-edit-controls" disabled>
        <fieldset class="file-edit-group">
          <legend>METADATA · create, update, remove</legend>
          <div class="row">
            <label for="fileEditMetaKey">Key</label><input id="fileEditMetaKey" type="text" maxlength="96" autocomplete="off" placeholder="e.g. resource.description">
            <label for="fileEditMetaType">Value type</label><select id="fileEditMetaType" aria-label="Metadata value type"><option value="string">String</option><option value="number">Number</option></select>
            <label for="fileEditMetaValue">Value</label><input id="fileEditMetaValue" type="text" autocomplete="off" placeholder="Value">
          </div>
          <div class="row"><button class="primary" id="fileMetaSave" type="button">SAVE METADATA</button><button class="danger" id="fileMetaDelete" type="button" title="Deletes the metadata key after confirmation">REMOVE KEY</button></div>
          <div class="file-edit-note">Saving updates an existing key; removal requires confirmation.</div>
        </fieldset>
        <fieldset class="file-edit-group">
          <legend>SUBJECTS · assigned topics</legend>
          <div class="row"><label for="fileEditSubject">Subject</label><input id="fileEditSubject" type="text" autocomplete="off" placeholder="e.g. astronomy"></div>
          <div class="row"><button class="primary" id="fileSubjectAdd" type="button">ADD SUBJECT</button><button class="danger" id="fileSubjectRemove" type="button">REMOVE SUBJECT</button></div>
          <div class="file-edit-note">Subjects are normalized to lowercase; spaces are collapsed. Maximum 128 UTF-8 bytes.</div>
        </fieldset>
        <fieldset class="file-edit-group">
          <legend>OUTGOING RELATION · from selected resource</legend>
          <div class="row">
            <label for="fileEditRelationType">Type</label><input id="fileEditRelationType" type="text" maxlength="128" autocomplete="off" placeholder="e.g. member">
            <label for="fileEditRelationTarget">Target ID</label><input id="fileEditRelationTarget" type="text" inputmode="numeric" autocomplete="off" placeholder="Resource ID">
          </div>
          <div class="row"><button class="primary" id="fileRelationAdd" type="button">ADD RELATION</button><button class="danger" id="fileRelationRemove" type="button" title="Remove the exact outgoing relation after confirmation">REMOVE RELATION</button></div>
          <div class="file-edit-note">Edit outgoing relations only; incoming links remain visible in RESOURCE DETAILS.</div>
        </fieldset>
        <fieldset class="file-edit-group">
          <legend>RESOURCE · permanent deletion</legend>
          <div class="row"><button class="danger" id="fileResourceDelete" type="button" title="Delete only after removing every incoming and outgoing relation">DELETE RESOURCE</button></div>
          <div class="file-edit-note">Deletion is blocked while ANY incoming or outgoing relation exists. Remove relations explicitly first; no cascade. The action requires confirmation.</div>
        </fieldset>
      </fieldset>
      <p id="fileEditStatus" class="file-edit-state muted" role="status" aria-live="polite">Select a resource to edit its metadata or outgoing relations.</p>
    </div>
  </details>
  <p class="small muted" id="fileVolumeInfo" aria-live="polite">Loading CePrUgna FILE Catalog database…</p>
  <p class="small muted">Browser-local IndexedDB · resource names are required and may repeat · restore replaces the entire archive. Save a backup before restoring.</p>
</div></details>
<div class="row quickbar"><span class="small muted">MODULES & AUDIO</span><button id="enableAudio">ENABLE AUDIO</button><span class="small" id="audioState" role="status" aria-live="polite">Audio inactive · tap ENABLE AUDIO</span><span class="small" id="inputState">Input: shell</span><a hidden="" id="downloadData">DOWNLOAD DATA</a><label class="filebtn">LOAD MODULE FILE (.bin/.txt)<input accept=".bin,.txt,application/octet-stream,text/plain" id="pasteFile" type="file"/></label><button id="loadLastBuild" title="After DEV Q, load the last successful CPM5 or CPM6 build using the existing DATA protocol">LOAD LAST BUILD</button></div><div class="row"><label for="bundledModule">Included applications</label><select id="bundledModule" disabled></select><button id="loadBundledModule" disabled>LOAD INCLUDED MODULE</button><span id="bundledInfo" class="small muted"></span><span id="bundledStatus" role="status" class="small muted">Start CePrUgna, then choose a module.</span></div><div class="row advanced-only" id="advancedLabs"><select aria-label="LAB endpoint" id="eventLab"><option value="AUDIO">AUDIOLAB · PCM</option><option value="SOUND">SOUNDLAB</option><option value="SYNTH">SYNTHLAB</option><option value="TIMER">TIMERLAB</option><option value="POINTER">POINTERLAB</option><option value="GAMEPAD">GAMEPADLAB</option><option value="DATA">DATALAB</option></select><button id="runEventLab">RUN LAB</button></div>
<p class="small muted advanced-only">Load the LAB PASTE before running it. Supported LABs return to LINK Shell. Pointer: move over the VECTOR panel; hold Shift for relative movement. ESC and F9 both send INPUT/Escape (HID 0x29) to exit interactive LABs. Audio activates on the first interaction; use ENABLE AUDIO only if automatic activation fails.</p>
<details class="panel toolsfold"><summary>TERMINAL TOOLS · copy, paste, clear</summary><div class="body"><div class="row"><button id="copyScreen">COPY SCREEN</button><button id="pasteClipboard">PASTE CLIPBOARD</button><button id="reset">CLEAR TERMINAL</button></div></div></details>
<div class="row mobile-fit"><label><input id="touchFit" type="checkbox"> Fit display to width (non-integer scale)</label></div><div class="displayhost" id="displayHost">
<div class="panel" id="rawPane"><h2>RAW console</h2><div class="body"><pre aria-live="off" class="raw" id="rawConsole" role="log"></pre><div class="row"><textarea id="rawInput" placeholder="Type command, Enter to send CR, Shift+Enter for a newline" rows="2"></textarea><button class="primary" id="rawSend">SEND</button><button id="clearRaw">CLEAR</button></div><span class="small muted">Enter LINKTERM once to run the new endpoint LABs. Their commands keep the same shell session open. RAW is available for console and legacy streams. Raw input is disabled while LINK owns the connection; boot protocol bytes are not interpreted as commands.</span></div></div>
<div class="panel" hidden="" id="terminalPane"><h2>LINK graphical terminal — 80×30 / 8×16</h2><div class="screenwrap"><div class="screenstage" id="screenStage" tabindex="0" title="Click to type; Ctrl+V to paste; double click for fullscreen"><canvas class="screen" height="480" id="screen" width="640"></canvas><textarea aria-label="Fullscreen keyboard input" autocomplete="off" autocorrect="off" class="keysink" id="fsKeySinkTerminal" spellcheck="false"></textarea></div></div><div class="body small muted">Click to type, Ctrl+V to paste, and double-click for Pixel Perfect fullscreen. ESC and F9 both send Escape to the program; F9 avoids exiting browser fullscreen. BREAK (3×ESC) interrupts the program and returns to RAW. TERMINAL, VECTOR, and RASTER remain independent destinations.</div></div>
<div class="panel" hidden="" id="vectorPane"><h2>LINK VECTOR — independent output destination (EP 0x05)</h2><div class="screenwrap"><div class="screenstage" id="vectorStage" tabindex="0" title="Double-click for persistent fullscreen"><canvas class="screen" height="480" id="vectorCanvas" width="640"></canvas><textarea aria-label="Fullscreen keyboard input" autocomplete="off" autocorrect="off" class="keysink" id="fsKeySinkVector" spellcheck="false"></textarea></div></div><div class="body small muted">VECTOR uses native 1-pixel Bresenham lines without antialiasing at the selected resolution. No drawing on RASTER or TERMINAL. Displays persist across LINK sessions.</div></div>
<div class="panel" hidden="" id="rasterPane"><h2>LINK RASTER — 640×480 · native pixels (EP 0x06)</h2><div class="screenwrap"><div class="screenstage" id="rasterStage" tabindex="0" title="Double-click for persistent fullscreen"><canvas class="screen" height="480" id="rasterCanvas" width="640"></canvas><textarea aria-label="Fullscreen keyboard input" autocomplete="off" autocorrect="off" class="keysink" id="fsKeySinkRaster" spellcheck="false"></textarea></div></div><div class="body small muted">RASTER has its own native pixel surface. GET_CAPABILITIES returns the selected width and height. No implicit VECTOR or TERMINAL composition.</div></div>
</div><!-- /displayHost: permanent fullscreen subtree for every output surface --><details class="panel touch-keyboard" id="touchKeyboard"><summary>TOUCH KEYBOARD · text and special keys</summary><div class="body"><label for="touchText">Text / command / prompt response</label><div class="row"><input id="touchText" type="text" autocomplete="off" autocorrect="off" autocapitalize="off" spellcheck="false" placeholder="Type with your device keyboard"><button id="touchSend" type="button" disabled>SEND TEXT</button><button id="touchSendLine" class="primary" type="button" disabled>SEND LINE</button></div><div class="touch-grid"><button type="button" data-key="Escape" aria-label="Escape" disabled>ESC</button><button type="button" data-key="Tab" aria-label="Tab" disabled>TAB</button><button type="button" data-key="Enter" aria-label="Enter" disabled>ENTER</button><button type="button" data-key="Backspace" aria-label="Backspace" disabled>⌫</button><button type="button" data-key="Delete" aria-label="Delete" disabled>DEL</button><button type="button" data-key="Insert" aria-label="Insert" disabled>INS</button><button type="button" data-key="Home" aria-label="Home" disabled>HOME</button><button type="button" data-key="End" aria-label="End" disabled>END</button><button type="button" data-key="PageUp" aria-label="PageUp" disabled>PG UP</button><button type="button" data-key="PageDown" aria-label="PageDown" disabled>PG DN</button><button type="button" data-key="ArrowLeft" aria-label="ArrowLeft" disabled>←</button><button type="button" data-key="ArrowUp" aria-label="ArrowUp" disabled>↑</button><button type="button" data-key="ArrowDown" aria-label="ArrowDown" disabled>↓</button><button type="button" data-key="ArrowRight" aria-label="ArrowRight" disabled>→</button><button type="button" data-key="F1" aria-label="F1" disabled>F1</button><button type="button" data-key="F2" aria-label="F2" disabled>F2</button><button type="button" data-key="F3" aria-label="F3" disabled>F3</button><button type="button" data-key="F4" aria-label="F4" disabled>F4</button><button type="button" data-key="F5" aria-label="F5" disabled>F5</button><button type="button" data-key="F6" aria-label="F6" disabled>F6</button><button type="button" data-key="F7" aria-label="F7" disabled>F7</button><button type="button" data-key="F8" aria-label="F8" disabled>F8</button><button type="button" data-key="F9" aria-label="F9" disabled>F9</button><button type="button" data-key="F10" aria-label="F10" disabled>F10</button><button type="button" data-key="F11" aria-label="F11" disabled>F11</button><button type="button" data-key="F12" aria-label="F12" disabled>F12</button></div><p id="touchStatus" role="status" class="small muted">Connect and enter LINK. ESC sends one ordinary key tap. No hardware BREAK.</p><p class="small muted">Use SEND LINE for Shell commands and text prompts (EDITOR NEW, DEV NEW, menus). In EDITOR and RSAVE use SEND TEXT, then F2 to save. ENTER and other touch keys remain physical key taps for interactive applications.</p></div></details>
<details class="panel advanced-only" id="advancedKeyboard"><summary>KEYBOARD & SHELL DIAGNOSTICS</summary><div class="body">
<div class="row small"><span aria-live="off" id="keyboardDiag" role="status">Waiting for input</span></div>
<div class="row"><button id="reclaimKeyboard" title="Send INPUT/ALL_KEYS_UP and restore the active terminal keyboard focus">RECLAIM KEYBOARD</button><button id="probeShell" title="Use only after the game has finished and the LINK Shell prompt is visible">SHELL PROBE (ECHO)</button></div>
<div class="small muted">After a game ends, try typing normally. If it fails, use RECLAIM KEYBOARD and retry. If it still fails, press SHELL PROBE once only when the Shell prompt is visible, then SAVE LOG. Probe sends ECHO INPUTPROBE and Enter via LINK/TEXT; it does not reset the Tang.</div>
</div></details>
<details class="panel advanced-only" id="advancedDiagnostics"><summary>SESSION DIAGNOSTICS & LOG</summary><div class="body"><div class="row metricsrow"><span class="small" id="musicMetrics">MUSIC RC1/V2 ready · no session</span><span class="small" id="musicRollingMetrics">MUSIC WAVE ready</span><button id="exportMusicTrace" title="Export counters and event history from the MUSIC Rolling Scheduler">EXPORT MUSIC TRACE</button></div>
<div class="row small"><span aria-live="off" id="perfInfo" role="status">Waiting for traffic</span></div>
<div class="row"><button id="resetPerf">RESET PERFORMANCE COUNTERS</button><label class="small"><input id="traceFrames" type="checkbox"/> Detailed RX/TX frame trace (slows down browser; leave off during performance test)</label></div><div class="kv"><span>Mode: <b id="mode">CONSOLE</b></span><span>Session: <b id="owner">RAW</b></span><span>Transfer: <b id="transfer">idle</b></span><span>Frames RX/TX: <b id="counts">0 / 0</b></span><span>Semantic: <b id="sem">0</b></span><span>Unsupported: <b id="unsup">0</b></span><span>Cursor: <b id="cursor">0,0</b></span><span>Charset: <b id="charset">0x0001</b></span></div><div class="row"><button id="saveLog">SAVE LOG</button><span class="small muted">Save the timestamped log for comparison with the bridge diagnostics.</span></div><pre id="log"></pre></div></details>
<textarea aria-label="LINK terminal keyboard input" class="keysink" id="keySink"></textarea>
</main>
<script src="serial_runtime.js"></script><script src="virtual_transport.js"></script><script src="transport_runtime.js"></script><script src="bootstrap_core.js"></script><script src="raw_console.js"></script><script src="terminal_core.js"></script><script src="terminal_presentation.js"></script><script src="vector_core.js"></script><script src="raster_core.js"></script><script src="oec_receiver.js"></script><script src="data_core.js"></script><script src="file_db.js?v=crm-integration-rc1"></script><script src="catalog_metadata.js?v=catalog-auto-rc1"></script><script src="file_core.js?v=crm-integration-rc1"></script><script src="module_paste_core.js"></script><script src="load_handshake_core.js"></script><script src="flow_core.js"></script><script src="break_recovery_core.js"></script><script src="audio_core.js"></script><script src="sound_core.js"></script><script src="timer_core.js"></script><script src="synth_core.js"></script><script src="pointer_core.js"></script><script src="gamepad_core.js"></script><script src="endpoint_events.js"></script><script src="music_scheduler_ext.js"></script><script src="music_wave_core.js"></script>
<script src="music_rolling_christmas_rc14.js"></script><script>if(typeof MusicSchedulerRC1!=="undefined"&&typeof MusicRollingRC2!=="undefined"&&typeof EndpointEvents!=="undefined"&&typeof AudioCore!=="undefined"){MusicSchedulerRC1.install(EndpointEvents,AudioCore);MusicRollingRC2.install(EndpointEvents,AudioCore);}document.getElementById("christmasReceiver").textContent=globalThis.MusicRollingRC2?.metrics.version==="Christmas RC14 / multivoice 15000 ms"?"Christmas RC14 / multivoice 15000 ms — receiver loaded":"ERROR: wrong audio receiver. Do not start MusicDemo.";</script><script src="music_queue_trace_ui.js"></script><script src="display_core.js"></script><script src="CORE/cepr_sdk_core_v0.5.0_EVENTS_RC1.js"></script><script src="CORE/cepr_lang_core_v0.17.7_STABLE.js"></script><script src="cepr_editor_core.js"></script><script src="dev_catalog.js"></script><script src="dev_isa.js"></script><script src="dev_tools.js"></script><script src="build_core.js?v=dev080"></script>
<script src="auto_load_core.js?v=dev031-rc2"></script><script src="database_backup.js?v=crm-integration-rc1"></script><script src="search_core.js?v=crm-integration-rc1"></script><script src="file_browser_ui.js?v=crm-integration-rc1"></script><script src="bundled_modules.js"></script><script src="guided_core.js"></script><script src="client.js?v=crm-integration-rc1"></script><script src="dev_ui.js"></script><script src="virtual_debug_ui.js"></script><script src="event_ui.js?v=mobilefix2"></script><script src="mobile_input.js"></script><script src="mobile_ui.js"></script><script src="storage_ui.js"></script></body></html>
