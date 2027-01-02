// Browser test of index.html (step 304). Agent-written, Jan 2, 2027 (Maldacena session). Run: node test_page.js [png]
const { chromium } = require('playwright'); const path = require('path');
(async () => {
  const b = await chromium.launch({ args: ['--no-sandbox'] }); const p = await b.newPage({ viewport: { width: 1000, height: 800 }, deviceScaleFactor: 1 });
  await p.goto('file://' + path.resolve(__dirname, 'index.html'));
  const t = async id => (await p.textContent(id)).trim(); const out = [], check = (n, ok) => { out.push((ok ? 'PASS ' : 'FAIL ') + n); if (!ok) process.exitCode = 1; };
  check('square with all links plus: bit +1, number 5', (await t('#bit')) === '+1' && (await t('#num')) === '5');
  await p.click('button:has-text("link 1:")'); check('one link turned: twisted, number 9', (await t('#bit')).startsWith('−1') && (await t('#num')) === '9');
  await p.selectOption('#len', '3'); const a = await t('#num'); await p.click('button:has-text("link 2:")'); check('triangle: the number does not change (4)', a === '4' && (await t('#num')) === '4');
  await p.selectOption('#len', '6'); await p.click('button:has-text("link 3:")'); check('hexagon twisted: 20, and the page agrees with data.js', (await t('#num')) === '20' && (await t('#note')).includes('agrees'));
  if (process.argv[2]) await p.screenshot({ path: process.argv[2], fullPage: true });
  console.log(out.join('\n')); await b.close();
})();
