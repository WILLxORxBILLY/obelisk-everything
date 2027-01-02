// Browser test of index.html (step 288). Agent-written, Jan 2, 2027 (Maldacena session). Run: node test_page.js [png]
const { chromium } = require('playwright'); const path = require('path');
(async () => {
  const b = await chromium.launch({ args: ['--no-sandbox'] }); const p = await b.newPage({ viewport: { width: 1000, height: 800 }, deviceScaleFactor: 1 });
  await p.goto('file://' + path.resolve(__dirname, 'index.html'));
  const t = async id => (await p.textContent(id)).trim(); const out = [], check = (n, ok) => { out.push((ok ? 'PASS ' : 'FAIL ') + n); if (!ok) process.exitCode = 1; };
  check('two plus and one minus: signed 1, all 9, agreements 5', (await t('#signed')) === '1' && (await t('#all')) === '9' && (await t('#agree')) === '5');
  await p.click('button:text-is("way 3: −")'); check('three alike: signed 9', (await t('#signed')) === '9');
  for (const i of [1, 2, 3]) await p.click(`button:has-text("way ${i}:")`);
  check('turning every sign changes nothing (a way\'s sign is a name)', (await t('#signed')) === '9' && (await t('#agree')) === '9');
  await p.click('#add'); check('the table agrees with data.js', (await t('#name')).includes('agrees with data.js'));
  if (process.argv[2]) await p.screenshot({ path: process.argv[2], fullPage: true });
  console.log(out.join('\n')); await b.close();
})();
