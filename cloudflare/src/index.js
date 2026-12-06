// Serves the static site, plus a tiny visit counter at /api/views.
//   GET  /api/views -> {"views": n}
//   POST /api/views -> counts one visit, returns the new total
// The page POSTs once per browser session, so refreshes don't add up.
const json = (body, status = 200) =>
  new Response(JSON.stringify(body), {
    status,
    headers: { 'content-type': 'application/json', 'cache-control': 'no-store' },
  });

export default {
  async fetch(request, env) {
    const { pathname } = new URL(request.url);
    if (pathname !== '/api/views') return env.ASSETS.fetch(request);

    try {
      if (request.method === 'POST') {
        const row = await env.VIEWS.prepare('UPDATE views SET n = n + 1 WHERE id = 1 RETURNING n').first();
        return json({ views: row.n });
      }
      if (request.method === 'GET') {
        const row = await env.VIEWS.prepare('SELECT n FROM views WHERE id = 1').first();
        return json({ views: row.n });
      }
      return json({ error: 'method not allowed' }, 405);
    } catch (err) {
      console.error('views counter failed', err);
      return json({ error: 'counter unavailable' }, 503);
    }
  },
};
