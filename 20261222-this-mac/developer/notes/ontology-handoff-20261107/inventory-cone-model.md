> Superseded for the current model (added 2026-11-08): this inventory describes version 2 of 2026-11-07. The folder has since been rebuilt through version 10 by the Three-axis session; see `HANDOFF-CAPSULE-20261107.md` §10 and `../cone-model/model/SPEC.md`.

# Inventory: /Users/wrm/Developer/billy/notes/cone-model/ (read-only, 2026-11-07)

## 1. File table (bytes)
- README.md 5118: index of the folder; still describes the legacy page and its old URL.
- FORMAL-MODEL.md 44408: v2 definitions, theorems, proofs, tagged S/M/E/I.
- cone-model-figure.svg 27584: static figure (elevation, three slices, count law).
- model/SPEC.md 16751: rebuild spec plus 9 deviations. model/index.html 18135: markup, styles, 7 collapsible sections. model/model.js 12980: pure math (complex arithmetic, hypDist, toChart/fromChart, chartStretch, pipeline, ringModel, meridianModel, shellRuns, componentCellMasses, factCellMasses, driftApex, walkUnitary, wavePredict, hammingLaw). model/scene.js 12568: three.js layers, every position via ConeModel.pipeline; orbit camera, labels. model/ui.js 20341: one commit/refresh path, readouts, bar charts, phase ticks, count plot, import/export, Play, facts form. model/state.js 2263: schema v1 defaults, localStorage under one key, merge, clear. model/test.html 6428: loads model.js and tests/vectors.json, runs every vector at tolerance 1e-9. model/tests/gen_vectors.py 5295 (seeded, stdlib, no fitting); model/tests/vectors.json 62003.
- py/cone_model.py 9157: hyperbolic geometry, count laws, verdict, H3 cone reach, octant masses, series transitions, simplex projection, estimate_P, stationary. py/wave_facet.py 6085: axis_unitary, walk_unitary, born, predict, hamming_distribution, classical_P, fit. py/test_cone_model.py 5932 (16 tests); py/test_wave_facet.py 4353 (8 tests); py/evaluate_operator.py 3127 (held-out operator evaluation); py/EVALUATION-20261107.md 2189.
- ml_pipeline/: PIPELINE.md 13678, RESULTS-20261107.md 3501, 01_eda.py, 02_prep.py, 03_model.py, 04_eval.py (plain scripts, no marimo), guard.py 22487 (plugin copy: split, single-use final_test, profile), canary.py, .guard_state.json, data_profile.json, transitions_raw.csv, split_{train,val,holdout}.pkl, baselines_val.json, best_model.json, runs_log.csv, validation_summary.json, errors_val.json, holdout_result.json, figures/ (11 PNGs).
- legacy/model-v1.html 39630: the first page, unchanged (three.js 0.152.2; Markov-operator fitting, 2σ shells, Euclidean comparison, localStorage). examples/blm-2020-06.json (layout, v2) and blm-density.json (density series, v3, 7 facts, 9 slices 2013 to 2025): import fixtures copied from the playground.
- Not in folder: research reports A to H (scratchpad `cone-research`), rulings file `../ontology-cube/RULINGS-cone-20261107.md` (exists).

## 2. FORMAL-MODEL.md claims by tag
Stipulated: S1 clean axes; S2 apex c=(1/2,1,1/2) (y=1 now follows from 6B.1; "centre" in x and z is pure ruling); S3 x(A)<1; S4 surface is ideal locus; S5 width is a count N(d); S6 each slice is H2 curvature -1, straight cone ("Hyperbolic, cone"); S7 depth flat, H2 x R (Billy declined to rule: "we'll let the formally proven work do the talking"); Premise 5.1 (Kelsen frame, b>=2 fillings; E for truth); Stipulation 6C.2 (masses are real amplitudes sqrt q, phases zero).
Mathematical: Lemma 1 (distinct facts share a point), Lemma 2 (consequence is not a coordinate), Cor 2.1, 2.2 (§2); Facts 3.1 to 3.5, Remark 3.6 (§3); Thm 3A.1 chart fixed up to isometry, Cons 3A.2, Caution 3A.3 (§3A); Thm 4.2 N(d)=2π(cosh κd −1), rate κ; 4.3 Euclidean rate 0; Cor 4.4 horn vs cone; Thm 4.5 no saturation; Cor 4.6 corners ideal (§4); Thm 4A.1 geodesic cone in H3 has bounded reach; Cor 4A.2 H3 excluded; Rem 4A.3, 4A.4; Thm 4A.5, Cons 4A.6 (§4A); Thm 4B.2, 4B.3, Cor 4B.4 (§4B); Thm 4C.1 ball volume, rate (n−1)κ, Cons 4C.2, Rem 4C.3, 4C.4 (§4C); Thm 5.2 tree growth λ>=log b, Rem 5.3, Thm 5.4 (a to d cited: Morse–Hedlund, Cyr–Kra), Caution 5.6, Thm 5.7 Heaps (conditional) (§5); Def 6.1, Thm 6.3 slope invariant under isometry (§6); Thm 6A.1, 6A.2, Caution 6A.4 (§6A); imported from playground pass 2: Thm 6B.1 (y(A)=1), Items 6B.2 to 6B.4, 6B.6 (§6B); Def 6C.1, 6C.3, Thm 6C.4 unitarity, 6C.5 Hamming law and perfect transfer, 6C.6 re-measurement erases interference, Comparison 6C.8 (§6C).
Empirical: Caution 5.8 (Heaps measured in time, not depth); Claim 6.2 (x(A_t) non-decreasing; not proved); Items 6B.5, 6B.7; §6C result (no candidate beats stay-put); E1 to E7 (§7: Kelsen-level counts ~factor 100 per level, R² 0.93; Church factor 40, R² 0.95; Horton ~4.5; lower legal level grows faster; US Code ratios; no depth profile of types in the literature; only the US Code tree could test horn vs cone and power is low).
Interpretation: 4.7, 5.5, 6A.3, 6A.5, 6C.7, "neural" remark. 6A (Platonic Representation Hypothesis) is explicitly geometry only, not truth.

