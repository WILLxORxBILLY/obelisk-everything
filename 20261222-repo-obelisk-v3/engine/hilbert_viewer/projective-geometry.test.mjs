import test from "node:test";
import assert from "node:assert/strict";
import {
  c,
  cMul,
  dotProduct,
  normalize,
  fubiniStudyDistance,
  pivotChart,
  outerProduct,
  bargmannProduct,
  discreteFrameHolonomy,
  expectationTuple,
  qutritConeImage,
  qutritSupportFunction,
} from "./projective-geometry.mjs";

test("Projective geometry: ray gauge and pivot charts", () => {
  // Test vector z = (1, i, 0) / √2
  const isqrt2 = 1 / Math.sqrt(2);
  const z = [c(isqrt2, 0), c(0, isqrt2), c(0, 0)];

  // Global phase rotation e^{i α} z
  const alpha = 1.2345;
  const phase = c(Math.cos(alpha), Math.sin(alpha));
  const zPhased = z.map((val) => cMul(val, phase));

  // Projectors P_z and P_{zPhased} must match exactly
  const Pz = outerProduct(z);
  const PzPhased = outerProduct(zPhased);
  for (let i = 0; i < 3; i++) {
    for (let j = 0; j < 3; j++) {
      assert.ok(Math.abs(Pz[i][j][0] - PzPhased[i][j][0]) < 1e-12);
      assert.ok(Math.abs(Pz[i][j][1] - PzPhased[i][j][1]) < 1e-12);
    }
  }

  // Pivot charts divide by largest component, canceling global phase
  const chart1 = pivotChart(z);
  const chart2 = pivotChart(zPhased);
  assert.equal(chart1.pivotIndex, chart2.pivotIndex);
  for (let i = 0; i < 3; i++) {
    assert.ok(Math.abs(chart1.chart[i][0] - chart2.chart[i][0]) < 1e-12);
    assert.ok(Math.abs(chart1.chart[i][1] - chart2.chart[i][1]) < 1e-12);
  }

  // Distance between z and zPhased is 0
  const dSelf = fubiniStudyDistance(z, zPhased);
  assert.ok(dSelf < 1e-12);

  // Orthogonal vector w = (0, 0, 1) has distance π/2
  const w = [c(0, 0), c(0, 0), c(1, 0)];
  const dOrtho = fubiniStudyDistance(z, w);
  assert.ok(Math.abs(dOrtho - Math.PI / 2) < 1e-12);
});

test("Projective geometry: gauge-invariant loop readout and Bargmann product", () => {
  // Standard qubit triangle:
  // A = |0⟩
  // B = (|0⟩ + |1⟩) / √2
  // C = (|0⟩ + i|1⟩) / √2
  const isqrt2 = 1 / Math.sqrt(2);
  const A = [c(1, 0), c(0, 0)];
  const B = [c(isqrt2, 0), c(isqrt2, 0)];
  const C = [c(isqrt2, 0), c(0, isqrt2)];

  // Edge lengths: all three FS distances must be π/4
  const dAB = fubiniStudyDistance(A, B);
  const dBC = fubiniStudyDistance(B, C);
  const dCA = fubiniStudyDistance(C, A);
  assert.ok(Math.abs(dAB - Math.PI / 4) < 1e-12, `dAB = ${dAB}`);
  assert.ok(Math.abs(dBC - Math.PI / 4) < 1e-12, `dBC = ${dBC}`);
  assert.ok(Math.abs(dCA - Math.PI / 4) < 1e-12, `dCA = ${dCA}`);

  // Projectors
  const PA = outerProduct(A);
  const PB = outerProduct(B);
  const PC = outerProduct(C);

  // Forward cycle: tr(P_A P_B P_C) = (1 + i) / 4
  const resForward = bargmannProduct([PA, PB, PC]);
  assert.ok(Math.abs(resForward.trace[0] - 0.25) < 1e-12);
  assert.ok(Math.abs(resForward.trace[1] - 0.25) < 1e-12);
  assert.ok(Math.abs(resForward.argument - Math.PI / 4) < 1e-12);
  assert.ok(Math.abs(resForward.transportPhase - (-Math.PI / 4)) < 1e-12);

  // Reverse cycle: tr(P_A P_C P_B) = (1 - i) / 4
  const resReverse = bargmannProduct([PA, PC, PB]);
  assert.ok(Math.abs(resReverse.trace[0] - 0.25) < 1e-12);
  assert.ok(Math.abs(resReverse.trace[1] - (-0.25)) < 1e-12);
  assert.ok(Math.abs(resReverse.argument - (-Math.PI / 4)) < 1e-12);
  assert.ok(Math.abs(resReverse.transportPhase - (Math.PI / 4)) < 1e-12);

  // Replacing B by |1⟩ gives zero overlap
  const orthoB = [c(0, 0), c(1, 0)];
  const resZero = bargmannProduct([PA, outerProduct(orthoB), PC]);
  assert.ok(resZero.magnitude < 1e-12);
});

