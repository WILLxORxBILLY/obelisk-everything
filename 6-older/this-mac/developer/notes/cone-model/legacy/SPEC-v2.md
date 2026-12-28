# Cone model page: rebuild specification

Agent-written 2026-11-07 on Billy's order: "it should just legibly represent what is being modeled and what it means and everything's positioning and dynamics in the space across moments should map cleanly to what is here in this chat validated ... yes, rebuild, no patchwork please."

This spec is the single source of truth for the page. Every statement here traces to `../FORMAL-MODEL.md` (the proofs), `../ml_pipeline/RESULTS-20261107.md` (the one empirical result), or a ruling in `../../ontology-cube/RULINGS-cone-20261107.md`. Nothing on the page may exist that is not in this spec. The builder changes this file only to record a deviation, with the reason.

## 1. What is being modelled, in the words the page must show

The page's header, visible at all times, reads:

> A localized social system in the three-axis space of facts. Each point is a fact. Left to right: how firmly it holds, from contingent to necessary. Bottom to top: what makes it correct, from material (it answers to the world) to constitutive (the world answers to it). Front to back: who bears it, from one person to an irreducible many. The system's axiom A sits at the constitutive ceiling. The cone below A is the ideal reach of its representations: at each depth, the region the axiom's consequences would fill if carried down perfectly. Each horizontal slice is a hyperbolic plane, so the cube's side walls are infinitely far away and the cone never reaches them.

## 2. Coordinates and geometry (FORMAL-MODEL §3, §3A, §4, §4A, §4B)

- Model coordinates: x, y, z in [−1, 1]. x = contingent (−1) to necessary (+1). y = material (−1) to constitutive (+1). z = one (−1) to many (+1). Depth d = 1 − y, in [0, 2].
- Each slice at fixed y is the hyperbolic plane of curvature −1, drawn as the Poincaré disc inscribed in the square. Points with x² + z² ≥ 1 are beyond the ideal boundary and are not positions of the space; the page draws them in the "beyond" style and says so in the legend.
- Depth is flat (Theorem 4A.1, Corollary 4A.2): equal steps in y are equal depths. The space is H² × R.
- The apex A has model coordinates (x_A, 1, z_A). Default (0, 1, 0) by ruling. It may be moved by the user within the disc.
- Canonical picture: every slice is drawn in the chart centred on the apex, the isometry g(w) = (w − c)/(1 − c̄w) with c = x_A + i z_A (Theorem 3A.1, 6.3). This is the only chart the page draws. There is no toggle for it. In this chart the apex is at the drawn centre of every slice and the cone is symmetric by construction.
- One coordinate pipeline, in one function, used by every layer: model (x, y, z) → chart (g applied to x + iz, y unchanged) → scene (three.js position). No layer may place anything in the scene without passing through it.
- The two orthogonal geodesics through the apex are, in the canonical chart, the drawn x and z diameters of each slice. The images of the cube's original x = 0 and z = 0 lines are two circular arcs; they are drawn only in the inspected slice, faint, so the viewer can see where the untransformed origin is.

## 3. The cone (FORMAL-MODEL Definition 4.1, Theorems 4.2 to 4.5, Corollary 4.6)

- Parameters: slope κ > 0 (default 4). Apex as above.
- Surface: at depth d, the hyperbolic circle of radius κd about the apex. In the canonical chart that is the Euclidean circle of drawn radius tanh(κd/2) about the centre. Drawn as rings at 9 equally spaced depths from d = 0.25 to 2 and 12 meridians, ink, thin. The apex is a small solid dot with the label "A".
- The axis: a dashed vertical from the apex to the floor.
- The inspected slice: one depth chosen by a slider (default 0.6). Its ring is drawn heavier, and the readout shows: d, y, ρ = κd, drawn radius, N(d) = 2π(cosh ρ − 1), and the sentence "The cone surface is an ideal locus, not a set of facts: every point on it is shared by facts that follow from A and facts that do not (Lemma 1, Corollary 2.1)."
- Count law panel: one small plot of log N(d) against d for the current κ, with the line labelled "rate λ = κ". Nothing else on it.
- No saturation: the ideal boundary is drawn as the unit circle at the ceiling and the floor and six faint verticals; the legend says "the walls are at infinite distance; the cone approaches them and never arrives."

