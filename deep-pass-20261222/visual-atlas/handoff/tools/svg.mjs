import { createRequire } from 'node:module';
const require = createRequire(import.meta.url), { chromium } = require('playwright');
const [,, file, out, w] = process.argv, b = await chromium.launch(), p = await b.newPage({ viewport: { width: +w || 1760, height: 1500 } });
await p.setContent(`<body style="margin:0"><img src="file://${file}" style="width:${w}px;display:block">`); 
import { readFileSync } from 'node:fs';
await p.setContent(`<body style="margin:0">${readFileSync(file, 'utf8').replace(/width="[\d.]+mm" height="[\d.]+mm"/, `width="${w}"`)}`);
const h = await p.evaluate(() => document.querySelector('svg').getBoundingClientRect().height | 0);
await p.setViewportSize({ width: +w, height: h }); await p.screenshot({ path: out }); await b.close(); console.log(h);
