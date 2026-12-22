import test from 'node:test';
import assert from 'node:assert/strict';
import {execFileSync} from 'node:child_process';
import * as C from '../src/cells.js';

const mk = (x, h, az = 0) => ({label: 'x', height: h, azimuth: az, departure: x - (1 - h), activation: 1});
const close = (a, b, tol, msg) => assert.ok(Math.abs(a - b) <= tol, `${msg}: ${a} vs ${b}`);

test('sector gap and interior share match the one-cell closed forms', () => {
  for (const [x, h] of [[0.5, 0.9], [0.95, 0.81], [0.9, 0.7], [0.9, 0.5], [1.1, 0.2]]) {
    const c = mk(x, h), p = C.polarOf(c);
    close(C.interiorShare([c]).share, C.interiorShareOneCell(p.tanTilt), 1e-12, 'iota');
    close(C.sectorGap([c]).gap, C.sectorGapOneCell(p.tanTilt, p.distance), 1e-12, 'sector');
  }
  close(C.sectorGapOneCell(5, Math.hypot(0.5, 0.1)), 0.0179, 5e-5, 'FINDINGS 11.6 P-prime');
  close(C.interiorShareOneCell(3), 0.2918, 5e-5, 'FINDINGS 5 iota');
  assert.equal(C.sectorGapOneCell(1.2, 1.6), null);
});

test('shadow quadrature is within its declared resolution of the one-cell closed form', () => {
  for (const [x, h] of [[3, 0], [0.5, 0.9], [0.9, 0.5], [0.9, 0.7]]) {
    const c = mk(x, h);
    close(C.shadowGap([c]), C.shadowGapOneCell(h, C.polarOf(c).tanTilt), 3e-3, 'shadow ' + x + ',' + h);
  }
});

test('FINDINGS 8 / 11.8 paths', () => {
  const a = C.pathA(), b = C.pathB();
  const iotaA = a.map(c => C.interiorShare(c).share), secA = a.map(c => C.sectorGap(c).gap), shA = a.map(c => C.shadowGapOneCell(c[0].height, C.polarOf(c[0]).tanTilt));
  iotaA.forEach(v => close(v, iotaA[0], 1e-12, 'path (a) interior share flat'));
  secA.forEach((g, i) => close(g / C.polarOf(a[i][0]).distance ** 3, secA[0] / 0.3 ** 3, 1e-9, 'path (a) sector as s^3'));
  shA.slice(1).forEach((g, i) => assert.ok(g > shA[i], 'path (a) shadow rising'));
  for (const f of [c => C.interiorShare(c).share, c => C.sectorGap(c).gap, c => C.shadowGapOneCell(c[0].height, C.polarOf(c[0]).tanTilt)]) {
    const v = b.map(f); v.slice(1).forEach((g, i) => assert.ok(g > v[i], 'path (b) rising'));
  }
});

test('conversions, presence gate and routes', () => {
  const c = C.cellFromPolar('x', 70 * Math.PI / 180, 1, 0.8), p = C.polarOf(c);
  close(p.tilt, 70 * Math.PI / 180, 1e-12, 'tilt'); close(p.distance, 0.8, 1e-12, 's');
  assert.throws(() => C.cellFromPolar('x', 40 * Math.PI / 180, 0, 0.5));
  assert.throws(() => C.checkCell({height: 1, departure: 0}));
  const cells = [{...c, activation: 0}, {...c, label: 'y', activation: 0.5}];
  assert.equal(C.present(cells, true).length, 1);
  assert.equal(C.present(cells, false).length, 2);
  const r = C.routes([mk(3, 0)], [mk(0.5, 0.9)]).x;
  assert.ok(r.tiltRose && r.drewIn && !r.turned);
  const t = C.routes([mk(0.9, 0.5)], [mk(0.9, 0.5, 1)]).x;
  assert.ok(t.turned && !t.drewIn && !t.drewOut);
  assert.equal(C.routeWords(C.routes([], [mk(0.9, 0.5)]).x), 'appeared');
});

test('Python parity with obelisk.polar', () => {
  const configs = [[mk(0.9, 0.5)], [mk(3, 0)], [mk(1.0, 0.2, 0.5), mk(1.2, 0.6, 2.0), mk(1.5, 0.1, 4.0)], [mk(0.9, 0.7), mk(0.9, 0.7, Math.PI)]];
  const py = `import sys,json\nsys.path.insert(0,'../src')\nfrom obelisk.geometry import Place\nfrom obelisk import polar\nimport math\nout=[]\nfor conf in json.load(sys.stdin):\n ps=[Place((1-c['height']+c['departure'])*math.cos(c['azimuth']),(1-c['height']+c['departure'])*math.sin(c['azimuth']),c['height']) for c in conf]\n out.append([polar.interior_share(ps),polar.sector_rule(ps).gap])\nprint(json.dumps(out))`;
  const expected = JSON.parse(execFileSync(process.env.PYTHON || 'python', ['-c', py], {input: JSON.stringify(configs), encoding: 'utf8'}));
  configs.forEach((conf, i) => { close(C.interiorShare(conf).share, expected[i][0], 1e-10, 'iota ' + i); close(C.sectorGap(conf).gap, expected[i][1], 1e-10, 'sector ' + i); });
});
