/* Retrieval check — runs the keyword retrieval path (no Supabase, no embedding API)
   against knowledge-base/eval/symptom-queries.json and reports whether each owner
   question reaches its documented entry. Questions are split into those whose answer is
   tied to a fault code and those that describe a symptom with no code at all.
   Run: npm run test:rag                                                     */
const { retrieve } = require('../api/_lib/retrieve');
const knowledge = require('../api/_lib/knowledge');
const set = require('../knowledge-base/eval/symptom-queries.json');

const K = 5;
const byId = new Map(knowledge.map(item => [item.id, item]));

/* a question counts as code-backed when the entry it should reach carries fault codes */
function isCodeBacked(item) {
  return item.expect.some(id => {
    const entry = byId.get(id);
    return entry && (entry.fault_codes || []).length > 0;
  });
}

function idsOf(chunks) {
  return chunks.map(c => c.metadata?.id || c.metadata?.code || null).filter(Boolean);
}

async function run(queries) {
  const rows = [];
  for (const item of queries) {
    const { chunks, mode } = await retrieve(item.q, { k: K });
    if (mode !== 'keyword') throw new Error('expected the keyword path, got ' + mode);
    const ids = idsOf(chunks);
    const rank = ids.findIndex(id => item.expect.includes(id));
    rows.push({ q: item.q, rank, ids, expect: item.expect });
  }
  return rows;
}

function summarise(label, rows) {
  const n = rows.length;
  const at = k => rows.filter(r => r.rank > -1 && r.rank < k).length;
  const mrr = rows.reduce((s, r) => s + (r.rank > -1 ? 1 / (r.rank + 1) : 0), 0) / n;
  const pct = v => (100 * v / n).toFixed(1) + '%';
  console.log(`${label}: ${n} questions`);
  console.log(`  hit@1 ${at(1)} (${pct(at(1))})   hit@3 ${at(3)} (${pct(at(3))})   hit@${K} ${at(K)} (${pct(at(K))})   MRR ${mrr.toFixed(3)}`);
  return { n, hit5: at(K), misses: rows.filter(r => r.rank < 0) };
}

async function main() {
  const code = set.queries.filter(isCodeBacked);
  const symptom = set.queries.filter(q => !isCodeBacked(q));

  const all = await run(set.queries);
  const codeRows = all.filter((r, i) => code.includes(set.queries[i]));
  const symptomRows = all.filter((r, i) => symptom.includes(set.queries[i]));

  const a = summarise('all questions', all);
  const c = summarise('code-backed questions', codeRows);
  const s = summarise('symptom questions with no fault code', symptomRows);

  const misses = a.misses;
  if (misses.length) {
    console.log('\nmisses:');
    for (const m of misses) {
      console.log(`  ${m.q}`);
      console.log(`    expected one of: ${m.expect.join(', ')}`);
      console.log(`    returned: ${m.ids.join(', ') || '(nothing)'}`);
    }
  }

  let quiet = 0;
  const leaks = [];
  for (const q of set.out_of_scope) {
    const { chunks } = await retrieve(q, { k: K });
    if (!chunks.length) quiet++;
    else leaks.push({ q, got: idsOf(chunks) });
  }
  console.log(`\nout-of-scope questions answered with no context: ${quiet}/${set.out_of_scope.length}`);
  for (const l of leaks) console.log(`  ${l.q} → ${l.got.join(', ')}`);

  const floor = 0.9;
  if (a.hit5 / a.n < floor || s.hit5 / s.n < floor) {
    console.error(`\nhit@${K} below ${(floor * 100).toFixed(0)}%`);
    process.exit(1);
  }
}

main().catch(e => { console.error(e); process.exit(1); });
