# Cone model page: rebuild specification

Agent-written 2026-11-07 on Billy's order: "it should just legibly represent what is being modeled and what it means and everything's positioning and dynamics in the space across moments should map cleanly to what is here in this chat validated ... yes, rebuild, no patchwork please."

Version 3, 2026-11-08, on Billy's order "why don't we update it to reflect both what we built as well as some semblance of obelisk?": the section "Version 3" at the end supersedes the items it names; FORMAL-MODEL §10 is its source. Version 2 of this spec is kept as `../legacy/SPEC-v2.md`.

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

## Version 3 (2026-11-08, agent-written; supersedes the items named)

Source: `../FORMAL-MODEL.md` S8, S9 and §10. Page coordinates stay centred on [−1, 1], page depth d ∈ [0, 2]. Depth in curvature units is D = H · d / 2.

1. **Header (§1).** Append two sentences: "Its sides make 45° with the axis, and each slice's unit is the plane's own curvature: the cone's radius at a depth equals that depth. Facts lie on or outside the cone, never inside; the interior is accounted, not occupied." The first sentence of the header is unchanged.
2. **Slope (§3).** The slope slider κ is replaced by a slider "depth of the floor, H" in curvature units, range 0.1 to 12, step 0.01, default 8. The cone at page depth d has hyperbolic radius D = H d / 2 and drawn radius tanh(H d / 4) in the apex chart. At H = 8 the drawing is the same as version 2's κ = 4. Legend: "The 45° is ruled; H is not. H says how many curvature lengths lie between the apex and the floor: small H looks Euclidean, large H shows the exponential widening." Where-proved line: S8, Theorem 10.2.
3. **Inspected-slice readout (§3).** Shows d, y, D, ρ = D, drawn radius, N(D) = 2π(cosh D − 1), and for the floor the ratio to a Euclidean 45° cone, 2(cosh H − 1)/H². The count-law plot draws log N against D with the line labelled "rate 1 per curvature unit (45°)".
4. **Facts (§4).** For each fact the table shows name, d, D, direction θ in degrees (angle of the apex-chart position from the x direction toward the z direction, in (−180, 180]), radius ρ (hyperbolic distance from the apex's axis), departure δ = ρ − D, and the verdict. Verdicts: "on the cone" if |δ| < 1e−9; "outside" if δ > 0; "inside: excluded by S9" if δ < 0; "beyond the boundary" and "above the ceiling" as before. Crosshair styles: outside and on the cone hollow, inside filled with a small "!" label beside it, beyond as before. Legend: "Obelisk's ruling places every fact on or outside the cone. A fact drawn inside is a fault in its coordinates or in H, not a position the model admits."
5. **S9 bound (§4, §5).** The status line shows H_max, the largest H at which no placed fact and no recorded component mean at the current moment lies inside: the least ρ/(d/2) over those with d > 0 and inside the disc, "none" if there are none. If H > H_max, it also shows how many are inside.
6. **Direction labels (§2, §8).** A selector in the Space section, "Direction labels": "contingent/necessary, one/many" (default) or "Obelisk: global, output, local, input". The second relabels the four horizontal axis-end words, +x global, +z output, −x local, −z input, and the θ column header gains those pole names at 0°, 90°, 180° and −90°. Coordinates, drawing and every computed number are unchanged. Legend: "A labelling of the same directions, not a change of coordinates. Which pair is primitive is open (reconciliation C1)."
7. **Ray rule (§5).** In the Record section, for the selected fact: across moments where its weighted mean is inside the disc, the range of its height y and the smallest arc containing its directions θ, labelled "Obelisk's ray rule says height and direction stay fixed and only departure moves. Hypothesis, not ruled." With the apex at the centre and `examples/blm-density.json` loaded, the speech norm shows height range 0.68 and the use-of-force statutes an arc of 34° (FORMAL-MODEL §10.7).
8. **Readings over time (§6).** Below the Cells banner, one fixed line: "Obelisk's State Law (V = activation × normalised change in the gap around the cone) is part of the model, but no drawing rule for the gap is defined in this geometry yet, so no reading is computed." No control.
9. **State (§9).** Schema `v: 2`, with H in place of κ, the direction labelling, and nothing else new. A stored or imported state with `v: 1` is converted once: H = 2κ, labelling default, status message "converted from version 1". Reset gives H = 8.
10. **Code and tests (§10).** `py/cone_model.py` gains `polar(fact_xyz, apex, H)` returning d, D, θ, ρ, δ and the verdict of item 4; `h_max(facts_xyz, apex)`; `floor_ratio(H)`; `cone_volume(H)` = 2π(sinh H − H). `py/test_cone_model.py` gains tests for Theorem 10.2 (ratio values 1.009, 1.086, 1.381, 46.5 to three figures; limit 1; volume against numerical integration), Theorem 10.5 (δ equals signed distance to the circle by sampling the circle; θ, ρ, δ invariant under rotation about the apex; recovery of w from (y, θ, δ)), and Theorem 10.7 (no fact inside at H_max, at least one inside just above it). `model/tests/gen_vectors.py` adds at least 30 polar vectors with random apexes and H, 10 h_max vectors and 10 floor ratios, and `test.html` checks them. The old verdict vectors are regenerated through `polar` with H = 2κ. The page's mathematics stays in `model.js`.
11. **Acceptance (§10).** As version 2, plus: default load draws the same cone as version 2; H at 2 shrinks it; with `examples/blm-density.json` loaded and the apex at the centre, the status line shows H_max ≈ 0.32 and at the moment 2025 the systemic-injustice mean reads "inside: excluded by S9" at H = 8; the Obelisk labelling changes the four horizontal words and nothing else; a version 1 state in localStorage loads converted; `test.html` reports zero failures; Python tests pass.


## Version 3 deviations

Recorded by the builder, 2026-11-08 (agent-written). Each item says what the page does where the Version 3 items are silent or would not work as written, and why.

1. **Verdicts of recorded means.** Item 4 defines the verdict columns for placed facts only, but item 11 needs the systemic-injustice mean to "read" a verdict. The Record table therefore lists, under each fact, every component mean recorded at the current moment (positive weight) with the same columns as the Facts table (d, D, θ, ρ, δ, verdict), and in the scene a component mean inside the cone carries the same "!" as a placed fact inside. The legend says so.
2. **H_max is per moment.** Item 5 takes the bound over the placed facts and the component means at the current moment, so with `examples/blm-density.json` loaded and the apex at the centre the status line shows "none" at 2013 (every mean there is past the boundary) and H_max 0.32 at 2025, which is where Result 10.8's least ratio sits; item 11's "H_max ≈ 0.32" holds at 2025. The page follows item 5. Per moment (apex at the centre): 2014 3.16, 2016 1.57, 2018 1.32, 2020-06 2.24, 2020-09 1.65, 2021 0.89, 2023 0.43, 2025 0.32. When H > H_max the status line adds the number inside, for example "4 inside at H = 8.00" at 2025.
3. **θ past the boundary and at the apex.** Item 4 does not give θ for a point beyond the boundary; the page gives the chart angle of its radial projection onto the boundary circle, which is where its bar is drawn, with ρ and δ infinite. At the apex itself (chart position 0) θ is 0°.
4. **Version 1 states with κ above 6.** H = 2κ would exceed the slider's 12; H is limited to the range 0.1 to 12 and the status message reads "converted from version 1 (H limited to 12)". Version 1 allowed κ from 0.5 to 8.
5. **Storage key.** The state is stored under `coneModel.state.v2`. A version 1 state under the old key `coneModel.state.v1` is converted once, saved under the new key, and the old key removed, so the conversion happens once. Imported version 1 files are converted the same way; other schema versions are refused.
6. **Ray rule with apex drift on.** Item 7 assumes one apex. With drift on, each moment is read in the chart of that moment's drift apex (what every layer shows at that moment); with drift off, in the current apex's chart. The readout also gives the number of moments used and the y range, so the height range can be read.
7. **Count-law plot range.** Item 3 says log N against D; the plot runs from D = 0 (the apex) to D = H (the floor), with the axis labelled D and its end H.
8. **Legends.** The Cone section's version 2 legend sentence is replaced by item 2's legend. Item 6's legend sits as a note under the selector. The axis-end entry of the Space legend names both labellings statically, so switching the labelling changes only the four horizontal words in the scene and the θ header, as item 11 asks. The ray-rule label of item 7 is a note under its readout. The status line also shows H.
9. **Code beyond item 10.** `py/cone_model.py` also gains `cone_depth`, `from_polar` (Theorem 10.5(c), used by the recovery test), `count_inside`, `smallest_arc_deg`, `fact_weighted_mean` and `ray_rule` (the item 7 numbers have a Python reference); `py/test_cone_model.py` also checks Result 10.8 (83 means, 58 in the disc, H_max 0.3217, 9 inside at H = 2, 33 at H = 8) and the §10.7 ray-rule numbers on the BLM record. `tests/gen_vectors.py` also writes 12 smallest-arc vectors, 14 ray-rule vectors and 9 per-moment S9-bound vectors on the BLM record, and carries a copy of that record's series in `vectors.json` for them. The count-law vectors are now in curvature units (H, d, D, N). The checks that `test.html` runs moved to `tests/checks.js` (one function), so the same checks can run outside the browser; `test.html` also loads `state.js` to check the version 1 conversion.
10. **Removed.** `model.js` no longer has `verdict(f, apex, κ)`: nothing on the page uses it after item 4. `py/cone_model.verdict` stays, for the version 2 tests and as a cross-check in `gen_vectors.py` (same ρ, κd = D at H = 2κ, inside iff δ ≤ 0 away from the cone).

## Version 4 (2026-11-08, agent-written; supersedes the items named, in version 2 and version 3)

Billy, 2026-11-08: "yes. where the outside of the cone is the hyperbolic space", on facts sitting inside the cone and being projected outward to expressions. Source: `../FORMAL-MODEL.md` §11. Version 3 of this spec is kept as `../legacy/SPEC-v3.md`. Page depth d ∈ [0, 2]; D = H·d/2 as in version 3. Radius ρ of a point = 2 artanh |g(w)| in the apex chart, as in version 3.

1. **Header.** The sentence "Each horizontal slice is a hyperbolic plane, so the cube's side walls are infinitely far away and the cone never reaches them." becomes "Inside the cone each slice is flat; outside it each slice is a hyperbolic plane, so the walls are infinitely far away." The two version 3 sentences are replaced by: "Its sides make 45° with the axis. Facts sit on or inside the cone. Each fact is projected outward along its own direction to its expression, by how far it accords with A; expressions lie on or outside the cone, where they are read against the axiom."
2. **Drawing.** Unchanged: drawn radius tanh(ρ/2) about the apex, so the cone looks as in version 3. The Space legend says: "Inside the cone the slice is flat and outside it is hyperbolic, joined smoothly at the surface. The drawing compresses both the same way; it is a picture, not a map of distances." Where-proved: Definition 11.1, Theorem 11.2.
3. **Cone readout.** For the inspected depth: d, y, D, cone radius D, drawn radius, the cone's cross-section πD² (flat), and the room outside within departure 1, 2π(D sinh 1 + cosh 1 − 1). For the whole cone: volume πH³/3. The count-law plot is replaced by one plot at the inspected depth: log of the room outside within departure δ, 2π(D sinh δ + cosh δ − 1), against δ from 0 to 6, with the line labelled "rate 1 in departure". Legend: "The axiom's own reach grows only as the square of depth; the room for expressions grows exponentially in departure."
4. **Facts.** The add form gains an optional compatibility c in (0, 1]. Verdicts: "inside" and "on the cone" (allowed); "outside: excluded, facts sit inside"; "at the ceiling off the axis: excluded"; "beyond the boundary: excluded". Allowed facts are drawn with the filled crosshair, excluded ones with the hollow crosshair and a "!" label. If c is given for an allowed fact, its expression is drawn at the same depth and direction, radius D + Δ(c) with Δ(c) = −ln c, as a small diamond in the fact's colour, joined to the fact by a thin straight line in the drawing (the projection). The table adds columns c and "expression departure" (blank when no c). Legend: "A fact's expression sits on its own direction at its own depth, pushed out by how little it accords with A: on the surface at full accord, further out as accord falls. Accord is supplied, not computed: position alone cannot say whether a fact follows from A (Lemma 2)." Where-proved: Definition 11.4, Theorem 11.5.
5. **Record.** Component means get the item 4 verdicts. A series may carry an optional per-component map `c` keyed by time, like `m`. When present, those means get expressions drawn as in item 4. When absent, the Record section shows "No compatibility in this record, so no expressions are drawn." The ray-rule readout stays, its note now ending "The projection keeps each expression on its fact's ray at each moment; across moments the rule holds only if the fact's height and direction do (Proposition 11.6)."
6. **Status line.** The version 3 H_max item is replaced by: "facts inside need H ≥ H_min = …", the largest ρ/(d/2) over placed facts and recorded means at the current moment with d > 0 inside the disc ("none" if there are none). Then "k can never be inside" counting those beyond the boundary or at the ceiling off the axis. Then, if H < H_min, how many are outside.
7. **Readings line under Cells.** It becomes: "Obelisk's State Law (V = activation × normalised change in the gap around the cone) is part of the model. The gap is measured with the hyperbolic outside volume, and no drawing rule for it is defined yet, so no reading is computed."
8. **State.** Schema `v: 3`: facts may carry `c`. A v2 state converts with no change other than the version number. v1 converts through v2 as before. The status message names the conversion.
9. **Python and tests.** `py/cone_model.py` gains:
   - `slice_profile(D, rho)`, the f_D of Definition 11.1;
   - `cone_area(D)` = πD²;
   - `cone_volume_flat(H)` = πH³/3;
   - `outside_band_area(D, delta)`;
   - `room_at_compatibility(D, c)` = π[(D + 1)/c + (1 − D)c − 2];
   - `verdict_v4(fact_xyz, apex, H)`, the item 4 verdicts with d, D, θ, ρ;
   - `expression(fact_xyz, c, apex, H)`, returning D, θ, ρ_e = D + (−ln c) and the drawn chart position;
   - `h_min(facts_xyz, apex)` with the count of never-inside facts.

   Version 3's functions stay, labelled as version 3 geometry. `py/test_cone_model.py` gains:
   - Theorem 11.2: C¹ at ρ = D; curvature by finite differences, 0 inside and −1 outside; the band area against numerical integration; the volume.
   - Theorem 11.3(b): the asymptotic.
   - Theorem 11.5: (a), and (d) against the band area.
   - Theorem 11.7: on random sets, all inside at H_min and one outside just below it.
   - The BLM numbers of Result 11.8: 25 beyond, 6 at the ceiling off the axis, 52 others, H_min 32.04, shares 0.173, 0.635, 0.731 and 0.827 at H = 2, 8, 12 and 20.

   `gen_vectors.py` adds at least 30 verdict_v4 vectors, 20 expression vectors, 10 band areas, 10 room values and 9 per-moment H_min values on BLM. test.html checks them.
10. **Acceptance.**
    - Default load draws the same cone as version 3.
    - Adding a fact at (0.1, 0.2, 0.1) with c = 0.5 at H = 8 shows it "inside", with an expression diamond further out on the same direction at departure ln 2 ≈ 0.693.
    - With `examples/blm-density.json` at 2025 and the apex at the centre, the status line shows the H_min and never-inside count that the Python core gives for that moment, and "No compatibility in this record" shows.
    - test.html reports zero failures, and the Python tests pass.
    - There are no console errors, and the page works at 700 px.

## Version 4 deviations

Recorded by the builder, 2026-11-08 (agent-written). Each item says what the page does where the Version 4 items are silent or would not work as written, and why.

1. **Above the ceiling.** Item 4 lists five verdicts. A fact with y > 1 is none of them, so the page keeps a sixth, "above the ceiling: excluded". It counts among the facts that can never be inside in item 6's count, because no H puts it inside (D < 0). The BLM record has no such means, so its numbers are unaffected.
2. **The apex and the axis.** A fact at the apex itself (d = 0, ρ = 0) is "on the cone"; "at the ceiling off the axis" needs ρ ≥ 1e−9. A fact on the axis has no direction of its own, so its expression takes θ = 0° (the version 3 convention).
3. **How recorded means are drawn.** Item 5 gives component means the item 4 verdicts; it does not change their marks. An allowed mean keeps the record's crosshair, with opacity equal to weight, rather than the filled crosshair. An excluded mean, including one past the boundary, carries the "!". An expression of a recorded mean is drawn as in item 4, with opacity equal to weight. A placed fact past the boundary is drawn with its boundary bar and a "!".
4. **When a record has compatibility.** Item 5 gives the text for a record without `c` only. When `c` is present the Record section reads "This record carries compatibility; expressions are drawn for allowed means that have a value at this moment."
5. **H's range and the BLM record.** The H slider keeps version 3's range, 0.1 to 12, which Version 4 does not change. On `examples/blm-density.json` with the apex at the centre, H_min per moment runs from 12.42 (2014) to 32.04 (2016), and is 25.15 at 2025. So with this record the slider cannot reach a value at which every mean that can be inside is inside; the status line then shows how many are outside (2 at 2025 with H = 8). The range is left as ruled. This is a finding for Billy, not a change.
6. **Legends.** Item 2's legend becomes the Space section's legend, and the version 3 sentence about the apex chart stays as a note. In the Cone section, the version 3 clause "small H looks Euclidean, large H shows the exponential widening" is dropped: under Theorem 11.2(b) the inside is flat at every H, so the clause is false in version 4. Item 3's legend sits as a note under the plot. The "where this is proved" lines cite §11.
7. **The plot.** It runs δ from 0 to 6, starting at the first sample after 0, where the room is 0 and its log is −∞. It is labelled with the inspected D.
8. **Table columns.** The δ column stays beside the new c and "expression departure" columns. δ is now negative inside the cone: it is the signed distance to the surface. The expression departure is shown only for an allowed fact with c, since only those have an expression.
9. **Input.** The add form refuses a c outside (0, 1] with a status message, and a blank c means no compatibility. A playground layout point that carries a numeric `c` in (0, 1] keeps it.
10. **Storage and conversion.** The state is stored under `coneModel.state.v3`. A state found under the v2 or v1 key is converted once, saved under the new key, and the old keys removed. The message reads "converted from version 2" or "converted from version 1". Imported files are converted the same way.
11. **Code.**
    - `model.js` drops version 3's `hMax`, `countInside`, `floorRatio` and `coneVolume`: the page no longer uses them. `gen_vectors.py` therefore drops the version 3 H_max, floor-ratio and per-moment S9-bound vector groups.
    - `py/cone_model.py` keeps those functions and their tests, under a comment marking them version 3 geometry.
    - `polar` and version 3's `countLaw` stay in `model.js`: `polar` supplies θ, ρ and δ to `verdict4`, and the count-law and verdict vectors still check both.
    - Python also gains `departure_of_compatibility`, `never_inside`, `count_status_v4`, `V4_WORDS` and `V4_ALLOWED`. `h_min` returns the pair (H_min, the never-inside count).
    - Vector groups beyond item 9's minimum: 12 slice-profile values, 12 random H_min sets, and the acceptance fact plus one excluded fact among the expression vectors.

Coordinator, 2026-11-08 (agent-written): Version 4 deviations 1 to 11 accepted. On item 5, the slider range 0.1 to 12 was the coordinator's own choice in Version 3 item 2, not a ruling; it is widened to 0.1 to 40 so H_min on the BLM record (up to 32.04) can be reached. The version 1 conversion limit follows it.

## Version 5 (2026-11-08, agent-written): showing room

Billy, 2026-11-08: "youre going to have to show me what you mean. it would be a mistake for me to try to answer these questions semantically. we should just go off iterations of the 3d model". The drawing compresses every slice by tanh(ρ/2), which hides where the room is. This version makes room visible, so the question "where does the space grow exponentially?" can be answered by looking. Source: FORMAL-MODEL Theorem 11.2(c), 11.3.

1. **Room layer** (Cone section, checkbox "show room at the inspected depth", default on). At the inspected page depth d, with D = H·d/2, the slice is filled with dots, one per equal piece of area, in the apex chart and at the slice's height:
   - Rings of radial width w = 0.2 curvature units, from ρ = 0 out to ρ = D + 5.
   - A ring's area is π((r + w)² − r²) inside the cone (r + w ≤ D; split a ring that straddles D). Outside, it is 2π[F(r + w) − F(r)], with F(ρ) = D sinh(ρ − D) + cosh(ρ − D) the antiderivative of f_D.
   - The unit area per dot is a = max(total area / 5000, area of the cone's disc / 300), and is printed. Each ring gets round(area / a) dots, at equal angles, starting at the golden angle times the ring index.
   - Each dot is drawn at drawn radius tanh(ρ_mid/2), where ρ_mid is the ring's middle.
   - Colours: dots inside the cone in ink, labelled "the axiom's reach: facts sit here". Dots outside in the expressions' colour, a muted blue, labelled "room for expressions". Dots are small, size about 2 px, opaque.
   - Legend: "Each dot is the same amount of room. Inside the cone the dots stay evenly spread, because the space is ordinary. Outside they crowd toward the edge of the picture, because each step outward holds more room than the last."
2. **Comparison switch** (Cone section, below the checkbox). "Inside the cone: ordinary space (ruled 2026-11-08)" or "stretched, as version 3 had it (comparison only)".
   - The second option changes the room layer only. Every ring, inside and out, uses hyperbolic area about the axis, 2π(cosh(r + w) − cosh r).
   - A banner over the scene reads "Comparison view: version 3's stretched inside. Not the model."
   - Verdicts, expressions and everything else are unchanged. The option is not saved in state.
3. **Readout** (Cone section): dots inside the cone, dots outside within departure 5, the ratio of dots in the outermost ring to the ring one unit of departure inside it (about e ≈ 2.72 under either option), and the same ratio for the cone's own outermost ring against the ring one unit nearer the axis. Under the ruled option that last ratio is about D/(D − 1), modest. Under the comparison option it is about e.
4. **Look down the axis**: a button "view from above" sets the camera to look straight down the axis (phi near the top limit), and "default view" restores it. This is so a slice's room can be seen face on.
5. **Tests.** Python `py/cone_model.py` gains `room_rings(D, w, rho_max, inside='ordinary'|'stretched')`, returning the ring list with areas. Tests check:
   - the ring areas sum to the closed forms (πD² inside; 2π(D sinh 5 + cosh 5 − 1) outside; hyperbolic 2π(cosh(D + 5) − 1) for the comparison);
   - the outside ring ratio tends to e;
   - the inside ratio under the ruled option is (2D − w)/(2D − 2 − w) for whole rings.

   gen_vectors adds 10 room-ring vectors, and test.html checks them.
6. **Acceptance.**
   - Default load shows the dots at the inspected depth.
   - Moving the inspected depth toward the floor shows more room outside.
   - The comparison switch visibly crowds the inside dots, and shows the banner.
   - "View from above" looks down the axis.
   - test.html reports zero failures, the Python tests pass, and there are no console errors.

## Version 5 deviations

Recorded by the builder, 2026-11-08 (agent-written). Each item says what the page does where the Version 5 items are silent or would not work as written, and why.

1. **Where the rings start.** Rings are measured from the cone's surface ρ = D: inward in steps of w down to a partial innermost disc, and outward in steps of w to D + 5. They are not measured from ρ = 0 with a ring split at D. With this layout:
   - no ring straddles the surface;
   - the outside rings sit at whole steps of departure (25 rings to departure 5), so "one unit of departure inside it" is exactly five rings;
   - the cone's outermost ring is always whole, so the inside ratio is item 5's whole-ring formula (2D − w)/(2D − 2 − w) at every D.

   The areas still sum to the closed forms of item 5.
2. **Unit area per dot.** In a = max(total / 5000, disc / 300), the cone's disc is the inside rings' area under the option in use: πD² ordinary, 2π(cosh D − 1) stretched.
3. **Ratios.** The readout gives each ratio of dots, as item 3 says, and in parentheses the same ratio of ring areas. Rounding to whole dots moves the comparison inside ratio: it reads 3.00 in dots where the areas give 2.91 at D = 2.4 and 2.718 at D = 7.2. A ratio reads "–" when the cone has five rings or fewer (D ≤ 1), or when the nearer ring holds no dots.
4. **What is saved.** The room checkbox is saved as `layers.room`, like the other layer checkboxes. The schema stays version 3, and an older stored state gets the room layer on through the defaults. The inside option lives only in `ui.js`: it is never saved or exported, and a page load always starts at "ordinary".
5. **Banner.** It shows when the comparison option is chosen and the room layer is on. With the layer off the option changes nothing, so the banner is hidden.
6. **Camera.** "View from above" sets the camera's elevation to 1.5 rad and its turn to 0, so "one" is at the bottom of the screen. The drag limit is raised from 1.45 to 1.5 so the same view can be reached by dragging. "Default view" restores turn 0.55, elevation 0.32 and distance 7.4.
7. **Dots: size, colour and labels.**
   - Size is 2.2 CSS pixels, scaled by the device pixel ratio, because three.js sizes points in buffer pixels.
   - Colour: item 1 says outside dots take "the expressions' colour, a muted blue", but expressions are drawn in each fact's own colour (Version 4 item 4). The outside dots use the muted blue #5b7fa6, and the legend calls them "blue dots".
   - The labels "the axiom's reach: facts sit here" and "room for expressions" are legend entries in the Cone section, not words in the scene, to keep the scene readable.
8. **Code beyond item 5.** `py/cone_model.py` also gains `room_layer` (unit area, dots per ring, start angles, dot counts and both ratios, by dots and by areas), so the readout has a Python reference. `gen_vectors.py` writes 12 room-ring vectors under the key `roomRings`, because `room` already holds Version 4's compatibility rooms. They include D = 2.4 and 7.2 (the defaults' depth and page depth 1.8 at H = 8) under both options. `checks.js` also checks that every dot lands at its ring's drawn radius tanh(mid/2) through the pipeline.

## Version 6 (2026-11-08, agent-written): the picture follows the geometry

Checked in the browser by the coordinator after version 5. The room layer does not show what it was built to show. Every slice is still drawn by tanh(ρ/2), the hyperbolic picture, so the ordinary inside of the cone is squeezed toward its rim like the outside. The inside dots crowd at the rim, and the whole outside collapses into a thin blue line at the boundary. Under Billy's ruling of 2026-11-08, the inside is ordinary space and the outside is hyperbolic. So the picture must draw the inside to scale and squeeze only the outside.

1. **The chart.** At page depth d, the cone's drawn radius is R_c(d) = 0.45·d. That makes the drawn cone a straight Euclidean cone in the cube, with a drawn floor radius of 0.9. The drawn angle is not the model's 45°, and the legend says so. Let s = 0.9/H, the drawn length of one curvature unit, which is the same at every depth. A point with radius ρ about the axis at depth D = H·d/2 is drawn at radius:
   - r = s·ρ, for ρ ≤ D (inside: to scale);
   - r = R_c + (1 − R_c)·tanh(s·(ρ − D)/(1 − R_c)), for ρ ≥ D (outside: matched to the inside's scale at the surface, squeezed toward the wall, never reaching it).

   The inverse, used to read a page position w as a model point:
   - ρ = r/s, if r ≤ R_c;
   - ρ = D + ((1 − R_c)/s)·artanh((r − R_c)/(1 − R_c)), if R_c < r < 1;
   - ρ = ∞, if r ≥ 1.

   Here r = |g(w)|, with g the apex recentring as before. That is now a recentring of the picture, not an isometry; the Space legend says so. Depth 0 (the ceiling): R_c = 0, and only the apex is inside.
2. **Everything goes through it.** The radius of every fact, recorded mean, expression, cone ring, meridian and room dot comes from this chart, in `model.js`, in one place. Replace every use of 2 artanh r and tanh(ρ/2) for radii. The cone rings become circles of drawn radius R_c(d), and the meridians become straight lines from the apex.
3. **Python first.** Add `chart_radius(rho, d, H)` and `model_radius(r, d, H)` to `py/cone_model.py`. Use them in `verdict_v4`, `expression`, `h_min`, `room_layer` and the BLM computations. Tests:
   - round trip;
   - continuity and matched slope at ρ = D;
   - r < 1 for every finite ρ;
   - the cone at drawn radius R_c.

   Recompute the BLM numbers of Result 11.8 under this chart, and put them in the report and in a test.
4. **Legends.**
   - Space: "Inside the cone the picture is to scale: ordinary space, drawn as it is. Outside, the picture squeezes: each step outward holds more room than the last, so the drawing has to shrink it to fit, and the walls are never reached."
   - The room legend stays.
   - The drawn-angle note in the Cone section: "The cone is drawn narrower than 45° so the room outside it fits in the picture."
5. **Acceptance** (the coordinator checks it in the browser).
   - With the room layer on, H = 8, the inspected page depth 1.8 and the view from above:
     - the ink dots are spread evenly across the cone's disc, to a drawn radius of 0.81;
     - the blue dots fill the band from 0.81 to the wall, visibly denser toward the wall;
     - under the comparison option, the ink dots crowd toward the cone's rim.
   - From the default view the cone is a straight cone.
   - test.html reports zero failures, the Python tests pass, and there are no console errors.

## Version 6 deviations

Recorded by the builder, 2026-11-08 (agent-written). Each item says what the page does where the Version 6 items are silent or would not work as written, and why.

1. **No H changes a verdict (a finding for Billy).** Item 1 reads a page position through the chart, so a fact's model radius is ρ = model_radius(|g(w)|, d, H). Then ρ ≤ D exactly when the drawn radius |g(w)| ≤ R_c = 0.45 d, whatever H is. So whether a fact is inside, on or outside no longer depends on H.
   - H_min, computed as item 3 asks (`h_min` reads ρ at the current H), depends on H itself. When some fact is outside, H_min is larger than H at every H, so Theorem 11.7's condition H ≥ H_min can never be met by choosing H.
   - The status line therefore also shows the cone fill: the largest |g(w)|/R_c over the facts that can be inside. It does not depend on H, and all such facts are on or inside iff it is at most 1.
   - On `examples/blm-density.json` (apex at the centre), 11 of the 52 means that can be inside are inside at every H (share 0.212). The fill is 10.24, set by "BLM as a plural subject" at 2016.
   - Under version 4's hyperbolic reading of positions, the share instead grew with H. The page follows item 1.
2. **Points off the cube in depth.** The chart clamps page depth to [0, 2], so a point above the ceiling is read at the ceiling and one below the floor at the floor. This keeps R_c between 0 and 0.9, where the formulas hold. A fact above the ceiling stays excluded.
3. **Removed from `model.js`.** `hypDist`, `hypCircle`, `areaH2`, `drawnRadius`, `countLaw` and `ringModel` are gone: no radius is drawn or read through them any more (item 2).
   - `gen_vectors.py` drops the hyperbolic-distance, hyperbolic-circle, count-law and version 2 verdict groups.
   - It regenerates the polar, version 4 verdict, expression, H_min and BLM groups through `polar_v6` and the chart, and adds a 32-vector chart group.
   - The JavaScript `atanh` is now `Math.atanh`, to match Python's `math.atanh`.
4. **Python.** `py/cone_model.py` keeps version 3's hyperbolic `polar`, `from_polar` and `hyp_dist` for the version 3 tests (labelled version 3 geometry). New: `CONE_DRAWN_SLOPE`, `cone_drawn_radius`, `chart_radius`, `model_radius`, `polar_v6`, `from_polar_v6` and `cone_fill`.
   - `verdict_v4` and `expression` now go through the chart.
   - `h_min` gains an H argument.
   - `room_layer` gains optional `d` and `H` and then gives each ring its drawn radius.
   - `test_cone_model.py` moves the version 4 tests onto the chart and adds the class `Chart6`.
   - The round-trip test skips drawn radii above 1 − 10⁻⁶, where the inverse is ill-conditioned in double precision. The wall test checks r < 1 at ρ = 5 only for H ≥ 2: at smaller H, tanh rounds to 1.0 within a few units of departure.
5. **Marks that do not move.** The 1σ shells, the cell diameters, the original-origin arcs and the boundary are page-coordinate marks with no model radius, and the radial chart does not move them. The cell masses still rescale spreads by the recentring's |g′|. The Cells legend already calls that an approximation, and it is now an approximation of a picture operation.
6. **Drawing details.** Meridians are straight lines from the apex to the floor rim, through three points. Cone rings and the inspected ring are circles of drawn radius R_c. `roomDots` now takes (layer, apex, d, H).
7. **Readouts and legends.**
   - The cone readout's "drawn radius tanh(D/2)" becomes "drawn cone radius R_c = 0.45·d", with "drawn length of one curvature unit, 0.9/H" beside it.
   - Item 4's Space legend replaces version 4's. The apex note now says that moving the apex recentres the picture and is not a map of distances.
   - The Facts note says that ρ is read from the drawn position through the chart, so a fact is inside exactly when it is drawn within the cone.
   - The room readout is unchanged by this version: it counts areas, not drawn positions.

Coordinator, 2026-11-08 (agent-written): Version 6 deviations accepted. On deviation 1: under the version 6 chart a fact's verdict depends only on its drawn position, so H_min is no longer a bound anyone can meet. The status line now shows the cone fill and the counts, and no longer shows H_min. H now sets only how much room one drawn length holds (s = 0.9/H). Checked in the browser: 358 of 358 tests pass; from above at H = 8, page depth 1.8, the ink dots are evenly spread in the cone and the blue room fills the band to the wall, and the comparison option crowds the inside dots to the rim; no console errors. Screenshots: `../screenshots-20261108/`.

## Version 7 (2026-11-08, agent-written): wave functions, not dots

Billy, 2026-11-08, on version 5's room dots: "what??? when did i ever say there were dots? should be wave functions like electrons if anything". The dots were the coordinator's invention and are withdrawn: remove the room layer, its readout, its legend entries and `layers.room`, and remove `room_rings`, `room_layer` and `roomDots` together with their tests and vectors. Keep the version 6 chart, the comparison switch and the camera buttons. In their place:

1. **The wave on a level.** One wave function ψ(ρ, θ, s) lives on the inspected slice. It obeys the free Schrödinger equation i ∂ψ/∂s = −½ Δψ, where Δ is the Laplacian of the slice's own geometry: ordinary inside the cone, hyperbolic outside (Definition 11.1, f_D), or hyperbolic throughout under the comparison switch (f = sinh ρ).
   - Angular structure is set by a selector "shape: round (m = 0), two-lobed (m = 1), four-lobed (m = 2)", like an electron's s, p and d orbitals. The wave is ψ = u(ρ, s) e^{imθ}.
   - u solves the radial equation i u_s = −½ (u_ρρ + (f′/f) u_ρ − m² u / f²).
   - Start: u(ρ, 0) ∝ ρ^m exp(−ρ²/(2σ²)), with σ = 0.6 curvature units, released at the axis, normalised so that ∫|ψ|² f dρ dθ = 1.
2. **Numerics.** Crank–Nicolson on a uniform radial grid ρ ∈ [0, D + 10], with at least 1,000 points.
   - The condition at the axis is regular (u′ = 0 for m = 0, u = 0 for m > 0). The outer edge is reflecting.
   - The legend says that the edge is a numerical wall placed 10 units past the cone, and that the run is stopped or flagged before the wave reaches it.
   - Steps of 0.01 in s. The norm is printed and must stay 1 to 1e−6.
3. **Drawing.** The inspected slice is drawn as a disc mesh through the version 6 chart (at least 120 rings × 96 segments), coloured by the wave, the way orbitals are drawn:
   - hue = phase arg ψ, on a cyclic colour wheel;
   - brightness or opacity = |ψ|² relative to its current maximum, with near-zero density drawn transparent.

   The cone's rim at that depth stays drawn over it. Nothing else is added to the scene.
4. **Controls** (a "Wave on this level" section, replacing the room controls). A moment slider s from 0 to 30, a Play button, the shape selector, the comparison switch (moved here), and a legend: "One wave function on this level, released at the axis. Colour is its phase; brightness is how likely it is to be found there. Inside the cone the level is ordinary space; outside it is hyperbolic. Watch what happens when the wave crosses the cone."
5. **Readout.** s, the norm, the probability inside the cone and outside it, the mean radius, and a flag when more than 1e−3 of the probability lies within 1 unit of the numerical wall.
6. **Tests.** `py/` gains a standard-library module `slice_wave.py` with the same solver. Tests:
   - the norm is conserved;
   - with the whole grid inside the cone (D at least the grid's reach), m = 0 matches the free 2D packet, |ψ|² ∝ exp(−ρ²/σ(s)²) with σ(s)² = σ² + (s/σ)², to 1e−3;
   - for m = 1 and 2, the norm is conserved and the density at the axis stays 0;
   - the comparison switch with D = 0 equals the hyperbolic solver.

   gen_vectors adds 10 wave snapshots (u at fixed ρ and s for a few D, m and options), and test.html checks the JS solver against them to 1e−6.
7. **Acceptance** (the coordinator checks it in the browser): the default view and the view from above both show the wave as a coloured cloud on the slice; Play runs smoothly; the norm stays 1; the comparison switch changes how the wave spreads; tests pass; there are no console errors.

### Version 7, revised the same day (supersedes items 1, 2 and 4 to 6 of Version 7 where they differ)

Billy: "wait the wavespace is on the outside though right?" Wave functions live only outside the cone, in the hyperbolic space where expressions are. The inside holds facts, which are not waves.

1. **Domain.** At the inspected depth, the wave lives on the region ρ ≥ D only, with the hyperbolic profile f_D. At the cone's surface ρ = D the boundary is reflecting (∂ψ/∂ρ = 0): no wave enters the inside. The numerical outer wall is at ρ = D + 10, also reflecting, and is flagged as before.
2. **What a wave is.** A wave is the expression of a fact. For a placed fact with compatibility c, at the inspected depth (the fact's own depth is used when the fact is selected), its expression's point is (θ_f, ρ = D + Δ(c)). The wave starts as a packet centred there: ψ ∝ exp(−dist²/(2σ²)), with σ = 0.6, measured in the local frame (radial ρ − ρ₀ and tangential f_D(ρ₀)(θ − θ_f)).
   - With no placed fact selected, the default is a packet just outside the surface, at departure 0.6 and θ = 0, labelled "a sample expression".
   - Solve it as a sum of angular modes, m = −M…M with M ≥ 24. Each mode's radial equation is i u_s = −½(u_ρρ + (f′/f)u_ρ − m²u/f²), solved by Crank–Nicolson. Report the share of the initial norm the modes capture, which must be at least 0.999.
   - The m = 0, 1, 2 shape selector is dropped.
3. **Drawing.** An annulus mesh from the cone's rim to the drawn radius of ρ = D + 10, through the version 6 chart, coloured as before (hue = phase, brightness = |ψ|²). The inside of the cone at that depth is left clear, with the facts drawn as before.
4. **Readout.** s; the norm; the mean departure; the share of probability within departure 1, 1 to 3, and beyond 3; and the wall flag.
5. **Tests.**
   - The norm is conserved.
   - The mode sum reproduces the initial packet to 1e−3.
   - With one m = 0 mode and the surface at D → 0 (f = sinh ρ, reflecting at a tiny radius), the result matches the version 7 hyperbolic solver.
   - The flux through the surface stays 0 (reflecting).
   - gen_vectors adds wave snapshots as before.
6. **Comparison switch.** Under the revision it changes nothing, because the inside carries no wave. It is removed from this section, and the banner goes with it.

## Version 7 deviations

Recorded by the builder, 2026-11-08 (agent-written). They apply to Version 7 as revised the same day. The first axis-released build was replaced, not kept beside the revised one. Each item says what the page does where the items are silent or would not work as written, and why.

1. **Grid and boundaries.** The radial grid is cell-centred: 1,000 cells on [D, D + 10], centres at D + (j + ½)h. The operator is in flux form, with zero flux through the cone's surface and through the wall. This is the discrete form of ∂ψ/∂ρ = 0 at both ends. The scheme is exactly unitary in the weighted norm, so the norm holds to about 1e−10 over s = 0 to 30, not merely 1e−6. The reflecting-surface test checks discrete continuity: the first cells gain or lose probability only through their outer face, to 1e−6 relative. An extrapolated slope at the surface is not a usable check, because the starting packet is not flat there.
2. **Modes.** Modes m and −m share one radial solution, because the equation depends on m only through m², so M + 1 radial problems are solved. M = max(24, ⌈5 f_D(ρ₀)/σ⌉), capped at 255: the page's angular transform has 512 points. The packet's angular coefficients come from a midpoint rule on 8,192 points. The represented wave is normalised to 1, and the share of the true packet that the modes hold is reported. It is 1.000000 to six figures in every case tried, including M = 255.
3. **Which expression.**
   - The selector "wave of" offers the sample expression (departure 0.6, θ = 0) and every placed fact that is allowed and has a compatibility c.
   - Choosing a fact sets the inspected depth to the fact's own depth (clamped to [0, 2]). Moving the depth slider returns to the sample, and so does removing a fact.
   - Recorded component means with a `c` map are not offered: item 2 names placed facts.
   - The wave, its moment and the selection are not saved in the state.
4. **A new expression starts again at s = 0.** When H, the depth, the apex or the fact changes, the wave is a new release. This also keeps slider drags cheap.
5. **Moving in s.**
   - Play advances s by 0.05 per animation frame. Each frame runs 5 Crank–Nicolson steps and repaints only the wave's vertex colours and the readout, never the scene. Under JavaScriptCore a frame took 5.3 ms (M = 30), 8.0 ms (M = 77) and 18.4 ms (M = 255).
   - Stepping backward restores from a checkpoint stored every 5 units of s.
   - A single forward jump of the slider computes every step in between. Jumping from 0 straight to 30 took 0.9 s, 2.2 s and 7.8 s in those three cases. This is acceptable for a click, but not instant.
6. **The wall comes early (a finding).** With σ = 0.6 the packet's spread of speeds carries its tail 10 units out quickly. The flag (more than 1e−3 within 1 unit of the wall) first rises at s ≈ 2 for the sample at H = 8, at both default and floor depths, and at s ≈ 1.5 for an expression at departure 2.3. So most of the slider's range 0 to 30 is flagged. The readout says so, and the legend says that what is drawn after the flag is no longer the free wave. Nothing in the spec moves the wall, so it stays at D + 10.
7. **Drawing.**
   - The annulus has 121 rings, uniform in drawn radius from R_c to the drawn radius of D + 10, and 512 segments. Each ring's ψ comes from one inverse FFT of the mode coefficients, after linear interpolation of each mode between radial cells.
   - Hue is a full-saturation HSV wheel of arg ψ. Opacity is √(|ψ|²/max), and zero below 1e−4 of the maximum.
   - The mesh does not write depth and is pushed back by polygon offset, so the cone's rim and every line stays drawn over it.
   - The section's legend is item 4's, adapted to the revision: the wave is released at its expression, lives only outside, and is reflected by the cone. The version 7 sentence "Watch what happens when the wave crosses the cone" is dropped, because under the revision it cannot cross.
8. **Removed.**
   - The room layer, its readout, its legend entries, `layers.room` (an older stored state is merged without it), `room_rings`, `room_layer`, `roomRings`, `roomLayer` and `roomDots`, with their tests and vectors.
   - The comparison switch and its banner (revised item 6): with the room layer and the axis-released wave both gone, nothing is left for the switch to change.
   - The camera buttons stay.
9. **The D → 0 reference.** `slice_wave.axis_wave_hyperbolic` is the version 7 axis-released solver on f = sinh ρ. It is kept only as the reference that revised item 5's D → 0 test compares against; the page does not use it. In that test, the m = 0 mode with D = 10⁻¹² and the packet at departure 0 matches it to 1e−8 at s = 1.5.
10. **Tests and vectors.**
    - `py/test_slice_wave.py` has 7 tests: norm conservation, reflecting surface, mode sum against the packet to 1e−3, norm 1 and its shares, the number of modes, the D → 0 match, and the wall flag.
    - `gen_vectors.py` writes 10 wave snapshots (`waveLevel`), compared in JavaScript to 1e−6: radial values for several m at six grid points, the b_m, the capture, the readout, and ψ at three points.
    - `checks.js` also checks that seeking backward equals stepping forward, and that the drawing's FFT ring equals the mode sum.

## Version 8 (2026-11-08, agent-written): every colour and every motion means something in the ontology

Billy, 2026-11-08: "the colors and waves need to map semantically to how the ontology of the space is defined". Version 7 coloured the wave by its quantum phase, which the ontology gives no meaning: Stipulation 6C.2 sets phases to zero at every recorded slice. Its motion also had no stated meaning. From here, every channel on the page is one row of this table, and nothing is drawn that is not in it.

| Channel | Means | Source |
|---|---|---|
| Position | x how firmly the fact holds (contingent to necessary); y what makes it correct (material to constitutive); z who bears it (one to many) | §0, S1 |
| Inside the cone | facts, as they are, in ordinary space | S9 revised, Definition 11.1 |
| Outside the cone | expressions, each fact read against A, in hyperbolic space | Definition 11.4 |
| Direction around the axis | the mix of firmness and bearer: 0° necessary, 90° many, 180° contingent, −90° one (or Obelisk's poles under that labelling) | Definition 10.4 |
| Departure outward | shortfall from the ideal: compatibility c = e^{−δ} | Definition 11.4, default Δ |
| Ink black | the axiom and its ideal: A, the cone's surface, rings and meridians | S2, S4 |
| Grey | the frame and the walls, which are geometry, not content | — |
| A fact's own colour | which fact it is (identity only), and the same colour for its expression | — |
| Wave colour | compatibility with A at that place, on one perceptual ramp: darkest blue at c = 1 (on the cone's surface, the ideal), through teal and green, to pale yellow as c → 0 | Definition 11.4 |
| Wave opacity | how likely the expression is to stand there, \|ψ\|² relative to its maximum | — |
| Wave phase | not drawn: the ontology gives phase no meaning yet | 6C.2 |
| Wave spreading sideways | the expression's direction, its mix of firmness and bearer, becoming uncertain | Definition 10.4 |
| Wave spreading outward | its accord with A becoming uncertain and, on average, falling | Theorem 11.3(b): the room grows outward |
| Wave meeting the surface | reflected: expressions cannot enter the facts' space | S9 revised |
| Moment s | a moment, in units of the outside's own geometry | §6, §6C |

1. **Wave colour.** Replace hue-from-phase with the compatibility ramp of the table: c = e^{−(ρ − D)} at each mesh vertex, mapped through a fixed perceptual sequential ramp (viridis reversed is acceptable: dark blue at c = 1 to yellow at c = 0). Opacity stays √(|ψ|²/max), zero below 1e−4. Add a small colour bar to the wave legend, labelled "accord with A: 1 (on the cone) … 0 (far out)".
2. **Motion, stated.** The legend of "Wave on this level" reads: "This wave is one fact's expression. It starts where the fact projects to: on the fact's own direction (its firmness and its bearer), out from the cone by how little it accords with A. No law of motion has been ruled (dynamics are a separate object, Billy, S27), so nothing pushes or pulls it. It only spreads through the room the outside geometry gives. Sideways spread means its firmness-and-bearer mix becomes uncertain. Outward spread means its accord with A becomes uncertain, and since the room grows outward, its accord falls on average. The cone's surface turns it back: expressions do not enter the space of facts."
3. **Pole words on the inspected level.** Draw the four direction words at the rim of the inspected slice, just outside the wave annulus's drawn edge: necessary (0°), many (90°), contingent (180°), one (−90°), or Obelisk's global, output, local, input under that labelling. They are drawn in grey and only on the inspected slice.
4. **Readout in the ontology's words.** It shows:
   - the moment;
   - the norm;
   - the mean accord, E[c];
   - the shares by accord band: close to the ideal (c ≥ e^{−1} ≈ 0.37), middling (e^{−3} ≤ c < e^{−1}), far (c < e^{−3});
   - the shares by direction quadrant: necessary–many (0° to 90°), many–contingent, contingent–one, one–necessary (or Obelisk's names);
   - the wall flag.

   Drop "mean departure" and the departure bands, which the accord bands replace.
5. **Python and tests.** `py/slice_wave.py` gains the accord and quadrant shares. Tests: the shares sum to 1; at s = 0 a packet centred at θ = 0 and δ = 0.6 has E[c] ≈ e^{−0.6} to within the packet's spread, and its quadrant shares are symmetric about 0°. The vectors and checks are extended.
6. **Acceptance** (the coordinator checks it in the browser): the wave reads dark blue near the cone and paler outward; no colour on the page lacks a row in the table above; the pole words appear on the inspected level; the tests pass; there are no console errors. Regenerate the single-file copy `../cone-model-page-20261108.html` from the folder in the same way the coordinator built it: the four local scripts inlined in place of their tags, with the provenance comment in `<head>`.

## Version 9 (2026-11-08, agent-written, revised before it was built): level shapes the ontology defines

Also in this version: the Wave facet section's phase plot is removed, because Version 8's table gives phase no meaning. Its eight Born-mass bars stay, since they are probabilities of cells.

Billy, 2026-11-08: "also i'm not so sure the discs necessarily need to be flat https://www.emergentmind.com/visualizations/dandelin-spheres", then, on a plan for a free tilt control: "well the levels are defined by the ontology of the space, obviously". No free tilt. A level is the set of places that are equal in some quantity the ontology defines, and its shape follows from that quantity. Then: "and the ontology is determined downstream of the axiom." So every level is measured from A. The two options below are both measured from A, and they differ only in what counts as distance from it. The flat level counts only the vertical remove from A, material to constitutive. The curved level counts the whole distance from A, including firmness and bearer, whose zero is A's own position (S2: A sits at the centre of x and z). The section legend says exactly this: "Both levels are measured from the axiom. The flat one counts only how far down from A a place is; the curved one counts how far from A it is altogether." This version draws the two such quantities the model already has, side by side, so Billy can judge them by eye.

1. **Level shape selector** (a new section, "Level", between Cone and Facts). The level's depth on the axis is the existing inspected depth D₀.
   - **"Equal standing between material and constitutive (equal y)".** This is the level as built so far. y is its own axis (S1), so the level is flat: the plane of constant y. Inside the cone it is a disc of radius D₀. Default.
   - **"Equal distance from the axiom A".** The places as far from A as the inside's ordinary metric puts the axis point at depth D₀. This is the sphere about A of radius D₀. Inside the cone it is a cap that bulges away from A, curved down at the axis and up at the rim. It meets the 45° cone along the circle at depth D₀/√2, of radius D₀/√2. It is drawn as an ink-rimmed light-grey cap.

     Outside the cone the distance from A runs through the hyperbolic room. Version 9 draws the cap inside the cone only, and the legend says so.
   - **"Equal light-time from A (the light-cone reading)".** Read the 45° cone as A's light cone (Billy, 2026-11-08: "and consider the cosmic light cone"), so depth is time-like and the cone's surface is the fastest reach of A. The places at equal light-time τ from A are the hyperboloid D² − ρ² = τ², with τ = D₀ on the axis. Inside the cone it is a bowl that curves up toward the cone's surface and approaches it without ever meeting it. Draw it in the light-grey fill with an ink rim where it is clipped at the floor, and drop no other line. The legend says: "Under this reading each level is itself a hyperbolic plane (the hyperboloid model), so the inside's levels would not be ordinary space. It is shown for comparison against Billy's ruling that the inside is ordinary."
   The facts table's "on this level" column is √(D² − ρ²) − D₀ for facts inside the cone (D ≥ ρ).
2. **True proportions.** A Space checkbox "true proportions (45°)", off by default, scales the scene's vertical axis by 0.45 so the cone is drawn at its true 45° and the cap draws as part of a round sphere. The legend says the default view stretches the height for legibility.
3. **Facts on the level.** Under each option, the Facts table gains a column "on this level": the fact's value of the defining quantity minus the level's, in model units. That is y − y₀ for the first option, and |fact − A| − D₀ in the inside's ordinary metric for the second. Facts within 0.02 of the level carry a small ink tick.
4. **The wave.** The wave of "Wave on this level" stays on the flat level. When the second option is chosen, its section says "the wave is solved on the flat level only".
5. **Semantic table rows** (added to Version 8's table):
   - Flat level: equal standing between material and constitutive.
   - Curved cap: equal distance from the axiom, inside the cone.
   - Grey fill: the level's part inside the cone.
   - Tick: a fact on this level.
6. **Dandelin.** The page Billy linked inscribes spheres that touch the cone. In the ordinary inside, that construction holds exactly, since the cone is a true 45° Euclidean cone. A sphere touching the cone along the circle at depth D has its centre on the axis at depth 2D and radius D√2, and has no definition in the ontology yet. It is not drawn. If Billy's level is that sphere, it can be added as a third option once the quantity it holds equal is named.
7. **Python and tests.** `py/cone_model.py` gains `level_value(fact, kind, apex, H)` and `cap_rim(D0)`. Tests:
   - the rim is at depth D₀/√2 with radius D₀/√2;
   - every sampled cap point is at distance D₀ from A;
   - the flat option is unchanged;
   - every sampled hyperboloid point has D² − ρ² = D₀², and it never meets the cone above the floor;
   - the column values are right for test facts.

   Vectors and checks are extended. The single-file copy is regenerated.
8. **Acceptance** (the coordinator checks it in the browser):
   - with true proportions on, the second option shows a round cap from the cone's surface bulging away from A, and the first shows the flat disc;
   - the "on this level" column changes with the option;
   - the tests pass, and there are no console errors.

## Version 8 deviations

Recorded by the builder, 2026-11-08 (agent-written). Each item says what the page does where the Version 8 items are silent or would not work as written, and why. Items 6 and 7 are the colour audit item 6 asks for.

1. **The ramp.** Item 1 allows viridis reversed, and that is what the wave uses: nine viridis stops with linear blending between them. Accord c = 1, on the cone's surface, maps to viridis 0, rgb(68, 1, 84). That is viridis' darkest colour, a blue-violet rather than a pure dark blue. Teal (rgb(38, 130, 142)) is at c = 0.5, green follows, and yellow rgb(253, 231, 37) is at c = 0. Each vertex is coloured by the accord of its ring, c = e^{−(ρ − D)}. Opacity stays √(|ψ|²/max), zero below 1e−4. The colour bar under the legend uses the same nine stops.
2. **The quadrant shares.** For every radial cell, ψ is evaluated on the 512 directions the drawing uses, by one inverse FFT. The four directions on quadrant borders give half to each side. The shares therefore sum exactly to the norm. They are the 512-direction sum, not a closed-form integral, and Python (`slice_wave.quadrant_shares`, with the same FFT) and JavaScript agree to 1e−6. Quadrants are in the apex chart: 0° to 90° necessary–many, 90° to 180° many–contingent, 180° to −90° contingent–one, −90° to 0° one–necessary, with Obelisk's names under that labelling. Under JavaScriptCore this costs about 7 to 10 ms per readout, and a Play frame takes 9.7 ms (M = 30) to 25.6 ms (M = 255).
3. **Accord bands at the borders.** "Close" is c ≥ e^{−1}, that is departure ≤ 1. "Middling" is 1 < departure ≤ 3, and "far" is departure > 3. No cell centre lies exactly on a border with this grid.
4. **E[c] at the start.** For the test packet at θ = 0, departure 0.6, D = 2.4, E[c] at s = 0 is 0.491 against e^{−0.6} = 0.549. The packet's radial spread, the room growing outward and the reflection at the surface account for the gap. The test allows 0.15, inside "within the packet's spread" (e^{−1.2} to 1).
5. **Pole words.** They are labels of the drawing, entered at the chart stage like the axis words. They sit at drawn radius r + 0.05 (at most 1.08), where r is the annulus's drawn edge, at chart angles 0°, 90°, 180° and −90°, in grey #767676. They are drawn only with the wave, on the inspected slice.
6. **Colour audit: fixed.** Before this version, three marks in the scene had no row:
   - the cube frame was drawn in ink;
   - the axis-end words were in ink;
   - the cell diameters were in ink.

   Ink's row is the axiom and its ideal, and these are geometry. Now:
   - the frame and the cell diameters are grey #8c8c8c;
   - the axis words are grey #767676;
   - their legend swatches match;
   - the version 7 hue-wheel swatch is replaced by the accord ramp.

   Every scene colour now has a row:
   - ink #111111: A, cone rings, meridians, the inspected ring, and the dashed axis (read as part of the cone);
   - grey #8c8c8c and faint #b4b4b4: frame, cell diameters, ideal boundary, original-origin arcs, split ring;
   - grey #767676: axis and pole words;
   - each fact's own colour: crosshairs, drop lines, labels, "!", boundary bars, shells, expression diamonds and their projection lines;
   - the accord ramp: the wave.
7. **Colour audit: reported, not changed.** These panel colours have no row in the table. They are interface, not marks of the space:
   - the panel's text and controls in ink #111 and grey #5a5a5a;
   - the readout background #f7f7f7;
   - the rules #e2e2e2;
   - the cell-mass bars in the Cells and Wave facet sections, drawn in ink;
   - the count plot's line and axes in ink (now the outside room against departure);
   - the Wave facet's phase plot: ink ticks on a faint circle.

   The phase plot draws phases of the wave facet's cell amplitudes (§6C). That is a different object from the wave on the level, but it is a drawn phase, and the table's phase row says "not drawn". It is kept, because §7 of this spec requires it and Version 8 does not withdraw it. Billy or the coordinator should decide whether the table gets a row for panel graphics, and whether the wave facet's phase plot stays.
8. **Readout.** It keeps the angular-mode line (M and the share of the packet the modes hold), which is numerics. It drops "mean departure" and the departure bands, as item 4 says.
9. **Single-file copy.** `../cone-model-page-20261108.html` is regenerated from `index.html`:
   - the provenance comment goes right after `<head>`;
   - each of the four local script tags is replaced by `<script>`, a line `/* inlined from NAME */`, the file's text with `</script` escaped as `<\/script` (none occurs), and `</script>`.

   A check confirmed that each inlined block equals its source file, and that the markup differs from `index.html` only by the provenance line.

## Version 9 deviations

Recorded by the builder, 2026-11-08 (agent-written). Each item says what the page does where the Version 9 items are silent or would not work as written, and why.

1. **Where this list sits.** The Version 9 section was placed in this file before "Version 8 deviations". This list is appended at the end, after it.
2. **The column's units and reach.** "On this level" is in page units (y − y₀) for the flat level and in curvature units for the two curved levels. For the curved levels it is shown only for facts on or inside the cone, where the inside's ordinary metric applies. Elsewhere (outside the cone, beyond the boundary, above the ceiling) it reads "–". Item 3 names the cap's metric as the inside's; item 1 names the inside for the light-time column; neither defines a value outside.
3. **Light-time on the cone itself.** √(D² − ρ²) is computed as √((D − ρ)(D + ρ)). For a fact exactly on the cone, D − ρ is about 10⁻¹⁶ and the root magnifies it, so the value there is good only to about 10⁻⁷. The level checks compare this kind to 10⁻⁶ absolute, and the other kinds to the usual 10⁻⁹ relative.
4. **Ticks.** A placed fact with |on this level| < 0.02 (in the column's units) gets a small ink "✓" beside its label in the scene and in the table. Facts past the boundary get none. Recorded means get none, because item 3 names the Facts table.
5. **Grey fill on the flat level too.** Version 9's new row "Grey fill: the level's part inside the cone" applies to every option, so the flat level is drawn as a light-grey disc of drawn radius R_c inside the cone, while the wave stays outside. This supersedes Version 7 (revised) item 3's "the inside of the cone is left clear". The fill is light grey #cfcfcf at opacity 0.45, with no depth writing, behind the lines. The flat level's rim is the inspected ring already drawn. The cap's rim (its circle on the cone) and the bowl's rim (its cut at the floor) are in ink. Nothing is drawn at depth 0.
6. **Surfaces.**
   - The cap and the bowl are swept from 41 points of their (D, ρ) profile around the axis at 97 angles.
   - Each point is placed at page depth 2D/H and drawn radius chartRadius(ρ), which is 0.9ρ/H inside the cone: the version 6 chart, to scale inside.
   - With true proportions, one unit of D and one of ρ draw the same length, so the cap is round and the cone is at 45°.
   - At D₀ = 0 the bowl coincides with the cone's surface.
7. **True proportions.** This is `opts.yScale` in `ConeModel.pipeline`, the one coordinate pipeline. The scene's toScene passes it for every mark, labels included, so nothing is placed outside the pipeline. It is saved in the state with the level shape. The schema stays version 3, and an older stored state gets both through the defaults.
8. **The wave note.** "The wave is solved on the flat level only" shows under both curved options, not only the second: the wave is on the flat level in both cases.
9. **Removed.** The Wave facet's phase plot (its canvas and drawing code). The Born-mass bars stay.
10. **Code and tests.**
    - Python gains `LEVEL_KINDS`, `LEVEL_TICK`, `level_offset`, `cap_points` and `hyperboloid_points` beside the `level_value` and `cap_rim` of item 7, plus 5 tests (class `Levels9`).
    - `gen_vectors.py` writes 24 level vectors (`levels`).
    - `checks.js` checks those, the cap and bowl profiles and their drawn positions, and that true proportions scale only the scene's vertical.

## Version 10 (2026-11-08, agent-written): play with "depth like time" against "depth like plain distance"

Billy, asked whether depth inside the cone behaves like time, which is Premise L of FORMAL-MODEL §12: "idk. i need to see and play with the model to be able to answer". This version puts the two readings, and the proof's four steps, in his hands. Nothing here rules either reading.

1. **A "Depth reads as" switch**, at the top of the Level section: "like time (light cone)" or "like plain distance". It sets which curved level the Level section offers. Under time, the curved level is equal light-time from A, the bowl. Under plain distance, it is equal distance from A, the cap. The flat level stays under both. Default: plain distance, the model as ruled so far. Legend: "Two ways to read depth inside the cone. Both keep the inside ordinary (flat). They differ in whether going down behaves like time passing or like distance. Your hypothesis (reality shares an asymptotic surface with the ordinal space) is a theorem under the first and false under the second (FORMAL-MODEL §12)."
2. **A family of levels.** A checkbox "show a family of levels", on by default in this section, draws six levels of the chosen kind at once. The levels sit at the inspected depth × k/6, k = 1…6, in light-grey fill of falling opacity, with ink rims where they meet the cone or the floor. Under time the bowls nest and crowd toward the cone without touching it. Under plain distance each cap meets the cone along its own circle.
3. **Walk along a level.** A slider "walk outward along this level", from 0 to 1, moves a small ink marker from the level's lowest point on the axis out along the direction "necessary" (θ = 0). The readout shows:
   - how far the marker is from A in the reading's own measure;
   - its gap to the cone: D − ρ, in the inside's units;
   - a line, "never zero" or "reaches zero at the rim".

   Under time the slider maps to rapidity η from 0 to 8, the gap τe^{−η} shrinks toward 0 and never reaches it, and the marker is clipped where the level leaves the drawn floor, with a note. Under plain distance the gap reaches 0 at the cap's rim.
4. **An "order only" view** (a checkbox in the Level section, available under time only; under plain distance it is disabled, with the note "plain distance has no order of what can reach what, so there is no order-only picture"). It redraws the inside of the cone in Penrose's compactified coordinates, which keep only the order. For a point (D, ρ, θ), with u = D − ρ, v = D + ρ, U = arctan u and V = arctan v, the drawn depth is d′ = (2/π)(U + V) and the drawn radius is r′ = (V − U)/π, at the same direction θ.
   - The cone becomes the straight line U = 0, drawn to its end, the circle at V = π/2.
   - The family of bowls all run to that same circle.
   - The cube frame, the outside wave and the facts are hidden in this view, and a banner reads "Order-only view: sizes are gone, only what can reach what is kept. Every level ends on the cone's circle at infinity (FORMAL-MODEL Theorem 12.3)."
5. **Semantic rows** (added to the Version 8 table):
   - Bowl: equal light-time from A, the time reading.
   - Cap: equal distance from A, the plain reading.
   - Family of levels: the same quantity at six values.
   - Marker: a place on the level, walked outward.
   - Order-only view: the space with sizes removed and only what-reaches-what kept.
   - Circle at infinity: where every level ends in that view.
6. **Python and tests.** `py/cone_model.py` gains:
   - `compactify(D, rho)` returning (d′, r′);
   - `walk(kind, D0, s)` returning the marker point and gap;
   - `level_family(kind, D0, n)`.

   Tests:
   - under time the gap is positive and decreasing along the walk, and below 1e−3 at s = 1;
   - under plain distance the gap reaches 0 at s = 1;
   - compactified bowl points approach the compactified cone end as η grows, for several D₀;
   - the compactified cone is a straight line.

   They agree with `py/test_asymptote.py`. Vectors and checks are extended, and the single-file copy is regenerated.
7. **Acceptance** (the coordinator checks it in the browser):
   - switching the reading changes the curved level and the family between bowls and caps;
   - the walk's gap readout behaves as in item 3;
   - the order-only view shows the bowls running into the cone's end circle;
   - the tests pass, and there are no console errors;
   - it works at 700 px.

## Version 10 deviations

Recorded by the builder, 2026-11-08 (agent-written). Each item says what the page does where the Version 10 items are silent or would not work as written, and why.

1. **The reading and the level kind are kept together.** The level selector offers the flat level and the reading's curved level. That is the cap ("sphere") under plain distance and the bowl ("light") under time. Choosing a curved level, or a stored state that has one, sets the reading to match. Switching the reading turns the curved level into the other reading's, and resets the walk to 0. The reading, the family checkbox and the order-only checkbox are saved in the state (schema still version 3, with defaults through the merge). The walk position is not saved.
2. **The walk on the flat level.** Item 3 names the curved levels. On the flat level the marker walks the disc from the axis to its rim on the cone: the gap is D₀(1 − s), "reaches zero at the rim".
3. **"How far from A, in the reading's own measure."** On a level that measure is the same at every point by definition: D₀ in light-time, in distance from A, or in depth. The readout says so. It adds how far the marker has walked along the level in that level's own metric: τη on the bowl (Theorem 12.2(c)), D₀φ on the cap, ρ on the flat disc. Under time it also gives the rapidity η.
4. **"Below 1e−3 at s = 1."** Under time the gap at s = 1 is D₀e^{−8} = 3.4 × 10⁻⁴ D₀. That is below 10⁻³ for D₀ < 2.98, and the default D₀ = 2.4 gives 8.1 × 10⁻⁴. The Python test checks gap/D₀ < 10⁻³ for D₀ from 0.3 to 20, and gap < 10⁻³ at the default.
5. **The marker is hidden past the floor.** Under time, in the ordinary view, the marker is hidden once 2D/H > 2, with a line in the readout. At the defaults (H = 8, D₀ = 2.4) that happens from η ≈ 1.87, about a quarter of the way along the slider, so most of the walk is shown only by the readout. In the order-only view the whole walk is drawn, running into the end circle.
6. **The order-only view.**
   - Each point is drawn at page depth d′ and drawn radius r′ about the apex, through the pipeline.
   - The cone is drawn as nine compactified rings and twelve straight meridians from A to the end circle (d′ = 1, r′ = ½). The end circle is a heavier ink band labelled "circle at infinity", and the axis is a dashed line to d′ = 2.
   - Bowls are drawn to rapidity 12 from exact null coordinates and need no rim of their own. Flat discs are compactified point by point.
   - Hidden: the cube frame with its words, the walls, the original-origin arcs, the cells, the facts, the record, the wave and its pole words. Item 4 names the frame, the wave and the facts. The rest would be drawn at positions that mean nothing in this picture.
   - True proportions still scale the vertical in this view.
7. **Family opacity.** "Falling opacity" runs from 0.42 for the shallowest level (k = 1) to 0.17 for the inspected one (k = 6), with an ink rim on each curved level. With the family off, the single level has opacity 0.45 as in version 9.
8. **Smoothness.** The walk slider moves only the marker (`ConeScene.setMarker`) and updates the readout; it does not rebuild the scene. A Version 9 slip is fixed: the level controls' refresh had been pasted into the wave's Play loop three times, and it now runs once per panel refresh.
9. **Code and tests.**
   - Python also gains `compactify_null` (exact for the bowl), `READINGS` and `WALK_ETA_MAX` beside the `compactify`, `walk` and `level_family` of item 6, plus 5 tests (class `Reading10`). They use test_asymptote's forms: gap τe^{−η} and gap × (D + ρ) = τ².
   - `py/test_asymptote.py` is unchanged and passes.
   - `gen_vectors.py` adds 110 vectors under `reading`: 72 walks, 32 order-only points and 6 families.
   - `checks.js` checks those, plus a check that in the order-only view the cone is straight and the bowls end on its circle.