test("Projective geometry: discrete frame holonomy with spectator mode", () => {
  // Rank-2 frames with spectator e3 appended in C^3:
  // F_A = [|0⟩, e3]
  // F_B = [B, e3]
  // F_C = [C, e3]
  const isqrt2 = 1 / Math.sqrt(2);
  const FA = [
    [c(1, 0), c(0, 0)],
    [c(0, 0), c(0, 0)],
    [c(0, 0), c(1, 0)],
  ];
  const FB = [
    [c(isqrt2, 0), c(0, 0)],
    [c(isqrt2, 0), c(0, 0)],
    [c(0, 0), c(1, 0)],
  ];
  const FC = [
    [c(isqrt2, 0), c(0, 0)],
    [c(0, isqrt2), c(0, 0)],
    [c(0, 0), c(1, 0)],
  ];

  const holonomyResult = discreteFrameHolonomy([FA, FB, FC]);
  // Eigenvalues must be {1, exp(±i π / 4)}
  const absPhases = holonomyResult.phases.map((p) => Math.abs(p)).sort((a, b) => a - b);
  assert.ok(absPhases[0] < 1e-6);
  assert.ok(Math.abs(absPhases[1] - Math.PI / 4) < 1e-6);
});

test("Projective geometry: observable image and qutrit cone base-disk degeneracy", () => {
  // Qutrit pure states with observables A1 = X ⊕ 0, A2 = Y ⊕ 0, A3 = 0_2 ⊕ 1
  // All pure states must lie on or inside the expectation cone x^2 + y^2 <= (1 - z)^2, 0 <= z <= 1
  const samples = [
    [c(1, 0), c(0, 0), c(0, 0)], // e1 => (0, 0, 0)
    [c(0, 0), c(1, 0), c(0, 0)], // e2 => (0, 0, 0)
    [c(0, 0), c(0, 0), c(1, 0)], // e3 => (0, 0, 1) tip
    [c(1 / Math.sqrt(2), 0), c(1 / Math.sqrt(2), 0), c(0, 0)], // (1, 0, 0) base boundary
    [c(1 / Math.sqrt(2), 0), c(0, 1 / Math.sqrt(2)), c(0, 0)], // (0, 1, 0) base boundary
    [c(0.5, 0), c(0.5, 0), c(1 / Math.sqrt(2), 0)], // intermediate height z = 1/2
  ];

  for (const [a, b, cCoord] of samples) {
    const pt = qutritConeImage(a, b, cCoord);
    assert.ok(pt.inCone, `Point (${pt.x}, ${pt.y}, ${pt.z}) must lie in the cone`);
    assert.ok(pt.z >= -1e-12 && pt.z <= 1 + 1e-12);
  }

  // Base disk degeneracy: e1 and e2 are orthogonal pure states, both mapping to (0, 0, 0)
  const ptE1 = qutritConeImage(c(1, 0), c(0, 0), c(0, 0));
  const ptE2 = qutritConeImage(c(0, 0), c(1, 0), c(0, 0));
  assert.ok(Math.hypot(ptE1.x, ptE1.y, ptE1.z) < 1e-12);
  assert.ok(Math.hypot(ptE2.x, ptE2.y, ptE2.z) < 1e-12);

  // Support function verification against max(hypot(n1, n2), n3)
  assert.ok(Math.abs(qutritSupportFunction(1, 0, 0) - 1) < 1e-12);
  assert.ok(Math.abs(qutritSupportFunction(0, 0, 1) - 1) < 1e-12);
  assert.ok(Math.abs(qutritSupportFunction(0.6, 0.8, 0.5) - 1.0) < 1e-12);
  assert.ok(Math.abs(qutritSupportFunction(0.3, 0.4, 0.9) - 0.9) < 1e-12);
});
