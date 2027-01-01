// Browser test of index.html (step 272). Agent-written, Jan 1, 2027 (Maldacena session). Run: node test_page.js [png]
const { chromium } = require('playwright'); const path = require('path');
(async () => {
  const b = await chromium.launch({ args: ['--no-sandbox'] }); const p = await b.newPage({ viewport: { width: 1000, height: 1200 }, deviceScaleFactor: 1 });
  await p.goto('file://' + path.resolve(__dirname, 'index.html'));
  const t = async id => (await p.textContent(id)).trim(); const out = [], check = (n, ok) => { out.push((ok ? 'PASS ' : 'FAIL ') + n); if (!ok) process.exitCode = 1; };
  check('the start: all 4 symmetries keep it, no act kept of 8', (await t('#status')).startsWith('4 of 4 symmetries keep the state. Kept acts: 0 of 8.'));
  await p.click('button:text-is("[1, 2]")');
  check('after [1, 2]: only the identity keeps the state, all 13 ready acts kept', (await t('#status')).startsWith('1 of 4 symmetries keep the state. Kept acts: 13 of 13.'));
  await p.click('#reset'); await p.click('#all');
  check('round end 1: all 4 symmetries, no act kept of 72', (await t('#status')).startsWith('4 of 4 symmetries keep the state. Kept acts: 0 of 72.'));
  check('counts table: the runtime never has two kept sends', (await p.$$eval('#counts tr', r => r.slice(1, 3).map(x => x.lastElementChild.textContent))).every(x => x === '0'));
  check('counts table: the register has states with two or more kept', (await p.$$eval('#counts tr.reg', r => r.some(x => +x.lastElementChild.textContent > 0))));
  const row3 = await p.$$eval('#bill tr.m', r => r[2].textContent);
  check('the meaning 3: 8 acts, 4 acts, not made', row3 === '384not made');
  if (process.argv[2]) await p.screenshot({ path: process.argv[2], fullPage: true });
  console.log(out.join('\n')); await b.close();
})();
