/* Regenerates api/_lib/seed.js from demo/assets/js/data.js (single source). */
const fs = require('fs'), vm = require('vm');
const src = fs.readFileSync(__dirname + '/../demo/assets/js/data.js', 'utf8');
const out = vm.runInContext(src + ';({VEHICLE,FAULT_CODES,WORKSHOPS,ME,MAYDAY,CHAT_SCRIPT,SPECS})', vm.createContext({}));
const header = '/* AUTO-GENERATED from demo/assets/js/data.js — run: npm run sync-seed. Do not edit by hand. */\n';
/* serialize with real RegExp literals (JSON.stringify would destroy them) */
function ser(v) {
  if (Object.prototype.toString.call(v) === '[object RegExp]')  /* cross-realm safe */
    return '/' + v.source + '/' + (v.flags || '');
  if (Array.isArray(v)) return '[' + v.map(ser).join(',') + ']';
  if (v === null) return 'null';
  if (typeof v === 'object')
    return '{' + Object.entries(v).map(([k, val]) =>
      (/^[A-Za-z_$][\w$]*$/.test(k) ? k : JSON.stringify(k)) + ':' + ser(val)).join(',') + '}';
  return JSON.stringify(v);
}
fs.writeFileSync(__dirname + '/../api/_lib/seed.js', header + 'module.exports = ' + ser(out) + ';\n');

/* knowledge from the knowledge-base corpus (plain JSON — no regexes) */
const RAG = __dirname + '/../knowledge-base';
const knowledge = JSON.parse(fs.readFileSync(RAG + '/knowledge.json', 'utf8'));
const contactsPath = RAG + '/contacts.json';
const contacts = fs.existsSync(contactsPath)
  ? JSON.parse(fs.readFileSync(contactsPath, 'utf8'))
  : { parts_shops: [], service_centers: [] };
fs.writeFileSync(__dirname + '/../api/_lib/knowledge.js',
  '/* AUTO-GENERATED from knowledge-base/knowledge.json — run: npm run sync-seed. Do not edit by hand. */\nmodule.exports = ' + JSON.stringify(knowledge, null, 2) + ';\n');
fs.writeFileSync(__dirname + '/../api/_lib/contacts.js',
  '/* AUTO-GENERATED from knowledge-base/contacts.json — run: npm run sync-seed. Do not edit by hand. */\nmodule.exports = ' + JSON.stringify(contacts, null, 2) + ';\n');

/* the Most Common Faults page reads its cards from this module: one entry per curated
   fault, ordered by group and then by severity, so the page has no list of its own */
const CODES = new Set(out.FAULT_CODES.map(c => c.code));
const GROUP_ORDER = ['engine', 'transmission', 'suspension', 'electrical', 'body', 'comfort'];
const SEVERITY_ORDER = { HIGH: 0, MEDIUM: 1, LOW: 2 };
const commonFaults = knowledge
  .filter(item => item.common === true)
  .map(item => ({
    id: item.id,
    group: item.group,
    severity: item.severity,
    title_ar: item.title_ar,
    title_en: item.title_en,
    /* only a code the app can actually open, so a card never links to a missing page */
    code: [item.link_code, ...(item.fault_codes || [])].find(c => c && CODES.has(c)) || null,
    symptom_ar: item.q,
    symptom_en: (item.q_variants || []).find(v => !/[\u0600-\u06FF]/.test(v)) || item.title_en
  }))
  .sort((a, b) => GROUP_ORDER.indexOf(a.group) - GROUP_ORDER.indexOf(b.group) ||
    (SEVERITY_ORDER[a.severity] ?? 3) - (SEVERITY_ORDER[b.severity] ?? 3));
fs.writeFileSync(__dirname + '/../demo/assets/js/knowledge-faults.js',
  '/* AUTO-GENERATED from knowledge-base/knowledge.json — run: npm run sync-seed. Do not edit by hand. */\n' +
  'const KNOWLEDGE_FAULTS = ' + JSON.stringify(commonFaults, null, 2) + ';\n' +
  'if (typeof window !== \'undefined\') window.KNOWLEDGE_FAULTS = KNOWLEDGE_FAULTS;\n');

/* dialect/synonym groups used by the keyword retrieval path (plain JSON) */
const synonyms = JSON.parse(fs.readFileSync(RAG + '/synonyms.json', 'utf8'));
fs.writeFileSync(__dirname + '/../api/_lib/synonyms.js',
  '/* AUTO-GENERATED from knowledge-base/synonyms.json — run: npm run sync-seed. Do not edit by hand. */\nmodule.exports = ' + JSON.stringify(synonyms, null, 2) + ';\n');

console.log('seed.js regenerated — codes:', out.FAULT_CODES.length, 'workshops:', out.WORKSHOPS.length,
  '| knowledge:', knowledge.length, 'contacts:', Object.values(contacts).flat().length,
  '| synonym groups:', synonyms.length, '| common faults:', commonFaults.length);
