/* Retrieval service — shared by /api/rag and /api/chat.
   Path 1 (live): free embedding API → pgvector match_chunks() RPC.
   Path 2 (fallback): keyword scoring over the bundled W245 corpus. */
const seed = require('./seed');
const knowledge = require('./knowledge');
const SYNONYMS = require('./synonyms');
const { getSupabase } = require('./db');

/* provider-agnostic free embedding API (EMBEDDING_API_URL + EMBEDDING_API_KEY) */
async function embed(text) {
  const url = process.env.EMBEDDING_API_URL, key = process.env.EMBEDDING_API_KEY;
  if (!url || !key) return null;
  const r = await fetch(url, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json', Authorization: `Bearer ${key}` },
    body: JSON.stringify({ input: [text], model: process.env.EMBEDDING_MODEL || 'default' }),
    signal: AbortSignal.timeout(10000)
  });
  if (!r.ok) throw new Error('embed_status_' + r.status);
  const d = await r.json();
  const v = d?.data?.[0]?.embedding;
  if (!Array.isArray(v) || v.length !== 768) throw new Error('embed_dim_' + (v ? v.length : 'none') + '_expected_768');
  return v;
}

/* ---------- text normalisation ----------
   Arabic is written with several interchangeable letters and optional marks, and users
   type it the way they speak it. Both the query and the corpus go through the same
   normalisation so that خبطة / خبطه / خَبْطة, مؤخرة / مؤخره, العفشة / عفشة meet. */
const AR_MARKS = /[\u064B-\u0652\u0670\u0640]/g;          /* harakat + tatweel */
const AR_DIGITS = /[\u0660-\u0669]/g;                      /* ٠-٩ */
const NON_WORD = /[^\p{L}\p{N}]+/gu;

/* words that carry no retrieval signal: question scaffolding, and the model name
   itself, which every entry mentions */
const STOP = new Set(('من في علي على عن الي إلى اللي انا انت هو هي احنا مع كان كانت يكون ' +
  'بقي بس كده ده دي دا مش ما لا لو او و ثم عند عندي عندك فيه فيها عشان علشان ' +
  'ليه ازاي ايه ايش امتي فين كمان جدا اوي برضه تاني حاجه حاجة عايز عاوز محتاج ممكن ياريت ' +
  'عربيه عربية سيارة سياره ' +
  'عربيتي العربية ال w245 مرسيدس بنز ' +
  'in on at the of is are was were to for and or a an with my car when what how why ' +
  'does do it this that there i you we they me not no will would can cannot could any all ' +
  'just very too also only').split(' ').filter(Boolean));

function normalize(text) {
  return String(text == null ? '' : text)
    .toLowerCase()
    .replace(AR_MARKS, '')
    .replace(AR_DIGITS, d => String(d.charCodeAt(0) - 0x0660))
    .replace(/[أإآٱ]/g, 'ا')
    .replace(/ى/g, 'ي')
    .replace(/ؤ/g, 'و')
    .replace(/ئ/g, 'ي')
    .replace(/ة/g, 'ه')
    .replace(NON_WORD, ' ')
    .trim();
}

/* definite article and the common preposition+article prefixes; nothing else is cut,
   so distinct words never collapse into each other */
function stem(token) {
  if (!/[\u0600-\u06FF]/.test(token)) {
    /* plain English plural: bumps → bump */
    if (token.length > 4 && /[a-z]s$/.test(token)) return token.slice(0, -1);
    return token;
  }
  if (token.length > 4 && token.startsWith('وال')) return token.slice(3);
  if (token.length > 4 && /^(بال|كال|فال)/.test(token)) return token.slice(3);
  if (token.length > 4 && token.startsWith('لل')) return token.slice(2);
  if (token.length > 3 && token.startsWith('ال')) return token.slice(2);
  return token;
}

function tokenize(text) {
  const out = [];
  for (const raw of normalize(text).split(' ')) {
    if (!raw || raw.length < 2 || STOP.has(raw)) continue;
    const t = stem(raw);
    if (t.length < 2 || STOP.has(t)) continue;
    out.push(t);
  }
  return out;
}

/* ---------- dialect / synonym layer ----------
   knowledge-base/synonyms.json groups the words users actually type (خبطة، دبدبة،
   تقطيع، العربية بتسخن) with the wording the corpus uses and with English. */
