// Browser test of index.html (step 296). Agent-written, Jan 2, 2027 (Maldacena session). Run: node test_page.js [png]
const { chromium } = require('playwright'); const path = require('path');
(async () => {
  const b = await chromium.launch({ args: ['--no-sandbox'] }); const p = await b.newPage({ viewport: { width: 1000, height: 900 }, deviceScaleFactor: 1 });
  await p.goto('file://' + path.resolve(__dirname, 'index.html'));
  const t = async id => (await p.textContent(id)).trim(); const out = [], check = (n, ok) => { out.push((ok ? 'PASS ' : 'FAIL ') + n); if (!ok) process.exitCode = 1; };
  const opts = await p.$$eval('#pick option', os => os.map(o => ({ v: o.value, t: o.textContent })));
  let all = true;
  for (const o of opts) { await p.selectOption('#pick', o.v); await p.click('#all'); if ((await t('#allres')) !== '128 of 128 agree') all = false; }
  check(`every settled comparing (${opts.length}) runs to its reading on all 128 patterns`, all && opts.length > 0);
  const half = opts.find(o => o.t.includes('296 half-linear'));
  check('the page lists the circuits of step 296', !!half);
  await p.selectOption('#pick', half.v); await p.click('button:has-text("x3 =")'); check('after turning x3 the circuit still agrees', (await t('#agree')) === 'agree');
  check('at most 7 products', (await t('#info')) === '7 products' || (await t('#info')).match(/^[1-7] products$/) !== null);
  if (process.argv[2]) await p.screenshot({ path: process.argv[2], fullPage: true });
  console.log(out.join('\n')); await b.close();
})();