## 3. The pipeline
- Approved: Gate A (prediction contract), Billy 2026-11-07: "yes, and then skull fuck the guard. and use opus 5.5 medium subagents to the extent you can for most work. or even sonnet 5.5 medium where ok. killing my usage rn".
- Overridden: Gate B and Gate C, "user approved skipping", reason quoted from the same words ("skull fuck the guard"). The "Gate B: todo", "Gate C: todo" and "Gate D: todo" lines remain. The first fit was denied by a hook because the override line read as negated; Billy reworded it ("recorded, not bypassed"). Step 15 not requested. marimo not installed, so scripts replace notebooks. Canary skipped (classification only).
- Task: predict a fact's next 8-octant mass vector from its current one. 40 transitions, 7 facts, 9 slices; gaps 0.25 to 2.41 years. Metric: squared error summed over 8 masses, ratio to stay-put; secondary total variation.
- Split: chronological by guard.split (ignores group column). Train 24 (to 2021-01-01), validation 8, holdout 8 (2023-01-01 to 2025-01-01). Cuts fall inside the 2021 and 2023 slices, so slices are shared.
- Baselines (validation): identity 0.01775 (TV 0.0854); uniform 0.4000 (22.5x, TV 0.644).
- Candidates, validation ratio to identity, untuned then tuned: wave facet s=1 2.04 then 2.03; classical per-axis chain 2.21 then 2.21; pooled 8x8 operator (56 params) 1.35 then 1.34; wave facet with s = gap years 3.34 then 2.74. Tuning was only restarts and iterations, picked on the same 8 validation rows. Tuned TV: pooled 0.128, wave 0.176, classical 0.174, wave-gap 0.177.
- Chosen before holdout: pooled operator (best_model.json). Holdout, one touch (guard shows 1 touch): 8-mass error 0.03738 vs stay-put 0.02343, ratio 1.60; TV 0.156 vs 0.088; guard probe metric q1_7 0.00500 vs 0.00480. Worse on 7 of 8 rows, tied on Juneteenth.
- Error analysis: operator learned the large 2018 to 2021 moves and applied them to quiet later slices (Defund the police 2021: 0.0249 vs 0.0013).
- Limits stated: 40 rows, 8 and 8 test rows, tuning on validation, coordinates are rule-based estimates, interference erased between slices (6C.6), canary skipped, a second holdout score needs a new test strategy Billy agrees to. Earlier py/EVALUATION: in-sample 2.10 vs identity 3.04; out of sample no better than identity (ratios 1.03, 0.99, 3.18, 1.16, 1.33, 1.41, k=3..8); superseded by RESULTS.

## 4. The page (model/index.html, rebuilt to SPEC.md)
- Sections in order: Space; Cone; Facts; Record; Cells; Wave facet; Save and load. Each collapsible with a plain legend and a "where this is proved" line. Fixed header states what is modelled; six axis words always shown.
- Draws: cube frame, ideal boundary circle, apex "A" and dashed axis, 9 cone rings and 12 meridians (drawn radius tanh(κd/2)), heavier inspected ring (filled band), faint original-origin arcs, facts as crosshairs (filled inside, hollow outside or above ceiling, bar on boundary if beyond) with drop lines, record components as mean crosshairs (opacity = weight) with one 1σ shell, cell diameters and split ring. Side panel: fact table, eight-bar cell masses (recorded now and next), wave Born masses and phase ticks, log N(d) plot with rate λ=κ.
- Refuses to draw: any fitted operator or trace (banner cites the null result); 2σ shells, floor marginals, Euclidean or three-coordinate comparisons (crowding; documented elsewhere); interpolation between slices (Play dwells 1.2 s); lighting or shading; anything outside the disc as a position. Files without "range":[-1,1] are refused with a convert-from-[0,1] button.
- State: {v:1, kappa 4, apex, depth 0.6, dSplit 1.0, layers, facts, record, t, sel, drift, wave:{params,s,cell}}, localStorage key coneModel.state.v1, discarded if v mismatches; Reset button.
- Imports: this page's state, playground layout (points and segments become facts; other objects listed as skipped), density series. Export JSON plus download.
- Tests: test.html runs 250 vectors from gen_vectors.py (distances, circles, count law, verdicts with moved apex, cell masses, wave, Hamming). I did not open the page in a browser, so 250/250 is the SPEC's claim, not mine.

