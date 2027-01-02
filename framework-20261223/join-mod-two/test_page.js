// Browser test of index.html (step 300). Agent-written, Jan 2, 2027 (Maldacena session). Run: node test_page.js [png]
const { chromium } = require('playwright'); const path = require('path');
(async () => {
  const b = await chromium.launch({ args: ['--no-sandbox'] }); const p = await b.newPage({ viewport: { width: 1000, height: 900 }, deviceScaleFactor: 1 });
  await p.goto('file://' + path.resolve(__dirname, 'index.html'));
  const t = async id => (await p.textContent(id)).trim(); const out = [], check = (n, ok) => { out.push((ok ? 'PASS ' : 'FAIL ') + n); if (!ok) process.exitCode = 1; };
  check('four kinds, whole numbers, still growing at 12', (await t('#ends')).startsWith('still growing'));
  await p.click('#mod2'); check('four kinds mod 2: 32 records, finite', (await t('#total')) === '32' && (await t('#ends')).includes('finite'));
  await p.selectOption('#pat', 'two kinds'); check('two kinds mod 2: 8 records (the cube)', (await t('#total')) === '8');
  await p.selectOption('#pat', 'six kinds (K33)'); check('six kinds mod 2: 96 records', (await t('#total')) === '96');
  if (process.argv[2]) await p.screenshot({ path: process.argv[2], fullPage: true });
  console.log(out.join('\n')); await b.close();
})();
