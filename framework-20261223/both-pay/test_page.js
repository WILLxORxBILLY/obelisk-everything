// Browser test of index.html (step 284). Agent-written, Jan 2, 2027 (Maldacena session). Run: node test_page.js [png]
const { chromium } = require('playwright'); const path = require('path');
(async () => {
  const b = await chromium.launch({ args: ['--no-sandbox'] }); const p = await b.newPage({ viewport: { width: 1000, height: 1200 }, deviceScaleFactor: 1 });
  await p.goto('file://' + path.resolve(__dirname, 'index.html'));
  const t = async id => (await p.textContent(id)).trim(); const out = [], check = (n, ok) => { out.push((ok ? 'PASS ' : 'FAIL ') + n); if (!ok) process.exitCode = 1; };
  check('pure-chain table: seven rows', (await p.$$eval('#chains tr.row', r => r.length)) === 7);
  const settled = await p.evaluate(() => CERT.map((c, i) => c.circuit ? i : -1).filter(i => i >= 0));
  let all = true;
  for (const i of settled) { await p.selectOption('#pick', String(i)); await p.click('#run'); const v = await t('#verdict'); if (!/agrees with the reading on (\d+) of \1 patterns/.test(v)) all = false; }
  check(`every one of the ${settled.length} stored circuits agrees with its reading on every pattern, checked in the browser`, all && settled.length > 0);
  check('no stored circuit has more products than turns', await p.evaluate(() => CERT.every(c => !c.circuit || c.circuit.length <= c.turns)));
  check('the tally names the comparings not settled', (await t('#tally')).includes('not settled'));
  if (process.argv[2]) await p.screenshot({ path: process.argv[2], fullPage: true });
  console.log(out.join('\n')); await b.close();
})();