const { SYNONYM_INDEX, SYNONYM_PHRASES } = (() => {
  const index = new Map();
  const phrases = new Map();
  for (const group of SYNONYMS) {
    const singles = new Set();
    const multi = [];
    for (const entry of group) {
      const tokens = tokenize(entry);
      if (!tokens.length) continue;
      if (tokens.length === 1) singles.add(tokens[0]);
      else multi.push({ text: normalize(entry), tokens });
    }
    /* a single word only meets other single words, so "belt" in a seat-belt question
       cannot pull in every entry that mentions a belt */
    for (const t of singles) {
      if (!index.has(t)) index.set(t, new Set());
      for (const u of singles) index.get(t).add(u);
    }
    /* a whole phrase typed by the user brings in the rest of its group */
    for (const phrase of multi) {
      const set = new Set([...phrase.tokens, ...singles]);
      const prev = phrases.get(phrase.text);
      phrases.set(phrase.text, prev ? new Set([...prev, ...set]) : set);
    }
  }
  return { SYNONYM_INDEX: index, SYNONYM_PHRASES: phrases };
})();

const EXPANDED_WEIGHT = 0.6;

function queryTerms(query) {
  const terms = new Map();
  for (const t of tokenize(query)) if (!terms.has(t)) terms.set(t, 1);
  for (const t of [...terms.keys()]) {
    const group = SYNONYM_INDEX.get(t);
    if (!group) continue;
    for (const u of group) if (!terms.has(u)) terms.set(u, EXPANDED_WEIGHT);
  }
  const padded = ' ' + normalize(query) + ' ';
  for (const [phrase, group] of SYNONYM_PHRASES) {
    if (!padded.includes(' ' + phrase + ' ') && !padded.includes(phrase)) continue;
    for (const u of group) if (!terms.has(u)) terms.set(u, EXPANDED_WEIGHT);
  }
  return terms;
}

/* ---------- corpus index ----------
   One entry per fault code and per knowledge item. A term scores by the best field it
   appears in, weighted by how rare it is across the corpus (idf). */
const FIELDS = {
  code: 3.0, name: 2.0, symptoms: 1.6, causes: 1.4, steps: 0.8,
  q: 2.2, variants: 2.0, aliases: 2.4, category: 1.0, answer: 0.7
};

let INDEX = null;
function buildIndex() {
  const entries = [];

  for (const c of seed.FAULT_CODES) {
    const terms = new Map();
    const add = (weight, text) => {
      for (const t of tokenize(text)) if (!terms.has(t) || terms.get(t) < weight) terms.set(t, weight);
    };
    add(FIELDS.code, c.code);
    add(FIELDS.name, `${c.name} ${c.system}`);
    add(FIELDS.symptoms, c.symptoms.join(' '));
    add(FIELDS.causes, c.causes.join(' '));
    if (c.guide) add(FIELDS.steps, c.guide.steps.join(' '));
    entries.push({
      kind: 'code', item: c, terms,
      phrases: [c.code, c.name, ...(c.symptoms || [])]
    });
  }

  for (const item of knowledge) {
    const terms = new Map();
    const add = (weight, text) => {
      for (const t of tokenize(text)) if (!terms.has(t) || terms.get(t) < weight) terms.set(t, weight);
    };
    add(FIELDS.q, item.q);
    add(FIELDS.variants, (item.q_variants || []).join(' '));
    add(FIELDS.aliases, (item.aliases || []).join(' '));
    add(FIELDS.category, item.category);
    add(FIELDS.answer, item.a);
    entries.push({
      kind: 'knowledge', item, terms,
      phrases: [item.q, ...(item.q_variants || []), ...(item.aliases || [])]
    });
  }

  const df = new Map();
  for (const e of entries) for (const t of e.terms.keys()) df.set(t, (df.get(t) || 0) + 1);
  const total = entries.length;
  const idf = t => Math.log(1 + total / (1 + (df.get(t) || 0)));

  for (const e of entries) {
    e.phrases = e.phrases
      .map(p => normalize(p))
      .filter(p => p && p.length > 3 && p.split(' ').length > 1);
    e.idf = idf;
  }

  return { entries, idf };
}

function index() {
  if (!INDEX) INDEX = buildIndex();
  return INDEX;
}

/* score one entry against the expanded query terms.
   Each term contributes how rare it is (idf) times the best field it appears in, and the
   total is divided by what a perfect answer could have scored, so a question that only
   grazes one common word cannot outrank one that covers what the user typed. */
