// Renders each SVG plate to a PNG for a visual check (framework session). Usage: OUT=dir node shot.cjs plate.svg ...
const { chromium } = require('playwright');
const fs = require('fs'), path = require('path');
(async () => {
  const b = await chromium.launch();
  for (const f of process.argv.slice(2)) {
    const src = fs.readFileSync(f, 'utf8');
    const w = +src.match(/width="(\d+)"/)[1], h = +src.match(/height="(\d+)"/)[1];
    const p = await b.newPage({ viewport: { width: w, height: h }, deviceScaleFactor: 1 });
    await p.setContent(`<html><body style="margin:0">${src}</body></html>`);
    await p.screenshot({ path: path.join(process.env.OUT, path.basename(f) + '.png'), timeout: 120000 });
    await p.close();
  }
  await b.close();
})();
