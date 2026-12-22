import assert from 'node:assert/strict';
import fs from 'node:fs';
import path from 'node:path';
import test from 'node:test';
import { fileURLToPath } from 'node:url';

import { formatOperabilityRow, renderOperabilityStripHtml } from './operability-strip.mjs';

const HERE = path.dirname(fileURLToPath(import.meta.url));
const PROBE_RESULTS = path.resolve(HERE, '../../lab/operable_dynamism_probe/results.json');

test('inoperative (L1 off) renders no-value reasons, never zero', () => {
  const row = formatOperabilityRow({
    label: 'sensor_disconnected',
    L1: { operative: false, reason: 'port disconnected' },
    capacity: 1.0,
    L2: 0.0,
    L3: 0.0,
    D: 0.0,
  });
  assert.equal(row.operative, false);
  assert.equal(row.state, 'inoperative');
  assert.equal(row.L2, null);
  assert.equal(row.L3, null);
  assert.equal(row.D, null);
  assert.match(row.display.L2, /^— \(inoperative/);
  assert.match(row.display.L3, /^— \(inoperative/);
  assert.match(row.display.D, /^— \(inoperative/);
});

test('missing declared capacity Q* refuses to fit a constant', () => {
  const row = formatOperabilityRow({
    label: 'undeclared_capacity',
    L1: true,
    capacity: null,
    eta: 0.75,
    L2: null,
    L3: 0.4,
    D: null,
  });
  assert.equal(row.state, 'missing_capacity');
  assert.equal(row.L2, null);
  assert.equal(row.D, null);
  assert.match(row.display.capacity, /missing Q\*/);
  assert.match(row.display.L2, /missing Q\*/);
  assert.match(row.display.D, /missing Q\*/);
});

test('rest vs excited stasis both have D = 0 but are distinguished by primary pair (L2, L3)', () => {
  const rest = formatOperabilityRow({
    label: 'rest',
    capacity: 1.0,
    eta: 0.0,
    L2: 0.0,
    L3: null,
    D: 0.0,
    motion: 0.0,
    purity: 1.0,
    connectivity: 0.0,
  });
  const stasis = formatOperabilityRow({
    label: 'stationary_ground',
    capacity: 1.0,
    eta: 1.0,
    L2: 1.0,
    L3: 1.0,
    D: 0.0,
    motion: 0.0,
    purity: 1.0,
    connectivity: 0.737,
  });
  assert.equal(rest.state, 'rest');
  assert.equal(stasis.state, 'excited_stasis');
  assert.equal(rest.D, 0);
  assert.equal(stasis.D, 0);
  assert.equal(rest.L3, null);
  assert.equal(stasis.L3, 1.0);
  assert.match(rest.display.L3, /^— \(rest/);
  assert.equal(stasis.display.L3, '1.000');
  assert.notEqual(rest.display.primaryPair, stasis.display.primaryPair);
  assert.equal(rest.warnings.length, 0);
  assert.equal(stasis.warnings.length, 0);
});

test('over-capacity state shows L2 capped at 1 with explicit over-capacity badge', () => {
  const row = formatOperabilityRow({
    label: 'over_capacity_burst',
    capacity: 1.0,
    eta: 1.8,
    L2: 1.0,
    L3: 0.25,
    D: 0.75,
    motion: 0.75,
    purity: 1.0,
    connectivity: 1.0,
  });
  assert.equal(row.state, 'over_capacity');
  assert.match(row.display.L2, /1\.000 \(capped/);
  assert.equal(row.warnings.length, 0);
});

test('live lab/operable_dynamism_probe/results.json passes canon contract with zero warnings', () => {
  const data = JSON.parse(fs.readFileSync(PROBE_RESULTS, 'utf8'));
  assert.ok(Array.isArray(data.rows) && data.rows.length >= 5);
  const formatted = data.rows.map((r) => formatOperabilityRow({ ...r, capacity: 1.0 }));
  for (const row of formatted) {
    assert.deepEqual(row.warnings, [], `Unexpected warnings on ${row.label}: ${row.warnings.join('; ')}`);
  }
  const byLabel = Object.fromEntries(formatted.map((r) => [r.label, r]));
  assert.equal(byLabel.rest.state, 'rest');
  assert.equal(byLabel.stationary_ground.state, 'excited_stasis');
  assert.equal(byLabel.contiguous_arc.state, 'at_capacity');
  assert.ok(byLabel.contiguous_arc.D > byLabel.three_separated_blobs.D);

  const html = renderOperabilityStripHtml(data.rows.map((r) => ({ ...r, capacity: 1.0 })));
  assert.match(html, /data-contract="R-042,R-045,R-046"/);
  assert.match(html, /data-label="rest" data-state="rest"/);
  assert.match(html, /data-label="stationary_ground" data-state="excited_stasis"/);
  assert.match(html, /— \(rest: L2 = 0\)/);
});

test('flags inconsistent producer values rather than silently overwriting them', () => {
  const bad = formatOperabilityRow({
    label: 'corrupted_record',
    capacity: 1.0,
    L2: 0.8,
    L3: 0.5,
    D: 0.99, // wrong: should be 0.4
    motion: 0.5,
    purity: 1.0,
    connectivity: 0.5, // wrong: 1 - 0.25 = 0.75 != 0.5
  });
  assert.equal(bad.warnings.length, 2);
});
