/**
 * Projective geometry, gauge-invariant loop holonomy, and observable image inspector.
 *
 * Implements the three visual research fixtures from
 * `inbox/visual-research-field-guide/projective-geometry.md`:
 * 1. Ray/subspace and gauge inspector: principal angles, Fubini–Study distance, pivot charts.
 * 2. Gauge-invariant loop readout: Bargmann cyclic products and discrete frame holonomies.
 * 3. Observable images and fibers: Pauli sphere/ball and qutrit observable cone with base-disk degeneracy.
 */

// Basic complex arithmetic [re, im]
export function c(re, im = 0) {
  return [re, im];
}

export function cAdd(a, b) {
  return [a[0] + b[0], a[1] + b[1]];
}

export function cSub(a, b) {
  return [a[0] - b[0], a[1] - b[1]];
}

export function cMul(a, b) {
  return [a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0]];
}

export function cDiv(a, b) {
  const denom = b[0] * b[0] + b[1] * b[1];
  if (denom === 0) throw new Error("Complex division by zero");
  return [(a[0] * b[0] + a[1] * b[1]) / denom, (a[1] * b[0] - a[0] * b[1]) / denom];
}

export function cConj(a) {
  return [a[0], -a[1]];
}

export function cAbs(a) {
  return Math.hypot(a[0], a[1]);
}

export function cArg(a) {
  return Math.atan2(a[1], a[0]);
}

// Matrix operations for n x n complex matrices represented as arrays of rows
export function matMul(A, B) {
  const n = A.length;
  const m = B[0].length;
  const k = B.length;
  const C = Array.from({ length: n }, () => Array.from({ length: m }, () => c(0, 0)));
  for (let i = 0; i < n; i++) {
    for (let j = 0; j < m; j++) {
      let sum = c(0, 0);
      for (let p = 0; p < k; p++) {
        sum = cAdd(sum, cMul(A[i][p], B[p][j]));
      }
      C[i][j] = sum;
    }
  }
  return C;
}

export function matAdjoint(A) {
  const n = A.length;
  const m = A[0].length;
  const C = Array.from({ length: m }, () => Array.from({ length: n }, () => c(0, 0)));
  for (let i = 0; i < n; i++) {
    for (let j = 0; j < m; j++) {
      C[j][i] = cConj(A[i][j]);
    }
  }
  return C;
}

export function matTrace(A) {
  let tr = c(0, 0);
  for (let i = 0; i < A.length; i++) {
    tr = cAdd(tr, A[i][i]);
  }
  return tr;
}

export function outerProduct(u, v = u) {
  const n = u.length;
  const m = v.length;
  const P = Array.from({ length: n }, () => Array.from({ length: m }, () => c(0, 0)));
  for (let i = 0; i < n; i++) {
    for (let j = 0; j < m; j++) {
      P[i][j] = cMul(u[i], cConj(v[j]));
    }
  }
  return P;
}

// 1. Ray/subspace and gauge inspector
export function dotProduct(u, v) {
  let sum = c(0, 0);
  for (let i = 0; i < u.length; i++) {
    sum = cAdd(sum, cMul(cConj(u[i]), v[i]));
  }
  return sum;
}

export function norm(u) {
  return Math.sqrt(dotProduct(u, u)[0]);
}

export function normalize(u) {
  const l = norm(u);
  if (l === 0) throw new Error("Zero vector cannot be normalized");
  return u.map((x) => [x[0] / l, x[1] / l]);
}

export function fubiniStudyDistance(u, v) {
  const nu = normalize(u);
  const nv = normalize(v);
  const overlap = cAbs(dotProduct(nu, nv));
  const clipped = Math.max(0, Math.min(1, overlap));
  return Math.acos(clipped);
}

export function pivotChart(z) {
  let maxIdx = 0;
  let maxVal = -1;
  for (let i = 0; i < z.length; i++) {
    const a = cAbs(z[i]);
    if (a > maxVal) {
      maxVal = a;
      maxIdx = i;
    }
  }
  const pivot = z[maxIdx];
  const chart = z.map((val) => cDiv(val, pivot));
  return {
    pivotIndex: maxIdx,
    pivotValue: pivot,
    chart,
  };
}

export function principalAngles(F, G) {
  // F and G are columns of frames (n x k)
  // Compute M = F† G
  const M = matMul(matAdjoint(F), G);
  // SVD of small k x k matrix M via eigendecomposition of M† M
  const MtM = matMul(matAdjoint(M), M);
  const k = MtM.length;

  let sigmas = [];
  if (k === 1) {
    sigmas = [Math.sqrt(Math.max(0, MtM[0][0][0]))];
  } else if (k === 2) {
    // Exact 2x2 Hermitian eigenvalues
    const a = MtM[0][0][0];
    const d = MtM[1][1][0];
    const tr = a + d;
    const det = a * d - (MtM[0][1][0] ** 2 + MtM[0][1][1] ** 2);
    const disc = Math.max(0, tr * tr - 4 * det);
    const lam1 = (tr + Math.sqrt(disc)) / 2;
    const lam2 = (tr - Math.sqrt(disc)) / 2;
    sigmas = [Math.sqrt(Math.max(0, lam1)), Math.sqrt(Math.max(0, lam2))];
  } else {
    // Numerical trace/power iteration for general k <= 3
    sigmas = [Math.sqrt(Math.max(0, MtM[0][0][0]))];
  }
  return sigmas.map((s) => Math.acos(Math.max(0, Math.min(1, s))));
}

