// Opens atlas.html in headless Chromium (Playwright) and checks the page's own self-test and a few interactions.
// My code, Jan 1 2027. Usage: node render_check.js [screenshot-folder]. Writes nothing in the repo.
const path = require('path'); const { chromium } = require('playwright');
const HERE = __dirname; let ok = true;
const report = (name, cond) => { ok = ok && !!cond; console.log(`${cond ? 'PASS' : 'FAIL'}  ${name}`); };
(async () => {
  const b = await chromium.launch(); const pg = await b.newPage({ viewport: { width: 1100, height: 900 } });
  const errors = []; pg.on('pageerror', e => errors.push(String(e)));
  await pg.goto('file://' + path.join(HERE, 'atlas.html'));
  await pg.waitForFunction(() => document.getElementById('selftest').textContent !== 'running…', null, { timeout: 120000 });
  const st = await pg.innerText('#selftest');
  report(`atlas self-test: ${st}`, st.startsWith('PASS (16 cross patterns; 64 graphs: 8581 literal, 4297 projective)'));
  let w = await pg.innerText('#wordout');
  report('word ba: record and exact phase agree, twin ab has phase 0', w.includes('agree') && w.includes('ab → phase 0'));
  await pg.click('#bc'); for (const s of ['#ba', '#bb', '#ba', '#bb', '#bb']) await pg.click(s);
  w = await pg.innerText('#wordout'); report('word ababb: record and exact phase agree', w.includes('agree') && !w.includes('DISAGREE'));
  for (let k = 0; k < 6; k++) await pg.check(`#edges input[data-k="${k}"]`);
  const lv = await pg.innerText('#levout');
  report('levels on K4 with positive parents: 24 grade, 192 signed, 384 literal, extra bits 0 / 3 / 4', lv.includes('24') && lv.includes('192') && lv.includes('384') && lv.includes('0 / 3 / 4'));
  report('no page errors', errors.length === 0);
  if (process.argv[2]) {
    await pg.screenshot({ path: path.join(process.argv[2], 'atlas.png'), fullPage: true });
    for (const name of ['plate-discriminator', 'plate-levels', 'plate-comparator', 'plate-battery', 'plate-frontier', 'plate-native-charts', 'plate-counts']) {
      await pg.goto('file://' + path.join(HERE, 'plates', name + '.svg')); await pg.screenshot({ path: path.join(process.argv[2], name + '.png') });
    }
  }
  await b.close(); console.log(ok ? 'PASS' : 'FAIL'); process.exit(ok ? 0 : 1);
})();
