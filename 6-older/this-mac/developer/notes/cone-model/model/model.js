/* model.js: the mathematics of the cone model, ported from py/cone_model.py and py/wave_facet.py.
   Pure: no DOM, no three.js. Every other file calls this one. Agent-written 2026-11-07; version 3 (S8, S9,
   FORMAL-MODEL section 10) and version 4 (FORMAL-MODEL section 11: facts inside a flat cone, expressions in the
   hyperbolic outside), version 6 (the chart that draws the inside to scale) and version 7 (expression waves outside
   the cone; version 5's room layer removed) and version 8 (the wave coloured by accord with A, its readout in
   accord bands and direction quadrants) and version 9 (level shapes measured from A; true proportions) and
   version 10 (depth like time or like distance; the walk; the order-only picture) agent-written 2026-11-08.
   Coordinates: page (x, y, z) in [-1, 1]; page depth d = 1 - y in [0, 2]. H is the depth of the floor in curvature
   units; depth in curvature units is D = H d / 2, which by S8 (45 degrees) is also the cone's radius there.
   Version 6: a page position w is read through r = |g(w)|, with g(w) = (w - c)/(1 - conj(c) w) the apex recentring
   (c = (x_A, z_A)), now a recentring of the picture and not an isometry, and through chartRadius / modelRadius
   below, the one place where a model radius becomes a drawn radius and back. */
