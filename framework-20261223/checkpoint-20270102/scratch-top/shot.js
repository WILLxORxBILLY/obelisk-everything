const { chromium } = require('playwright');
(async () => { const b = await chromium.launch(); const p = await b.newPage({viewport:{width:1000,height:1300}});
  const errs=[]; p.on('pageerror', e => errs.push(e.message)); p.on('console', m => { if (m.type()==='error') errs.push(m.text()); });
  await p.goto('file://' + process.argv[2]); await p.waitForTimeout(500);
  const cls = await p.$$eval('.cell', els => els.map(e => e.className.split(' ')[1]).join(''));
  const out2 = await p.textContent('#out2'); await p.click('.cell:nth-child(16)'); const out1 = await p.textContent('#out1');
  await p.screenshot({path: process.argv[3], fullPage: true});
  console.log(JSON.stringify({errs, cls, out2, out1})); await b.close(); })();
