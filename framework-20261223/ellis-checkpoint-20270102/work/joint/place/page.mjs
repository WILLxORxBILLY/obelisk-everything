// writes the plate and the page from layers.log and room.log: node page.mjs
import fs from 'node:fs';
const LAY = {}, ROOM = { 1: [], 2: [], 3: [] }; let d = 0;
for (const l of fs.readFileSync('layers.log', 'utf8').split('\n')) {
  let m = l.match(/^(\d) directions/); if (m) { d = +m[1]; LAY[d] = []; }
  m = l.match(/^  (\d+) steps down: ([\d.]+) things, usual length ([\d.]+) links, usual distance from the middle ([\d.]+) links, twin in the same past ([\d.-]+) %/);
  if (m) LAY[d][+m[1]] = { count: +m[2], len: +m[3], far: +m[4], twin: m[5] };
}
for (const l of fs.readFileSync('room.log', 'utf8').split('\n')) {
  const m = l.match(/^(\d) directions, depth (\d+), \d+ things: (\d+) start things behind each, so each start link that is used is used ([\d.]+) times.*\[(.*)\]/);
  if (m) ROOM[+m[1]].push({ n: +m[2], steps: +m[3], use: +m[4], near: m[5].split(', ').map(Number) });
}
fs.writeFileSync('atlas.html', fs.readFileSync('atlas.src.html', 'utf8').replace('/*LAYERS*/0', JSON.stringify(LAY)).replace('/*ROOM*/0', JSON.stringify(ROOM)));
// the plate: one past in a row, and the count for one, two, three directions
let seed = 11; const rnd = () => { seed = (seed * 1103515245 + 12345) % 2147483648; return seed / 2147483648 }, SP = [1, 1 / 3, 2 / 56.9];
const draw = k => { if (k === 0 || rnd() < (SP[k] || 0)) return { d: rnd() < .5 ? 1 : -1, n: 1 }; for (; ;) { const l = draw(k - 1), r = draw(k - 1); if (l.d + r.d) return { d: l.d + r.d, n: l.n + r.n, l, r } } };
const parts = (t, a, s, k, out) => { if (k === 0 || !t.l) out.push({ a, b: a + t.d, s, n: t.n }); else { parts(t.l, a, s, k - 1, out); parts(t.r, a + t.l.d, s + t.l.n, k - 1, out) } return out };
const t = draw(9), all = parts(t, 0, 0, 99, []), now = parts(t, 0, 0, 5, []), xs = all.flatMap(p => [p.a, p.b]), lo = Math.min(...xs), hi = Math.max(...xs), X = x => 24 + (x - lo) / (hi - lo) * 340, Y = s => 96 + s / t.n * 300;
const T = (x, y, s, o = {}) => `<text x="${x}" y="${y}" font-size="${o.size || 13}" fill="${o.fill || '#191919'}" text-anchor="${o.a || 'start'}" font-weight="${o.w || 400}">${s}</text>`;
let b = T(24, 32, 'With room in the start, each thing in a past has a place', { size: 17, w: 600 }) + T(24, 62, 'One past in a row. Bars: the things 5 steps down,', { fill: '#666' }) + T(24, 80, 'each from its one end to the other. Grey: the way.', { fill: '#666' });
b += `<path d="M${all.map(p => X(p.a).toFixed(1) + ' ' + Y(p.s).toFixed(1)).join('L')}L${X(t.d).toFixed(1)} ${Y(t.n).toFixed(1)}" fill="none" stroke="#cfcfcf"/>`;
now.forEach((p, i) => b += `<line x1="${X(p.a).toFixed(1)}" x2="${X(p.b).toFixed(1)}" y1="${Y(p.s + p.n / 2).toFixed(1)}" y2="${Y(p.s + p.n / 2).toFixed(1)}" stroke="${i % 2 ? '#f47230' : '#257de0'}" stroke-width="3" stroke-linecap="round"/>`);
b += T(24, 418, `${hi - lo} links of the row`, { fill: '#666' });
b += T(430, 62, 'How often a past uses each start link', { fill: '#666' }) + T(430, 80, 'that it uses, by depth', { fill: '#666' });
const x2 = i => 470 + i * 60, y2 = v => 380 - v * 7;
for (const v of [0, 10, 20, 30, 40]) b += `<line x1="450" x2="662" y1="${y2(v)}" y2="${y2(v)}" stroke="#e4e4e4"/>` + T(442, y2(v) + 4, v, { a: 'end', fill: '#666' });
[1, 2, 3].forEach(k => { const c = ['#257de0', '#f47230', '#00b894'][k - 1], v = ROOM[k].map(r => r.use); b += `<polyline points="${v.map((u, i) => x2(i) + ',' + y2(u).toFixed(1)).join(' ')}" fill="none" stroke="${c}" stroke-width="2"/>` + v.map((u, i) => `<circle cx="${x2(i)}" cy="${y2(u).toFixed(1)}" r="4" fill="${c}"/>`).join('') + T(672, y2(v[3]) + [4, -4, 12][k - 1], ['one direction', 'two', 'three'][k - 1]) });
ROOM[1].forEach((r, i) => b += T(x2(i), 400, r.n, { a: 'middle', fill: '#666' })); b += T(662, 418, 'depth of the thing', { a: 'end', fill: '#666' });
fs.writeFileSync('PLATE-16-place.svg', `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 436" width="760" height="436" font-family="system-ui, -apple-system, Segoe UI, sans-serif" role="img" aria-label="One past as a way along a row, and how often each start link is used"><rect width="760" height="436" fill="#fff"/>${b}</svg>\n`);