## 4. Facts (Lemma 1, Lemma 2, Corollary 2.2)

- A fact is a labelled point (x, y, z) in model coordinates with a colour. Drawn as a small crosshair at its chart position, with a thin dashed drop line to the floor.
- Verdict, computed at the fact's own depth: hyperbolic distance ρ_f from the fact's (x, z) to the apex's (x_A, z_A) compared with κd_f. "inside" if ρ_f ≤ κd_f, "outside" otherwise, "beyond the boundary" if x² + z² ≥ 1, "above the ceiling" if y > 1. The verdict is shown in the fact table and by the crosshair style: inside filled, outside hollow, beyond drawn as a short bar on the boundary circle at its angle.
- The table shows name, d, ρ, κd, verdict. Verdicts are invariant under moving the chart (Theorem 6.3); the table never changes when the apex is moved only if the fact moves with it; moving the apex changes ρ and the table says so.

## 5. The record: facts as densities over moments (FORMAL-MODEL Remark 4C.3, §6)

- A record is a density series in the playground's format: `series.times[]`, `series.facts[].components[]` with weight `w` (number or per-time map), mean `m[time] = [x, y, z]`, spread `s[time] = [sx, sy, sz]`, and a colour per fact. Coordinates must be centred; the file must carry `"range": [-1, 1]`. A file without it is refused with a message that names the missing field and offers one button "convert from [0, 1]" that applies v′ = 2v − 1 to means and 2s to spreads and then loads.
- At the selected moment, each component is drawn as its mean (crosshair, opacity = weight) and its 1σ shell: three principal ellipses sampled in model coordinates and passed point by point through the pipeline, clipped where they leave the disc or the cube, the clipping left visible. No 2σ shell. No floor marginal. One shell per component keeps the scene legible.
- Moments: a slider over the recorded times and a Play button that dwells 1.2 s per slice. Nothing is interpolated between slices; the legend says so.
- Apex drift (Claim 6.2, tagged empirical): a checkbox "apex follows this fact's mean x and z" with a fact selector. Off by default. When on, the apex is set per moment to the weighted mean of the selected fact's components, and every layer moves with it through the pipeline.
- The status line always shows: record name, number of facts, number of slices, current moment, and whether apex drift is on.

## 6. Cells and dynamics (Remark 4C.4; pipeline result)

- Cells: the four hyperbolic quadrants about the apex (bounded by the two geodesics through it, which are the drawn diameters in the canonical chart) times two depth bands split at a declared depth d_split (default 1.0, adjustable). Eight cells, indexed by bits: 4 = x side, 2 = depth band above d_split (nearer the ceiling), 1 = z side. The split depth is a declared parameter and the legend says so; nothing in the model singles it out.
- Cell masses of a component: the product of three one-axis normal tail probabilities, with the x and z thresholds taken at the apex's chart position (which is 0 in the canonical chart) and the y threshold at y = 1 − d_split. This must be computed from the chart coordinates of the component mean and spread so that the cells and the drawn geodesics agree. (The spreads are transformed approximately: use the chart position of the mean and the spread scaled by the conformal factor 2/(1 − |c|²) at the mean, where c is the chart image; state this approximation in the legend.)
- What is drawn: the cell boundaries in the inspected slice (the two diameters) and the split depth as a faint ring; the selected fact's cell masses at the current moment as eight bars in the panel, not in 3D.
- Fitted dynamics: the page shows no fitted operator and no fitted trace. A fixed banner in this section reads: "Tested 2026-11-07 under the ml-pipeline process: no six-parameter rule (wave facet or classical chain) and no pooled operator predicted the next moment's cell masses better than 'it stays put', on validation or on the single holdout touch. Results: ml_pipeline/RESULTS-20261107.md." Recorded transitions are shown instead: for the selected fact, the eight-bar chart for the current moment and, beside it, the next moment's, labelled "recorded".

