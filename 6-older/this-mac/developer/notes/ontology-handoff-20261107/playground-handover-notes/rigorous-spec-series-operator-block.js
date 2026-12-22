  // ---------- time series: a fact's standing as a density over the cube ----------
  // A fact's standing is a distribution, not a point. At each recorded time slice it is a
  // mixture of components (sub-populations, strata), each with weight w, mean m = (x,y,z)
  // and axis spreads s = (sx,sy,sz). Nothing is interpolated between slices: the record is
  // discrete, so the display steps from slice to slice. Every drawn element maps to a
  // parameter of the record:
  //   crosshair           = the component mean m
  //   inner shell         = the 1-sigma surface of the component (three principal ellipses)
  //   outer shell         = the 2-sigma surface (fainter)
  //   stroke opacity      = the component weight w (CONFIG.weightOpacityFloor + (1-floor)*w)
  //   grey floor ellipse  = the 1-sigma ellipse of the (x,z) marginal on the base plane
  //   mean path           = sharp segments joining the fact's weighted means at successive slices
  // Shell polylines are clipped to the cube: density mass outside [0,1]^3 is truncated, and
  // the clipping is visible as a gap in the shell rather than hidden.
  var SERIES_KEY = 'ontology-cube-series-v2';
  var series = null;
  var seriesGroup = new THREE.Group();
  scene.add(seriesGroup);
  var seriesLabels = [];
  var tIndex = 0, playing = false, lastStep = 0;
  var timelineSection = document.getElementById('timeline-section');
  var timeSlider = document.getElementById('time-slider');
  var timeLabel = document.getElementById('time-label');
  var playBtn = document.getElementById('play');
  var cbShadow = document.getElementById('show-shadow');
  var cbMeanPath = document.getElementById('show-meanpath');
  var cbOuter = document.getElementById('show-outer');

  function sanitizeSeries(s) {
    if (!s || typeof s !== 'object' || !Array.isArray(s.times) || !Array.isArray(s.facts)) return null;
    var times = s.times.map(String).slice(0, 200);
    if (times.length < 1) return null;
    function vec(p) { if (!p) return null; if (Array.isArray(p)) return [clamp01(p[0]), clamp01(p[1]), clamp01(p[2])]; if (typeof p === 'object') return [clamp01(p.x), clamp01(p.y), clamp01(p.z)]; return null; }
    function spread(p) {
      if (p == null) return null;
      if (typeof p === 'number') p = [p, p, p];
      if (!Array.isArray(p)) return null;
      return [0, 1, 2].map(function (i) { var v = Number(p[i]); return isNaN(v) ? 0.03 : Math.min(0.5, Math.max(0.001, v)); });
    }
    function perTime(src, fn) {
      return times.map(function (t, k) {
        if (src == null) return null;
        if (Array.isArray(src)) return fn(src[k]);
        if (typeof src === 'object') return fn(src[t]);
        return fn(src);
      });
    }
    var facts = [];
    s.facts.forEach(function (f, i) {
      if (!f || typeof f !== 'object') return;
      var comps = [];
      var compList = Array.isArray(f.components) ? f.components : (Array.isArray(f.comps) ? f.comps : null);
      if (compList) {
        compList.forEach(function (c, j) {
          if (!c || typeof c !== 'object') return;
          var m = perTime(c.m, vec);
          if (!m.some(Boolean)) return;
          var sv = perTime(c.s, spread);
          var wv = perTime(c.w == null ? 1 : c.w, function (v) { if (v == null) return null; var n = Number(v); return isNaN(n) ? null : Math.max(0, n); });
          comps.push({ name: String(c.name == null ? 'component ' + (j + 1) : c.name).slice(0, 60), m: m,
            s: sv.map(function (v, k) { return v || (m[k] ? [0.03, 0.03, 0.03] : null); }),
            w: wv.map(function (v, k) { return m[k] ? (v == null ? 1 : v) : 0; }) });
        });
      } else if (f.points || f.pts) {
        var m0 = perTime(f.points || f.pts, vec);
        comps.push({ name: 'all', m: m0, s: m0.map(function (v) { return v ? [0.01, 0.01, 0.01] : null; }), w: m0.map(function (v) { return v ? 1 : 0; }) });
      }
      if (!comps.length) return;
      facts.push({ label: String(f.label == null ? 'F' + (i + 1) : f.label).slice(0, 80),
        colour: /^#[0-9a-fA-F]{6}$/.test(f.colour || f.color || '') ? (f.colour || f.color) : PALETTE[i % PALETTE.length], comps: comps });
    });
    if (!facts.length) return null;
    return { times: times, facts: facts, caption: typeof s.caption === 'string' ? s.caption.slice(0, 400) : '' };
  }
  function plainSeries(s) {
    return { times: s.times, caption: s.caption, facts: s.facts.map(function (f) {
      return { label: f.label, colour: f.colour, components: f.comps.map(function (c) { return { name: c.name, w: c.w, m: c.m, s: c.s }; }) };
    }) };
  }
  function saveSeries() { try { if (series) localStorage.setItem(SERIES_KEY, JSON.stringify(plainSeries(series))); else localStorage.removeItem(SERIES_KEY); } catch (e) {} }
  function loadSeriesFromStore() { try { var s = sanitizeSeries(JSON.parse(localStorage.getItem(SERIES_KEY) || 'null')); if (s) setSeries(s, false); } catch (e) {} }

  function setSeries(s, save) {
    series = s;
    tIndex = 0; playing = false; playBtn.textContent = 'Play';
    timelineSection.style.display = s ? '' : 'none';
    if (s) {
      timeSlider.max = String(s.times.length - 1); timeSlider.step = '1'; timeSlider.value = '0';
      var nc = s.facts.reduce(function (a, f) { return a + f.comps.length; }, 0);
      document.getElementById('series-note').textContent = s.facts.length + ' facts, ' + nc + ' components, ' + s.times.length + ' recorded slices; the display steps between slices, nothing is interpolated. Crosshair: component mean. Inner shell: 1σ. Outer shell: 2σ. Stroke opacity: component weight. Grey floor ellipse: 1σ of the (x, z) marginal.';
      if (s.caption && !settings.caption) { settings.caption = s.caption; applySettings(); saveSettings(); }
    }
    if (save !== false) saveSeries();
    rebuildSeries();
  }
  function timeText(i) { return series.times[Math.max(0, Math.min(series.times.length - 1, Math.round(i)))]; }

  // polyline clipped to the cube: segments with an endpoint outside are dropped
  function inCube(p) { return p.x >= -1e-9 && p.x <= 1 + 1e-9 && p.y >= -1e-9 && p.y <= 1 + 1e-9 && p.z >= -1e-9 && p.z <= 1 + 1e-9; }
  function clippedPolyline(pts, mat, g) {
    var run = [];
    function flush() { if (run.length > 1) g.add(new THREE.Line(new THREE.BufferGeometry().setFromPoints(run), mat)); run = []; }
    pts.forEach(function (p) { if (inCube(p)) run.push(p); else flush(); });
    flush();
  }
  // the three principal ellipses of an axis-aligned ellipsoid at k sigma
  function shell(g, m, s, k, mat) {
    var N = CONFIG.ellipseSegments;
    var planes = [[0, 1], [1, 2], [0, 2]];
    planes.forEach(function (pl) {
      var pts = [];
      for (var i = 0; i <= N; i++) {
        var a = i / N * Math.PI * 2, c = [m[0], m[1], m[2]];
        c[pl[0]] += k * s[pl[0]] * Math.cos(a); c[pl[1]] += k * s[pl[1]] * Math.sin(a);
        pts.push(new THREE.Vector3(c[0], c[1], c[2]));
      }
      clippedPolyline(pts, mat, g);
    });
  }
  function floorEllipse(g, m, s, mat) {
    var N = CONFIG.ellipseSegments, pts = [];
    for (var i = 0; i <= N; i++) { var a = i / N * Math.PI * 2; pts.push(new THREE.Vector3(m[0] + s[0] * Math.cos(a), 0.001, m[2] + s[2] * Math.sin(a))); }
    clippedPolyline(pts, mat, g);
  }

  function rebuildSeries() {
    seriesGroup.children.slice().forEach(function (c) { seriesGroup.remove(c); disposeGroup(c); });
    seriesLabels.forEach(function (l) { labelsEl.removeChild(l.el); });
    seriesLabels = [];
    if (!series) { timeLabel.textContent = ''; renderCaption(); return; }
    timeLabel.textContent = timeText(tIndex);
    renderCaption();
    var k = Math.round(tIndex);
    series.facts.forEach(function (f) {
      var col = new THREE.Color(f.colour);
      var g = new THREE.Group();
      var total = 0, mean = [0, 0, 0], any = false;
      f.comps.forEach(function (c) {
        var m = c.m[k], s = c.s[k], w = c.w[k];
        if (!m || !(w > 0)) return;
        any = true;
        var op = CONFIG.weightOpacityFloor + (1 - CONFIG.weightOpacityFloor) * Math.min(1, w);
        var inner = new THREE.LineBasicMaterial({ color: col, transparent: true, opacity: op * CONFIG.shellOpacity[0] });
        shell(g, m, s, CONFIG.sigmaLevels[0], inner);
        if (cbOuter.checked) {
          var outer = new THREE.LineBasicMaterial({ color: col, transparent: true, opacity: op * CONFIG.shellOpacity[1] });
          shell(g, m, s, CONFIG.sigmaLevels[1], outer);
        }
        dot(g, new THREE.Vector3(m[0], m[1], m[2]), col, 0.014, false);
        if (cbShadow.checked) floorEllipse(g, m, s, new THREE.LineBasicMaterial({ color: DROP, transparent: true, opacity: 0.6 * op }));
        total += w; mean[0] += w * m[0]; mean[1] += w * m[1]; mean[2] += w * m[2];
      });
      if (!any) { disposeGroup(g); return; }
      mean = mean.map(function (v) { return v / total; });
      if (cbMeanPath.checked) {
        var path = [];
        for (var i = 0; i <= k; i++) {
          var tw = 0, p = [0, 0, 0];
          f.comps.forEach(function (c) { if (c.m[i] && c.w[i] > 0) { tw += c.w[i]; p[0] += c.w[i] * c.m[i][0]; p[1] += c.w[i] * c.m[i][1]; p[2] += c.w[i] * c.m[i][2]; } });
          if (tw > 0) path.push(new THREE.Vector3(p[0] / tw, p[1] / tw, p[2] / tw));
        }
        if (path.length > 1) g.add(new THREE.Line(new THREE.BufferGeometry().setFromPoints(path), new THREE.LineBasicMaterial({ color: col, transparent: true, opacity: 0.6 })));
        path.forEach(function (p) { dot(g, p, col, 0.006, false); });
      }
      seriesGroup.add(g);
      var el = document.createElement('div');
      el.className = 'lbl obj'; el.textContent = f.label; el.style.color = f.colour;
      labelsEl.appendChild(el);
      seriesLabels.push({ el: el, pos: new THREE.Vector3(mean[0], mean[1], mean[2]) });
    });
  }

  timeSlider.addEventListener('input', function () { tIndex = Math.round(parseFloat(timeSlider.value) || 0); playing = false; playBtn.textContent = 'Play'; rebuildSeries(); });
  playBtn.addEventListener('click', function () {
    if (!series) return;
    if (!playing && tIndex >= series.times.length - 1) tIndex = 0;
    playing = !playing; playBtn.textContent = playing ? 'Pause' : 'Play'; lastStep = 0;
    rebuildSeries();
  });
  cbShadow.addEventListener('change', rebuildSeries);
  cbMeanPath.addEventListener('change', rebuildSeries);
  cbOuter.addEventListener('change', rebuildSeries);
  document.getElementById('clear-series').addEventListener('click', function () { setSeries(null); status('Series removed.'); });
  function tickSeries(now) {
    if (!playing || !series) return;
    if (!lastStep) { lastStep = now; return; }
    if (now - lastStep < CONFIG.playIntervalMs) return;
    lastStep = now;
    tIndex = Math.min(series.times.length - 1, tIndex + 1);
    timeSlider.value = String(tIndex);
    rebuildSeries();
    if (tIndex >= series.times.length - 1) { playing = false; playBtn.textContent = 'Play'; }
  }

  // ---------- operator: a finite Markov chain whose states are placed in the cube ----------
  // Input: states with positions in the cube, a row-stochastic matrix P, an initial
  // distribution x0 and a number of steps. Embedding of a distribution x: e(x) = sum_i x_i pos_i
  // (affine, so the hull of the state positions is the image of the probability simplex).
  // Drawn elements, each mapped to an invariant:
  //   crosshair + label      = a state, at its declared position
  //   hull wireframe         = the simplex of distributions (all pairwise edges; n <= 4)
  //   solid anchor           = the stationary distribution pi (left eigenvector, lambda = 1)
  //   straight line through anchor = a real subdominant left eigenvector, embedded; opacity rises with |lambda|
  //   wireframe plane through anchor = a complex-conjugate eigenpair's invariant plane (Re v, Im v embedded)
  //   sharp segments with nodes = the discrete trace x_{t+1} = x_t P, embedded; never smoothed
  // Eigenvalues are roots of the characteristic polynomial (Faddeev-LeVerrier coefficients,
  // Durand-Kerner iteration); eigenvectors by inverse iteration in complex arithmetic. n <= CONFIG.maxStates.
  var opGroup = new THREE.Group();
  scene.add(opGroup);
  var opLabels = [];
  var operator = null;
  var OP_KEY = 'ontology-cube-operator-v1';

  // --- small complex / matrix helpers ---
  function C(re, im) { return { re: re, im: im || 0 }; }
  function cadd(a, b) { return C(a.re + b.re, a.im + b.im); }
  function csub(a, b) { return C(a.re - b.re, a.im - b.im); }
  function cmul(a, b) { return C(a.re * b.re - a.im * b.im, a.re * b.im + a.im * b.re); }
  function cdiv(a, b) { var d = b.re * b.re + b.im * b.im; return C((a.re * b.re + a.im * b.im) / d, (a.im * b.re - a.re * b.im) / d); }
  function cabs(a) { return Math.hypot(a.re, a.im); }
  function matMul(A, B) { var n = A.length, m = B[0].length, p = B.length, R = []; for (var i = 0; i < n; i++) { R.push([]); for (var j = 0; j < m; j++) { var s = 0; for (var k = 0; k < p; k++) s += A[i][k] * B[k][j]; R[i].push(s); } } return R; }
  function trace(A) { var s = 0; for (var i = 0; i < A.length; i++) s += A[i][i]; return s; }
  // characteristic polynomial coefficients c_0..c_n of det(lambda I - A), c_n = 1 (Faddeev-LeVerrier)
  function charPoly(A) {
    var n = A.length, c = new Array(n + 1).fill(0); c[n] = 1;
    var M = A.map(function (r) { return r.map(function () { return 0; }); });
    for (var k = 1; k <= n; k++) {
      // M_k = A M_{k-1} + c_{n-k+1} I
      var AM = matMul(A, M);
      for (var i = 0; i < n; i++) AM[i][i] += c[n - k + 1];
      M = AM;
      c[n - k] = -trace(matMul(A, M)) / k;
    }
    return c;
  }
  function polyEval(c, z) { var r = C(0, 0); for (var i = c.length - 1; i >= 0; i--) r = cadd(cmul(r, z), C(c[i], 0)); return r; }
  function durandKerner(c) {
    var n = c.length - 1, roots = [];
    for (var i = 0; i < n; i++) { var a = 2 * Math.PI * i / n + 0.4; roots.push(C(0.9 * Math.cos(a), 0.9 * Math.sin(a))); }
    for (var it = 0; it < 500; it++) {
      var maxd = 0;
      for (var i2 = 0; i2 < n; i2++) {
        var num = polyEval(c, roots[i2]), den = C(1, 0);
        for (var j = 0; j < n; j++) if (j !== i2) den = cmul(den, csub(roots[i2], roots[j]));
        var d = cdiv(num, den);
        roots[i2] = csub(roots[i2], d);
        maxd = Math.max(maxd, cabs(d));
      }
      if (maxd < 1e-13) break;
    }
    return roots.map(function (r) { return C(Math.abs(r.re) < 1e-10 ? 0 : r.re, Math.abs(r.im) < 1e-9 ? 0 : r.im); });
  }
  // solve (B - lambda I) v = b in complex arithmetic (Gaussian elimination, partial pivoting)
  function csolve(B, lambda, b) {
    var n = B.length, M = [], i, j, k;
    for (i = 0; i < n; i++) { M.push([]); for (j = 0; j < n; j++) M[i].push(C(B[i][j] - (i === j ? lambda.re : 0), i === j ? -lambda.im : 0)); M[i].push(C(b[i], 0)); }
    for (k = 0; k < n; k++) {
      var piv = k; for (i = k + 1; i < n; i++) if (cabs(M[i][k]) > cabs(M[piv][k])) piv = i;
      var tmp = M[k]; M[k] = M[piv]; M[piv] = tmp;
      if (cabs(M[k][k]) < 1e-14) M[k][k] = C(1e-14, 0);
      for (i = k + 1; i < n; i++) { var f = cdiv(M[i][k], M[k][k]); for (j = k; j <= n; j++) M[i][j] = csub(M[i][j], cmul(f, M[k][j])); }
    }
    var v = new Array(n);
    for (i = n - 1; i >= 0; i--) { var s = M[i][n]; for (j = i + 1; j < n; j++) s = csub(s, cmul(M[i][j], v[j])); v[i] = cdiv(s, M[i][i]); }
    return v;
  }
  function leftEigenvector(P, lambda) {
    // left eigenvector of P = eigenvector of P^T; inverse iteration with a slightly shifted lambda
    var n = P.length, PT = [], i, j;
    for (i = 0; i < n; i++) { PT.push([]); for (j = 0; j < n; j++) PT[i].push(P[j][i]); }
    var shifted = C(lambda.re + 1e-9, lambda.im + 1e-9);
    var v = [];
    for (i = 0; i < n; i++) v.push(C(1 + 0.1 * i, 0));
    for (var it = 0; it < 6; it++) {
      var b = v.map(function (z) { return z.re; });
      // complex right-hand side handled by solving real and imaginary parts separately
      var vr = csolve(PT, shifted, b), vi = csolve(PT, shifted, v.map(function (z) { return z.im; }));
      v = vr.map(function (z, k) { return cadd(z, cmul(C(0, 1), vi[k])); });
      var norm = Math.sqrt(v.reduce(function (a, z) { return a + z.re * z.re + z.im * z.im; }, 0)) || 1;
      v = v.map(function (z) { return C(z.re / norm, z.im / norm); });
    }
    return v;
  }
  function analyse(P) {
    var lambdas = durandKerner(charPoly(P));
    lambdas.sort(function (a, b) { return cabs(b) - cabs(a); });
    var out = [];
    lambdas.forEach(function (l) {
      var v = leftEigenvector(P, l);
      out.push({ lambda: l, v: v });
    });
    // stationary: real, sum 1
    var st = out[0].v.map(function (z) { return z.re; });
    var sum = st.reduce(function (a, b) { return a + b; }, 0) || 1;
    st = st.map(function (x) { return x / sum; });
    return { eig: out, stationary: st };
  }

  function sanitizeOperator(o) {
    if (!o || typeof o !== 'object' || !Array.isArray(o.states) || !Array.isArray(o.P)) return { error: 'need "states" and "P"' };
    var n = o.states.length;
    if (n < 2 || n > CONFIG.maxStates) return { error: 'between 2 and ' + CONFIG.maxStates + ' states' };
    var states = o.states.map(function (s, i) {
      var p = s && (s.pos || s.p);
      if (!Array.isArray(p) || p.length !== 3) throw new Error('state ' + (i + 1) + ' needs pos [x,y,z]');
      return { label: String(s.label == null ? 'S' + (i + 1) : s.label).slice(0, 60), pos: [clamp01(p[0]), clamp01(p[1]), clamp01(p[2])] };
    });
    if (o.P.length !== n) return { error: 'P must be ' + n + '×' + n };
    var P = o.P.map(function (row, i) {
      if (!Array.isArray(row) || row.length !== n) throw new Error('row ' + (i + 1) + ' of P must have ' + n + ' entries');
      var r = row.map(function (v) { var x = Number(v); if (isNaN(x) || x < 0) throw new Error('P entries must be non-negative numbers'); return x; });
      var s = r.reduce(function (a, b) { return a + b; }, 0);
      if (Math.abs(s - 1) > 1e-6) throw new Error('row ' + (i + 1) + ' of P sums to ' + s.toFixed(6) + ', not 1');
      return r;
    });
    var x0 = Array.isArray(o.x0) && o.x0.length === n ? o.x0.map(Number) : states.map(function (_, i) { return i === 0 ? 1 : 0; });
    var sx = x0.reduce(function (a, b) { return a + b; }, 0) || 1; x0 = x0.map(function (v) { return Math.max(0, v) / sx; });
    var steps = Math.max(1, Math.min(500, parseInt(o.steps, 10) || 30));
    return { states: states, P: P, x0: x0, steps: steps, caption: typeof o.caption === 'string' ? o.caption.slice(0, 400) : '' };
  }
  function embed(states, x) { var e = [0, 0, 0]; x.forEach(function (w, i) { e[0] += w * states[i].pos[0]; e[1] += w * states[i].pos[1]; e[2] += w * states[i].pos[2]; }); return new THREE.Vector3(e[0], e[1], e[2]); }
  function embedDir(states, v) { var e = [0, 0, 0]; v.forEach(function (w, i) { e[0] += w * states[i].pos[0]; e[1] += w * states[i].pos[1]; e[2] += w * states[i].pos[2]; }); return new THREE.Vector3(e[0], e[1], e[2]); }

  function setOperator(o, save) {
    operator = o;
    opGroup.children.slice().forEach(function (c) { opGroup.remove(c); disposeGroup(c); });
    opLabels.forEach(function (l) { labelsEl.removeChild(l.el); }); opLabels = [];
    var report = document.getElementById('op-report');
    report.innerHTML = '';
    if (save !== false) { try { if (o) localStorage.setItem(OP_KEY, JSON.stringify(o)); else localStorage.removeItem(OP_KEY); } catch (e) {} }
    if (!o) return;
    var ink = new THREE.Color(CONFIG.inkColour);
    var n = o.states.length;
    // states
    o.states.forEach(function (s) {
      var p = new THREE.Vector3(s.pos[0], s.pos[1], s.pos[2]);
      dot(opGroup, p, ink, 0.016, false);
      var el = document.createElement('div'); el.className = 'lbl obj'; el.textContent = s.label; el.style.color = CONFIG.inkColour;
      labelsEl.appendChild(el); opLabels.push({ el: el, pos: p });
    });
    // hull: every pairwise edge of the state positions (the simplex, for n <= 4)
    if (n <= 4) {
      var hullMat = new THREE.LineBasicMaterial({ color: new THREE.Color(CONFIG.hullColour) });
      for (var i = 0; i < n; i++) for (var j = i + 1; j < n; j++)
        opGroup.add(new THREE.Line(new THREE.BufferGeometry().setFromPoints([new THREE.Vector3().fromArray(o.states[i].pos), new THREE.Vector3().fromArray(o.states[j].pos)]), hullMat));
    }
    // spectrum
    var an = analyse(o.P);
    var anchor = embed(o.states, an.stationary);
    var anchorMesh = new THREE.Mesh(new THREE.OctahedronGeometry(CONFIG.anchorSize, 0), new THREE.MeshBasicMaterial({ color: new THREE.Color(CONFIG.anchorColour) }));
    anchorMesh.position.copy(anchor); opGroup.add(anchorMesh);
    var elA = document.createElement('div'); elA.className = 'lbl'; elA.textContent = 'π'; elA.style.color = CONFIG.anchorColour; labelsEl.appendChild(elA); opLabels.push({ el: elA, pos: anchor });
    // hull extent for line lengths
    var ext = 0; o.states.forEach(function (s) { ext = Math.max(ext, anchor.distanceTo(new THREE.Vector3().fromArray(s.pos))); }); ext = Math.max(ext, 0.1);
    var rows = [];
    var seenConj = {};
    an.eig.forEach(function (e, idx) {
      var l = e.lambda, mag = cabs(l);
      var row = { idx: idx, lambda: l, mag: mag, kind: idx === 0 ? 'stationary' : (Math.abs(l.im) > 1e-9 ? 'complex' : 'real'), drawn: false };
      if (idx === 0) { rows.push(row); return; }
      var op = CONFIG.eigenOpacityFloor + (1 - CONFIG.eigenOpacityFloor) * Math.min(1, mag);
      if (row.kind === 'real') {
        var d = embedDir(o.states, e.v.map(function (z) { return z.re; }));
        if (d.length() > 1e-9) {
          d.normalize().multiplyScalar(ext);
          opGroup.add(new THREE.Line(new THREE.BufferGeometry().setFromPoints([anchor.clone().sub(d), anchor.clone().add(d)]),
            new THREE.LineBasicMaterial({ color: ink, transparent: true, opacity: op })));
          row.drawn = true;
        }
      } else {
        var key = l.re.toFixed(9) + '|' + Math.abs(l.im).toFixed(9);
        if (!seenConj[key]) {
          seenConj[key] = true;
          var u = embedDir(o.states, e.v.map(function (z) { return z.re; })), w = embedDir(o.states, e.v.map(function (z) { return z.im; }));
          if (u.length() > 1e-9 && w.length() > 1e-9) {
            u.normalize().multiplyScalar(ext); w.normalize().multiplyScalar(ext);
            var quad = [anchor.clone().sub(u).sub(w), anchor.clone().add(u).sub(w), anchor.clone().add(u).add(w), anchor.clone().sub(u).add(w), anchor.clone().sub(u).sub(w)];
            var pm = new THREE.LineBasicMaterial({ color: ink, transparent: true, opacity: op * 0.8 });
            opGroup.add(new THREE.Line(new THREE.BufferGeometry().setFromPoints(quad), pm));
            opGroup.add(new THREE.Line(new THREE.BufferGeometry().setFromPoints([anchor.clone().sub(u), anchor.clone().add(u)]), pm));
            opGroup.add(new THREE.Line(new THREE.BufferGeometry().setFromPoints([anchor.clone().sub(w), anchor.clone().add(w)]), pm));
            row.drawn = true;
          }
        } else row.kind = 'complex (conjugate)';
      }
      rows.push(row);
    });
    // discrete trace x_{t+1} = x_t P: sharp segments, nodes marked
    var x = o.x0.slice(), pts = [embed(o.states, x)];
    for (var t = 0; t < o.steps; t++) {
      var nx = new Array(n).fill(0);
      for (var a = 0; a < n; a++) for (var b = 0; b < n; b++) nx[b] += x[a] * o.P[a][b];
      x = nx; pts.push(embed(o.states, x));
    }
    var traceCol = new THREE.Color(CONFIG.traceColour);
    opGroup.add(new THREE.Line(new THREE.BufferGeometry().setFromPoints(pts), new THREE.LineBasicMaterial({ color: traceCol })));
    pts.forEach(function (p, i) { dot(opGroup, p, traceCol, i === 0 ? 0.012 : 0.005, false); });
    var el0 = document.createElement('div'); el0.className = 'lbl'; el0.textContent = 'x₀'; el0.style.color = CONFIG.traceColour; labelsEl.appendChild(el0); opLabels.push({ el: el0, pos: pts[0] });
    // report
    var html = '<table class="eig"><tr><th>λ</th><th>|λ|</th><th>kind</th><th>drawn</th></tr>';
    rows.forEach(function (r) {
      var ls = r.lambda.im === 0 ? r.lambda.re.toFixed(4) : r.lambda.re.toFixed(4) + (r.lambda.im >= 0 ? ' + ' : ' − ') + Math.abs(r.lambda.im).toFixed(4) + 'i';
      html += '<tr><td>' + ls + '</td><td>' + r.mag.toFixed(4) + '</td><td>' + r.kind + '</td><td>' + (r.idx === 0 ? 'anchor' : (r.drawn ? 'yes' : (r.kind.indexOf('conjugate') >= 0 ? 'with pair' : 'degenerate'))) + '</td></tr>';
    });
    html += '</table><p class="note">π = (' + an.stationary.map(function (v) { return v.toFixed(3); }).join(', ') + '). Trace: ' + o.steps + ' steps from x₀ = (' + o.x0.map(function (v) { return v.toFixed(2); }).join(', ') + '); distance of x_' + o.steps + ' to π in the embedding: ' + pts[pts.length - 1].distanceTo(anchor).toExponential(2) + '.</p>';
    report.innerHTML = html;
    if (o.caption && !settings.caption) { settings.caption = o.caption; applySettings(); saveSettings(); }
  }
  function loadOperatorFromStore() { try { var o = JSON.parse(localStorage.getItem(OP_KEY) || 'null'); if (o) setOperator(sanitizeOperator(o), false); } catch (e) {} }

  var EXAMPLE_OPERATOR = {
    caption: 'EXAMPLE operator (placeholder parameters): a 3-state chain for one fact’s standing. Replace states, P and x0.',
    states: [
      { label: 'privately held', pos: [0.10, 0.15, 0.10] },
      { label: 'publicly contested', pos: [0.30, 0.45, 0.55] },
      { label: 'institutionalised', pos: [0.70, 1.00, 0.80] }
    ],
    P: [[0.60, 0.30, 0.10], [0.10, 0.60, 0.30], [0.30, 0.10, 0.60]],
    x0: [1, 0, 0],
    steps: 40
  };
  document.getElementById('op-example').addEventListener('click', function () { document.getElementById('op-text').value = JSON.stringify(EXAMPLE_OPERATOR, null, 1); });
  document.getElementById('op-load').addEventListener('click', function () {
    try {
      var o = sanitizeOperator(JSON.parse(document.getElementById('op-text').value));
      if (o.error) throw new Error(o.error);
      setOperator(o); status('Operator loaded: ' + o.states.length + ' states, ' + o.steps + ' steps.');
    } catch (e) { status('Operator rejected: ' + e.message); }
  });
  document.getElementById('op-clear').addEventListener('click', function () { setOperator(null); status('Operator removed.'); });

