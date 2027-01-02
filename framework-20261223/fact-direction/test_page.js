// Browser test of index.html (step 308). Agent-written, Jan 2, 2027 (Maldacena session). Run: node test_page.js [png]
const { chromium } = require('playwright'); const path = require('path');
(async () => {
  const b = await chromium.launch({ args: ['--no-sandbox'] }); const p = await b.newPage({ viewport: { width: 1000, height: 700 }, deviceScaleFactor: 1 });
  await p.goto('file://' + path.resolve(__dirname, 'index.html'));
  const t = async id => (await p.textContent(id)).trim(); const out = [], check = (n, ok) => { out.push((ok ? 'PASS ' : 'FAIL ') + n); if (!ok) process.exitCode = 1; };
  check('(1, 2), a round of two: never comes back, world without end', (await t('#ord')) === 'never' && (await t('#size')) === 'without end');
  await p.fill('#v', '1'); check('(1, 1): order 4, 256 records', (await t('#ord')) === '4' && (await t('#size')) === '256');
  await p.fill('#u', '0'); check('(0, 1): order 2, 32 records (the Dyck graph)', (await t('#ord')) === '2' && (await t('#size')) === '32');
  await p.fill('#u', '3'); await p.fill('#v', '-3'); check('(3, -3): order 4', (await t('#ord')) === '4');
  if (process.argv[2]) await p.screenshot({ path: process.argv[2], fullPage: true });
  console.log(out.join('\n')); await b.close();
})();
