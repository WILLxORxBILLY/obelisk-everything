// Browser test of index.html (step 260). Agent-written, Jan 1, 2027 (Maldacena session). Run: node test_page.js [png]
const { chromium } = require('playwright'); const path = require('path');
(async () => {
  const b = await chromium.launch({ args: ['--no-sandbox'] }); const p = await b.newPage({ viewport: { width: 1000, height: 900 }, deviceScaleFactor: 1 });
  await p.goto('file://' + path.resolve(__dirname, 'index.html'));
  const t = async id => (await p.textContent(id)).trim();
  const out = [], check = (name, ok) => { out.push((ok ? 'PASS ' : 'FAIL ') + name); if (!ok) process.exitCode = 1; };
  check('all 2500 programs shown, none above its bound', (await t('#count')) === '2500 programs shown; above their bound: 0.');
  await p.uncheck('#kB'); check('x once on each side: 700 programs, none above 2 turns', (await t('#count')) === '700 programs shown; above their bound: 0.');
  await p.check('#kB'); await p.uncheck('#kA'); check('both uses in one thing: 1800 programs, none above 4 turns - 1', (await t('#count')) === '1800 programs shown; above their bound: 0.');
  await p.check('#kA'); await p.hover('circle.pt >> nth=0'); check('hovering a point names its turns and products', (await t('#tip')).includes('turns,') && (await t('#tip')).includes('products'));
  const rows = await p.$$eval('table tr', r => r.length); check('status table: barrier, two bounds, world bound, open', rows === 6);
  if (process.argv[2]) await p.screenshot({ path: process.argv[2], fullPage: true });
  console.log(out.join('\n')); await b.close();
})();
