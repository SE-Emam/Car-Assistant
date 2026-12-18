/* Fallback chat tests — the model is unavailable (npm run test:fallback).
   No server, no Supabase, no network: the LLM call is stubbed to fail, so the
   scripted fallback runs and the knowledge excerpts it shows are checked end to
   end, including which entries must NOT appear. */
const { PassThrough } = require('stream');
const seed = require('../api/_lib/seed');
const knowledge = require('../api/_lib/knowledge');
const fails = [];
const t = (name, ok, extra) => { console.log((ok ? 'OK  ' : 'FAIL ') + name + (extra ? ` — ${extra}` : '')); if (!ok) fails.push(name); };
function call(message) {
  const handler = require('../api/chat'), req = new PassThrough();
  req.method = 'POST'; req.headers = { 'content-type': 'application/json', 'x-forwarded-for': '127.0.0.1' }; req.socket = { remoteAddress: '127.0.0.1' };
  const res = { statusCode: 0, headers: {} }; res.setHeader = (k,v) => { res.headers[k.toLowerCase()] = v; };
  let settle; const done = new Promise(resolve => { settle = resolve; });
  res.end = chunk => { res.body = chunk ? JSON.parse(chunk) : null; settle(); };
  Promise.resolve(handler(req,res)).catch(e => { res.body = { error:'threw', message:e.message }; settle(); });
  req.end(JSON.stringify({ message })); return done.then(() => res);
}
const llmDown = async () => { throw new Error('llm_unreachable'); };
const llmUp = async () => ({ ok:true, json:async () => ({ choices:[{ message:{ content:'Grounded answer from the retrieved context.' } }] }) });
const texts = body => (body.excerpts || []).map(e => e.text).join('\n');
(async () => {
  process.env.LLM_API_URL='https://llm.invalid/v1/chat/completions'; process.env.LLM_API_KEY='test-key'; global.fetch=llmDown;
  const a=await call('فيوز الكلاكس رقمه كام؟');
  t('fallback 200 + scripted mode',a.statusCode===200&&a.body.mode==='scripted',a.body.mode);
  t('no scripted pattern → matched false',a.body.matched===false);
  t('one exact entry shown',(a.body.excerpts||[]).length===1,`${(a.body.excerpts||[]).length} excerpts`);
  const stored=knowledge.find(k=>(k.a||'').includes('الكلاكس'));
  t('excerpt text is verbatim from knowledge.json',!!stored&&texts(a.body)===`${stored.q} — ${stored.a}`);
  t('excerpt items keep {code, severity, text} only',(a.body.excerpts||[]).every(e=>Object.keys(e).sort().join(',')==='code,severity,text'));
  t('retrieval mode reported',a.body.retrieval==='keyword',a.body.retrieval);
  t('refusal text itself unchanged',a.body.reply===seed.CHAT_SCRIPT.fallback&&a.body.code===null);
  const vague=await call('المحرك يرتجّ في الوقوف');
  t('vague question shows no weak entries',(vague.body.excerpts||[]).length===0,texts(vague.body).slice(0,60));
  t('vague question keeps the documented reply',vague.body.reply===seed.CHAT_SCRIPT.fallback&&vague.body.matched===false);
  const heat=await call('العربية بتسخن');
  t('overheating shows relevant entries',(heat.body.excerpts||[]).length>0,`${(heat.body.excerpts||[]).length}`);
  t('overheating shows no oil-change entry',!/زيت محرك|تغيير الزيت/.test(texts(heat.body)));
  t('overheating entries are coolant entries',/قربة|ثرموستات|حرارة/.test(texts(heat.body)));
  const c=await call('Engine shakes at idle');
  t('rule match unchanged (P0300 + cite)',c.body.code==='P0300'&&!!c.body.cite&&c.body.matched===true,c.body.cite);
  t('rule match shows the code entry',(c.body.excerpts||[]).length>0&&texts(c.body).includes('P0300'));
  t('rule match keeps its own reply text',c.body.reply===seed.CHAT_SCRIPT.rules.find(r=>r.match.test('Engine shakes at idle')).reply);
  const b=await call('xyzzy nonsense');
  t('no-row fallback keeps the documented reply',b.body.reply===seed.CHAT_SCRIPT.fallback);
  t('no-row fallback has no excerpts',(b.body.excerpts||[]).length===0);
  t('no-row fallback keeps code null',b.body.code===null&&b.body.severity===null);
  const py=await call('اكتبلي كود بايثون يحسب الضريبة');
  t('out-of-scope question shows no entries',(py.body.excerpts||[]).length===0,texts(py.body).slice(0,60));
  global.fetch=llmUp; const d=await call('Engine shakes at idle');
  t('llm path unchanged',d.body.mode==='llm'&&d.body.reply==='Grounded answer from the retrieved context.');
  t('llm path carries no excerpts',d.body.excerpts===undefined);
  const keys=['reply','code','severity','dangerous','cite','mode'];
  t('fallback responses keep the documented keys',[a,b,c,vague,heat].every(r=>keys.every(k=>Object.prototype.hasOwnProperty.call(r.body,k))));
  console.log(fails.length?`\n${fails.length} FAILED`:'\nALL FALLBACK TESTS PASSED'); process.exit(fails.length?1:0);
})();