(function (root) {
  'use strict';

  // ------------------------------------------------------------ complex numbers as [re, im]
  function cadd(a, b) { return [a[0] + b[0], a[1] + b[1]]; }
  function csub(a, b) { return [a[0] - b[0], a[1] - b[1]]; }
  function cmul(a, b) { return [a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0]]; }
  function conj(a) { return [a[0], -a[1]]; }
  function cdiv(a, b) { var n = b[0] * b[0] + b[1] * b[1]; return [(a[0] * b[0] + a[1] * b[1]) / n, (a[1] * b[0] - a[0] * b[1]) / n]; }
  function cabs(a) { return Math.hypot(a[0], a[1]); }

  // ------------------------------------------------------------ the apex recentring

  /** The recentring g sending the apex c to the origin of the picture (Theorem 3A.1; since version 6 not an isometry). */
  function toChart(p, c) { return cdiv(csub(p, c), csub([1, 0], cmul(conj(c), p))); }
  /** Its inverse f(w) = (w + c)/(1 + conj(c) w). */
  function fromChart(w, c) { return cdiv(cadd(w, c), cadd([1, 0], cmul(conj(c), w))); }
  /** |g'(p)| = (1 - |c|^2)/|1 - conj(c) p|^2, equal to (1 - |g(p)|^2)/(1 - |p|^2) inside the disc: how much g stretches lengths at p. */
  function chartStretch(p, c) { var q = csub([1, 0], cmul(conj(c), p)); return (1 - (c[0] * c[0] + c[1] * c[1])) / (q[0] * q[0] + q[1] * q[1]); }

  // ------------------------------------------------------------ the cone (section 4; S8)
  /** D = H d / 2: page depth d in curvature units, and by S8 the cone's radius there (Definition 10.1). */
  function coneDepth(H, d) { return H * d / 2; }

  // ------------------------------------------------------------ version 6: the chart (SPEC "Version 6"), as cone_model
  var CONE_DRAWN_SLOPE = 0.45;
  /** Page depth used by the chart, clamped to the cube's [0, 2], so that R_c stays in [0, 0.9]. */
  function chartDepth(d) { return Math.min(Math.max(d, 0), 2); }
  /** R_c(d) = 0.45 d: the cone's drawn radius at page depth d (a straight cone in the cube, floor radius 0.9). */
  function coneDrawnRadius(d) { return CONE_DRAWN_SLOPE * chartDepth(d); }
  /** Drawn radius of model radius rho at page depth d: s rho inside (to scale, s = 0.9 / H), and
      R_c + (1 - R_c) tanh(s (rho - D)/(1 - R_c)) outside (matched slope at the surface, never reaching the wall). */
  function chartRadius(rho, d, H) {
    var dc = chartDepth(d), Rc = CONE_DRAWN_SLOPE * dc, s = 0.9 / H, D = H * dc / 2;
    if (rho === Infinity) return 1;
    if (rho <= D) return s * rho;
    return Rc + (1 - Rc) * Math.tanh(s * (rho - D) / (1 - Rc));
  }
  /** Its inverse: r / s inside, D + ((1 - R_c)/s) artanh((r - R_c)/(1 - R_c)) outside, Infinity at or past the wall. */
  function modelRadius(r, d, H) {
    var dc = chartDepth(d), Rc = CONE_DRAWN_SLOPE * dc, s = 0.9 / H, D = H * dc / 2;
    if (r >= 1) return Infinity;
    if (r <= Rc) return r / s;
    return D + ((1 - Rc) / s) * Math.atanh((r - Rc) / (1 - Rc));
  }

  // ------------------------------------------------------------ direction and departure (Definition 10.4, Theorem 10.5, S9)
  var ON_TOL = 1e-9;
  function angleDeg(u) { var t = Math.atan2(u[1], u[0]) * 180 / Math.PI; return t <= -180 ? 180 : t; }
  /** Definition 10.4 on page coordinates, as cone_model.polar: d, D, theta (degrees in (-180, 180], from the x
      direction toward the z direction in the apex chart), rho (distance from the apex's axis), delta = rho - D and
      the verdict code: on (|delta| < 1e-9), outside (delta > 0), inside (delta < 0, excluded by S9), beyond
      (x^2 + z^2 >= 1: theta of its radial projection on the boundary, rho and delta infinite), above (y > 1). */
  function polar(f, apex, H) {
    var x = f[0], y = f[1], z = f[2], d = 1 - y, D = coneDepth(H, d), r = Math.hypot(x, z);
    if (r >= 1) return { d: d, D: D, theta: angleDeg(toChart([x / r, z / r], apex)), rho: Infinity, delta: Infinity, status: 'beyond' };
    var u = toChart([x, z], apex), rho = modelRadius(cabs(u), d, H), delta = rho - D;
    var st = d < 0 ? 'above' : (Math.abs(delta) < ON_TOL ? 'on' : (delta > 0 ? 'outside' : 'inside'));
    return { d: d, D: D, theta: angleDeg(u), rho: rho, delta: delta, status: st };
  }
  /** Version 3 words for polar's codes (kept for the record; the page shows STATUS4_WORDS). */
  var STATUS_WORDS = { on: 'on the cone', outside: 'outside', inside: 'inside: excluded by S9', beyond: 'beyond the boundary', above: 'above the ceiling' };
  /** Theorem 10.5(c): the slice position (x, z) at height y, direction theta (degrees) and departure delta. */
  function fromPolar(y, thetaDeg, delta, apex, H) {
    var t = chartRadius(coneDepth(H, 1 - y) + delta, 1 - y, H), a = thetaDeg * Math.PI / 180;
    return fromChart([t * Math.cos(a), t * Math.sin(a)], apex);
  }
  // ------------------------------------------------------------ version 4: the flat inside and the hyperbolic outside (section 11)
  /** f_D of Definition 11.1: rho inside (rho <= D), D cosh(rho - D) + sinh(rho - D) outside. */
  function sliceProfile(D, rho) { if (rho <= D) return rho; var t = rho - D; return D * Math.cosh(t) + Math.sinh(t); }
  /** Theorem 11.3(a): the cone's cross-section, pi D^2. */
  function coneArea(D) { return Math.PI * D * D; }
  /** Theorem 11.2(b): the flat inside's volume, pi H^3 / 3. */
  function coneVolumeFlat(H) { return Math.PI * H * H * H / 3; }
  /** Theorem 11.2(c): the outside within departure delta at depth D, 2 pi (D sinh delta + cosh delta - 1). */
  function outsideBand(D, delta) { return 2 * Math.PI * (D * Math.sinh(delta) + Math.cosh(delta) - 1); }
  /** Theorem 11.5(d): room for expressions with compatibility at least c, pi [(D + 1)/c + (1 - D) c - 2]. */
  function roomAtCompatibility(D, c) { return Math.PI * ((D + 1) / c + (1 - D) * c - 2); }
  /** Definition 11.4, the declared default Delta(c) = -ln c; null unless 0 < c <= 1. */
  function departureOf(c) { return (typeof c === 'number' && c > 0 && c <= 1) ? -Math.log(c) : null; }
  /** Version 4 verdicts (Definition 11.4, Theorem 11.7), as cone_model.verdict_v4: beyond, above, ceiling (d = 0 off
      the axis), on (|rho - D| < 1e-9), inside, outside. Allowed: inside and on. Also d, D, theta, rho, delta. */
  function verdict4(f, apex, H) {
    var P = polar(f, apex, H), st = P.status;
    if (st !== 'beyond' && st !== 'above') {
      if (Math.abs(P.d) < 1e-12 && P.rho >= ON_TOL) st = 'ceiling';
      else if (st !== 'on') st = P.delta < 0 ? 'inside' : 'outside';
    }
    return { d: P.d, D: P.D, theta: P.theta, rho: P.rho, delta: P.delta, status: st, allowed: st === 'inside' || st === 'on' };
  }
  var STATUS4_WORDS = { inside: 'inside', on: 'on the cone', outside: 'outside: excluded, facts sit inside',
    ceiling: 'at the ceiling off the axis: excluded', beyond: 'beyond the boundary: excluded', above: 'above the ceiling: excluded' };
  /** Definition 11.4: the expression of an allowed fact with compatibility c, as cone_model.expression: same depth and
      direction, radius rhoE = D - ln c; chart = drawn apex-chart position, model = the model point the pipeline sends
      there. null for an excluded fact or a c outside (0, 1]. */
  function expression(f, c, apex, H) {
    var V = verdict4(f, apex, H), de = departureOf(c);
    if (!V.allowed || de === null) return null;
    var rhoE = V.D + de, t = chartRadius(rhoE, V.d, H), a = V.theta * Math.PI / 180, chart = [t * Math.cos(a), t * Math.sin(a)];
    var w = fromChart(chart, apex);
    return { D: V.D, theta: V.theta, deltaE: de, rhoE: rhoE, chart: chart, model: [w[0], f[1], w[1]] };
  }
  /** Theorem 11.7: never on or inside for any H (beyond, above the ceiling, at the ceiling off the axis). */
  function neverInside(f, apex) { var s = verdict4(f, apex, 1).status; return s === 'beyond' || s === 'above' || s === 'ceiling'; }
  /** Theorem 11.7 on page coordinates, as cone_model.h_min: h = the largest rho / (d / 2) over points with d > 0 that
      can be inside (null if none), index = that point, never = how many can never be inside. */
  function hMin(pts, apex, H) {
    var best = null, bi = -1, never = 0;
    pts.forEach(function (f, i) {
      if (neverInside(f, apex)) { never++; return; }
      var d = 1 - f[1]; if (d <= 0) return;
      var v = polar(f, apex, H).rho / (d / 2);
      if (best === null || v > best) { best = v; bi = i; }
    });
    return { h: best, index: bi, never: never };
  }
  /** Version 6, as cone_model.cone_fill: the largest |g(w)| / R_c over points with d > 0 that can be inside (null if
      none). It does not depend on H; every such point is on or inside iff it is <= 1, iff H >= H_min. */
  function coneFill(pts, apex) {
    var best = null;
    pts.forEach(function (f) {
      if (neverInside(f, apex)) return;
      var d = 1 - f[1]; if (d <= 0) return;
      var v = cabs(toChart([f[0], f[2]], apex)) / coneDrawnRadius(d);
      if (best === null || v > best) best = v;
    });
    return best;
  }
  /** How many points verdict4 gives the code status at floor depth H. */
  function countStatus4(pts, apex, H, status) { return pts.filter(function (f) { return verdict4(f, apex, H).status === status; }).length; }
  /** The smallest arc (degrees) of the circle containing every direction given in degrees; 0 for one, null for none. */
  function smallestArc(thetas) {
    if (!thetas.length) return null;
    var t = thetas.map(function (a) { return ((a % 360) + 360) % 360; }).sort(function (a, b) { return a - b; });
    if (t.length === 1) return 0;
    var gap = t[0] + 360 - t[t.length - 1];
    for (var i = 0; i + 1 < t.length; i++) gap = Math.max(gap, t[i + 1] - t[i]);
    return 360 - gap;
  }

  // ------------------------------------------------------------ version 7: expression waves (SPEC "Version 7", revised)
  // As py/slice_wave.py: a wave lives only outside the cone, on rho in [D, D + 10] with f_D, reflecting at the cone's
  // surface and at the numerical wall; it is a fact's expression, a packet at (theta_f, D + Delta(c)), solved as
  // angular modes m = -M..M by Crank-Nicolson (modes m and -m share one radial solution).
  var WAVE = { SIGMA: 0.6, DT: 0.01, N: 1000, GAP: 10, M_MIN: 24, M_CAP: 255, CAPTURE_MIN: 0.999, SAMPLE_DEPARTURE: 0.6, FFT: 512 };
  function outsideProfile(D) { return function (rho) { var t = rho - D; return D * Math.cosh(t) + Math.sinh(t); }; }
  /** As slice_wave.RadialCN: u0re, u0im are arrays of length n; step() advances by dt. */
  function RadialCN(f, r0, r1, m, u0re, u0im, n, dt) {
    var h = (r1 - r0) / n, q = dt / 4, j;
    var fj = new Float64Array(n), a = new Float64Array(n), b = new Float64Array(n), c = new Float64Array(n);
    var faces = new Float64Array(n + 1);
    for (j = 0; j < n; j++) fj[j] = f(r0 + (j + 0.5) * h);
    for (j = 0; j <= n; j++) faces[j] = f(r0 + j * h);
    faces[0] = 0; faces[n] = 0;
    for (j = 0; j < n; j++) {
      a[j] = faces[j] / (h * h * fj[j]); c[j] = faces[j + 1] / (h * h * fj[j]); b[j] = -(a[j] + c[j]) - m * m / (fj[j] * fj[j]);
    }
    // (I - kL) with k = i q: sub = -i q a, dia = 1 - i q b, sup = -i q c; Thomas factorisation in complex arithmetic
    var cpR = new Float64Array(n), cpI = new Float64Array(n), dnR = new Float64Array(n), dnI = new Float64Array(n);
    function cdivInto(ar, ai, br, bi, out, k) { var d = br * br + bi * bi; out[0][k] = (ar * br + ai * bi) / d; out[1][k] = (ai * br - ar * bi) / d; }
    dnR[0] = 1; dnI[0] = -q * b[0];
    cdivInto(0, -q * c[0], dnR[0], dnI[0], [cpR, cpI], 0);
    for (j = 1; j < n; j++) {
      // den_j = dia_j - sub_j * cp_{j-1}; sub_j = -i q a_j
      var sr = 0, si = -q * a[j], pr = sr * cpR[j - 1] - si * cpI[j - 1], pi = sr * cpI[j - 1] + si * cpR[j - 1];
      dnR[j] = 1 - pr; dnI[j] = -q * b[j] - pi;
      cdivInto(0, -q * c[j], dnR[j], dnI[j], [cpR, cpI], j);
    }
    var self = { n: n, h: h, dt: dt, m: m, f: fj, re: Float64Array.from(u0re), im: Float64Array.from(u0im), steps: 0, a: a };
    var rR = new Float64Array(n), rI = new Float64Array(n);
    self.step = function () {
      var ur = self.re, ui = self.im, k2;
      for (k2 = 0; k2 < n; k2++) {
        var lr = b[k2] * ur[k2], li = b[k2] * ui[k2];
        if (k2 > 0) { lr += a[k2] * ur[k2 - 1]; li += a[k2] * ui[k2 - 1]; }
        if (k2 < n - 1) { lr += c[k2] * ur[k2 + 1]; li += c[k2] * ui[k2 + 1]; }
        rR[k2] = ur[k2] - q * li; rI[k2] = ui[k2] + q * lr;          // u + i q L u
      }
      var yr = ur, yi = ui, d0 = dnR[0] * dnR[0] + dnI[0] * dnI[0];
      yr[0] = (rR[0] * dnR[0] + rI[0] * dnI[0]) / d0; yi[0] = (rI[0] * dnR[0] - rR[0] * dnI[0]) / d0;
      for (k2 = 1; k2 < n; k2++) {
        var si2 = -q * a[k2];                                        // sub_j = i si2
        var tr = rR[k2] + si2 * yi[k2 - 1], ti = rI[k2] - si2 * yr[k2 - 1];   // r_j - sub_j y_{j-1}
        var dd = dnR[k2] * dnR[k2] + dnI[k2] * dnI[k2];
        yr[k2] = (tr * dnR[k2] + ti * dnI[k2]) / dd; yi[k2] = (ti * dnR[k2] - tr * dnI[k2]) / dd;
      }
      for (k2 = n - 2; k2 >= 0; k2--) {
        var xr = yr[k2 + 1], xi = yi[k2 + 1];
        yr[k2] -= cpR[k2] * xr - cpI[k2] * xi; yi[k2] -= cpR[k2] * xi + cpI[k2] * xr;
      }
      self.steps++;
    };
    self.weightedNorm = function () { var t = 0; for (var k3 = 0; k3 < n; k3++) t += (self.re[k3] * self.re[k3] + self.im[k3] * self.im[k3]) * fj[k3]; return t * h; };
    return self;
  }
  function wrapAngle(t) { t = (t + Math.PI) % (2 * Math.PI); if (t <= 0) t += 2 * Math.PI; return t - Math.PI; }
  /** As slice_wave.angular_coefficients: b_m for m = 0..M and the integral of Theta^2 (last), midpoint rule, 8192 points. */
  function angularCoefficients(f0, M, sigma) {
    var Q = 8192, dphi = 2 * Math.PI / Q, phis = new Float64Array(Q), vals = new Float64Array(Q), out = [], i, m;
    for (i = 0; i < Q; i++) { phis[i] = -Math.PI + (i + 0.5) * dphi; var w = wrapAngle(phis[i]); vals[i] = Math.exp(-(f0 * w) * (f0 * w) / (2 * sigma * sigma)); }
    for (m = 0; m <= M; m++) { var t = 0; for (i = 0; i < Q; i++) t += vals[i] * Math.cos(m * phis[i]); out.push(t * dphi / (2 * Math.PI)); }
    var t2 = 0; for (i = 0; i < Q; i++) t2 += vals[i] * vals[i]; out.push(t2 * dphi);
    return out;
  }
  function modesNeeded(f0, sigma) { return Math.min(WAVE.M_CAP, Math.max(WAVE.M_MIN, Math.ceil(5 * f0 / sigma))); }
  /** As slice_wave.ExpressionWave: D in curvature units, delta0 >= 0, thetaF in radians. opts: { M, n, dt, gap }.
      seek(s) moves to the step nearest s, forward incrementally, backward from the nearest checkpoint (every 5 in s). */
  function expressionWave(D, delta0, thetaF, opts) {
    opts = opts || {};
    var sigma = WAVE.SIGMA, n = opts.n || WAVE.N, dt = opts.dt || WAVE.DT, gap = opts.gap || WAVE.GAP;
    var f = outsideProfile(D), rho0 = D + delta0, f0 = f(rho0), M = opts.M != null ? opts.M : modesNeeded(f0, sigma);
    var coeff = angularCoefficients(f0, M, sigma), bm = coeff.slice(0, M + 1), theta2 = coeff[M + 1];
    var h = gap / n, rho = new Float64Array(n), R = new Float64Array(n), radial = 0, j;
    for (j = 0; j < n; j++) { rho[j] = D + (j + 0.5) * h; R[j] = Math.exp(-(rho[j] - rho0) * (rho[j] - rho0) / (2 * sigma * sigma)); radial += R[j] * R[j] * f(rho[j]); }
    radial *= h;
    var sumb = bm[0] * bm[0]; for (var mm = 1; mm <= M; mm++) sumb += 2 * bm[mm] * bm[mm];
    var captured = 2 * Math.PI * radial * sumb, scale = 1 / Math.sqrt(captured), zero = new Float64Array(n);
    for (j = 0; j < n; j++) R[j] *= scale;
    var solvers = [];
    for (mm = 0; mm <= M; mm++) solvers.push(RadialCN(f, D, D + gap, mm, R, zero, n, dt));
    var CHECK = Math.round(5 / dt), checkpoints = [{ steps: 0, re: solvers.map(function (S) { return Float64Array.from(S.re); }), im: solvers.map(function (S) { return Float64Array.from(S.im); }) }];
    var W = { D: D, delta0: delta0, thetaF: thetaF, rho0: rho0, f0: f0, M: M, b: bm, capture: captured / (radial * theta2),
              n: n, h: h, rho: rho, f: solvers[0].f, solvers: solvers, r0: D, r1: D + gap, dt: dt };
    W.steps = function () { return solvers[0].steps; };
    W.s = function () { return solvers[0].steps * dt; };
    W.step = function () {
      solvers.forEach(function (S) { S.step(); });
      var st = solvers[0].steps;
      if (st % CHECK === 0 && checkpoints[checkpoints.length - 1].steps < st)
        checkpoints.push({ steps: st, re: solvers.map(function (S) { return Float64Array.from(S.re); }), im: solvers.map(function (S) { return Float64Array.from(S.im); }) });
    };
    W.seek = function (s) {
      var target = Math.round(s / dt);
      if (target < solvers[0].steps) {
        var cp = checkpoints[0];
        checkpoints.forEach(function (c) { if (c.steps <= target) cp = c; });
        solvers.forEach(function (S, k) { S.re.set(cp.re[k]); S.im.set(cp.im[k]); S.steps = cp.steps; });
      }
      while (solvers[0].steps < target) W.step();
    };
    /** psi at grid point j and direction theta (radians). */
    W.psi = function (j, theta) {
      var re = bm[0] * solvers[0].re[j], im = bm[0] * solvers[0].im[j];
      for (var m = 1; m <= M; m++) { var cs = 2 * Math.cos(m * (theta - thetaF)); re += bm[m] * solvers[m].re[j] * cs; im += bm[m] * solvers[m].im[j] * cs; }
      return [re, im];
    };
    W.radialProbability = function () {
      var P = new Float64Array(n);
      for (var m = 0; m <= M; m++) {
        var w = 2 * Math.PI * bm[m] * bm[m] * (m === 0 ? 1 : 2), S = solvers[m];
        for (var k = 0; k < n; k++) P[k] += w * (S.re[k] * S.re[k] + S.im[k] * S.im[k]) * W.f[k] * h;
      }
      return P;
    };
    /** As ExpressionWave.quadrant_shares (SPEC Version 8 item 4): shares in [0, 90), [90, 180), [180, 270) and
        [270, 360) degrees, from psi on 512 directions per radial cell (one inverse FFT each), border directions split. */
    var qRe = new Float64Array(WAVE.FFT), qIm = new Float64Array(WAVE.FFT);
    W.quadrantShares = function () {
      var Pd = WAVE.FFT, Q = Pd / 4, dth = 2 * Math.PI / Pd, q = [0, 0, 0, 0];
      for (var j = 0; j < n; j++) {
        ringPsi(W, rho[j], qRe, qIm);
        var w = W.f[j] * h * dth;
        for (var l = 0; l < Pd; l++) {
          var dd = (qRe[l] * qRe[l] + qIm[l] * qIm[l]) * w;
          if (l % Q === 0) { var k = l / Q; q[k] += dd / 2; q[(k + 3) % 4] += dd / 2; } else q[Math.floor(l / Q)] += dd;
        }
      }
      return q;
    };
    /** As ExpressionWave.readout (SPEC Version 8 item 4): s, norm, mean accord E[c] with c = e^{-(rho - D)}, the accord
        bands close (c >= e^-1), middling, far (c < e^-3), the direction quadrants, the wall share and flag. */
    W.readout = function () {
      var P = W.radialProbability(), out = { s: W.s(), norm: 0, meanAccord: 0, close: 0, middling: 0, far: 0, nearWall: 0, capture: W.capture, M: M };
      for (var k = 0; k < n; k++) {
        var dep = rho[k] - D; out.norm += P[k]; out.meanAccord += P[k] * Math.exp(-dep);
        if (dep <= 1) out.close += P[k]; else if (dep <= 3) out.middling += P[k]; else out.far += P[k];
        if (rho[k] >= W.r1 - 1) out.nearWall += P[k];
      }
      out.wallFlag = out.nearWall > 1e-3;
      out.quadrants = W.quadrantShares();
      return out;
    };
    return W;
  }
  /** In-place radix-2 FFT of length P (a power of two), inverse sign (sum X_m e^{+2 pi i m l / P}), no scaling. */
  function ifftInPlace(re, im) {
    var P = re.length, i, j = 0, len, k;
    for (i = 1; i < P; i++) { var bit = P >> 1; for (; j & bit; bit >>= 1) j ^= bit; j ^= bit; if (i < j) { var t = re[i]; re[i] = re[j]; re[j] = t; t = im[i]; im[i] = im[j]; im[j] = t; } }
    for (len = 2; len <= P; len <<= 1) {
      var ang = 2 * Math.PI / len, wr = Math.cos(ang), wi = Math.sin(ang);
      for (i = 0; i < P; i += len) {
        var cr = 1, ci = 0;
        for (k = 0; k < len / 2; k++) {
          var ar = re[i + k], ai = im[i + k], br = re[i + k + len / 2] * cr - im[i + k + len / 2] * ci, bi = re[i + k + len / 2] * ci + im[i + k + len / 2] * cr;
          re[i + k] = ar + br; im[i + k] = ai + bi; re[i + k + len / 2] = ar - br; im[i + k + len / 2] = ai - bi;
          var ncr = cr * wr - ci * wi; ci = cr * wi + ci * wr; cr = ncr;
        }
      }
    }
  }
  /** The annulus the wave is drawn on (Version 7 revised item 3): nr + 1 rings from the cone's rim R_c to the drawn
      radius of rho = D + gap, through the version 6 chart, and ns + 1 vertices per ring (ns = 512, seam repeated).
      Returns page positions (for the pipeline), triangle indices, and per ring its model radius and the grid
      interpolation (index, weight) the colours use. */
  function waveAnnulus(apex, d, H, gap, nr, ns) {
    var D = coneDepth(H, d), r0 = coneDrawnRadius(d), r1 = chartRadius(D + gap, d, H), pos = [], idx = [], rings = [];
    for (var k = 0; k <= nr; k++) {
      var r = r0 + (r1 - r0) * k / nr, rho = Math.min(modelRadius(r, d, H), D + gap);
      rings.push({ r: r, rho: rho });
      for (var l = 0; l <= ns; l++) {
        var t = 2 * Math.PI * l / ns, w = fromChart([r * Math.cos(t), r * Math.sin(t)], apex);
        pos.push([w[0], 1 - d, w[1]]);
      }
    }
    for (k = 0; k < nr; k++) for (var l2 = 0; l2 < ns; l2++) {
      var a0 = k * (ns + 1) + l2, a1 = a0 + 1, b0 = a0 + ns + 1, b1 = b0 + 1;
      idx.push(a0, b0, a1, a1, b0, b1);
    }
    return { pos: pos, index: idx, rings: rings, nr: nr, ns: ns, D: D };
  }
  /** Colours of the wave on the annulus (SPEC Version 8): colour = accord with A at that place, c = e^{-(rho - D)},
      through accordRgb; opacity = sqrt(|psi|^2 / its current maximum), transparent below 1e-4 of the maximum. Phase
      is not drawn. Returns RGBA in [0, 1], (nr + 1)(ns + 1) * 4 values. */
  /** psi on one ring: at model radius rho (linear interpolation between grid cells) and the P = 512 directions
      2 pi l / P, by one inverse FFT of the mode coefficients X_m = b_m U_|m| e^{-i m thetaF}. Fills re, im. */
  function ringPsi(W, rho, re, im) {
    var P = re.length, M = W.M, x = (rho - W.r0) / W.h - 0.5, j0 = Math.max(0, Math.min(W.n - 2, Math.floor(x))), wt = Math.max(0, Math.min(1, x - j0));
    re.fill(0); im.fill(0);
    for (var m = 0; m <= M; m++) {
      var S = W.solvers[m], ur = (1 - wt) * S.re[j0] + wt * S.re[j0 + 1], ui = (1 - wt) * S.im[j0] + wt * S.im[j0 + 1];
      ur *= W.b[m]; ui *= W.b[m];
      var c = Math.cos(m * W.thetaF), sn = Math.sin(m * W.thetaF);
      re[m % P] += ur * c + ui * sn; im[m % P] += ui * c - ur * sn;
      if (m > 0) { re[(P - m) % P] += ur * c - ui * sn; im[(P - m) % P] += ui * c + ur * sn; }
    }
    ifftInPlace(re, im);
  }
  function waveColours(W, ann) {
    var P = WAVE.FFT, ns = ann.ns, nr = ann.nr, re = new Float64Array(P), im = new Float64Array(P);
    var psiR = new Float64Array((nr + 1) * ns), psiI = new Float64Array((nr + 1) * ns), maxd = 0, k, l;
    for (k = 0; k <= nr; k++) {
      ringPsi(W, ann.rings[k].rho, re, im);
      for (l = 0; l < ns; l++) {
        var src = Math.round(l * P / ns) % P;
        psiR[k * ns + l] = re[src]; psiI[k * ns + l] = im[src];
        var dd = re[src] * re[src] + im[src] * im[src]; if (dd > maxd) maxd = dd;
      }
    }
    var out = new Float32Array((nr + 1) * (ns + 1) * 4);
    for (k = 0; k <= nr; k++) for (l = 0; l <= ns; l++) {
      var q = k * ns + (l % ns), dens = (psiR[q] * psiR[q] + psiI[q] * psiI[q]) / (maxd || 1), o = (k * (ns + 1) + l) * 4;
      var rgb = accordRgb(Math.exp(-(ann.rings[k].rho - W.D)));
      out[o] = rgb[0]; out[o + 1] = rgb[1]; out[o + 2] = rgb[2]; out[o + 3] = dens < 1e-4 ? 0 : Math.sqrt(dens);
    }
    return out;
  }
  /** The accord ramp (SPEC Version 8 item 1): viridis reversed, accord c = 1 (on the cone's surface, the ideal) at its
      dark blue-violet end, through teal and green, to yellow as c -> 0. Nine viridis stops, linear between them. */
  var ACCORD_STOPS = [[68, 1, 84], [72, 40, 120], [62, 73, 137], [49, 104, 142], [38, 130, 142], [31, 158, 137], [53, 183, 121], [110, 206, 88], [253, 231, 37]];
  function accordRgb(c) {
    var t = Math.min(1, Math.max(0, 1 - c)) * (ACCORD_STOPS.length - 1), i = Math.min(ACCORD_STOPS.length - 2, Math.floor(t)), fr = t - i;
    var A = ACCORD_STOPS[i], B = ACCORD_STOPS[i + 1];
    return [(A[0] + fr * (B[0] - A[0])) / 255, (A[1] + fr * (B[1] - A[1])) / 255, (A[2] + fr * (B[2] - A[2])) / 255];
  }

  // ------------------------------------------------------------ the one coordinate pipeline
  /** model (x, y, z) -> chart (g applied to x + i z, y unchanged) -> scene (three.js position).
      opts.stage === 'chart' enters at the chart stage, for marks defined in the drawing itself (the cube frame and
      the axis words), which have no model position. Scene axes: X = chart x, Y = y, Z = -chart z, so that z = -1
      (one) is nearest the default viewer and x runs left to right. */
  function pipeline(p, apex, opts) {
    var chart;
    if (opts && opts.stage === 'chart') chart = [p[0], p[1], p[2]];
    else { var w = toChart([p[0], p[2]], apex); chart = [w[0], p[1], w[1]]; }
    // opts.yScale (version 9, "true proportions"): the scene's vertical scale, 1 by default, 0.45 to draw the cone at 45°
    var ys = opts && opts.yScale != null ? opts.yScale : 1;
    return { chart: chart, scene: [chart[0], chart[1] * ys, -chart[2]] };
  }

  // ------------------------------------------------------------ version 9: level shapes (SPEC "Version 9"), as cone_model
  var LEVEL_KINDS = ['flat', 'sphere', 'light'], LEVEL_TICK = 0.02, TRUE_PROPORTIONS = 0.45;
  /** The fact's value of the level's quantity: y (flat); sqrt(D^2 + rho^2) (sphere, distance from A) or
      sqrt(D^2 - rho^2) (light, light-time from A) for a fact on or inside the cone; null otherwise. */
  function levelValue(f, kind, apex, H) {
    if (kind === 'flat') return f[1];
    var V = verdict4(f, apex, H); if (!V.allowed) return null;
    return kind === 'sphere' ? Math.sqrt(V.D * V.D + V.rho * V.rho) : Math.sqrt(Math.max((V.D - V.rho) * (V.D + V.rho), 0));
  }
  /** The "on this level" column: value minus the level's (y0 = 1 - d0 for flat, D0 = H d0 / 2 otherwise), or null. */
  function levelOffset(f, kind, apex, H, d0) {
    var v = levelValue(f, kind, apex, H); if (v === null) return null;
    return kind === 'flat' ? v - (1 - d0) : v - coneDepth(H, d0);
  }
  // ------------------------------------------------------------ version 10: depth like time or like distance, as cone_model
  var READINGS = { time: 'light', distance: 'sphere' }, WALK_ETA_MAX = 8;
  /** The order-only (Penrose) picture: U = arctan(D - rho), V = arctan(D + rho), d' = (2/pi)(U + V), r' = (V - U)/pi. */
  function compactify(D, rho) { var U = Math.atan(D - rho), V = Math.atan(D + rho); return [2 / Math.PI * (U + V), (V - U) / Math.PI]; }
  function compactifyNull(u, v) { var U = Math.atan(u), V = Math.atan(v); return [2 / Math.PI * (U + V), (V - U) / Math.PI]; }
  /** As cone_model.walk: the marker at s in [0, 1] along the level through depth D0, direction theta = 0. */
  function walk(kind, D0, s) {
    if (kind === 'light') {
      var eta = WALK_ETA_MAX * s;
      return { D: D0 * Math.cosh(eta), rho: D0 * Math.sinh(eta), gap: D0 * Math.exp(-eta), measure: D0, walked: D0 * eta, eta: eta, u: D0 * Math.exp(-eta), v: D0 * Math.exp(eta) };
    }
    if (kind === 'sphere') {
      var phi = Math.PI / 4 * s, D = D0 * Math.cos(phi), rho = D0 * Math.sin(phi);
      return { D: D, rho: rho, gap: Math.SQRT2 * D0 * Math.sin(Math.PI / 4 - phi), measure: D0, walked: D0 * phi, phi: phi, u: D - rho, v: D + rho };
    }
    var r = D0 * s;
    return { D: D0, rho: r, gap: D0 * (1 - s), measure: D0, walked: r, u: D0 - r, v: D0 + r };
  }
  /** As cone_model.level_family: axis depths D0 k / n, k = 1..n. */
  function levelFamily(kind, D0, n) { n = n || 6; var out = []; for (var k = 1; k <= n; k++) out.push(D0 * k / n); return out; }

  /** Where the sphere of radius D0 about A meets the cone: [depth, radius] = [D0/sqrt 2, D0/sqrt 2]. */
  function capRim(D0) { var r = D0 / Math.SQRT2; return [r, r]; }
  /** The level's part inside the cone as a mesh of page points, for the level whose axis point is at page depth d0:
      flat, the disc of radius D0 at depth D0; sphere, the cap D^2 + rho^2 = D0^2 from the axis to its rim on the cone;
      light, the bowl D^2 - rho^2 = D0^2 from the axis to the floor. A profile of (D, rho) pairs is swept around the
      axis; each (D, rho, theta) is drawn at page depth 2D/H and drawn radius chartRadius(rho) about the apex.
      Returns { pos, index, rim (page points of the outer edge), profile }. */
  function levelSurface(kind, apex, d0, H, nr, na, opts) {
    var D0 = coneDepth(H, d0), prof = [], draw = [], k, l, order = !!(opts && opts.order);
    for (k = 0; k <= nr; k++) {
      var t = k / nr;
      if (kind === 'sphere') { var ph = Math.PI / 4 * t; prof.push([D0 * Math.cos(ph), D0 * Math.sin(ph)]); }
      else if (kind === 'light' && order) {
        // the whole bowl, to rapidity 12, from exact null coordinates (it runs into the cone's end circle)
        var eta = 12 * t; prof.push([D0 * Math.cosh(eta), D0 * Math.sinh(eta)]);
        draw.push(compactifyNull(D0 * Math.exp(-eta), D0 * Math.exp(eta)));
        continue;
      }
      else if (kind === 'light') { var rmax = Math.sqrt(Math.max(H * H - D0 * D0, 0)), rr = rmax * t; prof.push([Math.sqrt(D0 * D0 + rr * rr), rr]); }
      else prof.push([D0, D0 * t]);
      if (order) draw.push(compactify(prof[k][0], prof[k][1]));
    }
    var pos = [], idx = [], rim = [];
    for (k = 0; k <= nr; k++) {
      var D = prof[k][0], d = order ? draw[k][0] : 2 * D / H, r = order ? draw[k][1] : chartRadius(prof[k][1], d, H);
      for (l = 0; l <= na; l++) {
        var a = 2 * Math.PI * l / na, w = fromChart([r * Math.cos(a), r * Math.sin(a)], apex), p = [w[0], 1 - d, w[1]];
        pos.push(p); if (k === nr) rim.push(p);
      }
    }
    for (k = 0; k < nr; k++) for (l = 0; l < na; l++) {
      var a0 = k * (na + 1) + l, a1 = a0 + 1, b0 = a0 + na + 1, b1 = b0 + 1; idx.push(a0, b0, a1, a1, b0, b1);
    }
    return { pos: pos, index: idx, rim: rim, profile: prof };
  }

  // ------------------------------------------------------------ curves in model coordinates (the scene sends them through the pipeline)
  /** The circle of drawn radius r about the apex at height y (a cone ring at r = R_c), as page points. */
  function chartRing(apex, r, y, n) {
    var out = [];
    for (var i = 0; i <= n; i++) { var t = 2 * Math.PI * i / n, w = fromChart([r * Math.cos(t), r * Math.sin(t)], apex); out.push([w[0], y, w[1]]); }
    return out;
  }
  /** A cone meridian at angle theta: drawn radius R_c(d) = 0.45 d for d in [0, 2], a straight line from the apex. */
  function meridianModel(apex, theta, n) {
    var out = [];
    for (var i = 0; i <= n; i++) {
      var d = 2 * i / n, r = coneDrawnRadius(d);
      var w = fromChart([r * Math.cos(theta), r * Math.sin(theta)], apex);
      out.push([w[0], 1 - d, w[1]]);
    }
    return out;
  }
  /** The geodesic through the apex in chart direction theta (a drawn diameter of the canonical chart), in model coordinates. */
  function geodesicThroughApex(apex, theta, y, n) {
    var out = [];
    for (var i = 0; i <= n; i++) {
      var t = -0.999 + 1.998 * i / n, w = fromChart([t * Math.cos(theta), t * Math.sin(theta)], apex);
      out.push([w[0], y, w[1]]);
    }
    return out;
  }
  /** The cube's original lines x = 0 and z = 0 at height y, in model coordinates. */
  function originalLine(axis, y, n) {
    var out = [];
    for (var i = 0; i <= n; i++) { var t = -0.999 + 1.998 * i / n; out.push(axis === 'x0' ? [0, y, t] : [t, y, 0]); }
    return out;
  }
  /** The unit circle (ideal boundary) at height y; g maps it to itself. */
  function boundaryModel(y, n) {
    var out = [];
    for (var i = 0; i <= n; i++) { var t = 2 * Math.PI * i / n; out.push([Math.cos(t), y, Math.sin(t)]); }
    return out;
  }
  /** The three principal 1-sigma ellipses of an axis-independent normal, sampled in model coordinates and split into
      runs where every point lies inside the disc (x^2 + z^2 < 1) and the cube (|y| <= 1). Gaps are the clipping. */
  function shellRuns(m, s, n) {
    var ell = [
      function (t) { return [m[0] + s[0] * Math.cos(t), m[1] + s[1] * Math.sin(t), m[2]]; },
      function (t) { return [m[0] + s[0] * Math.cos(t), m[1], m[2] + s[2] * Math.sin(t)]; },
      function (t) { return [m[0], m[1] + s[1] * Math.cos(t), m[2] + s[2] * Math.sin(t)]; }
    ];
    var runs = [];
    ell.forEach(function (e) {
      var cur = [];
      for (var i = 0; i <= n; i++) {
        var p = e(2 * Math.PI * i / n);
        var ok = p[0] * p[0] + p[2] * p[2] < 1 && Math.abs(p[1]) <= 1;
        if (ok) cur.push(p); else { if (cur.length > 1) runs.push(cur); cur = []; }
      }
      if (cur.length > 1) runs.push(cur);
    });
    return runs;
  }

  // ------------------------------------------------------------ cells (Remark 4C.4; spec section 6)
  function erf(x) {
    var ax = Math.abs(x), r;
    if (ax < 4) {
      var term = ax, sum = ax, n = 0;
      while (term > 1e-17 * sum) { n++; term *= 2 * ax * ax / (2 * n + 1); sum += term; }
      r = 2 / Math.sqrt(Math.PI) * Math.exp(-ax * ax) * sum;
    } else {
      var tiny = 1e-300, f = ax, C = ax, D = 0;
      for (var k = 1; k < 200; k++) {
        var a = k / 2; D = ax + a * D; if (D === 0) D = tiny; C = ax + a / C; if (C === 0) C = tiny;
        D = 1 / D; var del = C * D; f *= del; if (Math.abs(del - 1) < 1e-16) break;
      }
      r = 1 - Math.exp(-ax * ax) / (Math.sqrt(Math.PI) * f);
    }
    return x < 0 ? -r : r;
  }
  function normCdf(z) { return 0.5 * (1 + erf(z / Math.SQRT2)); }

  /** Eight cell masses of one component. The mean goes through g; the x and z spreads are multiplied by |g'| at the
      mean (an approximation: the image of a normal under g is not normal); thresholds are the chart's diameters
      (0) and y = 1 - dSplit. Bits: 4 = x side, 2 = above the split, 1 = z side. No spread: a single cell. */
  function componentCellMasses(m, s, apex, dSplit) {
    var u = toChart([m[0], m[2]], apex), y0 = 1 - dSplit, q = new Array(8);
    if (!s) {
      var idx = (u[0] > 0 ? 4 : 0) + (m[1] > y0 ? 2 : 0) + (u[1] > 0 ? 1 : 0);
      for (var j = 0; j < 8; j++) q[j] = j === idx ? 1 : 0;
      return q;
    }
    var k = chartStretch([m[0], m[2]], apex);
    var px = 1 - normCdf((0 - u[0]) / Math.max(s[0] * k, 1e-9));
    var py = 1 - normCdf((y0 - m[1]) / Math.max(s[1], 1e-9));
    var pz = 1 - normCdf((0 - u[1]) / Math.max(s[2] * k, 1e-9));
    for (var i = 0; i < 8; i++) q[i] = (i & 4 ? px : 1 - px) * (i & 2 ? py : 1 - py) * (i & 1 ? pz : 1 - pz);
    return q;
  }
  function weightAt(C, tk) { var w = C.w; if (w == null) return 1; if (typeof w === 'object') return w[tk] || 0; return w; }
  /** Weighted mixture of a record fact's component masses at time key tk; null if nothing is recorded then. */
  function factCellMasses(F, tk, apex, dSplit) {
    var q = [0, 0, 0, 0, 0, 0, 0, 0], sw = 0;
    (F.components || []).forEach(function (C) {
      var m = C.m && C.m[tk]; if (!m) return;
      var w = weightAt(C, tk), s = C.s ? C.s[tk] : null;
      var qc = componentCellMasses(m, s, apex, dSplit);
      sw += w; for (var i = 0; i < 8; i++) q[i] += w * qc[i];
    });
    if (sw <= 0) return null;
    return q.map(function (v) { return v / sw; });
  }
  /** Weighted mean (x, y, z) of a record fact's component means at tk, or null (cone_model.fact_weighted_mean). */
  function weightedMean(F, tk) {
    var a = [0, 0, 0], sw = 0;
    (F.components || []).forEach(function (C) {
      var m = C.m && C.m[tk]; if (!m) return; var w = weightAt(C, tk);
      sw += w; for (var i = 0; i < 3; i++) a[i] += w * m[i];
    });
    return sw > 0 ? a.map(function (v) { return v / sw; }) : null;
  }
  /** Apex drift (Claim 6.2): the weighted mean of a fact's component means' (x, z) at tk, or null. */
  function driftApex(F, tk) { var m = weightedMean(F, tk); return m ? [m[0], m[2]] : null; }
  /** Recorded component means at tk with positive weight: [{ m, w, c, fact, comp }]; c is the component's compatibility
      at tk from its optional map C.c (version 4), or null. */
  function componentMeansAt(series, tk) {
    var out = [];
    series.facts.forEach(function (F, fi) {
      (F.components || []).forEach(function (C, ci) {
        var m = C.m && C.m[tk]; if (!m) return; var w = weightAt(C, tk); if (w <= 0) return;
        var c = C.c && typeof C.c === 'object' && typeof C.c[tk] === 'number' ? C.c[tk] : null;
        out.push({ m: m, w: w, c: c, fact: fi, comp: ci });
      });
    });
    return out;
  }
  /** True if any component of the series carries a compatibility map c (version 4, SPEC item 5). */
  function seriesHasCompatibility(series) {
    return series.facts.some(function (F) { return (F.components || []).some(function (C) { return C.c && typeof C.c === 'object'; }); });
  }
  /** Obelisk's ray rule, as a hypothesis (FORMAL-MODEL 10.7), as cone_model.ray_rule: over the moments times[i]
      where the fact's weighted mean is inside the disc, the range of its height y and the smallest arc containing
      its directions theta, read in the chart of that moment's apex apexes[i]. */
  function rayRule(F, times, apexes) {
    var ys = [], th = [];
    times.forEach(function (tk, i) {
      var m = weightedMean(F, tk); if (!m || Math.hypot(m[0], m[2]) >= 1) return;
      ys.push(m[1]); th.push(angleDeg(toChart([m[0], m[2]], apexes[i])));
    });
    return { n: ys.length, yMin: ys.length ? Math.min.apply(null, ys) : null, yMax: ys.length ? Math.max.apply(null, ys) : null,
             heightRange: ys.length ? Math.max.apply(null, ys) - Math.min.apply(null, ys) : null, arc: smallestArc(th) };
  }

  // ------------------------------------------------------------ the wave facet (section 6C)
  /** exp(-i s (J sigma_x + h sigma_z)) in closed form. */
  function axisUnitary(J, h, s) {
    var w = Math.hypot(J, h);
    if (w === 0) return [[[1, 0], [0, 0]], [[0, 0], [1, 0]]];
    var c = Math.cos(w * s), sn = Math.sin(w * s) / w;
    return [[[c, -sn * h], [0, -sn * J]], [[0, -sn * J], [c, sn * h]]];
  }
  function kron(A, B) {
    var rb = B.length, cb = B[0].length, out = [];
    for (var i = 0; i < A.length * rb; i++) {
      var row = [];
      for (var j = 0; j < A[0].length * cb; j++) row.push(cmul(A[Math.floor(i / rb)][Math.floor(j / cb)], B[i % rb][j % cb]));
      out.push(row);
    }
    return out;
  }
  /** params = (Jx, hx, Jy, hy, Jz, hz). Bit 4 is x (most significant), bit 2 is y, bit 1 is z. */
  function walkUnitary(params, s) {
    return kron(kron(axisUnitary(params[0], params[1], s), axisUnitary(params[2], params[3], s)), axisUnitary(params[4], params[5], s));
  }
  function matvec(U, v) {
    return U.map(function (row) { var acc = [0, 0]; for (var j = 0; j < v.length; j++) acc = cadd(acc, cmul(row[j], v[j])); return acc; });
  }
  /** Stipulation 6C.2: psi_i = sqrt(q_i), phases zero. */
  function amplitudesFromMasses(q) { return q.map(function (v) { return [Math.sqrt(Math.max(v, 0)), 0]; }); }
  function born(psi) { return psi.map(function (a) { return a[0] * a[0] + a[1] * a[1]; }); }
  /** U(s) psi and its Born masses. */
  function wavePredict(q, params, s) {
    var psi = matvec(walkUnitary(params, s), amplitudesFromMasses(q));
    return { psi: psi, born: born(psi), phase: psi.map(function (a) { return Math.atan2(a[1], a[0]); }) };
  }
  function binom(n, k) { var r = 1; for (var i = 1; i <= k; i++) r = r * (n - k + i) / i; return r; }
  /** Theorem 6C.5: C(3,k) cos^{2(3-k)}(J s) sin^{2k}(J s). */
  function hammingLaw(J, s) {
    var c2 = Math.pow(Math.cos(J * s), 2), s2 = Math.pow(Math.sin(J * s), 2), out = [];
    for (var k = 0; k <= 3; k++) out.push(binom(3, k) * Math.pow(c2, 3 - k) * Math.pow(s2, k));
    return out;
  }
  /** Born masses gathered by Hamming distance from a start cell. */
  function byHamming(masses, cell) {
    var out = [0, 0, 0, 0];
    for (var j = 0; j < 8; j++) { var x = j ^ cell, k = (x & 1) + ((x >> 1) & 1) + ((x >> 2) & 1); out[k] += masses[j]; }
    return out;
  }

  root.ConeModel = {
    cadd: cadd, csub: csub, cmul: cmul, cdiv: cdiv, conj: conj, cabs: cabs,
    toChart: toChart, fromChart: fromChart, chartStretch: chartStretch, coneDepth: coneDepth,
    CONE_DRAWN_SLOPE: CONE_DRAWN_SLOPE, coneDrawnRadius: coneDrawnRadius, chartRadius: chartRadius, modelRadius: modelRadius,
    coneFill: coneFill,
    polar: polar, fromPolar: fromPolar, smallestArc: smallestArc, STATUS_WORDS: STATUS_WORDS,
    sliceProfile: sliceProfile, coneArea: coneArea, coneVolumeFlat: coneVolumeFlat, outsideBand: outsideBand,
    roomAtCompatibility: roomAtCompatibility, departureOf: departureOf, verdict4: verdict4, STATUS4_WORDS: STATUS4_WORDS,
    expression: expression, neverInside: neverInside, hMin: hMin, countStatus4: countStatus4,
    seriesHasCompatibility: seriesHasCompatibility,
    LEVEL_KINDS: LEVEL_KINDS, LEVEL_TICK: LEVEL_TICK, TRUE_PROPORTIONS: TRUE_PROPORTIONS, levelValue: levelValue,
    levelOffset: levelOffset, capRim: capRim, levelSurface: levelSurface,
    READINGS: READINGS, WALK_ETA_MAX: WALK_ETA_MAX, compactify: compactify, compactifyNull: compactifyNull, walk: walk,
    levelFamily: levelFamily,
    WAVE: WAVE, outsideProfile: outsideProfile, RadialCN: RadialCN, angularCoefficients: angularCoefficients,
    modesNeeded: modesNeeded, expressionWave: expressionWave, ifftInPlace: ifftInPlace, waveAnnulus: waveAnnulus,
    waveColours: waveColours, ringPsi: ringPsi, accordRgb: accordRgb, ACCORD_STOPS: ACCORD_STOPS,
    pipeline: pipeline, chartRing: chartRing, meridianModel: meridianModel, geodesicThroughApex: geodesicThroughApex,
    originalLine: originalLine, boundaryModel: boundaryModel, shellRuns: shellRuns,
    erf: erf, normCdf: normCdf, componentCellMasses: componentCellMasses, weightAt: weightAt,
    factCellMasses: factCellMasses, weightedMean: weightedMean, driftApex: driftApex,
    componentMeansAt: componentMeansAt, rayRule: rayRule,
    axisUnitary: axisUnitary, walkUnitary: walkUnitary, wavePredict: wavePredict, hammingLaw: hammingLaw, byHamming: byHamming
  };
})(typeof window !== 'undefined' ? window : globalThis);
