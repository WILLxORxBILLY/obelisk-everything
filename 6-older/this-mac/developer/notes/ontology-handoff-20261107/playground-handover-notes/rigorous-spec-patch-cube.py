import re, sys
p = '/Users/wrm/Developer/billy/notes/ontology-cube/cube.html'
s = open(p).read()
block = open('/private/tmp/claude-501/-Users-wrm-Developer-billy/5a73fd01-190c-46e7-872f-2675bc933282/scratchpad/series_operator_block.js').read()

def must(old, new, count=1):
    global s
    assert s.count(old) == count, ('pattern count', s.count(old), old[:80])
    s = s.replace(old, new)

# 1. splice series + operator block
start = s.index("  // ---------- time series: a fact's standing as a density over the cube ----------")
end = s.index('  // ---------- labels projection ----------')
s = s[:start] + block + s[end:]

# 2. CONFIG dictionary after 'use strict'
must("  'use strict';\n", """  'use strict';

  // ---- user-exposed rendering parameters: change these, not the engine ----
  var CONFIG = {
    inkColour: '#1c1c1c',        // states, axes, eigen-lines
    hullColour: '#9a958c',       // simplex / hull wireframe
    traceColour: '#8c2f39',      // discrete Markov trace x_{t+1} = x_t P
    anchorColour: '#1c1c1c',     // stationary distribution (Perron-Frobenius, lambda = 1)
    anchorSize: 0.014,           // half-size of the solid anchor octahedron
    sigmaLevels: [1, 2],         // inner and outer shells of a density component
    shellOpacity: [0.95, 0.4],   // stroke opacity of the inner and outer shells at weight 1
    weightOpacityFloor: 0.35,    // a component of weight 0 draws at this opacity, weight 1 at full
    eigenOpacityFloor: 0.3,      // a subdominant eigen-line of |lambda| = 0 draws at this opacity
    ellipseSegments: 72,         // polyline resolution of shells and floor ellipses
    playIntervalMs: 1200,        // dwell per recorded time slice when playing
    maxStates: 8                 // operator size limit for the characteristic-polynomial solver
  };
""")

# 3. remove the decorative face grids, keep frame, axes, ticks
must("""    var pts = [];
    for (var i = 1; i < 10; i++) {
      var t = i / 10;
      pts.push(t, 0, 0, t, 0, 1, 0, 0, t, 1, 0, t);   // floor y=0
      pts.push(t, 0, 0, t, 1, 0, 0, t, 0, 1, t, 0);   // back wall z=0
      pts.push(0, t, 0, 0, t, 1, 0, 0, t, 0, 1, t);   // left wall x=0
    }
    var g = new THREE.BufferGeometry();
    g.setAttribute('position', new THREE.Float32BufferAttribute(pts, 3));
    frameGroup.add(new THREE.LineSegments(g, new THREE.LineBasicMaterial({ color: GRID })));
""", "")

# 4. lights are unused by unlit materials; remove them
must("""  scene.add(new THREE.HemisphereLight(0xffffff, 0xd8d4cb, 0.9));
  var dir = new THREE.DirectionalLight(0xffffff, 0.45);
  dir.position.set(2, 3.5, 2.5);
  scene.add(dir);
""", "")

# 5. timeline controls
must("""        <div class="row" style="margin-top:6px">
          <label class="chk"><input type="checkbox" id="show-shadow" checked> floor shadow</label>
          <label class="chk"><input type="checkbox" id="show-meanpath"> mean path</label>
          <label class="chk" title="samples per fact">density <input type="range" id="cloud-density" min="200" max="6000" step="100" value="2000" style="width:80px; flex:0 0 auto"></label>
          <button id="clear-series" class="small">Remove series</button>
        </div>""", """        <div class="row" style="margin-top:6px">
          <label class="chk"><input type="checkbox" id="show-outer" checked> 2σ shell</label>
          <label class="chk"><input type="checkbox" id="show-shadow" checked> floor marginal</label>
          <label class="chk"><input type="checkbox" id="show-meanpath"> mean path</label>
          <button id="clear-series" class="small">Remove series</button>
        </div>""")
