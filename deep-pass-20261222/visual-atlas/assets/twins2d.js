/* The twin worlds as vector drawings, for the print plate: a parallel projection of the same specification that the 3D page uses, with the
   words of the face projected with it. Agent-written. Data: data/twins.js. */
(function () {
  'use strict';
  const A = window.Atlas, X = window.ATLAS.twins, f = (n) => +n.toFixed(2);
  if (!X) return;
  const [W, H, DEEP] = X.box;
  /* where the columns of each face stand, and how they are set */
  const COLS = (A.TWIN_COLS = { O1: [[-54, 'left'], [-44, 'left'], [54, 'right']], O2: [[-54, 'left'], [-8, 'center'], [18, 'center'], [54, 'right']], O3: [[-54, 'left'], [-34, 'left'], [54, 'right']], O4: [[-54, 'left'], [54, 'right']] });
  const HEADS = (A.TWIN_HEADS = { O2: ['', 'left', 'right', 'compared'], O3: ['mark', 'goes to', 'and comes'] });
  /* the words of a face, in the plane of the face: [text, x, y down, size, align, weight] */
  A.twinWords = function (id) {
    const P = X.pairs[id].face, head = HEADS[id], top = head ? 14.5 : 23.5, step = Math.min(11, (top + 32) / (P.rows.length - 1 || 1)), o = [[P.title, -54, -38, 7.4, 'left', 660]];
    if (head) head.forEach((t, i) => t && o.push([t, COLS[id][i][0], -25, 5, COLS[id][i][1]]));
    P.rows.forEach((r, i) => r.forEach((t, j) => t && o.push([t, COLS[id][j][0], i * step - top, 5.9, COLS[id][j][1]])));
    o.push([P.foot, -54, 41.5, 5, 'left']);
    return o;
  };
  /* world k of a pair, turned by 'spin' about its upright axis, seen from 'pitch' above */
  A.twinDrawing = function (id, k, v, col) {
    const w = X.pairs[id].worlds[k], s = v.scale, c = Math.cos(v.spin), n = Math.sin(v.spin), cp = Math.cos(v.pitch), sp = Math.sin(v.pitch), h = DEEP / 2, E = [], front = c > 0;
    for (const a of [-1, 1]) for (const b of [-1, 1]) { const z = b > 0 ? h : -h; E.push([-W / 2, (a * H) / 2, z, W / 2, (a * H) / 2, z], [(a * W) / 2, -H / 2, z, (a * W) / 2, H / 2, z], [(a * W) / 2, (b * H) / 2, h, (a * W) / 2, (b * H) / 2, -h]); }
    const shift = (g) => ({ ...g, data: g.data.map((d) => { const q = d.slice(); q[2] += h; if (g.kind === 'rod') q[5] += h; return q; }) });
    const body = A.objectDrawing({ id: id + '-' + k, groups: w.groups.map(shift) }, { yaw: -v.spin, pitch: v.pitch, scale: s }, col);
    const P = (x, y, z) => [(x * c + z * n) * s, (-y * cp + (-x * n + z * c) * sp) * s], line = (e) => { const a = P(...e.slice(0, 3)), b = P(...e.slice(3)); return `M${f(a[0])} ${f(a[1])}L${f(b[0])} ${f(b[1])}`; };
    const near = E.filter((e) => e[2] === h && e[5] === h), far = E.filter((e) => !(e[2] === h && e[5] === h)), edge = (l) => `<path d="${l.map(line).join('')}" stroke="${col('countermodel')}" stroke-width="1.3" stroke-linecap="round" fill="none"/>`;
    const q = [[-W / 2, H / 2], [W / 2, H / 2], [W / 2, -H / 2], [-W / 2, -H / 2]].map(([x, y]) => P(x, y, h)), o = P(0, 0, h), m = (t) => +t.toFixed(4);
    const face = `<path d="M${q.map((p) => f(p[0]) + ' ' + f(p[1])).join('L')}z" fill="#ededed"/><g transform="matrix(${m(c * s)} ${m(-n * sp * s)} 0 ${m(cp * s)} ${f(o[0])} ${f(o[1])})">${A.twinWords(id).map(([t, x, y, z, a, b]) => `<text x="${f(x)}" y="${f(y + z * 0.36)}" font-size="${z}" font-weight="${b || 500}" text-anchor="${{ left: 'start', center: 'middle', right: 'end' }[a]}" fill="${col('ink')}">${A.esc(t)}</text>`).join('')}</g>${edge(near)}`;
    return `<g data-world="${id}-${k}">${front ? edge(far) + body + face : face + body + edge(far)}</g>`;
  };
})();