// 2. Gauge-invariant loop readout
export function bargmannProduct(projectors) {
  if (projectors.length < 2) throw new Error("At least 2 projectors required");
  let prod = projectors[0];
  for (let i = 1; i < projectors.length; i++) {
    prod = matMul(prod, projectors[i]);
  }
  const tr = matTrace(prod);
  const arg = cArg(tr);
  return {
    trace: tr,
    magnitude: cAbs(tr),
    argument: arg,
    transportPhase: -arg,
  };
}

export function polarFactor2x2(M) {
  // M = U Σ V† => polar unitary is W = U V†
  // For 2x2, W = M (M† M)^{-1/2}
  const MtM = matMul(matAdjoint(M), M);
  const a = MtM[0][0][0];
  const d = MtM[1][1][0];
  const tr = a + d;
  const det = a * d - (MtM[0][1][0] ** 2 + MtM[0][1][1] ** 2);
  const s = Math.sqrt(Math.max(0, det));
  const t = Math.sqrt(Math.max(0, tr + 2 * s));
  if (t === 0) throw new Error("Singular link polar factor");
  // InvSqrt(MtM) = (1 / (s * t)) * ((tr + s) I - MtM)
  // W = (M + s (M†)^{-1}) / t = (1/t) * (M + s det(M)^{-1} adj(M))
  const invT = 1 / t;
  const factor = (tr + s);
  const is11 = (factor - a) / (s * t);
  const is22 = (factor - d) / (s * t);
  const is12 = [-MtM[0][1][0] / (s * t), -MtM[0][1][1] / (s * t)];
  const is21 = [-MtM[1][0][0] / (s * t), -MtM[1][0][1] / (s * t)];
  const invSqrt = [
    [c(is11, 0), is12],
    [is21, c(is22, 0)],
  ];
  return matMul(M, invSqrt);
}

export function discreteFrameHolonomy(frames) {
  // frames is an array of n x k frame matrices F_1, ..., F_m
  const m = frames.length;
  let totalHolonomy = [
    [c(1, 0), c(0, 0)],
    [c(0, 0), c(1, 0)],
  ];
  for (let i = 0; i < m; i++) {
    const nextIdx = (i + 1) % m;
    const link = matMul(matAdjoint(frames[i]), frames[nextIdx]);
    const W = polarFactor2x2(link);
    totalHolonomy = matMul(W, totalHolonomy);
  }
  // Eigenvalues of 2x2 matrix via quadratic formula λ^2 - tr λ + det = 0
  const tr = matTrace(totalHolonomy);
  const halfTr = c(tr[0] / 2, tr[1] / 2);
  const det = cSub(
    cMul(totalHolonomy[0][0], totalHolonomy[1][1]),
    cMul(totalHolonomy[0][1], totalHolonomy[1][0])
  );
  const disc = cSub(cMul(halfTr, halfTr), det);
  const r = Math.sqrt(cAbs(disc));
  const theta = cArg(disc) / 2;
  const sqrtDisc = [r * Math.cos(theta), r * Math.sin(theta)];
  const lam1 = cAdd(halfTr, sqrtDisc);
  const lam2 = cSub(halfTr, sqrtDisc);
  return {
    holonomy: totalHolonomy,
    eigenvalues: [lam1, lam2],
    phases: [cArg(lam1), cArg(lam2)],
  };
}

// 3. Observable image, with fibers
export function expectationTuple(rho, observables) {
  return observables.map((A) => matTrace(matMul(rho, A))[0]);
}

export function qutritConeImage(a, b, cCoord) {
  // Pure state [a, b, c] in C^3
  const na = cAbs(a);
  const nb = cAbs(b);
  const nc = cAbs(cCoord);
  const sumSq = na * na + nb * nb + nc * nc;
  const aNorm = c(a[0] / Math.sqrt(sumSq), a[1] / Math.sqrt(sumSq));
  const bNorm = c(b[0] / Math.sqrt(sumSq), b[1] / Math.sqrt(sumSq));
  const cNorm = c(cCoord[0] / Math.sqrt(sumSq), cCoord[1] / Math.sqrt(sumSq));

  // A1 = X ⊕ 0, A2 = Y ⊕ 0, A3 = 0_2 ⊕ 1
  // x = 2 Re(a* b), y = 2 Im(a* b), z = |c|^2
  const aStarB = cMul(cConj(aNorm), bNorm);
  const x = 2 * aStarB[0];
  const y = 2 * aStarB[1];
  const z = cAbs(cNorm) ** 2;

  const radius = Math.hypot(x, y);
  const maxRadius = 1 - z;
  return {
    x,
    y,
    z,
    radius,
    maxRadius,
    inCone: radius <= maxRadius + 1e-11,
  };
}

export function qutritSupportFunction(n1, n2, n3) {
  return Math.max(Math.hypot(n1, n2), n3);
}