## 7. The wave facet (FORMAL-MODEL §6C), as a demonstrator

- Shown in its own section, labelled "Wave facet: what the cells would do under a unitary walk. Demonstrator; the record does not support it (see §6 banner)."
- Six parameters J_x, h_x, J_y, h_y, J_z, h_z (defaults 1, 0, 1, 0, 1, 0) and a moment slider s in [0, π].
- Source: the selected fact's cell masses at the current moment read as real amplitudes √q (Stipulation 6C.2), or a single cell when no record is loaded.
- Output: the Born masses |Uψ|² as eight bars in the panel beside the recorded bars, and the phases as eight small angles drawn as ticks on a circle in the panel. Nothing from this section is drawn in the 3D scene.
- The readout prints Σ|ψ|² (must be 1) and, when the parameters are (1,0,1,0,1,0) and the source is a single cell, the Hamming-distance law C(3,k) cos^{2(3−k)}(s) sin^{2k}(s) beside the computed masses (Theorem 6C.5).

## 8. Legend and panel

- The panel has exactly these sections in this order, each collapsible, each with a one-sentence legend in plain words and no theorem numbers on the control labels: Space; Cone; Facts; Record; Cells; Wave facet; Save and load. Theorem references appear only in a small "where this is proved" line under each legend.
- Every drawn mark has a legend entry. Marks: cube frame; axis end labels (the six words); ideal boundary; apex; cone rings and meridians; inspected ring; original-origin arcs; fact crosshair (filled, hollow, boundary bar) and drop line; component mean and 1σ shell; cell diameters and split ring. Nothing else is drawn.
- Colours: paper white background, ink black lines, faint grey for the boundary and arcs, each fact's own colour for its marks. No lighting, no shading, no transparency except opacity encoding weight.
- Words at the six axis ends, always visible: contingent, necessary, material, constitutive, one, many.

## 9. State, save and load

- One state object with a schema version `v: 1`: κ, apex, inspected depth, d_split, layer toggles, facts, record (with its name), moment index, drift settings, wave parameters.
- Persisted to localStorage under one key, in try/catch; loaded only if `v` matches; otherwise discarded with a status message.
- A "Reset to defaults" button that clears storage and reloads the default state (κ = 4, apex at centre, no facts, no record).
- Export writes the state as JSON with `range: [-1, 1]`. Import accepts this page's state, a playground layout (points and segments become facts; other object types are listed as skipped), or a density series; files without `range` are refused as in §5.

## 10. Code structure and tests

- Folder `model/`: `index.html` (markup and styles only), `model.js` (pure mathematics, no DOM, no three.js: hyperbolic functions, pipeline, cone, verdicts, cell masses, wave unitary), `scene.js` (three.js layers; reads state, calls model.js), `ui.js` (controls, panel, status, import and export), `state.js` (schema, defaults, persistence), `test.html` (loads `model.js` and `tests/vectors.json`, runs every vector, prints pass and fail counts and the first failures).
- `tests/gen_vectors.py` in the same folder: uses `../py/cone_model.py` and `../py/wave_facet.py` to write `tests/vectors.json` with at least: 50 hyperbolic distances, 20 hyperbolic circles (centre, radius), 20 count-law values, 50 verdicts with random apexes, 20 component cell-mass vectors, 20 wave predictions, 10 Hamming checks. Run with `/Users/wrm/Developer/boyd-jeff/.venv/bin/python` or the system python3; it uses only the standard library. It contains no fitting call.
- Acceptance, all verified in the browser pane with real interaction before the builder reports: default load shows the header, the six axis words, the apex at the centre of a symmetric cone, and the legend; moving the apex to (−0.6, 0.3) keeps facts, shells and cell diameters consistent (all through the pipeline) and the cone stays symmetric about the apex; importing `../examples/blm-density.json` loads 7 facts and 9 slices, Play steps them, drift moves the apex; `test.html` reports zero failures; no console errors; the layout works at 700 px width.
- three.js 0.152.2 from cdnjs only. No other dependency.

