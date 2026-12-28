const { chromium } = require('playwright'); const fs = require('fs'); const http = require('http'); const path = require('path');
const root = __dirname; const out = process.argv[2] || path.join(root, 'out'); const ships = (process.argv[3] || 'viper,hornet,raptor,ironside,sunlance').split(',');
fs.mkdirSync(out, { recursive: true });
const srv = http.createServer((q, r) => { const f = path.join(root, decodeURIComponent(q.url.split('?')[0])); if (!fs.existsSync(f)) { r.writeHead(404); return r.end(); }
  r.writeHead(200, { 'Content-Type': f.endsWith('.js') ? 'text/javascript' : 'text/html' }); fs.createReadStream(f).pipe(r); }).listen(8765, async () => {
  const b = await chromium.launch({ args: ['--use-gl=angle', '--use-angle=swiftshader', '--enable-unsafe-swiftshader', '--ignore-gpu-blocklist'] });
  const p = await b.newPage({ viewport: { width: 2048, height: 2048 } });
  p.on('console', m => console.log('page:', m.text())); p.on('pageerror', e => console.log('ERR', e.message));
  await p.goto('http://localhost:8765/web/index.html'); await p.waitForFunction('window.ready === true', null, { timeout: 60000 });
  for (const s of ships) { const t = Date.now(); const r = await p.evaluate(n => window.renderShip(n), s);
    for (const k of Object.keys(r)) fs.writeFileSync(path.join(out, `${s}.${k}.png`), Buffer.from(r[k].split(',')[1], 'base64'));
    console.log(s, 'done', (Date.now() - t) / 1000, 's'); }
  await b.close(); srv.close(); });
