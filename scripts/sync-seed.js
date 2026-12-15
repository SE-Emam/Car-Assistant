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

/* dialect/synonym groups used by the keyword retrieval path (plain JSON) */
const synonyms = JSON.parse(fs.readFileSync(RAG + '/synonyms.json', 'utf8'));
fs.writeFileSync(__dirname + '/../api/_lib/synonyms.js',
  '/* AUTO-GENERATED from knowledge-base/synonyms.json — run: npm run sync-seed. Do not edit by hand. */\nmodule.exports = ' + JSON.stringify(synonyms, null, 2) + ';\n');

console.log('seed.js regenerated — codes:', out.FAULT_CODES.length, 'workshops:', out.WORKSHOPS.length,
  '| knowledge:', knowledge.length, 'contacts:', Object.values(contacts).flat().length,
  '| synonym groups:', synonyms.length);
