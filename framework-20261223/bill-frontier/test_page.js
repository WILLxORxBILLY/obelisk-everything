// Browser test of index.html (step 276). Agent-written, Jan 2, 2027 (Maldacena session). Run: node test_page.js [png]
const { chromium } = require('playwright'); const path = require('path');
(async () => {
  const b = await chromium.launch({ args: ['--no-sandbox'] }); const p = await b.newPage({ viewport: { width: 1000, height: 1200 }, deviceScaleFactor: 1 });
  await p.goto('file://' + path.resolve(__dirname, 'index.html'));
  const t = async id => (await p.textContent(id)).trim(); const out = [], check = (n, ok) => { out.push((ok ? 'PASS ' : 'FAIL ') + n); if (!ok) process.exitCode = 1; };
  const vals = await p.$$eval('#pick option', o => o.map(x => x.value)); const n = vals.length;
  let all = true;
  for (const v0 of vals) { await p.selectOption('#pick', v0); await p.click('#run'); const v = await t('#verdict'); if (!/agrees with the reading on (\d+) of \1 inputs/.test(v)) all = false; }
  check(`every one of the ${n} stored circuits agrees with its reading on every input, checked in the browser`, all && n > 0);
  const v8 = await p.$$eval('#pick option', o => o.find(x => x.textContent.includes('8 answers')).value);
  await p.selectOption('#pick', v8); check('comparings with 8 answers are listed', (await t('#info')).startsWith('8 answers'));
  check('no stored circuit has more products than turns', await p.evaluate(() => CERT.every(c => !c.circuit || c.circuit.length <= c.turns)));
  check('the two unsettled comparings are named', (await t('#open')).startsWith('Not settled (the search did not finish): 2 comparings'));
  const rows = await p.$$eval('#side tr.row', r => r.map(x => [...x.children].map(c => +c.textContent)));
  check('paid turns on one side: most products never above paid + floor(fixed/2), and never above the turns', rows.every(r => r[2] <= r[3] && r[2] <= r[0]));
  if (process.argv[2]) await p.screenshot({ path: process.argv[2], fullPage: true });
  console.log(out.join('\n')); await b.close();
})();