## 11. What is deliberately left out

- The Euclidean-slice comparison, the three-coordinate slice, and the 2σ shells and floor marginals: proved or documented in FORMAL-MODEL.md, but they crowd the scene and are not needed to read the model.
- Any fitted operator or fitted trace, for the reason in §6.
- The old `model.html`: moved to `../legacy/model-v1.html` unchanged, not deleted.

## Deviations

Recorded by the builder, 2026-11-07 (agent-written). Each item says what the page does instead of the spec and why.

1. **§6, spread transform.** The spec's factor 2/(1 − |c|²) is the density of the Poincaré metric, not the stretch of the chart change g. Used as written it doubles every spread even with the apex at the centre, so the cells would disagree with `py/cone_model.component_octant_masses`. The page multiplies the x and z spreads by |g′(m)| = (1 − |c_A|²)/|1 − c̄_A m|², which equals (1 − |g(m)|²)/(1 − |m|²) inside the disc and is 1 when the apex is at the centre. `tests/gen_vectors.py` checks it: 5 vectors against `component_octant_masses` directly (apex at centre, split 1.0) and 15 with a moved apex and split, built from `to_apex_chart` and `component_octant_masses`. The legend still states that the spread transform is an approximation.
2. **§2, one pipeline.** The cube frame and the six axis words have no model position (the square is not carried to itself by g, and its corners are not positions of the space), so they enter `ConeModel.pipeline` at its chart stage (`{stage: 'chart'}`). Everything with a model position, the ideal boundary included, enters at the model stage.
3. **Component means past the ideal boundary.** The spec does not say how to draw them; `examples/blm-density.json` has them (all three components at 2013). They are drawn as facts past the boundary are: a short bar on the boundary circle at their angle, with opacity = weight. Their shells are drawn where they lie inside the disc.
4. **Apex drift and apex sliders past the boundary.** When the selected fact's weighted mean x and z lies on or past the boundary (for example "Systemic injustice" at 2013, mean (−0.80, −0.94)), the apex is pulled in along its radius to |c| = 0.98, since the apex must be a position of the disc. The same limit applies to the apex sliders.
5. **"Above the ceiling" crosshair.** §4 names styles for inside, outside and beyond only. A fact above the ceiling is drawn with the hollow crosshair, and the legend says so.
6. **Wave facet label.** "(see §6 banner)" reads "(see the banner under Cells)", because the page has no numbered sections.
7. **Controls and readouts the spec implies but does not list:** an add and remove form for facts (§4 facts have to come from somewhere other than a layout file); a start-cell selector in the wave facet, shown only when no record is loaded (§7's "a single cell" has to be chosen); a "Download file" button beside Export; axes, axis names and range ends on the count-law plot (needed to read it); the status line also shows the apex and the last action, and gives recorded and placed facts separately; phase ticks that share an angle carry one joined label.
8. **Heavier inspected ring.** WebGL ignores line widths, so the inspected ring is a filled band about 0.009 wide in drawn radius, built from two cone rings that go through the pipeline.
9. **Console.** The three.js 0.152.2 build from cdnjs logs a deprecation warning (`build/three.min.js` is deprecated from r150). It is a warning, not an error. The spec pins that file, so it stays.

Review by the coordinating session, 2026-11-07: all nine deviations accepted. Item 1 corrects an error in this spec: the local stretch of the chart change is |g′(m)|, as the builder used, and 2/(1 − |c|²) was wrong. Items 2 to 9 are faithful readings of gaps in the spec. The build was checked independently in the pane: 250 of 250 vectors pass, no console errors, header, axis words, symmetric cone and legends present.
