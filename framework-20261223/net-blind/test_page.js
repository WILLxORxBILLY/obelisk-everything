// Browser test of index.html (step 292). Agent-written, Jan 2, 2027 (Maldacena session). Run: node test_page.js [png]
const { chromium } = require('playwright'); const path = require('path');
(async () => {
  const b = await chromium.launch({ args: ['--no-sandbox'] }); const p = await b.newPage({ viewport: { width: 1000, height: 800 }, deviceScaleFactor: 1 });
  await p.goto('file://' + path.resolve(__dirname, 'index.html'));
  const t = async id => (await p.textContent(id)).trim(); const out = [], check = (n, ok) => { out.push((ok ? 'PASS ' : 'FAIL ') + n); if (!ok) process.exitCode = 1; };
  check('with (-1, 0), A+ A- B+ counts 1 as made and netted', (await t('#raw')) === '1' && (await t('#net')) === '1' && (await t('#same')) === 'yes');
  await p.selectOption('#m', '8');
  check('with m = 1 the two counts differ (5 and 1)', (await t('#raw')) === '5' && (await t('#net')) === '1' && (await t('#same')) === 'no');
  await p.selectOption('#m', '0'); await p.selectOption('#n', '8');
  check('with n = 1 they differ too', (await t('#same')) === 'no');
  await p.selectOption('#n', '4'); check('the note agrees with data.js for (-1, 0)', (await t('#note')).includes('as it stands: yes') && (await t('#note')).includes('nets: yes'));
  if (process.argv[2]) await p.screenshot({ path: process.argv[2], fullPage: true });
  console.log(out.join('\n')); await b.close();
})();
