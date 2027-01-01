// Browser test of index.html (step 240). Agent-written, Jan 1, 2027 (Maldacena session). Run: node test_page.js [png]
const { chromium } = require('playwright'); const path = require('path');
(async () => {
  const b = await chromium.launch({ args: ['--no-sandbox'] }); const p = await b.newPage({ viewport: { width: 1000, height: 1000 }, deviceScaleFactor: 1 });
  await p.goto('file://' + path.resolve(__dirname, 'index.html'));
  const t = async id => (await p.textContent(id)).trim();
  const out = [], check = (name, ok) => { out.push((ok ? 'PASS ' : 'FAIL ') + name); if (!ok) process.exitCode = 1; };
  check('x alone: 1 act, no product, the formula agrees', (await t('#acts')) === '1' && (await t('#products')) === '0' && (await t('#agree')).endsWith('yes.'));
  await p.click('#chain');
  check('the chain of 4 acts: 3 products, degree 4, the bound is met', (await t('#products')) === '3' && (await t('#degree')) === '4' && (await t('#verdict')).includes('the bound is met') && (await t('#agree')).endsWith('yes.'));
  await p.selectOption('#sigma', '1'); await p.click('#addby');
  check('a turn by a fixed thing added: 5 acts, still 3 products', (await t('#acts')) === '5' && (await t('#products')) === '3' && (await t('#agree')).endsWith('yes.'));
  let allok = true;
  for (let i = 0; i < 20; i++) { await p.click('#rand'); const pr = +(await t('#products')), pd = +(await t('#paid')), ac = +(await t('#acts'));
    allok = allok && (await t('#agree')).endsWith('yes.') && pr <= pd && pd <= ac - 1; }
  check('20 random ways: the formula agrees for all 64 x, products <= paid turns <= acts - 1', allok);
  await p.click('#clear'); for (const s of ['3', '9', '40']) { await p.selectOption('#sigma', s); await p.click('#addby'); }
  check('turns by fixed things only: no product, degree at most 1', (await t('#products')) === '0' && +(await t('#degree')) <= 1);
  const rows = await p.$$eval('table tr', r => r.length); check('status table: derived, computed, open rows', rows === 5);
  if (process.argv[2]) { await p.click('#chain'); await p.screenshot({ path: process.argv[2], fullPage: true }); }
  console.log(out.join('\n')); await b.close();
})();
