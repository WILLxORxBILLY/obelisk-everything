// writes the plate and the page from wave.log: node page.mjs
import fs from 'node:fs';
const LAWS = [...fs.readFileSync('wave.log', 'utf8').matchAll(/^(\d) directions, long waves: (\d+) laws; numbers of a metric (\d+)/gm)].map(m => ({ D: +m[1], laws: +m[2], metric: +m[3] }));
fs.writeFileSync('atlas.html', fs.readFileSync('atlas.src.html', 'utf8').replace('/*LAWS*/0', JSON.stringify(LAWS)));
const T = (x, y, s, o = {}) => `<text x="${x}" y="${y}" font-size="${o.size || 13}" fill="${o.fill || '#191919'}" text-anchor="${o.a || 'start'}" font-weight="${o.w || 400}">${s}</text>`;
const y = v => 372 - v * 5;
let b = T(24, 32, 'In four directions the laws are the metrics', { size: 17, w: 600 }) + T(24, 54, 'Laws that are near, know no position and are two-way. No length is put in. Counted exactly, for long waves.', { fill: '#666' });
for (const v of [0, 10, 20, 30, 40, 50]) b += `<line x1="60" x2="420" y1="${y(v)}" y2="${y(v)}" stroke="#e4e4e4"/>` + T(52, y(v) + 4, v, { a: 'end', fill: '#666' });
LAWS.forEach((r, i) => { const x = 105 + i * 90; for (const [v, c, u] of [[r.laws, '#257de0', x - 30], [r.metric, '#f47230', x + 2]]) b += `<rect x="${u}" y="${y(v)}" width="28" height="${y(0) - y(v)}" rx="3" fill="${c}"/>` + T(u + 14, y(v) - 6, v, { a: 'middle' }); b += T(x, 392, r.D, { a: 'middle', fill: '#666' }) });
b += T(420, 410, 'directions', { a: 'end', fill: '#666' }) + `<rect x="60" y="402" width="12" height="12" rx="3" fill="#257de0"/>` + T(78, 413, 'laws') + `<rect x="130" y="402" width="12" height="12" rx="3" fill="#f47230"/>` + T(148, 413, 'numbers of a metric');
b += T(470, 100, 'And the law is one number at each place:', { w: 600 }) + T(470, 120, 'its squared distance from any one place.', { fill: '#666' });
const c = 40; for (let j = -2; j <= 2; j++) for (let i = -2; i <= 2; i++) { const v = i * i - j * j, x = 486 + (i + 2) * 46, z = 146 + (j + 2) * 40; b += `<rect x="${x}" y="${z}" width="42" height="36" rx="4" fill="${v > 0 ? '#e9f2fc' : v < 0 ? '#fdeee6' : '#f4f4f4'}"/>` + T(x + 21, z + 23, v === 0 ? 0 : v > 0 ? v : '−' + -v, { a: 'middle' }) }
b += T(470, 372, 'A slice: across is space, down is time.', { fill: '#666' }) + T(470, 392, 'Same numbers everywhere, or a slope: no law.', { fill: '#666' });
fs.writeFileSync('PLATE-18-forced.svg', `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 430" width="780" height="430" font-family="system-ui, -apple-system, Segoe UI, sans-serif" role="img" aria-label="The number of laws beside the numbers of a metric, and squared distances at the places"><rect width="780" height="430" fill="#fff"/>${b}</svg>\n`);