function scoreEntry(entry, terms, denominator, normalizedQuery) {
  let sum = 0;
  const fromAnswer = [];
  for (const [t, weight] of terms) {
    const field = entry.terms.get(t);
    if (!field) continue;
    const contribution = weight * field * entry.idf(t);
    /* a long answer mentions many things; only its three strongest terms count, so a
       checklist cannot outrank the entry whose question is the question being asked */
    if (field === FIELDS.answer) fromAnswer.push(contribution);
    else sum += contribution;
  }
  fromAnswer.sort((a, b) => b - a);
  for (const c of fromAnswer.slice(0, 3)) sum += c;
  if (sum === 0) return 0;

  /* a phrase typed the way the entry words it is worth more than loose words */
  for (const phrase of entry.phrases) {
    if (phrase.length > 5 && normalizedQuery.includes(phrase)) {
      sum += (3 + phrase.split(' ').length) * (entry.idf(phrase.split(' ')[0]) || 1);
      break;
    }
  }

  return denominator > 0 ? sum / denominator : 0;
}

/* ---------- chunk shapes ---------- */
function codeChunk(c, score) {
  return {
    score,
    chunk: {
      guide_id: null,
      chunk_text: `${c.code} — ${c.name} (${c.system}). Symptoms: ${c.symptoms.join('; ')}. ` +
        `Causes: ${c.causes.join('; ')}. Fix: ${(c.guide ? c.guide.steps.join(' ') : '')}`,
      metadata: { code: c.code, severity: c.severity, make: 'mercedes-benz', model_scope: 'W245', type: 'fault_code' },
      similarity: null
    }
  };
}

function knowledgeChunk(item, score) {
  return {
    score,
    chunk: {
      guide_id: null,
      chunk_text: `${item.q} — ${item.a}`,
      metadata: {
        id: item.id, category: item.category, make: 'mercedes-benz', model_scope: 'W245',
        type: 'knowledge', severity: item.severity || null,
        code: (item.fault_codes || [])[0] || null
      },
      similarity: null
    }
  };
}

/* relative floor: keep the best match and anything close to it, drop the tail of
   near-zero rows that used to arrive as context for the assistant */
const RELATIVE_FLOOR = 0.5;
const MIN_SCORE = 0.27;

async function retrieve(query, { modelScope = 'W245', k = 5 } = {}) {
  const sb = getSupabase();
  if (sb) {
    try {
      const vector = await embed(query);
      if (vector) {
        const { data, error } = await sb.rpc('match_chunks',
          { query_embedding: vector, match_count: k, p_model_scope: modelScope });
        if (!error && data?.length)
          return { mode: 'pgvector', chunks: data };
      }
    } catch (e) {
      console.error('[retrieve] pgvector path failed → keyword fallback:', e.message);
    }
  }

  /* keyword fallback — Arabic and English symptom wording both land on the documented
     entries. Returns an empty list rather than unrelated rows when nothing matches. */
  const terms = queryTerms(query);
  if (!terms.size) return { mode: 'keyword', chunks: [] };

  const normalizedQuery = ' ' + normalize(query) + ' ';
  const { entries, idf } = index();

  /* what a perfect answer could score for this question */
  let denominator = 0;
  for (const [t, weight] of terms) denominator += weight * idf(t);

  const scored = [];
  for (const entry of entries) {
    const s = scoreEntry(entry, terms, denominator, normalizedQuery);
    if (s > 0) scored.push({ entry, s });
  }
  if (!scored.length) return { mode: 'keyword', chunks: [] };

  scored.sort((a, b) => b.s - a.s);
  const best = scored[0].s;
  const floor = Math.max(MIN_SCORE, best * RELATIVE_FLOOR);
  if (process.env.RETRIEVE_DEBUG)
    console.error('[retrieve]', JSON.stringify({ q: query, terms: [...terms], best, floor,
      top: scored.slice(0, 6).map(x => [x.entry.item.id || x.entry.item.code, +x.s.toFixed(3)]) }));

  const chunks = scored
    .filter(x => x.s >= floor)
    .slice(0, k)
    .map(({ entry, s }) => entry.kind === 'code'
      ? codeChunk(entry.item, s)
      : knowledgeChunk(entry.item, s))
    /* the score travels with the chunk so a caller can gate what it shows */
    .map(x => { x.chunk.score = x.score; return x.chunk; });

  return { mode: 'keyword', chunks };
}

module.exports = { retrieve, embed, tokenize, queryTerms };
