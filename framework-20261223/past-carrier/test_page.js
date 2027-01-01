// Browser test of index.html (step 252). Agent-written, Jan 1, 2027 (Maldacena session). Run: node test_page.js [png]
const { chromium } = require('playwright'); const path = require('path');
(async () => {
  const b = await chromium.launch({ args: ['--no-sandbox'] }); const p = await b.newPage({ viewport: { width: 1000, height: 800 }, deviceScaleFactor: 1 });
  await p.goto('file://' + path.resolve(__dirname, 'index.html'));
  const t = async id => (await p.textContent(id)).trim();
  const out = [], check = (name, ok) => { out.push((ok ? 'PASS ' : 'FAIL ') + name); if (!ok) process.exitCode = 1; };
  check('chart pair, past via 1 and 7: V = -U, the past holds an order, pick opposite', (await t('#lit')).startsWith('V = −U') && (await t('#past')).startsWith('made') && (await t('#pick')).startsWith('opposite'));
  check('chart pair: all pasts give both readings; local pasts opposite', (await t('#all')) === 'none and opposite' && (await t('#local')) === 'opposite');
  await p.selectOption('#u', '4'); check('chart pair, past via 1 and 4: no order held', (await t('#pick')) === 'none' && (await t('#past')).includes('silent'));
  await p.click('#p2'); check('1, 2 with 4, 8, past via 5 and 4: V = U, yet the pick reads opposite', (await t('#lit')).startsWith('V = U') && (await t('#pick')).startsWith('opposite'));
  check('1, 2 with 4, 8: all pasts both readings; local pasts none', (await t('#all')) === 'none and opposite' && (await t('#local')) === 'none');
  await p.selectOption('#d', '9'); await p.selectOption('#c', '4');
  const lit = await t('#lit'); check('a mixed pair (1, 2 with 4, 9): no scalar relation, pasts still both readings', lit === 'no scalar relation' && (await t('#all')) === 'none and opposite');
  if (process.argv[2]) { await p.click('#p1'); await p.screenshot({ path: process.argv[2], fullPage: true }); }
  console.log(out.join('\n')); await b.close();
})();
