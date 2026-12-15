/* GET /api/specs — full technical specifications for the seeded vehicle (W245 B150).
   Static reference data mirrored from data.js SPECS; served through the gateway
   like every other endpoint. */
const seed = require('./_lib/seed');
const { guard, cors, json } = require('./_lib/http');

module.exports = async (req, res) => {
  if (cors(req, res)) return;
  if (!guard(req, res)) return;
  res.setHeader('X-Data-Mode', 'seed'); // static reference data, not served from the database
  if (req.method !== 'GET') return json(res, 405, { error: 'method_not_allowed' });
  json(res, 200, { item: seed.SPECS, mode: 'seed' });
};
