// Browser test of index.html (step 268). Agent-written, Jan 1, 2027 (Maldacena session). Run: node test_page.js [png]
const { chromium } = require('playwright'); const path = require('path');
(async () => {
  const b = await chromium.launch({ args: ['--no-sandbox'] }); const p = await b.newPage({ viewport: { width: 1000, height: 1100 }, deviceScaleFactor: 1 });
  await p.goto('file://' + path.resolve(__dirname, 'index.html'));
  const t = async id => (await p.textContent(id)).trim(); const out = [], check = (n, ok) => { out.push((ok ? 'PASS ' : 'FAIL ') + n); if (!ok) process.exitCode = 1; };
  check('ledger: eight open lines', (await p.$$eval('#ledger tr.row', r => r.length)) === 8);
  await p.check('#onlyOpen'); check('not settled: two lines (the factor 1 beyond six answers, a linear bound)', (await p.$$eval('#ledger tr.row', r => r.length)) === 2); await p.uncheck('#onlyOpen');
  const r0 = await t('#rel'), c0 = await t('#cmp'); await p.click('#s3'); const r1 = await t('#rel'), c1 = await t('#cmp');
  check('same thing made: comparisons mixed (0110) and unchanged by the signs', c0 === '0110' && c1 === '0110');
  check('flipping one sign flips the relation, and a relation always holds', r0 !== r1 && [r0, r1].every(x => x === 'commute' || x === 'anticommute'));
  await p.click('#s0'); check('flipping a second sign flips it back', (await t('#rel')) === r0);
  check('three pairs and two links: spread 4 at round end 3', (await t('#sum')).includes('spread of least bills at one round end: 4 (round end 3)'));
  await p.selectOption('#world', 'one pair'); check('one pair: least bill = round end', (await t('#sum')).includes(': 0 ('));
  if (process.argv[2]) await p.screenshot({ path: process.argv[2], fullPage: true });
  console.log(out.join('\n')); await b.close();
})();
