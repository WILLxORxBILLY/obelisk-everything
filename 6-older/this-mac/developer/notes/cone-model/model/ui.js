/* ui.js: controls, panel readouts, status line, import and export. Agent-written 2026-11-07; version 3 (floor depth H,
   direction and departure, the S9 bound, direction labels, ray rule, schema version 2) and version 4 (verdicts for facts
   inside, compatibility and expressions, H_min, the outside room, schema version 3) and version 5 (the room layer,
   camera presets) and version 6 (radii through the chart; the cone fill on the status line)
   agent-written 2026-11-08; version 7 (the expression wave on the inspected level; the room layer and the
   comparison option removed) and version 8 (the wave readout in accord bands and direction quadrants)
   agent-written 2026-11-08; version 9 (level shapes, true proportions, the "on this level" column; the Wave facet's
   phase plot removed) and version 10 (the depth reading, the family of levels, the walk, the order-only view)
   agent-written 2026-11-08. */
(function (root) {
  'use strict';
  var CM = root.ConeModel, ST = root.ConeState, SC = root.ConeScene;
  var $ = function (id) { return document.getElementById(id); };
  var loaded = ST.load(), S = loaded.state, lastMsg = loaded.message, playTimer = null, pending = null;
  // SPEC Version 7 (revised): the expression wave on the inspected level. Not part of the state, never saved.
  // of: 'sample' or the index of a placed fact; s: the moment; W: the solver (ConeModel.expressionWave); key: what W
  // was built for; ann: the annulus the scene draws it on.
  var LW = { of: 'sample', s: 0, W: null, key: '', ann: null, raf: 0 };
  var CELL_NAMES = [];
  for (var i = 0; i < 8; i++) CELL_NAMES.push((i & 4 ? '+' : '−') + (i & 2 ? '+' : '−') + (i & 1 ? '+' : '−'));
  var PALETTE = ['#2b4c7e', '#8c2f39', '#2f6f6b', '#6b3f7a', '#a65a2e', '#556070', '#4f6b2a'];

  function fmt(v, n) { if (v === Infinity) return '∞'; if (v == null || isNaN(v)) return '–'; return Number(v).toFixed(n == null ? 3 : n); }
  function esc(s) { return String(s).replace(/[&<>"]/g, function (c) { return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]; }); }
  function series() { return S.record ? S.record.series : null; }
  function tk() { var s = series(); return s ? s.times[S.t] : null; }
  function factLabel(F, i) { return F.label || F.name || ('fact ' + (i + 1)); }
  function clampApex(a) { var r = Math.hypot(a[0], a[1]); return r > 0.98 ? [a[0] * 0.98 / r, a[1] * 0.98 / r] : a; }
  function fmtDeg(v) { return v == null || isNaN(v) ? '–' : Number(v).toFixed(1) + '°'; }
  /** The θ column header; under the Obelisk labelling it gains the pole names (SPEC Version 3 item 6). */
  function thetaHead() {
    return S.labels === 'obelisk' ? 'θ<br><span class="poles">0° global, 90° output,<br>180° local, −90° input</span>' : 'θ';
  }
  /** Table cells for a version 4 verdict V and an optional compatibility c (SPEC Version 4 item 4): the expression
      departure −ln c is shown only for an allowed fact with c, since only those have an expression. */
  function polarCells(V, c) {
    var hasC = typeof c === 'number', de = hasC && V.allowed ? CM.departureOf(c) : null;
    return '<td class="n">' + fmt(V.d, 2) + '</td><td class="n">' + fmt(V.D, 3) + '</td><td class="n">' + fmtDeg(V.theta) +
      '</td><td class="n">' + fmt(V.rho, 3) + '</td><td class="n">' + fmt(V.delta, 3) + '</td><td class="n">' + (hasC ? fmt(c, 2) : '') +
      '</td><td class="n">' + (de === null ? '' : fmt(de, 3)) + '</td><td>' + CM.STATUS4_WORDS[V.status] + '</td>';
  }
  function polarHead(first, withLevel) {
    return '<tr><th>' + first + '</th><th class="n">d</th><th class="n">D</th><th class="n">' + thetaHead() +
      '</th><th class="n">ρ</th><th class="n">δ</th><th class="n">c</th><th class="n">expression departure</th><th>verdict</th>' +
      (withLevel ? '<th class="n">on this level</th>' : '');
  }
  /** Every placed fact and every recorded component mean (positive weight) at the current moment, as [x, y, z]. */
  function s9Points() {
    var pts = S.facts.map(function (f) { return [f.x, f.y, f.z]; }), s = series();
    if (s) CM.componentMeansAt(s, tk()).forEach(function (c) { pts.push(c.m); });
    return pts;
  }

  // ---------------------------------------------------------------- the single update path
  function commit(msg) {
    if (msg) lastMsg = msg;
    var s = series();
    if (s) {
      S.t = Math.max(0, Math.min(S.t, s.times.length - 1));
      S.sel = Math.max(0, Math.min(S.sel, s.facts.length - 1));
      S.drift.fact = Math.max(0, Math.min(S.drift.fact, s.facts.length - 1));
      if (S.drift.on) { var a = CM.driftApex(s.facts[S.drift.fact], tk()); if (a) S.apex = a; }
    } else { S.drift.on = false; }
    S.apex = clampApex(S.apex);
    ST.save(S);
    normaliseLevel();
    var W = ensureWave();
    LW.ann = CM.waveAnnulus(S.apex, S.depth, S.H, CM.WAVE.GAP, 120, CM.WAVE.FFT);
    SC.draw(S, { annulus: LW.ann, colours: CM.waveColours(W, LW.ann), orderOnly: orderView(), walk: LV.walk });
    refresh();
  }

  // ---------------------------------------------------------------- panel refresh
  function refresh() {
    var s = series();
    $('apexX').value = S.apex[0]; $('apexXv').textContent = fmt(S.apex[0], 2);
    $('apexZ').value = S.apex[1]; $('apexZv').textContent = fmt(S.apex[1], 2);
    $('apexX').disabled = $('apexZ').disabled = !!(S.drift.on && s);
    $('floorH').value = S.H; $('floorHV').textContent = fmt(S.H, 2);
    $('labelSel').value = S.labels;
    $('depth').value = S.depth; $('depthV').textContent = fmt(S.depth, 2);
    $('dSplit').value = S.dSplit; $('dSplitV').textContent = fmt(S.dSplit, 2);
    refreshWaveLevel();
    refreshLevel();
    $('layArcs').checked = S.layers.arcs; $('layCone').checked = S.layers.cone; $('layFacts').checked = S.layers.facts;
    $('layRecord').checked = S.layers.record; $('layCells').checked = S.layers.cells;

    // Cone readout (SPEC Version 4 item 3)
    var d = S.depth, D = CM.coneDepth(S.H, d);
    $('coneReadout').innerHTML =
      '<div><span>depth d</span><span>' + fmt(d, 2) + '</span></div>' +
      '<div><span>height y = 1 − d</span><span>' + fmt(1 - d, 2) + '</span></div>' +
      '<div><span>depth in curvature units D = H·d/2</span><span>' + fmt(D, 3) + '</span></div>' +
      '<div><span>cone radius = D (45°)</span><span>' + fmt(D, 3) + '</span></div>' +
      '<div><span>drawn cone radius R_c = 0.45·d</span><span>' + fmt(CM.coneDrawnRadius(d), 4) + '</span></div>' +
      '<div><span>drawn length of one curvature unit, 0.9/H</span><span>' + fmt(0.9 / S.H, 4) + '</span></div>' +
      '<div><span>cone cross-section πD² (flat)</span><span>' + Number(CM.coneArea(D)).toPrecision(5) + '</span></div>' +
      '<div><span>room outside within departure 1, 2π(D sinh 1 + cosh 1 − 1)</span><span>' + Number(CM.outsideBand(D, 1)).toPrecision(5) + '</span></div>' +
      '<div><span>whole cone volume πH³/3</span><span>' + Number(CM.coneVolumeFlat(S.H)).toPrecision(5) + '</span></div>';
    drawCountPlot();

    // Facts table (SPEC Version 4 item 4)
    var rows = polarHead('name', true) + '<th></th></tr>';
    S.facts.forEach(function (f, i) {
      var V = CM.verdict4([f.x, f.y, f.z], S.apex, S.H), off = CM.levelOffset([f.x, f.y, f.z], S.level, S.apex, S.H, S.depth);
      var onLevel = off === null ? '–' : fmt(off, 3) + (Math.abs(off) < CM.LEVEL_TICK ? ' ✓' : '');
      rows += '<tr><td><span class="sw" style="background:' + esc(f.color) + '"></span>' + esc(f.name) + '</td>' + polarCells(V, f.c) +
        '<td class="n">' + onLevel + '</td><td><button data-del="' + i + '" aria-label="remove">×</button></td></tr>';
    });
    if (!S.facts.length) rows += '<tr><td colspan="11" class="note">No facts placed. Add one below or import a playground layout.</td></tr>';
    $('factTable').innerHTML = rows;

    // Record
    $('recordNone').style.display = s ? 'none' : '';
    $('recordBody').style.display = s ? '' : 'none';
    if (s) {
      $('moment').max = s.times.length - 1; $('moment').value = S.t; $('momentV').textContent = s.times[S.t];
      var opts = s.facts.map(function (F, i) { return '<option value="' + i + '">' + esc(factLabel(F, i)) + '</option>'; }).join('');
      if ($('selFact').innerHTML !== opts) { $('selFact').innerHTML = opts; $('driftFact').innerHTML = opts; }
      $('selFact').value = S.sel; $('driftFact').value = S.drift.fact; $('drift').checked = S.drift.on;
      // Record table: each fact, then each of its component means recorded at this moment with its verdict.
      var rt = polarHead('fact, component at ' + esc(s.times[S.t])) + '</tr>', now = CM.componentMeansAt(s, tk());
      s.facts.forEach(function (F, i) {
        var mine = now.filter(function (c) { return c.fact === i; });
        rt += '<tr><td colspan="9"><span class="sw" style="background:' + esc(F.colour || F.color || '#000') + '"></span>' + esc(factLabel(F, i)) +
          ' <span class="note">(' + (F.components || []).length + ' components, ' + mine.length + ' recorded now)</span></td></tr>';
        mine.forEach(function (c) {
          var C = F.components[c.comp], V = CM.verdict4(c.m, S.apex, S.H);
          rt += '<tr><td class="sub">' + esc(C.name || ('component ' + (c.comp + 1))) + ' <span class="note">w ' + fmt(c.w, 2) + '</span></td>' + polarCells(V, c.c === null ? undefined : c.c) + '</tr>';
        });
      });
      $('recordTable').innerHTML = rt;
      $('compatNote').textContent = CM.seriesHasCompatibility(s)
        ? 'This record carries compatibility; expressions are drawn for allowed means that have a value at this moment.'
        : 'No compatibility in this record, so no expressions are drawn.';
      refreshRay();
    }
    $('play').textContent = playTimer ? 'Pause' : 'Play';

    refreshCells();
    refreshWave();
    refreshSaveSection();
    status();
  }

  /** Ray rule readout for the selected fact (SPEC Version 3 item 7). Each moment is read in the chart of the apex the
      page uses at that moment: the drift apex when drift is on, otherwise the current apex. */
  function refreshRay() {
    var s = series(), F = s.facts[S.sel], df = s.facts[S.drift.fact];
    var apexes = s.times.map(function (t) {
      var a = S.drift.on ? CM.driftApex(df, t) : null;
      return clampApex(a || S.apex);
    });
    var R = CM.rayRule(F, s.times, apexes);
    $('rayReadout').innerHTML = R.n
      ? '<div><span>moments with the mean inside the disc</span><span>' + R.n + ' of ' + s.times.length + '</span></div>' +
        '<div><span>height range (y from ' + fmt(R.yMin, 2) + ' to ' + fmt(R.yMax, 2) + ')</span><span>' + fmt(R.heightRange, 2) + '</span></div>' +
        '<div><span>smallest arc containing its directions θ</span><span>' + fmt(R.arc, 0) + '°</span></div>'
      : '<div><span>ray rule</span><span>no moment with this fact\'s mean inside the disc</span></div>';
  }

  // ---------------------------------------------------------------- the expression wave (SPEC Version 7, revised)
  /** Which expression the wave belongs to: a placed fact that is allowed and has a compatibility c (on the fact's own
      depth, which selecting it makes the inspected depth), or the sample expression at departure 0.6, theta = 0. */
  function waveSourceNow() {
    if (LW.of !== 'sample') {
      var f = S.facts[LW.of];
      if (f && CM.departureOf(f.c) !== null) {
        var V = CM.verdict4([f.x, f.y, f.z], S.apex, S.H);
        if (V.allowed) return { label: f.name, d: Math.min(Math.max(1 - f.y, 0), 2), delta0: CM.departureOf(f.c), thetaF: V.theta * Math.PI / 180 };
      }
      LW.of = 'sample';
    }
    return { label: 'a sample expression', d: S.depth, delta0: CM.WAVE.SAMPLE_DEPARTURE, thetaF: 0 };
  }
  /** The solver for the current expression; a new expression starts again at s = 0 (a new release). */
  function ensureWave() {
    var src = waveSourceNow(), D = CM.coneDepth(S.H, src.d), key = [D, src.delta0, src.thetaF].join(',');
    if (!LW.W || LW.key !== key) { LW.W = CM.expressionWave(D, src.delta0, src.thetaF); LW.key = key; LW.s = 0; }
    LW.W.seek(LW.s);
    return LW.W;
  }
  /** The four direction quadrants in the ontology's words (SPEC Version 8 item 4), under the current labelling. */
  function quadrantNames() {
    var w = S.labels === 'obelisk' ? ['global', 'output', 'local', 'input'] : ['necessary', 'many', 'contingent', 'one'];
    return [0, 1, 2, 3].map(function (k) { return w[k] + '–' + w[(k + 1) % 4]; });
  }
  function refreshWaveLevel() {
    var opts = '<option value="sample">a sample expression (departure 0.6, θ = 0°)</option>';
    S.facts.forEach(function (f, i) {
      if (CM.departureOf(f.c) !== null && CM.verdict4([f.x, f.y, f.z], S.apex, S.H).allowed)
        opts += '<option value="' + i + '">' + esc(f.name) + ' (c = ' + fmt(f.c, 2) + ')</option>';
    });
    if ($('waveOf').innerHTML !== opts) $('waveOf').innerHTML = opts;
    $('waveOf').value = String(LW.of);
    $('waveLevelS').value = LW.s; $('waveLevelSV').textContent = fmt(LW.s, 2);
    $('wavePlay').textContent = LW.raf ? 'Pause' : 'Play';
    if (!LW.W) return;
    var R = LW.W.readout(), W = LW.W;
    $('waveLevelReadout').innerHTML =
      '<div><span>expression</span><span>' + esc(waveSourceNow().label) + '</span></div>' +
      '<div><span>moment s</span><span>' + fmt(R.s, 2) + '</span></div>' +
      '<div><span>norm (must stay 1 to 1e−6)</span><span>' + R.norm.toFixed(9) + '</span></div>' +
      '<div><span>angular modes m = −' + W.M + '…' + W.M + ', share of the packet they hold</span><span>' + R.capture.toFixed(6) + '</span></div>' +
      '<div><span>mean accord with A, E[c]</span><span>' + fmt(R.meanAccord, 4) + '</span></div>' +
      '<div><span>close to the ideal (c ≥ e^−1 ≈ 0.37)</span><span>' + fmt(R.close, 4) + '</span></div>' +
      '<div><span>middling (e^−3 ≤ c &lt; e^−1)</span><span>' + fmt(R.middling, 4) + '</span></div>' +
      '<div><span>far (c &lt; e^−3 ≈ 0.05)</span><span>' + fmt(R.far, 4) + '</span></div>' +
      quadrantNames().map(function (nm, k) { return '<div><span>direction ' + nm + ' (' + ['0° to 90°', '90° to 180°', '180° to −90°', '−90° to 0°'][k] + ')</span><span>' + fmt(R.quadrants[k], 4) + '</span></div>'; }).join('') +
      '<div><span>within 1 unit of the numerical wall</span><span>' + Number(R.nearWall).toExponential(2) + (R.wallFlag ? ' · FLAG: the wave has reached the wall' : '') + '</span></div>';
  }
  // ---------------------------------------------------------------- the level (SPEC Versions 9 and 10)
  // The walk along the level (version 10 item 3): not saved; s in [0, 1].
  var LV = { walk: 0 };
  var LEVEL_NOTES = {
    flat: 'The flat level: the plane of constant y at the inspected depth; inside the cone a disc of radius D₀. It meets the cone at its rim.',
    sphere: 'The cap: the places at distance D₀ from A in the inside\'s ordinary metric, from the axis at depth D₀ up to its rim on the cone at depth D₀/√2. Drawn inside the cone only; outside, distance from A runs through the hyperbolic room, which this version does not draw.',
    light: 'The bowl: the places at light-time D₀ from A. It curves up toward the cone and never meets it. Under this reading each level is itself a hyperbolic plane (the hyperboloid model), so the inside\'s levels would not be ordinary space. It is shown for comparison against Billy\'s ruling that the inside is ordinary.'
  };
  /** Keep the level kind and the reading consistent: the curved level is the bowl under time, the cap under distance. */
  function normaliseLevel() {
    if (S.level === 'light') S.depthReading = 'time';
    else if (S.level === 'sphere') S.depthReading = 'distance';
    if (S.depthReading !== 'time') S.orderOnly = false;
  }
  function orderView() { return S.depthReading === 'time' && !!S.orderOnly; }
  function refreshLevel() {
    var time = S.depthReading === 'time', curved = CM.READINGS[S.depthReading];
    $('depthReading').value = S.depthReading;
    var opts = '<option value="flat">Equal standing between material and constitutive (equal y)</option>' +
      (time ? '<option value="light">Equal light-time from A (the bowl)</option>' : '<option value="sphere">Equal distance from the axiom A (the cap)</option>');
    if ($('levelKind').innerHTML !== opts) $('levelKind').innerHTML = opts;
    $('levelKind').value = S.level === 'flat' ? 'flat' : curved;
    $('trueProp').checked = !!S.trueProportions;
    $('levelFamily').checked = !!S.levelFamily;
    $('orderOnly').checked = orderView(); $('orderOnly').disabled = !time;
    $('orderNote').textContent = time ? 'Order only: redraws the inside keeping only what can reach what (Penrose\'s picture). Sizes are gone.'
      : 'Plain distance has no order of what can reach what, so there is no order-only picture.';
    $('orderBanner').hidden = !orderView();
    $('levelNote').textContent = LEVEL_NOTES[S.level] || '';
    $('waveFlatNote').style.display = S.level === 'flat' ? 'none' : '';
    $('walkS').value = LV.walk; $('walkSV').textContent = fmt(LV.walk, 2);
    refreshWalk();
  }
  /** The walk's readout in plain words (version 10 item 3). */
  function refreshWalk() {
    var D0 = CM.coneDepth(S.H, S.depth), W = CM.walk(S.level, D0, LV.walk), time = S.level === 'light';
    var clipped = !orderView() && 2 * W.D / S.H > 2 + 1e-12, html = '';
    var measure = { light: 'light-time from A', sphere: 'distance from A', flat: 'depth below A (how far down)' }[S.level];
    html += '<div><span>how far the marker is from A, as this level measures it (' + measure + ')</span><span>' + fmt(W.measure, 3) + ', the same all along the level</span></div>';
    html += '<div><span>how far it has walked along the level' + (time ? ' (rapidity η = ' + fmt(W.eta, 2) + ')' : '') + '</span><span>' + fmt(W.walked, 3) + '</span></div>';
    html += '<div><span>its gap to the cone, D − ρ (inside units)</span><span>' + (W.gap === 0 ? '0' : Number(W.gap).toPrecision(4)) + '</span></div>';
    html += '<div><span>the gap</span><span>' + (time ? 'shrinks toward zero and is never zero' : (W.gap === 0 ? 'is zero: the level has reached the cone at its rim' : 'reaches zero at the rim')) + '</span></div>';
    if (clipped) html += '<div><span>marker</span><span>hidden: it has walked past the drawn floor (depth ' + fmt(W.D, 2) + ' > H = ' + fmt(S.H, 2) + '); the level goes on below, ever closer to the cone</span></div>';
    $('walkReadout').innerHTML = html;
  }

  /** Move the wave to moment s and repaint only its colours and readout (no scene rebuild). */
  function waveTo(s) {
    LW.s = Math.max(0, Math.min(30, s));
    var W = ensureWave();
    if (LW.ann) SC.setWaveColours(CM.waveColours(W, LW.ann));
    refreshWaveLevel();
  }
  function waveStop() { if (LW.raf) { root.cancelAnimationFrame(LW.raf); LW.raf = 0; } }
  function wavePlay() {
    if (LW.raf) { waveStop(); return refreshWaveLevel(); }
    if (LW.s >= 30) LW.s = 0;
    var tick = function () {
      if (LW.s >= 30) { waveStop(); return refreshWaveLevel(); }
      waveTo(LW.s + 0.05);
      LW.raf = root.requestAnimationFrame(tick);
    };
    LW.raf = root.requestAnimationFrame(tick);
    refreshWaveLevel();
  }

  function status() {
    // SPEC Version 4 item 6: the bound H_min, the never-inside count, and the number outside when H < H_min.
    // Version 6: H_min is read at the current H and no H changes a verdict, so the cone fill (largest drawn radius
    // over drawn cone radius) is shown beside it: all are on or inside iff the fill is at most 1.
    var s = series(), pts = s9Points(), B = CM.hMin(pts, S.apex, S.H), fill = CM.coneFill(pts, S.apex), s9;
    // Coordinator, 2026-11-08: under the version 6 chart H_min only restates the cone fill and grows with H, so the
    // status line shows the fill and the counts instead (SPEC Version 6, coordinator's note).
    s9 = (fill === null ? 'no fact at this moment lies within the walls' :
      'cone fill ' + fmt(fill, 2) + ' (all facts on or inside iff at most 1)') + ' · ' + B.never + ' can never be inside';
    if (fill !== null && fill > 1) s9 += ' · ' + CM.countStatus4(pts, S.apex, S.H, 'outside') + ' outside';
    $('status').textContent = 'record: ' + (S.record ? S.record.name : 'none') +
      ' · facts: ' + (s ? s.facts.length + ' recorded' : '0 recorded') + ', ' + S.facts.length + ' placed' +
      ' · slices: ' + (s ? s.times.length : 0) +
      ' · moment: ' + (s ? s.times[S.t] + ' (' + (S.t + 1) + ' of ' + s.times.length + ')' : '–') +
      ' · apex drift: ' + (S.drift.on && s ? 'on' : 'off') +
      ' · apex (' + fmt(S.apex[0], 2) + ', ' + fmt(S.apex[1], 2) + ')' +
      ' · H ' + fmt(S.H, 2) + ' · ' + s9 +
      (lastMsg ? ' · ' + lastMsg : '');
    setHead();
  }

  function barSet(title, q) {
    var h = '<div class="barset"><div class="cap">' + title + '</div><div class="barbox">';
    for (var i = 0; i < 8; i++) {
      var v = q ? q[i] : 0;
      h += '<div class="bar" title="' + CELL_NAMES[i] + ': ' + (q ? v.toFixed(4) : 'none') + '" style="height:' + (q ? (100 * v).toFixed(2) : 0) + '%"></div>';
    }
    h += '</div><div class="barlab">' + CELL_NAMES.map(function (n) { return '<span>' + n + '</span>'; }).join('') + '</div></div>';
    return h;
  }
  function recordedNow() { var s = series(); return s ? CM.factCellMasses(s.facts[S.sel], tk(), S.apex, S.dSplit) : null; }
  function refreshCells() {
    var s = series();
    if (!s) { $('cellBars').innerHTML = '<p class="note">Load a record to see a fact\'s cell masses.</p>'; return; }
    var F = s.facts[S.sel], now = recordedNow(), next = null, nextName = 'none: last recorded slice';
    if (S.t + 1 < s.times.length) { next = CM.factCellMasses(F, s.times[S.t + 1], S.apex, S.dSplit); nextName = s.times[S.t + 1]; }
    $('cellBars').innerHTML = barSet('recorded, ' + s.times[S.t], now) + barSet('recorded, next: ' + nextName, next);
  }

  // ---------------------------------------------------------------- wave facet
  function waveSource() {
    var s = series(), q = s ? recordedNow() : null;
    if (q) return { q: q, text: 'source: the recorded cells of ' + factLabel(s.facts[S.sel], S.sel) + ' at ' + tk() + ', read as amplitudes √q' };
    var c = S.wave.cell, one = [0, 0, 0, 0, 0, 0, 0, 0]; one[c] = 1;
    return { q: one, text: 'source: a single cell, ' + CELL_NAMES[c] + (s ? ' (this fact has nothing recorded at this moment)' : '') };
  }
  function refreshWave() {
    var P = S.wave.params;
    for (var i = 0; i < 6; i++) if (document.activeElement !== $('p' + i)) $('p' + i).value = P[i];
    $('waveS').value = S.wave.s; $('waveSV').textContent = fmt(S.wave.s, 2);
    if (!$('waveCell').options.length) $('waveCell').innerHTML = CELL_NAMES.map(function (n, i) { return '<option value="' + i + '">' + n + '</option>'; }).join('');
    $('waveCell').value = S.wave.cell;
    $('cellPick').style.display = series() ? 'none' : '';
    var src = waveSource(), W = CM.wavePredict(src.q, P, S.wave.s);
    $('waveSource').textContent = src.text;
    $('waveBars').innerHTML = barSet('source cells (recorded or single)', src.q) + barSet('wave |Uψ|² at s = ' + fmt(S.wave.s, 2), W.born);
    var total = W.born.reduce(function (a, b) { return a + b; }, 0);
    var html = '<div><span>Σ|ψ|²</span><span>' + total.toFixed(12) + '</span></div>';
    var isDefault = [1, 0, 1, 0, 1, 0].every(function (v, k) { return P[k] === v; });
    var single = src.q.indexOf(1) >= 0 && src.q.filter(function (v) { return v > 0; }).length === 1;
    if (isDefault && single) {
      var c = src.q.indexOf(1), got = CM.byHamming(W.born, c), law = CM.hammingLaw(1, S.wave.s);
      html += '<div><span>cells k flips from the start</span><span>computed · C(3,k) cos^{2(3−k)}(s) sin^{2k}(s)</span></div>';
      for (var k = 0; k < 4; k++) html += '<div><span>k = ' + k + '</span><span>' + got[k].toFixed(6) + ' · ' + law[k].toFixed(6) + '</span></div>';
    }
    $('waveReadout').innerHTML = html;
  }
  function canvasCtx(id) {
    var cv = $(id), w = cv.clientWidth || 300, dpr = root.devicePixelRatio || 1;
    if (!cv.dataset.h) cv.dataset.h = cv.getAttribute('height');
    var h = parseInt(cv.dataset.h, 10);
    cv.width = w * dpr; cv.height = h * dpr; cv.style.height = h + 'px';
    var ctx = cv.getContext('2d'); ctx.setTransform(dpr, 0, 0, dpr, 0, 0); ctx.clearRect(0, 0, w, h);
    ctx.font = '11px -apple-system, Helvetica, Arial, sans-serif'; ctx.fillStyle = '#111'; ctx.strokeStyle = '#111';
    return { ctx: ctx, w: w, h: h };
  }
  function drawCountPlot() {
    // At the inspected depth: log of the room outside within departure δ, 2π(D sinh δ + cosh δ − 1), for δ from 0 to 6
    // (SPEC Version 4 item 3). δ = 0 itself has no room (log −∞), so the curve starts at the first sample after it.
    var C = canvasCtx('countPlot'), ctx = C.ctx, L = 40, Rm = 12, Tp = 10, B = 26, w = C.w - L - Rm, h = C.h - Tp - B, DM = 6;
    var D = CM.coneDepth(S.H, S.depth), pts = [], lo = Infinity, hi = -Infinity;
    for (var i = 1; i <= 120; i++) { var dl = DM * i / 120, v = Math.log(CM.outsideBand(D, dl)); pts.push([dl, v]); lo = Math.min(lo, v); hi = Math.max(hi, v); }
    var X = function (dl) { return L + w * dl / DM; }, Y = function (v) { return Tp + h * (1 - (v - lo) / (hi - lo || 1)); };
    ctx.beginPath(); ctx.moveTo(L, Tp); ctx.lineTo(L, Tp + h); ctx.lineTo(L + w, Tp + h); ctx.stroke();
    ctx.fillText('departure δ', L + w * 0.42, Tp + h + 14); ctx.fillText('0', L - 3, Tp + h + 14);
    ctx.textAlign = 'right'; ctx.fillText('6', L + w, Tp + h + 14); ctx.textAlign = 'left';
    ctx.save(); ctx.translate(12, Tp + h / 2 + 34); ctx.rotate(-Math.PI / 2); ctx.fillText('log room outside', 0, 0); ctx.restore();
    ctx.fillText(hi.toFixed(1), 14, Tp + 8); ctx.fillText(lo.toFixed(1), 10, Tp + h);
    ctx.beginPath(); pts.forEach(function (p, k) { if (k) ctx.lineTo(X(p[0]), Y(p[1])); else ctx.moveTo(X(p[0]), Y(p[1])); }); ctx.stroke();
    ctx.fillText('rate 1 in departure', L + w * 0.08, Tp + h * 0.25);
    ctx.fillStyle = '#5a5a5a'; ctx.fillText('at D = ' + D.toFixed(2), L + w * 0.08, Tp + h * 0.25 + 14); ctx.fillStyle = '#111';
  }

  // ---------------------------------------------------------------- save and load
  function refreshSaveSection() { /* nothing derived to show */ }
  function exportText() { var o = JSON.parse(JSON.stringify(S)); o.range = [-1, 1]; return JSON.stringify(o, null, 1); }
  function setIoMsg(html) { $('ioMsg').innerHTML = html; }

  function conv(v, c) { return c ? 2 * v - 1 : v; }
  function convertSeries(series0, c) {
    var sr = JSON.parse(JSON.stringify(series0));
    if (!c) return sr;
    sr.facts.forEach(function (F) {
      (F.components || []).forEach(function (C) {
        Object.keys(C.m || {}).forEach(function (k) { C.m[k] = C.m[k].map(function (v) { return 2 * v - 1; }); });
        Object.keys(C.s || {}).forEach(function (k) { C.s[k] = C.s[k].map(function (v) { return 2 * v; }); });
      });
    });
    return sr;
  }
  function importObject(o, name, convert) {
    var c = !!convert, upNote = null;
    var upFrom = 0;
    if (o && !o.series && !o.objects && ((o.v === 1 && o.kappa !== undefined) || (o.v === 2 && o.H !== undefined))) {
      var u = ST.upgrade(o); o = u.state; upNote = u.note; upFrom = u.from;
    }
    if (o && o.v === 3 && o.H !== undefined && !o.series && !o.objects) {
      var nS = ST.merge(ST.defaults(), o);
      delete nS.range;
      if (c) {
        nS.facts.forEach(function (f) { f.x = conv(f.x, c); f.y = conv(f.y, c); f.z = conv(f.z, c); });
        if (nS.record) nS.record.series = convertSeries(nS.record.series, c);
      }
      stop(); S = nS;
      var conv = upFrom ? 'converted from version ' + upFrom + upNote : '';
      setIoMsg('Loaded this page\'s state' + (conv ? ', ' + conv : '') + (c ? ', converted from [0, 1]' : '') + '.');
      return commit(conv || 'state imported');
    }
    if (o && o.v !== undefined && (o.kappa !== undefined || o.H !== undefined) && !o.series && !o.objects) return setIoMsg('Refused: this page state has schema version ' + esc(o.v) + '; this page reads versions 1, 2 and 3.');
    if (o && o.series && Array.isArray(o.series.times) && Array.isArray(o.series.facts)) {
      stop();
      var nm = name === 'pasted' && o.settings && o.settings.caption ? 'pasted: ' + o.settings.caption : name;
      S.record = { name: nm, series: convertSeries(o.series, c) };
      S.t = 0; S.sel = 0; S.drift.fact = 0;
      setIoMsg('Loaded a density series: ' + o.series.facts.length + ' facts, ' + o.series.times.length + ' slices' + (c ? ', converted from [0, 1]' : '') + '.');
      return commit('record imported');
    }
    if (o && Array.isArray(o.objects)) {
      var added = 0, skipped = {};
      o.objects.forEach(function (ob) {
        var col = ob.color || ob.colour || PALETTE[S.facts.length % PALETTE.length];
        if (ob.type === 'point' && ob.p) {
          var nf = { name: ob.name || ob.id || 'point', color: col, x: conv(ob.p.x, c), y: conv(ob.p.y, c), z: conv(ob.p.z, c) };
          if (CM.departureOf(ob.c) !== null) nf.c = ob.c;
          S.facts.push(nf); added++;
        } else if (ob.type === 'segment' && ob.a && ob.b) {
          ['a', 'b'].forEach(function (k) { var q = ob[k]; S.facts.push({ name: (ob.name || ob.id || 'segment') + ' ' + k, color: col, x: conv(q.x, c), y: conv(q.y, c), z: conv(q.z, c) }); added++; });
        } else { var t = ob.type || 'untyped'; skipped[t] = (skipped[t] || 0) + 1; }
      });
      var sk = Object.keys(skipped).map(function (k) { return skipped[k] + ' ' + k; });
      setIoMsg('Loaded a playground layout: ' + added + ' facts from points and segments' + (c ? ', converted from [0, 1]' : '') + '. ' +
        (sk.length ? 'Skipped, not part of this model: ' + esc(sk.join(', ')) + '.' : 'Nothing skipped.'));
      return commit('layout imported');
    }
    setIoMsg('Refused: not recognised. Expected this page\'s state (with "H", or "kappa" for version 1), a playground layout (with "objects") or a density series (with "series").');
  }
  function importText(text, name) {
    var o;
    try { o = JSON.parse(text); } catch (e) { return setIoMsg('Refused: the text is not valid JSON (' + esc(e.message) + ').'); }
    var ok = o && Array.isArray(o.range) && o.range.length === 2 && o.range[0] === -1 && o.range[1] === 1;
    if (!ok) {
      pending = { o: o, name: name };
      var why = (o && o.range !== undefined) ? 'its "range" field is ' + esc(JSON.stringify(o.range)) + ', not [-1, 1]' : 'it has no "range" field';
      setIoMsg('Refused: ' + why + '. This page needs "range": [-1, 1] (centred coordinates). <button id="convertBtn">convert from [0, 1]</button>');
      $('convertBtn').onclick = function () { var p = pending; pending = null; if (p) importObject(p.o, p.name, true); };
      return;
    }
    pending = null;
    importObject(o, name, false);
  }

  // ---------------------------------------------------------------- play
  function stop() { if (playTimer) { clearInterval(playTimer); playTimer = null; } }
  function play() {
    var s = series(); if (!s) return;
    if (playTimer) { stop(); return refresh(); }
    if (S.t >= s.times.length - 1) S.t = 0;
    commit();
    playTimer = setInterval(function () {
      var sr = series();
      if (!sr || S.t >= sr.times.length - 1) { stop(); return refresh(); }
      S.t++; commit();
    }, 1200);
    refresh();
  }

  // ---------------------------------------------------------------- bindings
  function num(id, f) { $(id).addEventListener('input', function () { var v = parseFloat($(id).value); if (!isNaN(v)) { f(v); commit(); } }); }
  function check(id, f) { $(id).addEventListener('change', function () { f($(id).checked); commit(); }); }
  function bind() {
    num('apexX', function (v) { S.apex = [v, S.apex[1]]; });
    num('apexZ', function (v) { S.apex = [S.apex[0], v]; });
    num('floorH', function (v) { S.H = v; });
    num('depth', function (v) { S.depth = v; waveStop(); LW.of = 'sample'; });
    num('dSplit', function (v) { S.dSplit = v; });
    num('moment', function (v) { stop(); S.t = v | 0; });
    num('waveS', function (v) { S.wave.s = v; });
    for (var i = 0; i < 6; i++) (function (k) { num('p' + k, function (v) { S.wave.params[k] = v; }); })(i);
    check('layArcs', function (v) { S.layers.arcs = v; });
    check('trueProp', function (v) { S.trueProportions = v; });
    $('levelKind').addEventListener('change', function () { var v = $('levelKind').value; S.level = CM.LEVEL_KINDS.indexOf(v) >= 0 ? v : 'flat'; LV.walk = 0; commit(); });
    $('depthReading').addEventListener('change', function () {
      S.depthReading = $('depthReading').value === 'time' ? 'time' : 'distance';
      if (S.level !== 'flat') S.level = CM.READINGS[S.depthReading];
      if (S.depthReading !== 'time') S.orderOnly = false;
      LV.walk = 0; commit();
    });
    check('levelFamily', function (v) { S.levelFamily = v; });
    check('orderOnly', function (v) { S.orderOnly = v && S.depthReading === 'time'; });
    $('walkS').addEventListener('input', function () {
      var v = parseFloat($('walkS').value); if (isNaN(v)) return;
      LV.walk = Math.max(0, Math.min(1, v)); SC.setMarker(LV.walk);
      $('walkSV').textContent = fmt(LV.walk, 2); refreshWalk();
    });
    check('layCone', function (v) { S.layers.cone = v; });
    $('waveOf').addEventListener('change', function () {
      var v = $('waveOf').value; waveStop();
      LW.of = v === 'sample' ? 'sample' : parseInt(v, 10);
      if (LW.of !== 'sample') { var f = S.facts[LW.of]; if (f) S.depth = Math.min(Math.max(1 - f.y, 0), 2); }
      commit();
    });
    $('waveLevelS').addEventListener('input', function () { waveStop(); waveTo(parseFloat($('waveLevelS').value)); });
    $('wavePlay').addEventListener('click', wavePlay);
    $('viewAbove').addEventListener('click', function () { SC.viewFromAbove(); });
    $('viewDefault').addEventListener('click', function () { SC.viewDefault(); });
    check('layFacts', function (v) { S.layers.facts = v; });
    check('layRecord', function (v) { S.layers.record = v; });
    check('layCells', function (v) { S.layers.cells = v; });
    check('drift', function (v) { S.drift.on = v; });
    $('labelSel').addEventListener('change', function () { S.labels = $('labelSel').value === 'obelisk' ? 'obelisk' : 'cube'; commit(); });
    $('selFact').addEventListener('change', function () { S.sel = parseInt($('selFact').value, 10); commit(); });
    $('driftFact').addEventListener('change', function () { S.drift.fact = parseInt($('driftFact').value, 10); commit(); });
    $('waveCell').addEventListener('change', function () { S.wave.cell = parseInt($('waveCell').value, 10); commit(); });
    $('play').addEventListener('click', play);
    $('fAdd').addEventListener('click', function () {
      var x = parseFloat($('fX').value), y = parseFloat($('fY').value), z = parseFloat($('fZ').value);
      if ([x, y, z].some(isNaN)) { lastMsg = 'a fact needs numbers for x, y and z'; return status(); }
      var cText = $('fCompat').value.trim(), cv = cText === '' ? null : parseFloat(cText);
      if (cv !== null && CM.departureOf(cv) === null) { lastMsg = 'compatibility c must be a number in (0, 1], or left blank'; return status(); }
      var nf = { name: $('fName').value.trim() || ('fact ' + (S.facts.length + 1)), color: $('fC').value, x: x, y: y, z: z };
      if (cv !== null) nf.c = cv;
      S.facts.push(nf);
      $('fName').value = ''; $('fCompat').value = ''; $('fC').value = PALETTE[S.facts.length % PALETTE.length];
      commit('fact added');
    });
    $('factTable').addEventListener('click', function (e) {
      var b = e.target.closest('button[data-del]'); if (!b) return;
      S.facts.splice(parseInt(b.getAttribute('data-del'), 10), 1); LW.of = 'sample'; commit('fact removed');
    });
    $('exportBtn').addEventListener('click', function () { $('ioText').value = exportText(); setIoMsg('State written to the box above as JSON with "range": [-1, 1].'); });
    $('downloadBtn').addEventListener('click', function () {
      var url = URL.createObjectURL(new Blob([exportText()], { type: 'application/json' })), a = document.createElement('a');
      a.href = url; a.download = 'cone-model-state.json'; document.body.appendChild(a); a.click(); a.remove();
      setTimeout(function () { URL.revokeObjectURL(url); }, 1000);
    });
    $('importBtn').addEventListener('click', function () { importText($('ioText').value, 'pasted'); });
    $('fileIn').addEventListener('change', function () {
      var f = $('fileIn').files[0]; if (!f) return;
      f.text().then(function (t) { importText(t, f.name); $('fileIn').value = ''; });
    });
    $('resetBtn').addEventListener('click', function () {
      stop(); ST.clear(); S = ST.defaults(); setIoMsg('Storage cleared; defaults loaded.'); commit('reset to defaults');
    });
    root.addEventListener('resize', function () { setHead(); refresh(); });
  }
  function setHead() { document.documentElement.style.setProperty('--head', $('head').offsetHeight + 'px'); }

  setHead();
  SC.init($('view'), $('labels'));
  bind();
  commit();
  root.ConeUI = { state: function () { return S; }, importText: importText, commit: commit };
})(window);
