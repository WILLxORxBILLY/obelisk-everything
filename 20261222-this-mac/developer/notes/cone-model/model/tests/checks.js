/* tests/checks.js: every check test.html runs, as one function so that it can also run outside a browser.
   Agent-written 2026-11-08 (versions 3 to 10); the version 2 checks it carries were in test.html, agent-written 2026-11-07.
   ConeChecks.run(CM, V, ST) -> { groups: [{ name, run, pass, fail }], fails: [text], run, failed }.
   CM is window.ConeModel, V the parsed tests/vectors.json, ST window.ConeState (optional; its group is skipped
   without it). Tolerance 1e-9, absolute or relative, whichever is larger. */
(function (root) {
  'use strict';
  function run(CM, V, ST) {
    var TOL = 1e-9, results = [], fails = [];
    function close(a, b) {
      if (a === null || b === null || a === undefined || b === undefined) return a == b;
      if (!isFinite(a) || !isFinite(b)) return a === b;
      return Math.abs(a - b) <= TOL * Math.max(1, Math.abs(a), Math.abs(b));
    }
    function closeArr(a, b) { if (a.length !== b.length) return false; for (var i = 0; i < a.length; i++) if (!close(a[i], b[i])) return false; return true; }
    function group(name, items, check) {
      var g = { name: name, run: 0, pass: 0, fail: 0 };
      (items || []).forEach(function (v, i) {
        g.run++;
        var r;
        try { r = check(v); } catch (e) { r = { ok: false, got: 'threw ' + e.message }; }
        if (r.ok) g.pass++; else { g.fail++; if (fails.length < 10) fails.push(name + ' #' + i + ': expected ' + JSON.stringify(r.want) + ', got ' + JSON.stringify(r.got)); }
      });
      results.push(g);
    }
    function inf(v) { return v === null ? Infinity : v; }
    function fin(v) { return isFinite(v) ? v : null; }
    function polarOk(v) {
      var P = CM.polar(v.f, v.apex, v.H);
      var ok = P.status === v.status && close(P.d, v.d) && close(P.D, v.D) && close(P.theta, v.theta) &&
        close(P.rho, inf(v.rho)) && close(P.delta, inf(v.delta));
      return { ok: ok, P: P, want: [v.status, v.d, v.D, v.theta, v.rho, v.delta], got: [P.status, P.d, P.D, P.theta, fin(P.rho), fin(P.delta)] };
    }

    group('polar: direction and departure through the version 6 chart', V.polar, function (v) {
      var r = polarOk(v);
      if (r.ok && v.back) { var b = CM.fromPolar(v.f[1], v.theta, v.delta, v.apex, v.H); r.ok = closeArr(b, v.back); if (!r.ok) { r.want = v.back; r.got = b; } }
      return r;
    });
    group('smallest arc of directions', V.arc, function (v) { var got = CM.smallestArc(v.t); return { ok: close(got, v.arc), want: v.arc, got: got }; });
    group('ray rule on the BLM record', V.rayRule, function (v) {
      var R = CM.rayRule(V.blmSeries.facts[v.fact], V.blmSeries.times, V.blmSeries.times.map(function () { return v.apex; }));
      var ok = R.n === v.n && close(R.heightRange, v.heightRange) && close(R.arc, v.arc);
      return { ok: ok, want: [v.n, v.heightRange, v.arc], got: [R.n, R.heightRange, R.arc] };
    });
    // Version 4 (FORMAL-MODEL section 11, SPEC Version 4 item 9).
    group('version 4 verdicts', V.verdictV4, function (v) {
      var R = CM.verdict4(v.f, v.apex, v.H);
      var ok = R.status === v.status && close(R.d, v.d) && close(R.D, v.D) && close(R.theta, v.theta) &&
        close(R.rho, inf(v.rho)) && close(R.delta, inf(v.delta)) && R.allowed === (v.status === 'inside' || v.status === 'on');
      return { ok: ok, want: [v.status, v.d, v.D, v.theta, v.rho, v.delta], got: [R.status, R.d, R.D, R.theta, fin(R.rho), fin(R.delta)] };
    });
    group('expressions', V.expression, function (v) {
      var E = CM.expression(v.f, v.c, v.apex, v.H);
      if (v.none) return { ok: E === null, want: null, got: E };
      var ok = !!E && close(E.D, v.D) && close(E.theta, v.theta) && close(E.deltaE, v.deltaE) && close(E.rhoE, v.rhoE) &&
        closeArr(E.chart, v.chart) && closeArr(E.model, v.model);
      if (ok) { var P = CM.pipeline(E.model, v.apex).chart; ok = closeArr([P[0], P[2]], v.chart) && close(P[1], v.f[1]); }
      return { ok: ok, want: [v.rhoE, v.chart], got: E ? [E.rhoE, E.chart] : null };
    });
    group('outside band, cone area and volume', V.band, function (v) {
      var got = [CM.outsideBand(v.D, v.delta), CM.coneArea(v.D), CM.coneVolumeFlat(v.D)];
      return { ok: closeArr(got, [v.band, v.area, v.vol]), want: [v.band, v.area, v.vol], got: got };
    });
    group('room at compatibility', V.room, function (v) {
      var got = CM.roomAtCompatibility(v.D, v.c), alt = CM.outsideBand(v.D, CM.departureOf(v.c));
      return { ok: close(got, v.room) && close(alt, v.room), want: v.room, got: [got, alt] };
    });
    group('slice profile f_D', V.profile, function (v) { var got = CM.sliceProfile(v.D, v.rho); return { ok: close(got, v.f), want: v.f, got: got }; });
    group('H_min and cone fill (facts inside)', V.hMin, function (v) {
      var B = CM.hMin(v.pts, v.apex, v.H), f = CM.coneFill(v.pts, v.apex), o = CM.countStatus4(v.pts, v.apex, v.H, 'outside');
      var ok = close(B.h, v.h) && B.never === v.never && close(f, v.fill) && o === v.outside;
      return { ok: ok, want: [v.h, v.never, v.fill, v.outside], got: [B.h, B.never, f, o] };
    });
    group('H_min on the BLM record, per moment', V.blmHMin, function (v) {
      var pts = CM.componentMeansAt(V.blmSeries, v.time).map(function (c) { return c.m; }), B = CM.hMin(pts, [0, 0], 8);
      var o = CM.countStatus4(pts, [0, 0], 8, 'outside'), f = CM.coneFill(pts, [0, 0]);
      return { ok: close(B.h, v.h) && B.never === v.never && o === v.outside8 && close(f, v.fill), want: [v.h, v.never, v.fill, v.outside8], got: [B.h, B.never, f, o] };
    });
    group('version 4: departure of compatibility', [[1, 0], [0.5, Math.LN2], [0, null], [1.2, null], ['0.5', null]], function (v) {
      var got = CM.departureOf(v[0]); return { ok: close(got, v[1]), want: v[1], got: got };
    });
    // Version 6: the chart (SPEC Version 6 item 3).
    group('version 6 chart', V.chart, function (v) {
      var r = CM.chartRadius(v.rho, v.d, v.H), rq = CM.modelRadius(v.rq, v.d, v.H), Rc = CM.coneDrawnRadius(v.d);
      return { ok: close(r, v.r) && close(rq, v.rhoq) && close(Rc, v.Rc), want: [v.r, v.rhoq, v.Rc], got: [r, rq, Rc] };
    });

    // Version 7 (revised): expression waves outside the cone, against py/slice_wave.py to 1e-6.
    var WTOL = 1e-6;
    function near(a, b) { return Math.abs(a - b) <= WTOL; }
    group('expression wave snapshots', V.waveLevel, function (v) {
      var o = { n: v.n }; if (v.Mgiven !== null) o.M = v.Mgiven;
      var W = CM.expressionWave(v.D, v.delta0, v.thetaF, o);
      W.seek(v.s);
      var R = W.readout(), ok = W.M === v.M && near(W.capture, v.capture) && near(R.norm, v.norm) && near(R.meanAccord, v.meanAccord) &&
        near(R.close, v.close) && near(R.middling, v.middling) && near(R.far, v.far) && near(R.nearWall, v.nearWall);
      v.quadrants.forEach(function (x, k) { ok = ok && near(R.quadrants[k], x); });
      ok = ok && Math.abs(R.quadrants.reduce(function (a, b) { return a + b; }, 0) - 1) < 1e-6 && Math.abs(R.close + R.middling + R.far - 1) < 1e-6;
      v.ms.forEach(function (m, a) {
        ok = ok && near(W.b[m], v.b[a]);
        v.js.forEach(function (j, b) { ok = ok && near(W.solvers[m].re[j], v.U[a][b][0]) && near(W.solvers[m].im[j], v.U[a][b][1]); });
      });
      v.psi.forEach(function (q) { var p = W.psi(q[0], q[1]); ok = ok && near(p[0], q[2]) && near(p[1], q[3]); });
      ok = ok && Math.abs(R.norm - 1) < 1e-6;
      return { ok: ok, want: [v.M, v.capture, v.norm, v.meanAccord, v.quadrants], got: [W.M, W.capture, R.norm, R.meanAccord, R.quadrants] };
    });
    group('expression wave: seek backward from a checkpoint equals stepping forward', [[2.4, 0.6, 0.3], [0.5, 1.2, -1]], function (c) {
      var A = CM.expressionWave(c[0], c[1], c[2], { n: 300 }), B = CM.expressionWave(c[0], c[1], c[2], { n: 300 });
      A.seek(6); A.seek(5.3); B.seek(5.3);
      var ok = A.steps() === B.steps(), worst = 0;
      A.solvers.forEach(function (S, k) { for (var j = 0; j < S.n; j += 17) worst = Math.max(worst, Math.abs(S.re[j] - B.solvers[k].re[j]), Math.abs(S.im[j] - B.solvers[k].im[j])); });
      return { ok: ok && worst < 1e-12, want: 0, got: worst };
    });
    group('expression wave: the drawing\'s ring transform equals the mode sum', [[2.4, 0.6, 0.5, 0.4], [7.2, 0.6, -1.0, 0.2]], function (c) {
      var W = CM.expressionWave(c[0], c[1], c[2]); W.seek(c[3]);
      var P = CM.WAVE.FFT, re = new Float64Array(P), im = new Float64Array(P), j = 123, worst = 0;
      CM.ringPsi(W, W.rho[j], re, im);
      for (var l = 0; l < P; l += 11) { var p = W.psi(j, 2 * Math.PI * l / P); worst = Math.max(worst, Math.abs(p[0] - re[l]), Math.abs(p[1] - im[l])); }
      var ann = CM.waveAnnulus([0.1, -0.2], 0.6, 8, CM.WAVE.GAP, 12, P), col = CM.waveColours(W, ann), okc = col.length === 13 * (P + 1) * 4;
      var rim = ann.rings[0], last = ann.rings[12];
      okc = okc && close(rim.r, CM.coneDrawnRadius(0.6)) && close(rim.rho, CM.coneDepth(8, 0.6)) && close(last.rho, CM.coneDepth(8, 0.6) + CM.WAVE.GAP);
      return { ok: worst < 1e-9 && okc, want: 0, got: [worst, okc] };
    });

    group('version 8: the accord ramp (viridis reversed: dark at c = 1, yellow at c = 0)', [[1, [68, 1, 84]], [0, [253, 231, 37]], [0.5, [38, 130, 142]], [1.7, [68, 1, 84]], [-1, [253, 231, 37]]], function (v) {
      var got = CM.accordRgb(v[0]).map(function (x) { return Math.round(x * 255); });
      return { ok: got[0] === v[1][0] && got[1] === v[1][1] && got[2] === v[1][2], want: v[1], got: got };
    });
    group('version 8: wave colour depends on accord only, not phase', [[2.4, 0.6, 0.5, 0.7]], function (c) {
      var W = CM.expressionWave(c[0], c[1], c[2], { n: 300 }); W.seek(c[3]);
      var ann = CM.waveAnnulus([0, 0], 0.6, 8, CM.WAVE.GAP, 20, CM.WAVE.FFT), col = CM.waveColours(W, ann), ok = true, ns = CM.WAVE.FFT;
      for (var k = 0; k <= 20; k++) {
        var want = CM.accordRgb(Math.exp(-(ann.rings[k].rho - W.D)));
        for (var l = 0; l <= ns; l += 37) { var o = (k * (ns + 1) + l) * 4; ok = ok && Math.abs(col[o] - want[0]) < 1e-6 && Math.abs(col[o + 1] - want[1]) < 1e-6 && Math.abs(col[o + 2] - want[2]) < 1e-6 && col[o + 3] >= 0 && col[o + 3] <= 1; }
      }
      return { ok: ok, want: 'ramp of accord', got: ok };
    });
    // Version 9: level shapes measured from A.
    group('version 9: level values and the "on this level" column', V.levels, function (v) {
      var ok = true, got = [];
      CM.LEVEL_KINDS.forEach(function (k) {
        var a = CM.levelValue(v.f, k, v.apex, v.H), b = CM.levelOffset(v.f, k, v.apex, v.H, v.d0);
        // light-time on the cone itself is sqrt of a difference of nearly equal radii: compared to 1e-6 absolute
        var cmp = k === 'light' ? function (x, y) { return x === null || y === null ? x === y : Math.abs(x - y) < 1e-6; } : close;
        got.push([a, b]); ok = ok && cmp(a, v[k][0]) && cmp(b, v[k][1]);
      });
      return { ok: ok, want: [v.flat, v.sphere, v.light], got: got };
    });
    group('version 9: level surfaces (cap at distance D0, rim on the cone; bowl D^2 - rho^2 = D0^2 to the floor)', [[0.6, 8], [1.8, 8], [1.2, 40], [0.05, 2]], function (c) {
      var d0 = c[0], H = c[1], D0 = CM.coneDepth(H, d0), ok = true, apex = [0.15, -0.1];
      var cap = CM.levelSurface('sphere', apex, d0, H, 40, 96), bowl = CM.levelSurface('light', apex, d0, H, 40, 96), flat = CM.levelSurface('flat', apex, d0, H, 10, 96);
      cap.profile.forEach(function (q) { ok = ok && close(Math.hypot(q[0], q[1]), D0) && q[1] <= q[0] + 1e-12; });
      var rim = CM.capRim(D0), last = cap.profile[cap.profile.length - 1];
      ok = ok && close(last[0], rim[0]) && close(last[1], rim[1]) && close(rim[0], D0 / Math.SQRT2);
      bowl.profile.forEach(function (q) { ok = ok && Math.abs(q[0] * q[0] - q[1] * q[1] - D0 * D0) < 1e-9 * Math.max(1, q[0] * q[0]) && (q[1] < q[0] || D0 === 0) && q[0] <= H + 1e-9; });
      ok = ok && close(bowl.profile[bowl.profile.length - 1][0], H);
      flat.profile.forEach(function (q) { ok = ok && close(q[0], D0); });
      // every cap point is drawn where the chart puts its (D, rho): page depth 2D/H, drawn radius 0.9 rho / H (inside, to scale)
      cap.pos.forEach(function (p, i) {
        if (i % 37) return;
        var q = cap.profile[Math.floor(i / 97)], P = CM.pipeline(p, apex).chart;
        ok = ok && close(1 - p[1], 2 * q[0] / H) && Math.abs(Math.hypot(P[0], P[2]) - 0.9 * q[1] / H) < 1e-9;
      });
      return { ok: ok, want: 'level shapes', got: ok };
    });
    group('version 9: true proportions scale only the scene vertical', [[0.3, 0.2, -0.4]], function (p) {
      var a = CM.pipeline(p, [0.1, 0.1]), b = CM.pipeline(p, [0.1, 0.1], { yScale: CM.TRUE_PROPORTIONS });
      return { ok: close(b.scene[0], a.scene[0]) && close(b.scene[2], a.scene[2]) && close(b.scene[1], 0.45 * a.scene[1]) && closeArr(a.chart, b.chart), want: 0.45, got: b.scene[1] / a.scene[1] };
    });

    // Version 10: depth like time or like distance.
    group('version 10: the walk along a level', V.reading.walk, function (v) {
      var W = CM.walk(v.kind, v.D0, v.s), keys = ['D', 'rho', 'gap', 'measure', 'walked', 'u', 'v'], ok = true;
      keys.forEach(function (k) { ok = ok && close(W[k], v[k]); });
      if (v.kind === 'light') ok = ok && W.gap > 0; else if (v.s === 1) ok = ok && W.gap === 0;
      return { ok: ok, want: [v.D, v.rho, v.gap], got: [W.D, W.rho, W.gap] };
    });
    group('version 10: the order-only picture', V.reading.compactify, function (v) {
      var got = v.u !== undefined ? CM.compactifyNull(v.u, v.v) : CM.compactify(v.D, v.rho);
      return { ok: closeArr(got, [v.d, v.r]), want: [v.d, v.r], got: got };
    });
    group('version 10: family depths', V.reading.family, function (v) {
      var got = CM.levelFamily(v.kind, v.D0, 6); return { ok: closeArr(got, v.depths), want: v.depths, got: got };
    });
    group('version 10: in the order-only view the cone is straight and the bowls end on its circle', [0.2, 2.4, 7.2], function (D0) {
      var ok = true;
      [0, 0.5, 3, 100, 1e6].forEach(function (D) { var c = CM.compactify(D, D); ok = ok && close(c[1], c[0] / 2); });
      var LS = CM.levelSurface('light', [0, 0], 2 * D0 / 8, 8, 40, 8, { order: true }), last = LS.pos[LS.pos.length - 1];
      var P = CM.pipeline(last, [0, 0]).chart;
      ok = ok && Math.abs(1 - last[1] - 1) < 1e-4 && Math.abs(Math.hypot(P[0], P[2]) - 0.5) < 1e-4;
      return { ok: ok, want: 'end circle d = 1, r = 1/2', got: [1 - last[1], Math.hypot(P[0], P[2])] };
    });

    group('cell masses', V.cellMasses, function (v) { var got = CM.componentCellMasses(v.m, v.s, v.apex, v.d_split); return { ok: closeArr(got, v.q), want: v.q, got: got }; });
    group('wave prediction', V.wave, function (v) {
      var W = CM.wavePredict(v.q, v.params, v.s);
      var ok = closeArr(W.born, v.born) && closeArr(W.psi.map(function (a) { return a[0]; }), v.re) && closeArr(W.psi.map(function (a) { return a[1]; }), v.im);
      return { ok: ok, want: v.born, got: W.born };
    });
    group('Hamming law', V.hamming, function (v) {
      var q = [0, 0, 0, 0, 0, 0, 0, 0]; q[v.cell] = 1;
      var got = CM.byHamming(CM.wavePredict(q, [1, 0, 1, 0, 1, 0], v.s).born, v.cell), law = CM.hammingLaw(1, v.s);
      return { ok: closeArr(got, v.byK) && closeArr(law, v.byK), want: v.byK, got: got };
    });

    // Properties of the pipeline the page relies on (not from Python; checked here because every layer uses them).
    var rnd = (function () { var s = 12345; return function () { s = (s * 16807) % 2147483647; return s / 2147483647; }; })();
    function dp(rmax) { var r = rmax * Math.sqrt(rnd()), t = 2 * Math.PI * rnd(); return [r * Math.cos(t), r * Math.sin(t)]; }
    var props = [];
    for (var i = 0; i < 20; i++) props.push({ apex: dp(0.9), rho: 0.1 + 4 * rnd(), p: dp(0.95) });
    group('pipeline: apex at chart centre', props, function (v) { var P = CM.pipeline([v.apex[0], 1, v.apex[1]], v.apex); return { ok: close(P.chart[0], 0) && close(P.chart[2], 0), want: [0, 0], got: [P.chart[0], P.chart[2]] }; });
    group('pipeline: cone ring is a circle of drawn radius 0.45 d about the centre', props, function (v) {
      var d = 2 * rnd(), want = 0.45 * d, worst = 0;
      CM.chartRing(v.apex, CM.coneDrawnRadius(d), 1 - d, 64).forEach(function (q) { var P = CM.pipeline(q, v.apex); worst = Math.max(worst, Math.abs(Math.hypot(P.chart[0], P.chart[2]) - want)); });
      return { ok: worst < 1e-9, want: want, got: 'max deviation ' + worst };
    });
    group('pipeline: round trip of the recentring', props, function (v) {
      var back = CM.fromChart(CM.toChart(v.p, v.apex), v.apex);
      return { ok: closeArr(back, v.p), want: v.p, got: back };
    });
    group('version 6: the drawn cone is straight, the cone radius drawn at R_c at any H', [0.1, 2, 8, 20, 40], function (H) {
      var apex = [0.2, -0.1], ok = true, m = CM.meridianModel(apex, 0.7, 8);
      m.forEach(function (q) { var P = CM.pipeline(q, apex); ok = ok && close(Math.hypot(P.chart[0], P.chart[2]), 0.45 * (1 - q[1])); });
      [0, 0.25, 0.6, 1.8, 2].forEach(function (d) { ok = ok && close(CM.chartRadius(CM.coneDepth(H, d), d, H), 0.45 * d); });
      return { ok: ok, want: 'R_c = 0.45 d', got: ok };
    });

    // Schema conversion (SPEC Version 3 item 9), if state.js is loaded.
    if (ST) {
      var v1 = { v: 1, kappa: 4, apex: [0.1, -0.2], depth: 0.7, facts: [{ name: 'a', x: 0, y: 0, z: 0 }] };
      var v2 = { v: 2, H: 5, labels: 'obelisk', apex: [0.1, -0.2], depth: 0.7, facts: [{ name: 'a', x: 0, y: 0, z: 0 }] };
      group('state: versions 1 and 2 convert once', [
        { s: v1, H: 8, labels: 'cube', from: 1, note: '' }, { s: { v: 1, kappa: 25 }, H: 40, labels: 'cube', from: 1, note: ' (H limited to 40)' },
        { s: { v: 1, kappa: 0.5 }, H: 1, labels: 'cube', from: 1, note: '' }, { s: v2, H: 5, labels: 'obelisk', from: 2, note: '' }
      ], function (c) {
        var u = ST.upgrade(c.s), o = u.state;
        var ok = o.v === 3 && o.H === c.H && o.kappa === undefined && o.labels === c.labels && u.note === c.note && u.from === c.from && c.s.v === c.from;
        var m = ST.merge(ST.defaults(), o);
        ok = ok && m.v === 3 && m.H === c.H && (c.s.apex ? m.apex[0] === 0.1 && m.depth === 0.7 && m.facts.length === 1 : true);
        return { ok: ok, want: [3, c.H, c.from, c.note], got: [o.v, o.H, u.from, u.note] };
      });
      group('state: defaults; a version 3 state is left alone', [ST.defaults()], function (d) {
        var u = ST.upgrade({ v: 3, H: 2 });
        return { ok: d.v === 3 && d.H === 8 && d.labels === 'cube' && d.kappa === undefined && u.from === 0 && u.state.H === 2,
                 want: [3, 8, 'cube', 0], got: [d.v, d.H, d.labels, u.from] };
      });
    }

    var total = 0, failed = 0;
    results.forEach(function (g) { total += g.run; failed += g.fail; });
    return { groups: results, fails: fails, run: total, failed: failed };
  }
  root.ConeChecks = { run: run };
})(typeof window !== 'undefined' ? window : globalThis);
