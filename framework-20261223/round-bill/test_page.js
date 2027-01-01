// Browser test of index.html (step 248). Agent-written, Jan 1, 2027 (Maldacena session). Run: node test_page.js [png]
const { chromium } = require('playwright'); const path = require('path');
(async () => {
  const b = await chromium.launch({ args: ['--no-sandbox'] }); const p = await b.newPage({ viewport: { width: 1000, height: 800 }, deviceScaleFactor: 1 });
  await p.goto('file://' + path.resolve(__dirname, 'index.html'));
  const t = async id => (await p.textContent(id)).trim();
  const out = [], check = (name, ok) => { out.push((ok ? 'PASS ' : 'FAIL ') + name); if (!ok) process.exitCode = 1; };
  check('linked, round end 2: 85 things, 80 acts, 14 meanings, count 2', (await t('#things')) === '85' && (await t('#acts')) === '80' && (await t('#meanings')) === '14' && (await t('#cost')) === '2');
  await p.selectOption('#d', '1'); check('linked, round end 1: count 1', (await t('#cost')) === '1' && (await t('#meanings')) === '9');
  await p.selectOption('#d', '3'); check('linked, round end 3: 3653 things, 15 meanings, 28 records with two word bills, all meanings with both signs',
    (await t('#things')) === '3653' && (await t('#meanings')) === '15' && (await t('#classes')) === '28' && (await t('#both')).startsWith('Meanings held with both signs: 15 of 15'));
  await p.selectOption('#start', 'alone'); check('pairs alone, round end 3: 6 meanings, count 0', (await t('#meanings')) === '6' && (await t('#cost')) === '0');
  await p.selectOption('#start', 'one'); check('one pair, round end 3: 92 things, 90 acts, 2 records with 3 and 5 acts', (await t('#things')) === '92' && (await t('#acts')) === '90' && (await t('#classes')) === '2' && (await t('#example')).includes('3 and 5'));
  check('holonomy from z: -1', (await t('#holout')).includes('holonomy −1')); await p.selectOption('#hol', 'mz'); check('from the held -z: +1', (await t('#holout')).includes('holonomy +1'));
  if (process.argv[2]) { await p.selectOption('#start', 'linked'); await p.selectOption('#d', '2'); await p.screenshot({ path: process.argv[2], fullPage: true }); }
  console.log(out.join('\n')); await b.close();
})();
