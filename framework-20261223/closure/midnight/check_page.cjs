// Browser check of atlas.html (framework session): two widths, light and dark; controls change the output; no page errors;
// every path through the split example ends in the same forced end.
const { chromium } = require('playwright');
(async () => {
  const b = await chromium.launch(); let ok = true;
  for (const [w, scheme] of [[390, 'light'], [1100, 'dark']]) {
    const p = await b.newPage({ viewport: { width: w, height: 900 }, colorScheme: scheme });
    const errs = []; p.on('pageerror', e => errs.push(String(e)));
    await p.goto('file://' + __dirname + '/atlas.html');
    await p.selectOption('#sa', 'forced 0'); await p.selectOption('#sb', 'forced 1');
    if (!(await p.textContent('#out')).includes('refused: yes')) { ok = false; console.log('refusal cell wrong'); }
    await p.selectOption('#sa', 'free'); await p.selectOption('#sb', 'forced 0');
    if (!(await p.textContent('#out')).includes('B to A productive: yes')) { ok = false; console.log('direction cell wrong'); }
    const ends = new Set();
    for (let trial = 0; trial < 6; trial++) {
      await p.click('#reset');
      for (let step = 0; step < 10; step++) {
        const btns = await p.$$('#btns button'); if (!btns.length) break;
        await btns[(trial + step) % btns.length].click();
      }
      const t = await p.textContent('#runout'); ends.add(t.split('\n')[0]);
      if (!t.includes('forced end')) { ok = false; console.log('run did not reach the end'); }
    }
    if (ends.size !== 1) { ok = false; console.log('different ends', [...ends]); }
    const sw = await p.evaluate(() => document.documentElement.scrollWidth <= window.innerWidth + 1);
    if (!sw) { ok = false; console.log('sideways scroll at width', w); }
    if (errs.length) { ok = false; console.log(errs); }
    await p.close();
  }
  await b.close();
  console.log(ok ? 'page: every control worked at two widths, light and dark; every played run ended in the one forced end; no error' : 'page: FAILED');
  process.exit(ok ? 0 : 1);
})();
