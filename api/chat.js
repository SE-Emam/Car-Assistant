/* POST /api/chat — Diagnosis Service with LLM Gateway.
   Contract: { message } → { reply, code?, severity?, cite, mode }
   When LLM_API_URL + LLM_API_KEY are set, the gateway calls the external free
   LLM API with retrieved context (source-cited). Otherwise the documented
   scripted W245 flow answers — same shape, so the frontend never changes. */
const seed = require('./_lib/seed');
const { retrieve } = require('./_lib/retrieve');
const { guard, cors, json, readBody, mode } = require('./_lib/http');
const ASSISTANT_INSTRUCTIONS = require('./_lib/assistant-instructions');

function ctxFromChunks(chunks) {
  /* map retrieved chunks back to the richest structured context */
  for (const chunk of chunks) {
    const code = chunk.metadata?.code;
    const c = code && seed.FAULT_CODES.find(x => x.code === code);
    if (c) return c;
  }
  return null;
}

async function callLLM(message, ctx, chunks, history) {
  const sys = ASSISTANT_INSTRUCTIONS;
  const context = ctx
    ? JSON.stringify({ code: ctx.code, name: ctx.name, severity: ctx.severity, causes: ctx.causes, guide: ctx.guide })
    : (chunks || []).map(c => c.chunk_text).filter(Boolean).join('\n---\n').slice(0, 4000);
  const user = `Repair context:\n${context}\n\nUser message: ${message}`;
  const ctrl = new AbortController();
  const timer = setTimeout(() => ctrl.abort(), 20_000);
  let r;
  try {
    r = await fetch(process.env.LLM_API_URL, {
    method: 'POST',
    signal: ctrl.signal,
    headers: { 'Content-Type': 'application/json', 'Authorization': `Bearer ${process.env.LLM_API_KEY}`, 'User-Agent': 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0 Safari/537.36' },
    body: JSON.stringify({
      model: process.env.LLM_MODEL || 'default',
      messages: [{ role: 'system', content: sys }, ...(history || []), { role: 'user', content: user }],
      temperature: 0.2, max_tokens: 400
    })
    });
  } finally { clearTimeout(timer); }
  if (!r.ok) throw new Error(`llm_status_${r.status}`);
  const data = await r.json();
  const text = data?.choices?.[0]?.message?.content || data?.content?.[0]?.text;
  if (!text) throw new Error('llm_empty');
  return text;
}

module.exports = async (req, res) => {
  if (cors(req, res)) return;
  if (!guard(req, res)) return;
  mode(res);
  if (req.method !== 'POST') return json(res, 405, { error: 'method_not_allowed' });

  const body = await readBody(req, res); if (!body) return;
  const { message, history: rawHistory } = body;
  const history = (Array.isArray(rawHistory) ? rawHistory : [])
    .filter(h => h && (h.role === 'user' || h.role === 'assistant') && typeof h.content === 'string')
    .slice(-10)
    .map(h => ({ role: h.role, content: h.content.slice(0, 1000) }));
  if (!message || typeof message !== 'string' || message.trim().length < 2 || message.length > 1000)
    return json(res, 400, { error: 'invalid_message', message: 'Message must be 2-1000 characters.' });

  const retrieval = await retrieve(message);
  const ctx = ctxFromChunks(retrieval.chunks);

  /* LLM Gateway: external free LLM API when configured */
  if (process.env.LLM_API_URL && process.env.LLM_API_KEY) {
    try {
      const reply = await callLLM(message, ctx, retrieval.chunks, history);
      return json(res, 200, {
        reply, code: ctx?.code || null, severity: ctx?.severity || null, dangerous: !!ctx?.dangerous,
        cite: ctx?.guide ? ctx.guide.source : 'W245 knowledge base', mode: 'llm'
      });
    } catch (e) {
      console.error('[chat] LLM gateway failed, falling back to scripted flow:', e.message);
    }
  }

  /* scripted fallback (documented W245 patterns) */
  const rule = seed.CHAT_SCRIPT.rules.find(r => r.match.test(message));
  if (rule) {
    const c = seed.FAULT_CODES.find(x => x.code === rule.code);
    return json(res, 200, {
      reply: rule.reply, code: rule.code || null, severity: c ? c.severity : null,
      dangerous: c ? c.dangerous : false, cite: rule.cite, mode: 'scripted'
    });
  }
  json(res, 200, { reply: seed.CHAT_SCRIPT.fallback, code: null, severity: null, dangerous: false, cite: null, mode: 'scripted' });
};
