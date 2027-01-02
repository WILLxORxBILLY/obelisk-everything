// writes the plate and the page from test.log and ends.log: node page.mjs
import fs from 'node:fs';
const L = {}, E = []; let first = '';
for (const l of fs.readFileSync('test.log', 'utf8').split('\n')) {
  if (/^\S/.test(l)) first = l;
  const m = l.match(/^  things of depth (\d), usual length ([\d.]+) links: [\d.]+ places, 2 \^ ([\d.]+) different/);
  if (m && /^3 directions, closed after 3/.test(first)) L[+m[1]] = { len: +m[2], lg: +m[3] };
}
L[6] = { len: Math.round(L[5].len * Math.SQRT2 * 10) / 10, lg: 2 * L[5].lg - Math.log2(27) + 2 };
for (const l of fs.readFileSync('ends.log', 'utf8').split('\n')) {
  const m = l.match(/^(\d) directions, things of depth (\d), usual length ([\d.]+) links.*\[(.*)\]/);
  if (m) E.push({ D: +m[1], k: +m[2], len: +m[3], v: Object.fromEntries(m[4].split(', ').map(x => x.split(': ')).map(([a, b]) => [a, +b])) });
}
fs.writeFileSync('atlas.html', fs.readFileSync('atlas.src.html', 'utf8').replace('/*LAW*/0', JSON.stringify(L)).replace('/*ENDS*/0', JSON.stringify(E)));
// the plate
let seed = 5; const rnd = () => { seed = (seed * 1103515245 + 12345) % 2147483648; return seed / 2147483648 };
const st = []; for (let i = 0; i < 128; i++) st.push([1, 0], [-1, 0], [0, 1], [0, -1]);
for (let i = st.length - 1; i > 0; i--) { const j = Math.floor(rnd() * (i + 1)); [st[i], st[j]] = [st[j], st[i]] } st.push([1, 0]);
const way = [[0, 0]]; for (const [a, b] of st) { const p = way[way.length - 1]; way.push([p[0] + a, p[1] + b]) }
const xs = way.map(p => p[0]), ys = way.map(p => p[1]), x0 = Math.min(...xs), x1 = Math.max(...xs), y0 = Math.min(...ys), y1 = Math.max(...ys), u = Math.min(330 / (x1 - x0), 300 / (y1 - y0)), X = x => 200 + (x - (x0 + x1) / 2) * u, Y = y => 250 - (y - (y0 + y1) / 2) * u;
const T = (x, y, s, o = {}) => `<text x="${x}" y="${y}" font-size="${o.size || 13}" fill="${o.fill || '#191919'}" text-anchor="${o.a || 'start'}" font-weight="${o.w || 400}">${s}</text>`;
let b = T(24, 32, 'There is no smallest bend but one link', { size: 17, w: 600 }) + T(24, 62, 'A way of 513 steps that ends one link from', { fill: '#666' }) + T(24, 80, 'where it began. Its place is that one link.', { fill: '#666' });
b += `<path d="M${way.map(p => X(p[0]).toFixed(1) + ' ' + Y(p[1]).toFixed(1)).join('L')}" fill="none" stroke="#bdbdbd" stroke-width="1.5"/><line x1="${X(0).toFixed(1)}" y1="${Y(0).toFixed(1)}" x2="${X(1).toFixed(1)}" y2="${Y(0).toFixed(1)}" stroke="#f47230" stroke-width="6" stroke-linecap="round"/><circle cx="${X(0).toFixed(1)}" cy="${Y(0).toFixed(1)}" r="5" fill="#f47230"/><circle cx="${X(1).toFixed(1)}" cy="${Y(0).toFixed(1)}" r="5" fill="#f47230"/>`;
b += T(420, 62, 'How many things join two points, by the distance', { fill: '#666' }) + T(420, 80, 'of these. Endless row, nearest = 1.', { fill: '#666' });
const at = ['1', '2', '3', '5', '8', '12'], x2 = a => 440 + (+a - 1) * 22, y2 = v => 380 - v * 200;
for (const v of [0, 0.5, 1]) b += `<line x1="440" x2="690" y1="${y2(v)}" y2="${y2(v)}" stroke="#e4e4e4"/>` + T(432, y2(v) + 4, v, { a: 'end', fill: '#666' });
E.filter(r => r.D === 1 && r.k >= 4).forEach((r, i) => { const c = ['#257de0', '#f47230', '#00b894'][i]; b += `<polyline points="${at.map(a => x2(a) + ',' + y2(r.v[a]).toFixed(1)).join(' ')}" fill="none" stroke="${c}" stroke-width="2"/>` + at.map(a => `<circle cx="${x2(a)}" cy="${y2(r.v[a]).toFixed(1)}" r="4" fill="${c}"/>`).join('') + T(696, y2(r.v['12']) + 4, `depth ${r.k}`) });
at.forEach(a => b += T(x2(a), 400, a, { a: 'middle', fill: '#666' })); b += T(690, 418, 'links between the two ends', { a: 'end', fill: '#666' });
fs.writeFileSync('PLATE-17-grain.svg', `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 436" width="760" height="436" font-family="system-ui, -apple-system, Segoe UI, sans-serif" role="img" aria-label="A long way with near ends, and how many things join near and far points"><rect width="760" height="436" fill="#fff"/>${b}</svg>\n`);
