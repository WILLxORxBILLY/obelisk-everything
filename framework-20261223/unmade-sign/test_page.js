// Browser test of index.html (step 256). Agent-written, Jan 1, 2027 (Maldacena session). Run: node test_page.js [png]
const { chromium } = require('playwright'); const path = require('path');
(async () => {
  const b = await chromium.launch({ args: ['--no-sandbox'] }); const p = await b.newPage({ viewport: { width: 1000, height: 900 }, deviceScaleFactor: 1 });
  await p.goto('file://' + path.resolve(__dirname, 'index.html'));
  const t = async id => (await p.textContent(id)).trim();
  const out = [], check = (name, ok) => { out.push((ok ? 'PASS ' : 'FAIL ') + name); if (!ok) process.exitCode = 1; };
  check('chart loop: 16 terms, 4 made, none meaning nothing, made cancel, scalar -4', (await t('#sums')).startsWith('16 terms, 4 made. Made terms that mean nothing: 0. The made terms add up to zero') && (await t('#sums')).endsWith(': -4.'));
  await p.selectOption('#loop', 'ee'); check('e e, squares +1: 2 made (the twins) cancel, scalar 2', (await t('#sums')).startsWith('4 terms, 2 made') && (await t('#sums')).includes('zero (they cancel)') && (await t('#sums')).endsWith(': 2.'));
  await p.selectOption('#sq', '-1'); check('e e, squares -1: scalar -2', (await t('#sums')).endsWith(': -2.'));
  await p.selectOption('#sq', '1'); await p.selectOption('#loop', 'braid'); check('braid loop: scalar -8, no made term means nothing', (await t('#sums')).includes('mean nothing: 0') && (await t('#sums')).endsWith(': -8.'));
  await p.selectOption('#loop', 'tri'); check('triangle, e2 = x + z: -16', (await t('#sums')).endsWith(': -16.') && (await t('#verdict')).includes('−1'));
  await p.selectOption('#loop', 'tri2'); check('triangle, e2 = x - z: +16', (await t('#sums')).endsWith(': 16.') && (await t('#verdict')).includes('+1'));
  if (process.argv[2]) { await p.selectOption('#loop', 'chart'); await p.screenshot({ path: process.argv[2], fullPage: true }); }
  console.log(out.join('\n')); await b.close();
})();
