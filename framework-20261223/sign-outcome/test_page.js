// Browser test of index.html (step 244). Agent-written, Jan 1, 2027 (Maldacena session). Run: node test_page.js [png]
const { chromium } = require('playwright'); const path = require('path');
(async () => {
  const b = await chromium.launch({ args: ['--no-sandbox'] }); const p = await b.newPage({ viewport: { width: 1000, height: 900 }, deviceScaleFactor: 1 });
  await p.goto('file://' + path.resolve(__dirname, 'index.html'));
  const t = async id => (await p.textContent(id)).trim();
  const out = [], check = (name, ok) => { out.push((ok ? 'PASS ' : 'FAIL ') + name); if (!ok) process.exitCode = 1; };
  check('chart, e f against f e: V = -U, turns alike, 282 says same, made things same, parents opposite, sector 1',
    (await t('#rel')) === 'V = −U' && (await t('#turns')).startsWith('alike') && (await t('#r282')).startsWith('same') && (await t('#made')) === 'same' && (await t('#parents')).startsWith('opposite') && (await t('#sector')).startsWith('sector 1') && (await t('#verdict')).includes('no native run'));
  for (const id of ['c02', 'c03', 'c12', 'c13']) await p.uncheck('#' + id);
  check('cross block all silent: V = U, sector 0, parents same', (await t('#rel')) === 'V = U' && (await t('#sector')).startsWith('sector 0') && (await t('#parents')).startsWith('same'));
  await p.check('#c02');
  check('one cross pair other (mixed, odd): no scalar relation, made things opposite, turns differ', (await t('#rel')) === 'no scalar relation' && (await t('#made')) === 'opposite' && (await t('#turns')) === 'they differ');
  for (const id of ['c03', 'c12', 'c13']) await p.check('#' + id);
  await p.fill('#w2', 'ef'); check('the same word twice: V = U, sector 0', (await t('#rel')) === 'V = U' && (await t('#sector')).startsWith('sector 0'));
  await p.fill('#w1', 'efef'); await p.fill('#w2', 'ffee');
  check('e f e f against f f e e: V = -U again, turns alike', (await t('#rel')) === 'V = −U' && (await t('#turns')).startsWith('alike'));
  if (process.argv[2]) { await p.fill('#w1', 'ef'); await p.fill('#w2', 'fe'); await p.screenshot({ path: process.argv[2], fullPage: true }); }
  console.log(out.join('\n')); await b.close();
})();
