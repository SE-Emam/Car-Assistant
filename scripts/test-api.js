/* Smoke tests for the API (seed mode, no Supabase needed): npm run test:api */
const BASE = process.env.API_BASE || 'http://localhost:3000';
const fails = [];
async function req(path, opts) {
  const r = await fetch(BASE + path, opts);
  return { status: r.status, headers: r.headers, body: await r.json().catch(() => ({})) };
}
(async () => {
  const t = (name, ok, extra) => { console.log((ok ? 'OK   ' : 'FAIL ') + name + (extra ? ` — ${extra}` : '')); if (!ok) fails.push(name); };

  const h = await req('/api/health');
  t('health 200 + mode', h.status === 200 && ['supabase', 'seed'].includes(h.body.mode), h.body.mode);

  const c = await req('/api/codes?q=glow%20plug');
  t('codes search "glow plug" = 5', c.status === 200 && c.body.count === 5, `got ${c.body.count}`);

  const cs = await req('/api/codes?severity=HIGH');
  t('codes severity filter HIGH', cs.status === 200 && cs.body.items.every(i => i.severity === 'HIGH'));

  const d = await req('/api/codes/P0300');
  t('detail P0300 + guide + dangerous', d.status === 200 && d.body.item.code === 'P0300' && !!d.body.item.guide && d.body.item.dangerous === true);

  const d2 = await req('/api/codes/XXXX');
  t('unknown code → 404', d2.status === 404);

  const w = await req('/api/workshops?lat=30.0444&lng=31.2357');
  const km = (w.body.items || []).map(i => i.distance_km);
  t('workshops sorted by haversine', w.status === 200 && km.length === 6 && km.every((x, i) => i === 0 || km[i - 1] <= x), km.join(','));

  const chat = await req('/api/chat', { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify({ message: 'Engine shakes at idle' }) });
  t('chat scripted → P0300 + cite', chat.status === 200 && chat.body.code === 'P0300' && !!chat.body.cite, chat.body.mode);

  const chat2 = await req('/api/chat', { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify({ message: 'xyzzy nonsense' }) });
  t('chat fallback without guessing', chat2.status === 200 && chat2.body.code === null && Array.isArray(chat2.body.excerpts) && chat2.body.excerpts.length === 0);

  const chatKnow = await req('/api/chat', { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify({ message: 'فيوز الكلاكس رقمه كام؟' }) });
  t('chat fallback displays retrieved knowledge excerpts', chatKnow.status === 200 && Array.isArray(chatKnow.body.excerpts) && chatKnow.body.excerpts.length === 1 && JSON.stringify(chatKnow.body.excerpts).includes('الكلاكس') && chatKnow.body.matched === false);

  const chatVague = await req('/api/chat', { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify({ message: 'المحرك يرتجّ في الوقوف' }) });
  t('chat fallback withholds weak excerpts', chatVague.status === 200 && Array.isArray(chatVague.body.excerpts) && chatVague.body.excerpts.length === 0);

  const job = await req('/api/image-jobs', { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify({ storage_path: 'dashboards/test.png' }) });
  t('image-jobs queued (seed) or auth required (live)', (job.status === 202 && job.body.status === 'queued') || job.status === 401, String(job.status));

  const r = await req('/api/health');
  t('rate limit headers/mode set', r.headers.get('x-data-mode') !== null);

  /* auth, vehicles, rag and ingest endpoints (seed mode expectations) */
  const ar = await req('/api/auth-register', { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify({ email: 'a@b.c', password: 'longenough1' }) });
  t('auth-register responds (503 seed / 201-202-400 live)', [503, 201, 202, 400].includes(ar.status), String(ar.status));

  const al = await req('/api/auth-login', { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify({ email: 'a@b.c', password: 'x' }) });
  t('auth-login responds (503 seed / 400-401 live)', [503, 400, 401].includes(al.status), String(al.status));

  const veh = await req('/api/vehicles');
  t('vehicles without token → 503 (no supabase)', [401, 503].includes(veh.status), String(veh.status));

  const rag = await req('/api/rag', { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify({ query: 'engine misfire at idle' }) });
  t('rag keyword fallback → P0300 chunk', rag.status === 200 && rag.body.mode === 'keyword' && JSON.stringify(rag.body.chunks).includes('P0300'), `${rag.body.count} chunks · ${rag.body.took_ms}ms`);
  t('rag chunk shape unchanged (no internal score)', rag.body.chunks.every(c => Object.keys(c).sort().join(',') === 'code,severity,similarity,text'));

  const ing = await req('/api/ingest', { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify({ dry_run: true }) });
  t('ingest dry-run counts chunks', ing.status === 200 && ing.body.dry_run === true && ing.body.chunk_count > 300,
    `${ing.body.chunk_count} chunks (${ing.body.guide_chunks} guides + ${ing.body.knowledge_chunks} knowledge)`);

  /* knowledge-base corpus expansion — 104-code codebook */
  const p0301 = await req('/api/codes/P0301');
  t('new code P0301 (expanded from range) found', p0301.status === 200 && p0301.body.item.code === 'P0301');
  const cvt = await req('/api/codes?q=' + encodeURIComponent('CVT'));
  t('CVT codes searchable', cvt.status === 200 && cvt.body.count > 0, `${cvt.body.count} hits`);
  const knowRag = await req('/api/rag', { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify({ query: 'فيوز مفتاح لمبة الفرامل' }) });
  t('rag Arabic fuse query → knowledge chunk', knowRag.status === 200 && JSON.stringify(knowRag.body.chunks).includes('فيوز'), `${knowRag.body.count} chunks`);

  const chatRag = await req('/api/chat', { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify({ message: 'Engine shakes at idle' }) });
  t('chat via RAG service → P0300 + cite', chatRag.status === 200 && chatRag.body.code === 'P0300' && !!chatRag.body.cite);

  /* specs card — W245 B150 reference data */
  const sp = await req('/api/specs');
  t('specs → B150 sheet (7 sections)', sp.status === 200 && sp.body.item.variant === 'B150' && sp.body.item.sections.length === 7, sp.body.item.sections.length + ' sections');

  console.log(fails.length ? `\n${fails.length} FAILED` : '\nALL API SMOKE TESTS PASSED');
  process.exit(fails.length ? 1 : 0);
})();
