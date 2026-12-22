/* scene.js: the three.js layers. Reads the state, calls model.js, places everything through ConeModel.pipeline.
   No lighting, no shading; opacity is used only to encode a component's weight. Agent-written 2026-11-07;
   version 3 (floor depth H, verdicts by departure, direction labels) and version 4 (facts on or inside the cone,
   expressions as diamonds joined to their facts) and version 5 (the room layer, view from above) and version 6 (every
   radius through ConeModel.chartRadius: a straight drawn cone) and version 7 (the expression wave's annulus;
   version 5's room dots removed) and version 8 (every colour one row of the SPEC table; pole words on the
   inspected level) and version 9 (the level's shape, true proportions, ticks for facts on the level) and version 10
   (the family of levels, the walk's marker, the order-only view) agent-written 2026-11-08. */
(function (root) {
  'use strict';
  var CM = root.ConeModel, T = root.THREE;
  // Colours, each one row of SPEC Version 8's table: INK = the axiom and its ideal (A, the cone's surface, rings,
  // meridians, its axis); GREY and FAINT = the frame and the walls, geometry not content (GREY for the cube frame and
  // the cell diameters, FAINT for the ideal boundary, the original-origin arcs and the split ring; WORD_GREY for the
  // axis-end and pole words); a fact's own colour = which fact it is; the wave = accord with A (ConeModel.accordRgb).
  // Version 9 rows: LEVEL_FILL = the level's part inside the cone (light grey); its rim in INK; a tick (INK) = a fact
  // on this level.
  var INK = 0x111111, GREY = 0x8c8c8c, FAINT = 0xb4b4b4, PAPER = 0xffffff, WORD_GREY = '#767676', LEVEL_FILL = 0xcfcfcf;
  var DEFAULT_VIEW = { theta: 0.55, phi: 0.32, r: 7.4 }, ABOVE_PHI = 1.5;
  /** The four horizontal axis-end words under each direction labelling (SPEC Version 3 item 6). */
  var WORDS = {
    cube: { negX: 'contingent', posX: 'necessary', negZ: 'one', posZ: 'many' },
    obelisk: { negX: 'local', posX: 'global', negZ: 'input', posZ: 'output' }
  };

  var renderer, scene, camera, container, labelLayer, dyn;
  var billboards = [], labels = [];
  var view = { theta: 0.55, phi: 0.32, r: 7.4 };
  var apexNow = [0, 0];

  function init(el, labelEl) {
    container = el; labelLayer = labelEl;
    renderer = new T.WebGLRenderer({ antialias: true });
    renderer.setPixelRatio(Math.min(root.devicePixelRatio || 1, 2));
    renderer.setClearColor(PAPER, 1);
    container.insertBefore(renderer.domElement, labelLayer);
    scene = new T.Scene();
    camera = new T.PerspectiveCamera(32, 1, 0.1, 100);
    dyn = new T.Group(); scene.add(dyn);
    bindControls();
    new ResizeObserver(resize).observe(container);
    resize();
    loop();
  }

  function resize() {
    var w = container.clientWidth, h = container.clientHeight;
    if (!w || !h) return;
    renderer.setSize(w, h, false);
    renderer.domElement.style.width = w + 'px'; renderer.domElement.style.height = h + 'px';
    camera.aspect = w / h;
    // Keep the whole cube in view on narrow screens.
    view.widen = w / h < 1 ? 1 / Math.max(w / h, 0.6) : 1;
    camera.updateProjectionMatrix();
  }

  function bindControls() {
    var el = renderer.domElement, drag = null;
    el.style.touchAction = 'none';
    el.addEventListener('pointerdown', function (e) { drag = { x: e.clientX, y: e.clientY, t: view.theta, p: view.phi }; el.setPointerCapture(e.pointerId); });
    el.addEventListener('pointermove', function (e) {
      if (!drag) return;
      view.theta = drag.t - (e.clientX - drag.x) * 0.008;
      view.phi = Math.max(-ABOVE_PHI, Math.min(ABOVE_PHI, drag.p + (e.clientY - drag.y) * 0.008));
    });
    el.addEventListener('pointerup', function () { drag = null; });
    el.addEventListener('pointercancel', function () { drag = null; });
    el.addEventListener('wheel', function (e) { e.preventDefault(); view.r = Math.max(2.5, Math.min(14, view.r * Math.exp(e.deltaY * 0.001))); }, { passive: false });
  }

  function loop() {
    root.requestAnimationFrame(loop);
    var r = view.r * (view.widen || 1);
    camera.position.set(r * Math.cos(view.phi) * Math.sin(view.theta), r * Math.sin(view.phi), r * Math.cos(view.phi) * Math.cos(view.theta));
    camera.lookAt(0, 0, 0);
    camera.updateMatrixWorld();
    billboards.forEach(function (b) { b.quaternion.copy(camera.quaternion); });
    placeLabels();
    renderer.render(scene, camera);
  }

  // ---------------------------------------------------------------- labels (HTML overlay, positioned by projection)
  function addLabel(text, scenePos, cls, color, anchorEnd) {
    var el = document.createElement('span');
    el.className = 'lbl ' + (cls || '');
    el.textContent = text;
    if (color) el.style.color = color;
    labelLayer.appendChild(el);
    labels.push({ el: el, end: !!anchorEnd, v: new T.Vector3(scenePos[0], scenePos[1], scenePos[2]) });
  }
  function placeLabels() {
    var w = container.clientWidth, h = container.clientHeight, p = new T.Vector3();
    labels.forEach(function (L) {
      p.copy(L.v).project(camera);
      if (p.z > 1) { L.el.style.display = 'none'; return; }
      L.el.style.display = '';
      L.el.style.transform = 'translate(' + ((p.x + 1) / 2 * w).toFixed(1) + 'px,' + ((1 - p.y) / 2 * h).toFixed(1) + 'px)' + (L.end ? ' translateX(-100%)' : '');
    });
  }

  // ---------------------------------------------------------------- drawing helpers; every point goes through the pipeline
  var yScaleNow = 1;   // version 9, "true proportions": the pipeline's vertical scale for this drawing
  function toScene(p, opts) {
    var o = { yScale: yScaleNow }; if (opts && opts.stage) o.stage = opts.stage;
    var s = CM.pipeline(p, apexNow, o).scene; return new T.Vector3(s[0], s[1], s[2]);
  }
  function mat(color, opts) {
    opts = opts || {};
    var m = opts.dashed ? new T.LineDashedMaterial({ color: color, dashSize: opts.dash || 0.035, gapSize: opts.gap || 0.03 })
                        : new T.LineBasicMaterial({ color: color });
    if (opts.opacity != null && opts.opacity < 1) { m.transparent = true; m.opacity = opts.opacity; m.depthWrite = false; }
    return m;
  }
  function polyline(pts, color, opts) {
    opts = opts || {};
    var g = new T.BufferGeometry().setFromPoints(pts.map(function (p) { return toScene(p, opts); }));
    var l = new T.Line(g, mat(color, opts));
    if (opts.dashed) l.computeLineDistances();
    dyn.add(l); return l;
  }
  function segments(pairs, color, opts) {
    var pts = []; pairs.forEach(function (pr) { pts.push(toScene(pr[0], opts), toScene(pr[1], opts)); });
    dyn.add(new T.LineSegments(new T.BufferGeometry().setFromPoints(pts), mat(color, opts)));
  }
  /** Crosshair at a model point: three short scene-axis bars about its pipeline position. */
  function crosshair(p, color, opacity, h) {
    var c = toScene(p); h = h || 0.035;
    var pts = [[c.x - h, c.y, c.z], [c.x + h, c.y, c.z], [c.x, c.y - h, c.z], [c.x, c.y + h, c.z], [c.x, c.y, c.z - h], [c.x, c.y, c.z + h]]
      .map(function (a) { return new T.Vector3(a[0], a[1], a[2]); });
    dyn.add(new T.LineSegments(new T.BufferGeometry().setFromPoints(pts), mat(color, { opacity: opacity })));
    return c;
  }
  function dot(at, color, radius) {
    var m = new T.Mesh(new T.CircleGeometry(radius, 20), new T.MeshBasicMaterial({ color: color, side: T.DoubleSide }));
    m.position.copy(at); dyn.add(m); billboards.push(m);
    return m;
  }
  function ringMark(at, color, radius) {
    var pts = []; for (var i = 0; i <= 24; i++) { var t = 2 * Math.PI * i / 24; pts.push(new T.Vector3(radius * Math.cos(t), radius * Math.sin(t), 0)); }
    var l = new T.Line(new T.BufferGeometry().setFromPoints(pts), mat(color)); l.position.copy(at); dyn.add(l); billboards.push(l);
  }
  /** A small diamond outline facing the viewer (an expression, SPEC Version 4 item 4). */
  function diamondMark(at, color, size, opacity) {
    var pts = [[0, size], [size, 0], [0, -size], [-size, 0], [0, size]].map(function (a) { return new T.Vector3(a[0], a[1], 0); });
    var l = new T.Line(new T.BufferGeometry().setFromPoints(pts), mat(color, { opacity: opacity })); l.position.copy(at); dyn.add(l); billboards.push(l);
  }
  /** An expression of a fact (model point f) with compatibility c: a diamond at its pipeline position, joined to the
      fact by a straight line in the drawing (the projection). Nothing is drawn for an excluded fact. */
  function expressionMark(f, c, color, opacity, state) {
    var E = CM.expression(f, c, state.apex, state.H);
    if (!E) return;
    polyline([f, E.model], color, { opacity: opacity * 0.7 });
    diamondMark(toScene(E.model), color, 0.022, opacity);
  }
  /** A filled band between two model-coordinate loops of equal length (used for the heavier inspected ring). */
  function band(inner, outer, color) {
    var a = inner.map(function (p) { return toScene(p); }), b = outer.map(function (p) { return toScene(p); }), pos = [];
    for (var i = 0; i < a.length - 1; i++) {
      [a[i], b[i], b[i + 1], a[i], b[i + 1], a[i + 1]].forEach(function (v) { pos.push(v.x, v.y, v.z); });
    }
    var g = new T.BufferGeometry(); g.setAttribute('position', new T.Float32BufferAttribute(pos, 3));
    dyn.add(new T.Mesh(g, new T.MeshBasicMaterial({ color: color, side: T.DoubleSide })));
  }

  /** Short bar on the ideal boundary circle at a model angle and height (for marks past the boundary). Returns its model point. */
  function boundaryBar(ang, y, col, opacity) {
    var arc = [], arc2 = [];
    for (var a = -6; a <= 6; a++) {
      var t = ang + a * 0.012;
      arc.push([Math.cos(t), y, Math.sin(t)]);
      arc2.push([0.985 * Math.cos(t), y, 0.985 * Math.sin(t)]);
    }
    // the bar lies on the boundary circle; arc2 sits just inside so the bar reads heavier
    polyline(arc, col, { opacity: opacity }); polyline(arc2, col, { opacity: opacity });
    return [Math.cos(ang), y, Math.sin(ang)];
  }

  function clear() {
    while (dyn.children.length) { var o = dyn.children.pop(); if (o.geometry) o.geometry.dispose(); if (o.material) o.material.dispose(); }
    billboards = [];
    labels.forEach(function (L) { L.el.remove(); }); labels = [];
  }

  // ---------------------------------------------------------------- the layers
  /** The expression wave's annulus (SPEC Version 7 revised item 3): a mesh whose page vertices go through the
      pipeline, with an RGBA vertex colour per vertex (hue = phase, opacity = density). Kept so that Play only
      replaces the colours (setWaveColours), not the scene. Drawn behind the lines (polygon offset, no depth write). */
  var waveMesh = null;
  function waveSurface(ann) {
    var pos = new Float32Array(ann.pos.length * 3);
    ann.pos.forEach(function (p, i) { var v = toScene(p); pos[3 * i] = v.x; pos[3 * i + 1] = v.y; pos[3 * i + 2] = v.z; });
    var g = new T.BufferGeometry();
    g.setAttribute('position', new T.BufferAttribute(pos, 3));
    g.setAttribute('color', new T.BufferAttribute(new Float32Array(ann.pos.length * 4), 4));
    g.setIndex(ann.index);
    var m = new T.MeshBasicMaterial({ vertexColors: true, transparent: true, side: T.DoubleSide, depthWrite: false,
      polygonOffset: true, polygonOffsetFactor: 1, polygonOffsetUnits: 1 });
    waveMesh = new T.Mesh(g, m); waveMesh.renderOrder = -1; dyn.add(waveMesh);
  }
  function setWaveColours(rgba) {
    if (!waveMesh) return;
    var a = waveMesh.geometry.getAttribute('color');
    if (a.array.length === rgba.length) { a.array.set(rgba); a.needsUpdate = true; }
  }
  /** Camera presets (SPEC Version 5 item 4): straight down the axis, and the default view. */
  function viewFromAbove() { view.phi = ABOVE_PHI; view.theta = 0; }
  function viewDefault() { view.theta = DEFAULT_VIEW.theta; view.phi = DEFAULT_VIEW.phi; view.r = DEFAULT_VIEW.r; }

  var markerObj = null, markerState = null;
  /** Move the walk's marker to s in [0, 1]; hidden where the level has left the drawn floor (time reading). Returns
      true if it is drawn. */
  function setMarker(sw) {
    if (!markerObj || !markerState) return false;
    var st = markerState.state, Wk = CM.walk(st.level, CM.coneDepth(st.H, st.depth), sw), mp = null;
    if (markerState.ov) { var cw = CM.compactifyNull(Wk.u, Wk.v); mp = pagePoint(cw[0], cw[1], 0); }
    else { var dm = 2 * Wk.D / st.H; if (dm <= 2 + 1e-12) mp = pagePoint(dm, CM.chartRadius(Wk.rho, dm, st.H), 0); }
    markerObj.visible = !!mp;
    if (mp) markerObj.position.copy(toScene(mp));
    return !!mp;
  }
  /** A page point at page depth d and drawn radius r about the apex, direction theta (radians). */
  function pagePoint(d, r, theta) { var w = CM.fromChart([r * Math.cos(theta), r * Math.sin(theta)], apexNow); return [w[0], 1 - d, w[1]]; }
  /** One level surface in light grey with an ink rim (rim false for the flat level, whose rim is the inspected ring). */
  function levelMesh(LS, opacity, rim) {
    var lp = new Float32Array(LS.pos.length * 3);
    LS.pos.forEach(function (q, i) { var v = toScene(q); lp[3 * i] = v.x; lp[3 * i + 1] = v.y; lp[3 * i + 2] = v.z; });
    var lg = new T.BufferGeometry(); lg.setAttribute('position', new T.BufferAttribute(lp, 3)); lg.setIndex(LS.index);
    var lm = new T.Mesh(lg, new T.MeshBasicMaterial({ color: LEVEL_FILL, transparent: true, opacity: opacity, side: T.DoubleSide, depthWrite: false,
      polygonOffset: true, polygonOffsetFactor: 2, polygonOffsetUnits: 2 }));
    lm.renderOrder = -2; dyn.add(lm);
    if (rim) polyline(LS.rim, INK);
  }

  /** opts.annulus: the wave's annulus from ConeModel.waveAnnulus (version 7), or none; opts.colours: its RGBA.
      opts.orderOnly (version 10): draw the inside in the order-only (Penrose) picture; opts.walk: the walk's s in [0, 1]. */
  function draw(state, opts) {
    opts = opts || {};
    waveMesh = null; markerObj = null; markerState = null;
    clear();
    apexNow = state.apex;
    yScaleNow = state.trueProportions ? CM.TRUE_PROPORTIONS : 1;
    var CH = { stage: 'chart' }, ov = !!opts.orderOnly;

    if (!ov) {
    // Space: cube frame and the six axis words (marks of the drawing itself, entered at the chart stage).
    var e = [-1, 1], fr = [];
    e.forEach(function (a) { e.forEach(function (b) {
      fr.push([[-1, a, b], [1, a, b]], [[a, -1, b], [a, 1, b]], [[a, b, -1], [a, b, 1]]);
    }); });
    segments(fr, GREY, CH);
    var Wd = WORDS[state.labels] || WORDS.cube;
    addLabel(Wd.negX, toScene([-0.8, -1.13, -1], CH).toArray(), 'axis', null, true);
    addLabel(Wd.posX, toScene([0.5, -1.13, -1], CH).toArray(), 'axis');
    addLabel('material', toScene([-1.06, -0.85, -1], CH).toArray(), 'axis', null, true);
    addLabel('constitutive', toScene([-1.06, 0.85, -1], CH).toArray(), 'axis', null, true);
    addLabel(Wd.negZ, toScene([1.1, -1.06, -0.45], CH).toArray(), 'axis');
    addLabel(Wd.posZ, toScene([1.1, -1.06, 0.8], CH).toArray(), 'axis');

    // Ideal boundary: unit circle at ceiling and floor, six verticals. Model points; g maps the circle to itself.
    polyline(CM.boundaryModel(1, 128), FAINT);
    polyline(CM.boundaryModel(-1, 128), FAINT);
    var verts = [];
    for (var k = 0; k < 6; k++) { var th = k * Math.PI / 3; verts.push([[Math.cos(th), 1, Math.sin(th)], [Math.cos(th), -1, Math.sin(th)]]); }
    segments(verts, FAINT);
    }

    var yIns = 1 - state.depth;

    // Version 10, order-only view: the inside in Penrose's compactified picture. The cone is the straight line from A
    // to its end, the circle at infinity (d' = 1, r' = 1/2), drawn in ink; rings at the cone's nine depths and twelve
    // meridians, all compactified; the axis to d' = 2. The frame, walls, wave, facts, record and cells are hidden.
    if (ov && state.layers.cone) {
      for (var oi = 0; oi < 9; oi++) {
        var od = 0.25 + oi * 1.75 / 8, oc = CM.compactify(CM.coneDepth(state.H, od), CM.coneDepth(state.H, od)), ring = [];
        for (var oa = 0; oa <= 128; oa++) ring.push(pagePoint(oc[0], oc[1], 2 * Math.PI * oa / 128));
        polyline(ring, INK);
      }
      for (var oj = 0; oj < 12; oj++) polyline([pagePoint(0, 0, oj * Math.PI / 6), pagePoint(1, 0.5, oj * Math.PI / 6)], INK);
      var endc = []; for (var oe = 0; oe <= 160; oe++) endc.push(pagePoint(1, 0.5, 2 * Math.PI * oe / 160));
      band(endc.map(function (q, i) { return pagePoint(1, 0.495, 2 * Math.PI * i / 160); }), endc.map(function (q, i) { return pagePoint(1, 0.505, 2 * Math.PI * i / 160); }), INK);
      addLabel('circle at infinity', toScene(pagePoint(1, 0.55, 0)).toArray(), 'pole', WORD_GREY);
      polyline([pagePoint(0, 0, 0), pagePoint(2, 0, 0)], INK, { dashed: true });
    }

    // Cone: rings, meridians, axis, apex, inspected ring.
    if (!ov && state.layers.cone) {
      for (var i = 0; i < 9; i++) {
        var d = 0.25 + i * 1.75 / 8;
        polyline(CM.chartRing(state.apex, CM.coneDrawnRadius(d), 1 - d, 128), INK);
      }
      for (var j = 0; j < 12; j++) polyline(CM.meridianModel(state.apex, j * Math.PI / 6, 2), INK);
      var axisPts = [[state.apex[0], 1, state.apex[1]], [state.apex[0], -1, state.apex[1]]];
      polyline(axisPts, INK, { dashed: true });
      if (state.depth > 0) {
        var r = CM.coneDrawnRadius(state.depth), w = 0.0045;
        var rIn = Math.max(r - w, 1e-4), rOut = Math.min(r + w, 0.99999);
        band(CM.chartRing(state.apex, rIn, yIns, 160), CM.chartRing(state.apex, rOut, yIns, 160), INK);
      }
    }
    var apexAt = toScene([state.apex[0], 1, state.apex[1]]);
    dot(apexAt, INK, 0.026);
    addLabel('A', [apexAt.x + 0.05, apexAt.y + 0.09, apexAt.z], 'apex');

    // The level (Version 9): its part inside the cone in light grey, with an ink rim for the curved levels (the cap's
    // circle on the cone; the bowl's clip at the floor). The flat level's rim is the inspected ring, drawn above.
    // Version 10: with the family on, six levels of the same kind at the inspected depth x k/6, opacity falling from
    // the shallowest (0.42) to the inspected one (0.17); in the order-only view the bowls run into the end circle, which
    // is their rim there, so no other rim is drawn.
    if (state.depth > 0) {
      var ks = state.levelFamily ? [1, 2, 3, 4, 5, 6] : [6];
      ks.forEach(function (k) {
        var LS = CM.levelSurface(state.level, state.apex, state.depth * k / 6, state.H, 40, 96, { order: ov });
        levelMesh(LS, state.levelFamily ? 0.42 - 0.05 * (k - 1) : 0.45, state.level !== 'flat' && !(ov && state.level === 'light'));
      });
      // Version 10: the walk's marker, a small ink dot on the inspected level, walked out along theta = 0. Kept so
      // that the walk slider only moves it (setMarker), not the scene.
      markerObj = dot(new T.Vector3(0, 0, 0), INK, 0.018);
      markerState = { state: state, ov: ov };
      setMarker(opts.walk == null ? 0 : opts.walk);
    }

    // The expression wave on the inspected slice, outside the cone only (Version 7, revised).
    if (opts.annulus && !ov) {
      waveSurface(opts.annulus); if (opts.colours) setWaveColours(opts.colours);
      // Pole words on the inspected level (SPEC Version 8 item 3): grey, just outside the annulus's drawn edge, at the
      // chart directions 0, 90, 180 and -90 degrees. Words of the drawing, entered at the chart stage.
      var rw = Math.min(opts.annulus.rings[opts.annulus.nr].r + 0.05, 1.08), PW = WORDS[state.labels] || WORDS.cube;
      [[PW.posX, 0, false], [PW.posZ, Math.PI / 2, false], [PW.negX, Math.PI, true], [PW.negZ, -Math.PI / 2, false]].forEach(function (q) {
        var at = toScene([rw * Math.cos(q[1]), yIns, rw * Math.sin(q[1])], CH);
        addLabel(q[0], [at.x, at.y, at.z], 'pole', WORD_GREY, q[2]);
      });
    }

    // Original-origin arcs: the images of the cube's x = 0 and z = 0 lines, inspected slice only.
    if (state.layers.arcs && !ov) {
      polyline(CM.originalLine('x0', yIns, 120), FAINT, { dashed: true, dash: 0.02, gap: 0.02 });
      polyline(CM.originalLine('z0', yIns, 120), FAINT, { dashed: true, dash: 0.02, gap: 0.02 });
    }

    // Cells: the two geodesics through the apex in the inspected slice, and the split depth as a faint ring.
    if (state.layers.cells && !ov) {
      polyline(CM.geodesicThroughApex(state.apex, 0, yIns, 80), GREY);
      polyline(CM.geodesicThroughApex(state.apex, Math.PI / 2, yIns, 80), GREY);
      polyline(CM.boundaryModel(1 - state.dSplit, 128), FAINT, { dashed: true, dash: 0.05, gap: 0.04 });
    }

    // Facts (version 4): filled crosshair if allowed (inside or on the cone), hollow with a "!" if excluded,
    // boundary bar (with "!") if beyond, dashed drop line; the expression diamond if the fact carries c.
    if (state.layers.facts && !ov) {
      state.facts.forEach(function (f) {
        var col = new T.Color(f.color || '#000').getHex(), p = [f.x, f.y, f.z], V = CM.verdict4(p, state.apex, state.H), top;
        if (V.status === 'beyond') {
          top = boundaryBar(Math.atan2(f.z, f.x), f.y, col, 1);
          var bt = toScene(top); addLabel('!', [bt.x - 0.06, bt.y + 0.05, bt.z], 'bang', f.color, true);
        } else {
          var c = crosshair(p, col, 1);
          if (V.allowed) dot(c, col, 0.016);
          else { ringMark(c, col, 0.02); addLabel('!', [c.x - 0.06, c.y + 0.05, c.z], 'bang', f.color, true); }
          top = p;
          if (f.c != null) expressionMark(p, f.c, col, 1, state);
        }
        polyline([top, [top[0], -1, top[2]]], col, { dashed: true, dash: 0.025, gap: 0.025 });
        var L = toScene(top);
        addLabel(f.name, [L.x + 0.04, L.y + 0.05, L.z], 'fact', f.color);
        // Version 9: a small ink tick beside a fact on this level (within 0.02 of it in the level's quantity)
        var off = CM.levelOffset(p, state.level, state.apex, state.H, state.depth);
        if (off !== null && Math.abs(off) < CM.LEVEL_TICK && V.status !== 'beyond') addLabel('✓', [L.x - 0.05, L.y - 0.02, L.z], 'tick', '#111111', true);
      });
    }

    // Record: component means (crosshair, opacity = weight) and 1-sigma shells, clipped at the disc and the cube.
    if (state.layers.record && state.record && !ov) {
      var S = state.record.series, tk = S.times[state.t];
      S.facts.forEach(function (F, fi) {
        var colStr = F.colour || F.color || '#000', col = new T.Color(colStr).getHex(), best = null;
        (F.components || []).forEach(function (C) {
          var m = C.m && C.m[tk]; if (!m) return;
          var w = CM.weightAt(C, tk);
          if (w <= 0) return;
          var at = m[0] * m[0] + m[2] * m[2] >= 1 ? boundaryBar(Math.atan2(m[2], m[0]), m[1], col, w) : (crosshair(m, col, w, 0.03), m);
          // a recorded mean that version 4 excludes carries the "!" of an excluded fact (SPEC Version 4 deviations);
          // an allowed one with a compatibility at this moment gets its expression
          var V4 = CM.verdict4(m, state.apex, state.H);
          if (!V4.allowed) { var cm3 = toScene(at); addLabel('!', [cm3.x - 0.05, cm3.y + 0.05, cm3.z], 'bang', colStr, true); }
          else if (C.c && typeof C.c[tk] === 'number') expressionMark(m, C.c[tk], col, w, state);
          var s = C.s && C.s[tk];
          if (s) CM.shellRuns(m, s, 72).forEach(function (run) { polyline(run, col, { opacity: w }); });
          if (!best || w > best.w) best = { w: w, m: at };
        });
        if (best && fi === state.sel) {
          var at = toScene(best.m);
          addLabel(F.label || F.name || ('fact ' + (fi + 1)), [at.x + 0.04, at.y + 0.05, at.z], 'fact', colStr);
        }
      });
    }
  }

  root.ConeScene = { init: init, draw: draw, view: view, viewFromAbove: viewFromAbove, viewDefault: viewDefault,
    setWaveColours: setWaveColours, setMarker: setMarker };
})(window);
