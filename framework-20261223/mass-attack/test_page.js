// Browser test of index.html (step 280). Agent-written, Jan 2, 2027 (Maldacena session). Run: node test_page.js [png]
const { chromium } = require('playwright'); const path = require('path');
(async () => {
  const b = await chromium.launch({ args: ['--no-sandbox'] }); const p = await b.newPage({ viewport: { width: 1000, height: 1400 }, deviceScaleFactor: 1 });
  await p.goto('file://' + path.resolve(__dirname, 'index.html'));
  const t = async id => (await p.textContent(id)).trim(); const out = [], check = (n, ok) => { out.push((ok ? 'PASS ' : 'FAIL ') + n); if (!ok) process.exitCode = 1; };
  check('all 28 pairs listed', (await p.$$eval('#all tr.row', r => r.length)) === 28);
  const idx = async n => p.$$eval('#a option', (o, n) => o.find(x => x.textContent === n).value, n);
  await p.selectOption('#a', await idx('full speed along x')); await p.selectOption('#b', await idx('full speed along x'));
  const alike = await t('#out'); await p.selectOption('#b', await idx('full speed along -x')); const against = await t('#out');
  check('two things at full speed: 0 alike, 8 against, though M = 0 for both', alike === 'Pull: 0' && against === 'Pull: 8');
  check('the page says M^2 does not fix the pull', (await t('#same')).includes('M² does not fix the pull'));
  await p.selectOption('#a', await idx('a pair that goes on by 1 in 2 beats')); await p.selectOption('#b', await idx('a pair that goes on by 1 in 2 beats'));
  check("two going pairs: 9/4, step 374's 3 x 3 over N x N", (await t('#out')) === 'Pull: 9/4');
  if (process.argv[2]) await p.screenshot({ path: process.argv[2], fullPage: true });
  console.log(out.join('\n')); await b.close();
})();
