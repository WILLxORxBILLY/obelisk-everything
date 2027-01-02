const { chromium } = require('playwright');
(async () => {
  const b = await chromium.launch(); const p = await b.newPage({ viewport: { width: 800, height: 520 } });
  for (const f of ['PLATE-1-direction.svg','PLATE-2-link-end.svg','PLATE-3-backreaction.svg','PLATE-4-own-past.svg']) {
    await p.goto('file://' + process.cwd() + '/' + f); await p.screenshot({ path: '/tmp/claude-0/s/264500764425/scratchpad/' + f + '.png' });
  }
  await b.close();
})();
