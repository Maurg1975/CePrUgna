'use strict';
(function () {
  const sdk = typeof module !== 'undefined' && module.exports
    ? require('./CORE/cepr_sdk_core_v0.5.0_EVENTS_RC1.js') : CeprSDK;
  const language = typeof module !== 'undefined' && module.exports
    ? require('./CORE/cepr_lang_core_v0.17.7_MEMFILL_RC3.js')(sdk) : createCeprLang(sdk);
  function normalizeLibraries(packages) {
    if (!Array.isArray(packages)) throw new Error('Le librerie devono essere un elenco.');
    const seen = new Set();
    return packages.map(p => {
      const n = sdk.normalizePackage(p), key = n.name + '@' + n.version;
      if (seen.has(key)) throw new Error('Libreria duplicata: ' + key);
      seen.add(key); return n;
    });
  }
  function compile(project, source, packages = []) {
    const libs = normalizeLibraries(packages);
    const c = language.compile(project, source, libs);
    if (c.project.kind === 'LIBRARY') return {
      kind: 'LIBRARY', name: c.project.name, project: c.project,
      sdkProject: c.sdkProject, assembly: c.assemblySource,
      library: c.libraryPackage, libraryJSON: JSON.stringify(c.libraryPackage, null, 2) + '\n',
      stats: c.stats, warnings: [], commands: [],
    };
    const b = sdk.buildModule(c.sdkProject, c.assemblySource, libs);
    return {
      kind: 'MODULE', name: c.project.name, project: c.project,
      sdkProject: c.sdkProject, assembly: b.asm, bytes: b.bytes,
      paste: b.paste, load: b.load, sum16: b.sum, abi: b.requiredAbi, format: b.format, farRelaxations: b.farRelaxations, a1Bridges: b.a1Bridges,
      warnings: b.warnings, stats: c.stats,
      fitsTarget: b.format===6 ? b.bytes.length <= 8388608 : b.bytes.length + 23454 + 1 <= 0xF000,
      commands: c.project.commands.map(x => c.project.name + ' ' + x.name),
    };
  }
  // Actionable browser diagnostic. Do not infer a module or change compiler semantics.
  function explainError(error, project, source) {
    const msg = error && error.message ? error.message : String(error);
    if (/MODULE or LIBRARY name is required/i.test(msg)) {
      const hasProjectDecl = /^\s*(?:MODULE|LIBRARY)\s+\S+/im.test(project || '');
      const hasSourceDecl = /^\s*(?:MODULE|LIBRARY)\s+\S+/im.test(source || '');
      if (!hasProjectDecl && !hasSourceDecl) {
        return msg + '\n\nIl sorgente non dichiara MODULE o LIBRARY. Se è un programma tradizionale (es. ARITHTEST), usa "Apri progetto" per caricare il file .project corrispondente, oltre al .cepr. Altrimenti aggiungi MODULE, VERSION e COMMAND direttamente nel .cepr.';
      }
    }
    return msg;
  }
  const api = Object.freeze({compile, normalizeLibraries, explainError,
    parseProject: language.parseProject,
    operations: language.registry.list().map(l => ({name:l.name, description:l.description,
      operations:l.ops.map(o => o.name)})),
    versions: Object.freeze({editor:'1.8.1 STABLE', language:'0.17.7 MEMFILL RC3', sdk:'0.5.0 EVENTS RC1'}),
  });
  if (typeof module !== 'undefined' && module.exports) module.exports = api;
  else globalThis.CeprEditorCore = api;
})();
