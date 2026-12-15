/* POST /api/rag {query} — RAG Service.
   pgvector retrieval when embeddings+Supabase are configured; documented
   keyword fallback otherwise. Response always carries its retrieval mode. */
const { retrieve } = require('./_lib/retrieve');
const { guard, cors, json, readBody, mode } = require('./_lib/http');

module.exports = async (req, res) => {
  if (cors(req, res)) return;
  if (!guard(req, res)) return;
  mode(res);
  if (req.method !== 'POST') return json(res, 405, { error: 'method_not_allowed' });

  const body = await readBody(req, res); if (!body) return;
  const { query, model_scope } = body;
  if (!query || typeof query !== 'string' || query.trim().length < 2 || query.length > 1000)
    return json(res, 400, { error: 'invalid_query', message: 'Query must be 2-1000 characters.' });

  const started = Date.now();
  const { mode: retrievalMode, chunks } = await retrieve(query, { modelScope: model_scope || 'W245' });

  json(res, 200, {
    mode: retrievalMode,
    chunks: chunks.map(c => ({
      code: c.metadata?.code || null,
      severity: c.metadata?.severity || null,
      text: c.chunk_text,
      similarity: c.similarity
    })),
    count: chunks.length,
    took_ms: Date.now() - started
  });
};