## 5. Observed
- `python3 -E -s -m unittest test_cone_model`: "................ / Ran 16 tests in 5.059s / OK"
- `python3 -E -s -m unittest test_wave_facet`: "........ / Ran 8 tests in 0.011s / OK"
- curl model/index.html: 200. curl model/test.html: 200.
- Not run: test.html contents, any fitting script.

## 6. Open problems, deviations, unverified (as the files list them)
- Panel list (§8): (1) Premise 5.1, especially "fillings of distinct frames are distinct" (shared children; fine if bounded per node, fails if sharing grows with depth); (2) S5 identity criterion, type vs token; (3) why "straight" means geodesic (answer: Thm 4B.2); (4) Lemma 1 witness assumes x(A′)=x(A); (5) level-to-depth map for E1, E2 is by hand; (6) Thm 6B.1 premises read second-hand (Nagel, Sommerhoff, Powers); (7) Thm 3A.1 declares the chart by the metric, the opposite direction is possible.
- Unverified: Kelsen "frame the lower act fills" wording awaits a page check; Christandl et al. citation and ICML venue "from memory"; Claim 6.2 unproved; E1 mixes stocks and flows; Heaps across depth not measured; reports A to H not in repo.
- SPEC Deviations 1 to 9 (all accepted by coordinator): spread factor corrected to |g′(m)|; cube frame and axis words enter the pipeline at chart stage; components past the boundary drawn as bars; apex pulled in to |c|=0.98 when drift target is past the boundary; above-ceiling drawn hollow; wave label wording; extra controls; inspected ring is a band; three.js deprecation warning.
- Pipeline: Gates B, C, D unsatisfied or overridden; slices shared across splits; holdout spent (second touch needs Billy's agreement).
- Cell masses on the page use an approximate spread transform (stated in legend).

## 7. Contradictions and stale spots
- FORMAL-MODEL Fact 3.5 and Cor 4.6 make the open unit square the model of H2 (sides and corners ideal). SPEC §2 and the page draw a disc inscribed in the square and call points with x²+z²>=1 "beyond". So square positions off the disc (for example (0.8,0.8)) are legal under 3.5 and unplaceable on the page. blm-density.json has such means at 2013. Deviations 3 and 4 patch this; no document reconciles the two pictures.
- README legacy paragraph says open `http://localhost:8932/model.html`; the file is now `legacy/model-v1.html`. I did not curl that URL.
- Contract says "grouped by fact", PIPELINE step 6 admits guard ignored the group column.
- test_wave_facet.py docstring says least-squares recovery and held-out comparison "are held back until Billy rules"; they have since run (no recovery test exists in that file). Its test names use old numbering (6C_3, 6C_4) that does not match theorem numbers 6C.5, 6C.6.
- Holdout ratio 1.60 on 8 masses but only 1.04 on the guard's probe metric q1_7; the guard's own pass/fail rests on the weaker metric.
- Thm 3A.1 proof is a sketch ("do not act coordinate-wise except reflections and identity"); stated as [M + definition].

## 8. For a new agent
1. Read ~/Developer/AGENTS.md, then billy/AGENTS.md, then ../ontology-cube/RULINGS-cone-20261107.md (Billy's words). Nothing here is committed; everything is agent-written 2026-11-07.
2. Source of truth order: rulings, FORMAL-MODEL.md, SPEC.md (page), py/ (reference code). The page's model.js is a port checked against vectors from py/; change py first, regenerate vectors with `python3 -E -s model/tests/gen_vectors.py`, then model.js.
3. Serve with the `cone-model` launch config (port 8932, root notes/cone-model); pages live under /model/.
4. Do not rerun 02_prep.py (it re-freezes the split and resets the touch counter) or any fitting script; a hook blocks fitting. The holdout is spent. Scripts need the boyd-jeff venv (pandas) for the pipeline; py/ is stdlib only.
5. The honest state: the geometry and count laws are proved; the dynamics are unsupported by data. Do not present the pooled operator or wave facet as predictive.
6. Next useful work: reconcile square vs disc (§7), a depth-profile test on the US Code tree (E7, low power), a phase-bearing record for the wave facet, a new test strategy if a second holdout is wanted.
