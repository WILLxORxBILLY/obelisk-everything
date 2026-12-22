/**
 * [R-048] Eta = 3 four-mode full-pair equality certificate explorer (`F_4(3) = F_3(3) = Q*`).
 *
 * Implements `replay-audit.md` Project #3:
 *  - Preserves the certified decimal bracket as exact strings (never relying on JS float
 *    rounding for the proved interval).
 *  - Evaluates exact 3-mode / 4-mode full-pair score `R = 4 ||X||_op^2 / (Tr(X^2)^2 + Tr(T^2 X)^2)`
 *    in the eigenbasis of diagonal `G = diag(lambda_1, ..., lambda_n)`.
 *  - Separately labels `sampled` scores vs `proved` bounds with explicit artifact IDs.
 *  - Supports toggling between the certified unused-fourth-eigenline equality family
 *    (`lambda_4 in [-3/2, 3/2]`) and perturbed 4-mode candidates, with declared 3-coordinate
 *    projections and explicit omitted coordinates.
 */

export const R048_CERTIFICATE = Object.freeze({
  ruling: 'R-048',
  spectralDiameter: '3',
  equalityStatement: 'F_4(3) = F_3(3) = Q*',
  provedLowerDecimal: '10.001174053854020',
  provedUpperDecimal: '10.001174053854021',
  unusedEigenlineRange: Object.freeze(['-3/2', '3/2']),
  openScopeNote: 'F_n(3) for n >= 5 and the contrast-only optimum at eta = 3 remain open.',
  artifacts: Object.freeze({
    theoryNote: 'theory/acquisition/eta3-four-mode-equality.md',
    auditReport: 'reviews/20261124-eta3-four-mode-equality-audit.md',
    certificateBundle: 'engine/coherent_bridge/certificates/eta3_four_mode_equality/',
    automatedReplayTest: 'engine/coherent_bridge/test_eta3_four_mode_equality.py',
    archiveSha256: 'bfd6baa5d25beb5cdfbc6cd4be904dc733cd522b053eec040edd2fb5d191ff8a',
  }),
});

/**
 * Stationary 3-mode witness in the eigenbasis of G = diag(-3/2, 0, 3/2),
 * derived from `certificates/eta3_four_mode_equality/stationary.py`.
 */
export const STATIONARY_THREE_MODE = Object.freeze({
  levels: Object.freeze([-1.5, 0.0, 1.5]),
  uRe: Object.freeze([0.7068723294822765, 0.0209042965175954, -0.22491265595627213]),
  uIm: Object.freeze([0.0, 0.015034294519703503, -0.670136394608139]),
  vRe: Object.freeze([-0.7065958058018811, -0.02216264711559013, -0.22613685766891184]),
  vIm: Object.freeze([0.0, 0.03087962951868449, -0.6694324121077793]),
});

/**
 * Compute eigenvalues of a small complex Hermitian matrix via Jacobi rotations on its
 * 2n x 2n real symmetric block embedding [[Re A, -Im A], [Im A, Re A]].
 * Each eigenvalue of Hermitian A appears twice in the 2n x 2n real matrix.
 */
function hermitianSpectralRadius(re, im) {
  const n = re.length;
  const m = 2 * n;
  const A = Array.from({ length: m }, () => new Float64Array(m));
  for (let i = 0; i < n; i++) {
    for (let j = 0; j < n; j++) {
      A[i][j] = re[i][j];
      A[i][n + j] = -im[i][j];
      A[n + i][j] = im[i][j];
      A[n + i][n + j] = re[i][j];
    }
  }
  const maxIter = 80 * m * m;
  for (let iter = 0; iter < maxIter; iter++) {
    let p = 0;
    let q = 1;
    let maxOff = 0;
    for (let i = 0; i < m; i++) {
      for (let j = i + 1; j < m; j++) {
        const v = Math.abs(A[i][j]);
        if (v > maxOff) {
          maxOff = v;
          p = i;
          q = j;
        }
      }
    }
    if (maxOff < 1e-14) break;
    const app = A[p][p];
    const aqq = A[q][q];
    const apq = A[p][q];
    const tau = (aqq - app) / (2 * apq);
    const t = tau >= 0 ? 1 / (tau + Math.hypot(1, tau)) : -1 / (-tau + Math.hypot(1, tau));
    const c = 1 / Math.hypot(1, t);
    const s = t * c;
    A[p][p] = app - t * apq;
    A[q][q] = aqq + t * apq;
    A[p][q] = 0;
    A[q][p] = 0;
    for (let k = 0; k < m; k++) {
      if (k === p || k === q) continue;
      const akp = A[k][p];
      const akq = A[k][q];
      A[k][p] = c * akp - s * akq;
      A[p][k] = A[k][p];
      A[k][q] = s * akp + c * akq;
      A[q][k] = A[k][q];
    }
  }
  let radius = 0;
  for (let i = 0; i < m; i++) {
    radius = Math.max(radius, Math.abs(A[i][i]));
  }
  return radius;
}

