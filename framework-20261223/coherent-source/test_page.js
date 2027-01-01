// Browser test of index.html (step 232). Agent-written, Jan 1, 2027 (Maldacena session). Run: node test_page.js [png]
const { chromium } = require('playwright'); const path = require('path');
(async () => {
  const b = await chromium.launch({ args: ['--no-sandbox'] }); const p = await b.newPage({ viewport: { width: 1000, height: 900 }, deviceScaleFactor: 1 });
  await p.goto('file://' + path.resolve(__dirname, 'index.html'));
  const v = async () => (await p.textContent('#verdict')).trim(), made = async () => (await p.textContent('#made')).trim(), chart = async () => (await p.textContent('#chart')).trim();
  const out = [], check = (name, ok) => { out.push((ok ? 'PASS ' : 'FAIL ') + name); if (!ok) process.exitCode = 1; };
  check('default: parents 2, 3 and 11, 15 give no scalar relation', (await v()) === 'no scalar relation between the lifts');
  check('default: made things 1 and 4, silent', (await made()).startsWith('Made things: 1 and 4; they are silent'));
  await p.selectOption('#c2', '8,12'); check('same made things, parents 8, 12: the lifts commute', (await v()) === 'the lifts commute');
  await p.selectOption('#c2', '9,13'); check('same made things, parents 9, 13: the lifts anticommute', (await v()) === 'the lifts anticommute');
  await p.selectOption('#c2', '10,12'); check('made things 1 and 6, other: mixed, as other_forces_mixed says', (await v()) === 'no scalar relation between the lifts' && (await made()).includes('they are other'));
  check('linked world: a chart of four', (await chart()).includes('4 marks'));
  await p.selectOption('#world', 'alone'); check('pairs alone: largest chart of two, no coherent bit', (await chart()).includes('2 marks') && (await chart()).includes('no'));
  const rows = await p.$$eval('#grid td', tds => tds.length); check('sixteen cross patterns shown', rows === 16);
  const tri = async () => (await p.textContent('#triout')).trim();
  check('triangle, all signs +1: holonomy -1, W1 = -W2, loop at k = 4', (await tri()).startsWith('holonomy −1: W1 = −W2') && (await tri()).includes('Same signed action on x, y, z: yes') && (await tri()).includes('k = 4'));
  await p.selectOption('#s5', '-1'); check('triangle, b2 = -1: holonomy +1, W1 = +W2, loop at k = 2', (await tri()).startsWith('holonomy +1: W1 = +W2') && (await tri()).includes('yes') && (await tri()).includes('k = 2'));
  await p.selectOption('#s0', '-1'); check('triangle, a0 = b2 = -1: holonomy -1 again, W1 = -W2', (await tri()).startsWith('holonomy −1: W1 = −W2'));
  if (process.argv[2]) { await p.selectOption('#world', 'linked'); await p.selectOption('#c1', '2,3'); await p.selectOption('#c2', '11,15'); await p.screenshot({ path: process.argv[2], fullPage: true }); }
  console.log(out.join('\n')); await b.close();
})();
