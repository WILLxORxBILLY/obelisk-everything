// Browser test of index.html (step 264). Agent-written, Jan 1, 2027 (Maldacena session). Run: node test_page.js [png]
const { chromium } = require('playwright'); const path = require('path');
(async () => {
  const b = await chromium.launch({ args: ['--no-sandbox'] }); const p = await b.newPage({ viewport: { width: 1000, height: 900 }, deviceScaleFactor: 1 });
  await p.goto('file://' + path.resolve(__dirname, 'index.html'));
  const t = async id => (await p.textContent(id)).trim();
  const out = [], check = (name, ok) => { out.push((ok ? 'PASS ' : 'FAIL ') + name); if (!ok) process.exitCode = 1; };
  const c0 = await t('#count'); check('all programs shown, none above its bound, products at most 1.5 uses x turns', c0.includes('above their bound: 0') && parseFloat(c0.split(': ').pop()) <= 1.5);
  await p.selectOption('#u', '10'); const c10 = await t('#count'); check('ten uses: none above the bound', c10.includes('above their bound: 0') && !c10.startsWith('0 programs'));
  await p.selectOption('#u', 'all'); await p.uncheck('#kA'); check('adversarial shapes only: none above the bound', (await t('#count')).includes('above their bound: 0'));
  await p.check('#kA'); await p.hover('circle.pt >> nth=0'); check('hovering a point names uses, turns and products', (await t('#tip')).includes('uses,') && (await t('#tip')).includes('products'));
  const rows = await p.$$eval('table tr', r => r.length); check('status table: five claims', rows === 6);
  if (process.argv[2]) await p.screenshot({ path: process.argv[2], fullPage: true });
  console.log(out.join('\n')); await b.close();
})();