must('<input type="range" id="time-slider" min="0" max="1" step="0.01" value="0" style="flex:1 1 160px">',
     '<input type="range" id="time-slider" min="0" max="1" step="1" value="0" style="flex:1 1 160px">')

# 6. operator section before Layout
must("""      <section>
        <h2>Layout</h2>""", """      <section>
        <h2>Operator</h2>
        <p class="note">A finite Markov chain whose states are placed in the cube. JSON with <code>states</code> (label, pos [x,y,z]), a row-stochastic <code>P</code>, optional <code>x0</code> and <code>steps</code>. Drawn: states (crosshairs), the simplex hull, the stationary distribution π (solid anchor), real subdominant eigen-lines through π (opacity rises with |λ|), complex eigenplanes (wireframe), and the discrete trace x<sub>t+1</sub> = x<sub>t</sub>P as sharp segments with nodes. Nothing is smoothed.</p>
        <textarea id="op-text" spellcheck="false" placeholder='{"states":[{"label":"A","pos":[0.1,0.1,0.1]},...],"P":[[...],...],"x0":[1,0,0],"steps":40}'></textarea>
        <div class="row" style="margin-top:6px">
          <button id="op-load" class="small primary">Load operator</button>
          <button id="op-example" class="small">Example (placeholder)</button>
          <button id="op-clear" class="small">Remove</button>
        </div>
        <div id="op-report"></div>
      </section>
      <section>
        <h2>Layout</h2>""")

# 7. CSS for operator textarea and eigen table
must("  #json-text { width: 100%; height: 120px; resize: vertical; font: 11.5px/1.35 Menlo, Consolas, monospace; }",
     """  #json-text, #op-text { width: 100%; height: 120px; resize: vertical; font: 11.5px/1.35 Menlo, Consolas, monospace; }
  #op-text { height: 90px; }
  table.eig { border-collapse: collapse; margin-top: 8px; font: 12px/1.3 var(--serif); font-variant-numeric: tabular-nums; }
  table.eig th, table.eig td { text-align: left; padding: 2px 10px 2px 0; border-bottom: 1px solid var(--rule-2); }
  table.eig th { font: 500 10.5px/1 var(--sans); text-transform: uppercase; letter-spacing: .1em; color: var(--muted); }
  code { font: 11.5px/1 Menlo, Consolas, monospace; }""")

# 8. labels: operator labels projected
must("    seriesLabels.forEach(function (l) { if (settings.labels) place(l.el, l.pos, w, h); else l.el.style.display = 'none'; });",
     "    seriesLabels.forEach(function (l) { if (settings.labels) place(l.el, l.pos, w, h); else l.el.style.display = 'none'; });\n    opLabels.forEach(function (l) { if (settings.labels) place(l.el, l.pos, w, h); else l.el.style.display = 'none'; });")

# 9. caption time text uses the index
must("    var when = (typeof series !== 'undefined' && series) ? ' · ' + timeText(tNow) : '';",
     "    var when = (typeof series !== 'undefined' && series) ? ' · ' + timeText(tIndex) : '';")

# 10. start-up: load operator too; setTime API
must("  loadSeriesFromStore();\n  requestAnimationFrame(frame);",
     "  loadSeriesFromStore();\n  loadOperatorFromStore();\n  requestAnimationFrame(frame);")
must("    setTime: function (t) { tNow = t; timeSlider.value = String(t); rebuildSeries(); } };",
     "    setTime: function (t) { tIndex = Math.round(t); timeSlider.value = String(tIndex); rebuildSeries(); },\n    get operator() { return operator; }, setOperator: function (o) { setOperator(sanitizeOperator(o)); }, example: EXAMPLE_OPERATOR };")

# 11. drop-lines toggle no longer rebuilds series via tNow
s = s.replace("saveSettings(); if (series) rebuildSeries(); });", "saveSettings(); });")

# 12. GRID constant now unused: keep declaration harmless. Remove the 'drop lines' label? keep (geometric points still use them).
open(p, 'w').write(s)
js = s[s.index('<script>\n(function'):s.rindex('</script>')]
print('ok; braces', js.count('{') == js.count('}'), 'parens', js.count('(') == js.count(')'), 'tNow refs', js.count('tNow'), 'spriteTex refs', js.count('spriteTex'))
