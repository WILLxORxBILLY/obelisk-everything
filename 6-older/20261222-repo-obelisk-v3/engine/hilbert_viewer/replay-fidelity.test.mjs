import assert from 'node:assert/strict';
import fs from 'node:fs';
import path from 'node:path';
import test from 'node:test';
import { fileURLToPath } from 'node:url';

import {
  cellGeometry,
  compareReplayPayloads,
  extractModelDataFromHtml,
  inspectReplayEvent,
  renderFidelityTableHtml,
} from './replay-fidelity.mjs';

const HERE = path.dirname(fileURLToPath(import.meta.url));
const LAB_DIR = path.resolve(HERE, '../../lab/native_cell_rival_geometry');
const CANVAS_REPLAY = path.join(LAB_DIR, 'replay.html');
const THREE_REPLAY = path.join(LAB_DIR, 'replay-3d.html');

test('Canvas replay.html and Three.js replay-3d.html embed identical scientific payloads', () => {
  const data2d = extractModelDataFromHtml(fs.readFileSync(CANVAS_REPLAY, 'utf8'));
  const data3d = extractModelDataFromHtml(fs.readFileSync(THREE_REPLAY, 'utf8'));
  const diffs = compareReplayPayloads(data2d, data3d, 1e-12);
  assert.deepEqual(diffs, [], `Payload mismatch between replay.html and replay-3d.html: ${diffs.join('; ')}`);
  assert.ok(data3d.cells.length > 0);
  assert.ok(data3d.truth.length >= 2);
});

test('selected cell obeys canon geometry ([R-005], [R-033], [R-034]) and d=0 coalesces to one spot', () => {
  const data = extractModelDataFromHtml(fs.readFileSync(THREE_REPLAY, 'utf8'));
  const sel = data.cells[data.selected];
  const g = cellGeometry(sel, 1.0);

  // Equal perpendicular arms of length d, axle of length sqrt(2)*d
  assert.ok(g.departure > 0, 'selected interior-casting cell should have positive departure');
  assert.ok(Math.abs(g.armRLength - g.departure) < 1e-12);
  assert.ok(Math.abs(g.armVLength - g.departure) < 1e-12);
  assert.ok(Math.abs(g.armDot) < 1e-12, 'arms must be perpendicular');
  assert.ok(Math.abs(g.axleLength - Math.SQRT2 * g.departure) < 1e-12);

  // Involution Phi(Phi(P)) = P: swapping (a, b) maps Phi(P) back to P
  const gRefl = cellGeometry({ a: sel.b, b: sel.a, theta: sel.theta }, 1.0);
  for (let i = 0; i < 3; i++) {
    assert.ok(Math.abs(gRefl.P[i] - g.PhiP[i]) < 1e-12);
    assert.ok(Math.abs(gRefl.PhiP[i] - g.P[i]) < 1e-12);
  }

  // Canonical r=0.8, h=0.6 worked check from replay-audit.md: a=0.6, b=0.2 => d=0.4, J=0.5
  const worked = cellGeometry({ a: 0.6, b: 0.2, theta: 0.0 }, 1.0);
  assert.ok(Math.abs(worked.departure - 0.4) < 1e-12);
  assert.ok(Math.abs(worked.volumeJacobian - 0.5) < 1e-12);

  // Coalesced boundary cell (d = 0): P, Phi(P), P_r, P_v all coincide at one spot
  const coalesced = data.cells.find((c) => c.coalesced);
  assert.ok(coalesced, 'shipped replay should include a coalesced d=0 boundary cell');
  const gc = cellGeometry(coalesced, 1.0);
  assert.equal(gc.coalesced, true);
  assert.ok(Math.abs(gc.armRLength) < 1e-12);
  assert.ok(Math.abs(gc.armVLength) < 1e-12);
  assert.ok(Math.abs(gc.axleLength) < 1e-12);
  for (let i = 0; i < 3; i++) {
    assert.ok(Math.abs(gc.P[i] - gc.PhiP[i]) < 1e-12);
    assert.ok(Math.abs(gc.P[i] - gc.Pr[i]) < 1e-12);
    assert.ok(Math.abs(gc.P[i] - gc.Pv[i]) < 1e-12);
  }
});

test('event switch changes highlighted endpoint without changing shared projection basis', () => {
  const data = extractModelDataFromHtml(fs.readFileSync(THREE_REPLAY, 'utf8'));
  const ev0 = inspectReplayEvent(data, 0);
  const evLast = inspectReplayEvent(data, data.truth.length - 1);

  assert.deepEqual(ev0.pcShare, evLast.pcShare, 'projection basis share must not change on event switch');
  assert.equal(ev0.selectedCellIndex, evLast.selectedCellIndex);
  const moved =
    Math.hypot(
      evLast.truth[0] - ev0.truth[0],
      evLast.truth[1] - ev0.truth[1],
      evLast.truth[2] - ev0.truth[2],
    ) > 1e-9;
  assert.ok(moved, 'distinct events should highlight distinct truth endpoints');

  // WebGL-independent HTML data table exposes both events and forecasts cleanly
  const html = renderFidelityTableHtml(data, [0, data.truth.length - 1]);
  assert.match(html, /class="obelisk-replay-fidelity"/);
  assert.match(html, /data-event="0"/);
  assert.match(html, new RegExp(`data-event="${data.truth.length - 1}"`));
});
