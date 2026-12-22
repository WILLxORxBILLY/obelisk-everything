import test from 'node:test';
import assert from 'node:assert/strict';
import {execFileSync} from 'node:child_process';
import * as F from '../src/flow.js';

const close = (a, b, tol, msg) => assert.ok(Math.abs(a - b) <= tol, `${msg}: ${a} vs ${b}`);

test('the law is labelled as declared, and the tent is the default selection', () => {
  assert.match(F.LAW_STATUS, /declared synthetic law for test worlds only \(Will, W-030, 2026-10-24\)/);
  assert.match(F.LAW_STATUS, /not a claim about real systems/);
  assert.doesNotMatch(F.LAW_STATUS, /not ruled by Will/);
  assert.deepEqual(F.DRAWINGS, ['tent', 'sector', 'sweep']);
  assert.equal(F.DEFAULT_DRAWING, 'tent');
  assert.equal(F.run([{label: 'x', x: 1, y: 0, h: 0.5}], {maxSteps: 1}).lawStatus, F.LAW_STATUS);
});

test('sections match the one-cell closed forms; #17 two-cell numbers', () => {
  for (const [r, h] of [[0.8, 0.8], [2, 0.6], [3, 0.9], [3, 0]]) for (const d of ['tent', 'sweep']) close(F.sectionGap([{x: r, y: 0, h}], d), F.gapOneCell(r, h, d), 1e-10, d);
  const O = {x: 3, y: 0, h: 0.9}, P = {x: 2, y: 0, h: 0.6}, P2 = {x: 2, y: 0, h: 0.3};
  assert.equal(F.drawingGap([O, P], 'tent'), F.drawingGap([O], 'tent'));
  close(F.drawingGap([O, P2], 'tent'), 0.9744, 3e-4, 'tent {o,p\'}');
  assert.equal(F.drawingGap([O, P2], 'sweep'), F.drawingGap([O], 'sweep'));
});

test('lone cells land inward and down; sector higher, sweep lower; finite time', () => {
  const land = Object.fromEntries(F.DRAWINGS.map(d => [d, F.oneCellLanding(0.8, 0.8, {drawing: d})]));
  for (const d of F.DRAWINGS) { assert.equal(land[d].status, 'landed'); assert.ok(land[d].time > 0 && land[d].time < 10); }
  assert.ok(land.sector.height > land.tent.height && land.tent.height > land.sweep.height);
  const far = F.oneCellLanding(2.0, 0.6, {drawing: 'tent'}); assert.ok(far.height < 1e-9); close(far.r, 1, 1e-6, 'floor rim');
  const asym = F.run([{label: 'x', x: 0.8, y: 0, h: 0.8}], {speedLaw: 'gradient_x_departure', maxTime: 50});
  assert.equal(asym.landed.x, null);
});

test('tucked cell frozen; neighbours attract around the axis', () => {
  const g = F.gradient([{x: 3, y: 0, h: 0.9}, {x: 2, y: 0, h: 0.6}], 'tent');
  assert.deepEqual(g[1], [0, 0, 0]);
  const a = Math.PI / 3, v = F.velocity([{x: 2, y: 0, h: 0.6, activation: 1}, {x: 2 * Math.cos(a), y: 2 * Math.sin(a), h: 0.6, activation: 1}], {drawing: 'tent'})[1];
  close(-Math.sin(a) * v[0] + Math.cos(a) * v[1], -0.0733, 5e-4, 'azimuthal pull at 60 deg');
});

test('Python parity with obelisk.regions and obelisk.flow', () => {
  const cases = [[[3, 0, 0.9], [2, 0, 0.3]], [[2.04, 0, 0.592], [2, 0, 0.3]], [[2, 0, 0.6], [1, 1.732, 0.6]], [[1.2, 0.3, 0.5], [-0.4, 1.1, 0.35], [0.2, -1.4, 0.7]]];
  const py = `import sys,json,types,os
src=os.path.abspath('../src'); m=types.ModuleType('obelisk'); m.__path__=[os.path.join(src,'obelisk')]; sys.modules['obelisk']=m; sys.path.insert(0,src)
from obelisk.geometry import Place
from obelisk import regions, flow
out=[]
for conf in json.load(sys.stdin):
  ps=[Place(*c) for c in conf]
  out.append({d: regions.drawing_gap(ps, d) for d in regions.DRAWINGS})
land={d: flow.one_cell_landing(0.8,0.8,flow.FlowSetting(drawing=d))['height'] for d in regions.DRAWINGS}
print(json.dumps({'gaps':out,'land':land}))`;
  const exp = JSON.parse(execFileSync(process.env.PYTHON || '/usr/bin/python3', ['-c', py], {input: JSON.stringify(cases), encoding: 'utf8'}));
  cases.forEach((conf, i) => { const pts = conf.map(([x, y, h]) => ({x, y, h})); for (const d of F.DRAWINGS) close(F.drawingGap(pts, d), exp.gaps[i][d], d === 'sector' ? 1e-9 : 1e-10, `${d} ${i}`); });
  for (const d of F.DRAWINGS) close(F.oneCellLanding(0.8, 0.8, {drawing: d}).height, exp.land[d], 1e-8, 'landing ' + d);
});
