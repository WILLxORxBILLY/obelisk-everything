// writes the plate and the page from where.log and gap.log: node page.mjs
import fs from 'node:fs';
const nums = s => s.match(/\[(.*)\]/)[1].split(', ').map(x => x === '-' ? null : +x);
const W = [], G = [];
for (const l of fs.readFileSync('where.log', 'utf8').split('\n')) {
  if (/^\S/.test(l)) W.push({});
  if (/rings as sets, in %/.test(l)) W[W.length - 1].sets = nums(l);
  if (/new ring signs there/.test(l)) W[W.length - 1].news = nums(l);
}
for (const l of fs.readFileSync('gap.log', 'utf8').split('\n')) {
  const m = l.match(/^(\d+) places/);
  if (m) G.push({ n: +m[1], v: l.match(/\[[^\]]*\]/g).map(x => nums(x)[1]) });
}
fs.writeFileSync('atlas.html', fs.readFileSync('atlas.src.html', 'utf8').replace('/*WHERE*/0', JSON.stringify(W)).replace('/*GAP*/0', JSON.stringify(G)));
const T = (x, y, t, o = {}) => `<text x="${x}" y="${y}" font-size="${o.size || 13}" fill="${o.fill || '#191919'}" text-anchor="${o.a || 'start'}" font-weight="${o.w || 400}">${t}</text>`;
const d = W[0], L = 60, w = 56, y = v => 340 - v * 2.5;
let b = T(24, 32, 'Nearly all rings have their nearest reader at the top. What they tell is read near the bottom.', { size: 16, w: 600 })
  + T(24, 54, 'Pasts of 12 steps, 4,096 things at the bottom. Two linked pairs, 20 things drawn evenly. In % of each kind.', { fill: '#666' });
for (const v of [0, 25, 50, 75, 100]) b += `<line x1="${L}" x2="${L + 12 * w}" y1="${y(v)}" y2="${y(v)}" stroke="#e4e4e4"/>` + T(L - 8, y(v) + 4, v, { a: 'end', fill: '#666' });
d.sets.forEach((v, i) => {
  const x = L + w * i + w / 2, bar = (u, c, at) => u > 0 && y(0) - y(u) < 3 ? `<rect x="${at}" y="${y(u).toFixed(2)}" width="20" height="${(y(0) - y(u)).toFixed(2)}" fill="${c}"/>` : u > 0 ? `<path d="M${at} ${y(0)}V${Math.min(y(u) + 3, y(0)).toFixed(1)}q0 -3 3 -3h14q3 0 3 3V${y(0)}z" fill="${c}"/>` : '';
  b += bar(v, '#f47230', x - 21) + bar(d.news[i], '#257de0', x + 1) + T(x, 360, i + 1, { a: 'middle', fill: '#666' });
  if (v >= 1) b += T(x - 11, y(v) - 6, v, { a: 'middle', size: 12 });
  if (d.news[i] >= 1) b += T(x + 11, y(d.news[i]) - 6, d.news[i], { a: 'middle', size: 12 });
});
b += T(L + 12 * w, 380, 'steps from the bottom up to the nearest reader', { a: 'end', fill: '#666' });
b += `<rect x="24" y="396" width="12" height="12" rx="3" fill="#f47230"/>` + T(42, 407, 'rings, counted as sets') + `<rect x="210" y="396" width="12" height="12" rx="3" fill="#257de0"/>` + T(228, 407, 'new ring signs: what a reader can tell and its two makers can not');
fs.writeFileSync('PLATE-15-reader.svg', `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 425" width="760" height="425" font-family="system-ui, -apple-system, Segoe UI, sans-serif" role="img" aria-label="Where the nearest readers of rings are, counted in two ways"><rect width="760" height="425" fill="#fff"/>${b}</svg>\n`);
