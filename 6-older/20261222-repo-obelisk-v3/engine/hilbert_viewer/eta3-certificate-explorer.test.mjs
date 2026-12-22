import assert from 'node:assert/strict';
import test from 'node:test';

import {
  buildFourModeWitness,
  R048_CERTIFICATE,
  renderEta3ExplorerHtml,
} from './eta3-certificate-explorer.mjs';

test('R-048 certificate preserves exact decimal bracket strings and provenance IDs', () => {
  assert.equal(R048_CERTIFICATE.ruling, 'R-048');
  assert.equal(typeof R048_CERTIFICATE.provedLowerDecimal, 'string');
  assert.equal(typeof R048_CERTIFICATE.provedUpperDecimal, 'string');
  assert.equal(R048_CERTIFICATE.provedLowerDecimal, '10.001174053854020');
  assert.equal(R048_CERTIFICATE.provedUpperDecimal, '10.001174053854021');
  assert.match(R048_CERTIFICATE.openScopeNote, /n >= 5/);
  assert.equal(
    R048_CERTIFICATE.artifacts.auditReport,
    'reviews/20261124-eta3-four-mode-equality-audit.md',
  );
});

test('varying the unused fourth eigenline across [-3/2, 3/2] leaves the equality score invariant', () => {
  const testLevels = [-1.5, -1.1, 0.0, 0.42, 1.37, 1.5];
  const results = testLevels.map((lam4) => buildFourModeWitness(lam4, 0));
  const lo = Number(R048_CERTIFICATE.provedLowerDecimal);
  const hi = Number(R048_CERTIFICATE.provedUpperDecimal);
  const ref = results[0].sampledScore;

  for (const res of results) {
    assert.equal(res.dimension, 4);
    assert.equal(res.scoreKind, 'sampled');
    assert.ok(Math.abs(res.diameter - 3.0) < 1e-12);
    assert.ok(Math.abs(res.sampledScore - ref) < 1e-13, `score varied at lam4=${res.levels[3]}`);
    assert.ok(res.sampledScore >= lo - 1e-12 && res.sampledScore <= hi + 1e-12);
    assert.equal(res.uWeights[3], 0);
    assert.equal(res.vWeights[3], 0);
  }

  assert.throws(() => buildFourModeWitness(1.6, 0), RangeError);
});

test('perturbing into the fourth eigenline drops sampled score strictly below Q* and HTML separates proved vs sampled', () => {
  const eqCase = buildFourModeWitness(0.5, 0, 'certified-unused-4th');
  const perturbed = buildFourModeWitness(0.5, 0.15, 'perturbed-candidate');

  assert.ok(perturbed.sampledScore < eqCase.sampledScore - 1e-4);
  assert.equal(perturbed.scoreKind, 'sampled');
  assert.ok(perturbed.projection.omittedCoordinates.length >= 2);

  const html = renderEta3ExplorerHtml([eqCase, perturbed]);
  assert.match(html, /data-ruling="R-048"/);
  assert.match(html, /data-proved-lo="10\.001174053854020"/);
  assert.match(html, /data-proved-hi="10\.001174053854021"/);
  assert.match(html, /data-kind="proved"/);
  assert.match(html, /data-label="perturbed-candidate" data-kind="sampled"/);
});