function normalizeComplex(re, im) {
  let normSq = 0;
  for (let i = 0; i < re.length; i++) normSq += re[i] * re[i] + im[i] * im[i];
  const inv = 1 / Math.sqrt(normSq);
  return { re: re.map((x) => x * inv), im: im.map((x) => x * inv) };
}

/**
 * Evaluate exact full-pair acquisition score `R = 4 ||X||_op^2 / (Tr(X^2)^2 + Tr(T^2 X)^2)`
 * for diagonal generator `levels` and complex orthonormal ports `(u, v)`.
 *
 * Always tags the returned record as `scoreKind: 'sampled'` so finite samples are never
 * confused with the proved interval certificate in `R048_CERTIFICATE`.
 */
export function evaluateDiagonalFullPair(levels, uRe, uIm, vRe, vIm, label = 'candidate') {
  const n = levels.length;
  const u = normalizeComplex(uRe, uIm);
  const v = normalizeComplex(vRe, vIm);

  // T = u u^H - v v^H
  const tRe = Array.from({ length: n }, () => new Float64Array(n));
  const tIm = Array.from({ length: n }, () => new Float64Array(n));
  const xRe = Array.from({ length: n }, () => new Float64Array(n));
  const xIm = Array.from({ length: n }, () => new Float64Array(n));

  let s = 0; // Tr(X^2)
  for (let a = 0; a < n; a++) {
    for (let b = 0; b < n; b++) {
      const tr = u.re[a] * u.re[b] + u.im[a] * u.im[b] - (v.re[a] * v.re[b] + v.im[a] * v.im[b]);
      const ti = u.im[a] * u.re[b] - u.re[a] * u.im[b] - (v.im[a] * v.re[b] - v.re[a] * v.im[b]);
      tRe[a][b] = tr;
      tIm[a][b] = ti;
      // X_ab = T_ab / (1 + i (lam_a - lam_b)) = T_ab * (1 - i d) / (1 + d^2)
      const d = levels[a] - levels[b];
      const inv = 1 / (1 + d * d);
      const xr = (tr + ti * d) * inv;
      const xi = (ti - tr * d) * inv;
      xRe[a][b] = xr;
      xIm[a][b] = xi;
      s += xr * xr + xi * xi;
    }
  }

  // P = T^2 = u u^H + v v^H (since u perp v), compute j = Tr(P X)
  let j = 0;
  for (let a = 0; a < n; a++) {
    for (let b = 0; b < n; b++) {
      const pr = u.re[a] * u.re[b] + u.im[a] * u.im[b] + (v.re[a] * v.re[b] + v.im[a] * v.im[b]);
      const pi = u.im[a] * u.re[b] - u.re[a] * u.im[b] + (v.im[a] * v.re[b] - v.re[a] * v.im[b]);
      // Re(P_ab * X_ba) = pr * xRe[b][a] - pi * xIm[b][a]
      j += pr * xRe[b][a] - pi * xIm[b][a];
    }
  }

  const opNorm = hermitianSpectralRadius(xRe, xIm);
  const score = (4 * opNorm * opNorm) / (s * s + j * j);
  const sortedLevels = [...levels].sort((a, b) => a - b);
  const diameter = sortedLevels[n - 1] - sortedLevels[0];

  const uWeights = u.re.map((r, i) => r * r + u.im[i] * u.im[i]);
  const vWeights = v.re.map((r, i) => r * r + v.im[i] * v.im[i]);

  return {
    label,
    dimension: n,
    scoreKind: 'sampled',
    diameter,
    levels: [...levels],
    uWeights,
    vWeights,
    opNorm,
    traceX2: s,
    commonPowerTrace: j,
    sampledScore: score,
    projection: {
      axes: ['lambda_min', 'lambda_mid', 'lambda_max'],
      coordinates: [sortedLevels[0], sortedLevels[Math.floor(n / 2)], sortedLevels[n - 1]],
      omittedCoordinates:
        n === 4
          ? ['fourth eigenline lambda_4 (if unused or interior)', 'relative port phases']
          : ['relative port phases'],
    },
  };
}

