/* POST /api/image-jobs — Image Analysis intake.
   Body: { storage_path, vehicle_id? } (user is taken from the bearer token)
   Live: inserts into Supabase `image_jobs` (worker claims via claim_next_image_job()).
   Fallback: returns a mock queued job so the demo pipeline stays testable. */
const { getSupabase, isLive } = require('./_lib/db');
const { guard, cors, json, readBody, mode } = require('./_lib/http');
const { verify } = require('./_lib/auth');

module.exports = async (req, res) => {
  if (cors(req, res)) return;
  if (!guard(req, res)) return;
  mode(res);
  if (req.method !== 'POST') return json(res, 405, { error: 'method_not_allowed' });

  const body = await readBody(req, res); if (!body) return;
  const { storage_path, vehicle_id = null } = body;
  if (!storage_path || typeof storage_path !== 'string' || storage_path.length > 500)
    return json(res, 400, { error: 'missing_storage_path' });

  if (isLive()) {
    const v = await verify(req);
    if (v.error) return json(res, v.error.status, v.error.body);
    const user_id = v.user.id;
    if (vehicle_id !== null) {
      if (typeof vehicle_id !== 'string')
        return json(res, 400, { error: 'invalid_vehicle', message: 'vehicle_id must be a vehicle id owned by the user.' });
      const { data: veh, error: vehErr } = await getSupabase().from('vehicles')
        .select('id').eq('id', vehicle_id).eq('owner_id', user_id).maybeSingle();
      if (vehErr) return json(res, 502, { error: 'db_error', message: vehErr.message });
      if (!veh) return json(res, 400, { error: 'invalid_vehicle', message: 'vehicle_id must be a vehicle id owned by the user.' });
    }
    const { data, error } = await getSupabase()
      .from('image_jobs')
      .insert({ storage_path, user_id, vehicle_id, status: 'queued' })
      .select('id,status,created_at')
      .single();
    if (error) return json(res, 502, { error: 'db_error', message: error.message });
    return json(res, 202, { ...data, mode: 'supabase' });
  }

  json(res, 202, {
    id: 'demo-' + Date.now().toString(36), status: 'queued',
    created_at: new Date().toISOString(), mode: 'seed'
  });
};