/**
 * Construct the certified 4-mode equality configuration with an unused 4th eigenline
 * at `lambda4 in [-3/2, 3/2]` (optionally perturbed by mixing `eps` into the 4th line).
 */
export function buildFourModeWitness(lambda4, eps = 0, label = null) {
  if (lambda4 < -1.5 - 1e-12 || lambda4 > 1.5 + 1e-12) {
    throw new RangeError(`lambda4=${lambda4} lies outside certified diameter-3 band [-3/2, 3/2]`);
  }
  const c = Math.cos(eps);
  const s = Math.sin(eps);
  const levels = [...STATIONARY_THREE_MODE.levels, lambda4];
  const uRe = [...STATIONARY_THREE_MODE.uRe.map((x) => c * x), s];
  const uIm = [...STATIONARY_THREE_MODE.uIm.map((x) => c * x), 0];
  const vRe = [...STATIONARY_THREE_MODE.vRe, 0];
  const vIm = [...STATIONARY_THREE_MODE.vIm, 0];
  const name = label ?? (eps === 0 ? `unused-4th (lam4=${lambda4})` : `perturbed-4th (lam4=${lambda4}, eps=${eps})`);
  return evaluateDiagonalFullPair(levels, uRe, uIm, vRe, vIm, name);
}

function escapeHtml(str) {
  return String(str)
    .replaceAll('&', '&amp;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;')
    .replaceAll('"', '&quot;');
}

/**
 * Render a WebGL-independent HTML score/interval table separating proved bounds from samples.
 */
export function renderEta3ExplorerHtml(candidates) {
  const rows = candidates
    .map(
      (c) =>
        `<tr data-label="${escapeHtml(c.label)}" data-kind="${escapeHtml(c.scoreKind)}">` +
        `<td>${escapeHtml(c.label)}</td>` +
        `<td>${escapeHtml(c.scoreKind)}</td>` +
        `<td>${c.dimension}</td>` +
        `<td>${c.diameter.toFixed(6)}</td>` +
        `<td>${c.sampledScore.toFixed(12)}</td>` +
        `<td>${escapeHtml(c.projection.omittedCoordinates.join('; '))}</td>` +
        `</tr>`,
    )
    .join('\n');
  return (
    `<section class="obelisk-eta3-explorer" data-ruling="${R048_CERTIFICATE.ruling}" ` +
    `data-proved-lo="${R048_CERTIFICATE.provedLowerDecimal}" data-proved-hi="${R048_CERTIFICATE.provedUpperDecimal}">\n` +
    `<p data-kind="proved">Proved [${R048_CERTIFICATE.ruling}]: ${R048_CERTIFICATE.equalityStatement}, ` +
    `${R048_CERTIFICATE.provedLowerDecimal} &lt; Q* &lt; ${R048_CERTIFICATE.provedUpperDecimal} ` +
    `(audit: ${escapeHtml(R048_CERTIFICATE.artifacts.auditReport)}). ` +
    `${escapeHtml(R048_CERTIFICATE.openScopeNote)}</p>\n` +
    `<table><thead><tr><th>Configuration</th><th>Kind</th><th>n</th><th>Diameter</th>` +
    `<th>Sampled R</th><th>Omitted coordinates</th></tr></thead>\n` +
    `<tbody>\n${rows}\n</tbody></table>\n</section>`
  );
}
