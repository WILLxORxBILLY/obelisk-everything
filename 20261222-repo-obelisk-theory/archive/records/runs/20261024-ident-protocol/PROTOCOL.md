# Frozen protocol: can the drawing be read off a lone cell's motion, and through how much blur? (tracker #27)

```text
owner: quintus-prime (worker session, worktree ident-protocol-ed677a, branch claude/ident-protocol-ed677a)
reviewer: starscream          tracker: #27          base: main 183ff62 (v1, v2: 5fe2714)
status: PROTOCOL, frozen before any run. Nothing here has been run beyond the timing and validation
  measurements of §12 (no decision was formed on any noisy record of the run's starts).
  Nothing is adopted. The run is gated on the flow test (§10) and capped at two hours (§9).
version: 4 (2026-10-25), the route arm's stopping rule lengthened after the stopped run #29 (§16); v3 was
  a re-pin to the package after the #28 numerics fix (§15); v2 was reviewed by starscream (review.md;
  errata in §14); the v4 change is reviewed in review-v4.md. Any change after the run starts is a new version with a dated
  reason (§8.5).
pending: version 5 (2026-10-27, tracker #39), a re-pin after the #34 housekeeping with gate rule G5 (§17),
  PREPARED and NOT IN FORCE until Will's word is recorded; v4 governs until then.
```

## 0. Authority

**The law.** Will, 2026-10-24, W-030 (`theory/APPROVALS.jsonl` on main 5fe2714), verbatim **"okay agreed"**, to *"Do we adopt 'each cell moves to shrink its drawn region fastest' as our own declared rule for test worlds?"*. The recorded scope, quoted:

> Adopts the law ONLY as a declared synthetic law for driving test worlds and experiments: it is labelled ours and is not a claim about real systems; it says nothing about H1 (the surface as an asymptotic limit stays as written; the law's finite-time landing is a property of the law); the speed law (gradient, or gradient scaled by departure) and whether activation enters at all stay explicit declared choices, activation off unless Will says otherwise (standing fact: activation's relation to shape unspecified). The drawing rule stays unselected (D6, #8); the tent is the default selection for testing only (Will: 'tent as well', then 'Idk').

**The measurement.** Will, 2026-10-24, to the identifiability scope's first question (*"Do you want that measured (at most two hours of computer time), or is the arithmetic enough for now?"*, SCOPE §6): **"yes i want that measured"** (relayed in brief.md; to be recorded by the lead). The two hours bound this run (§9).

**Not answered** (SCOPE §6 questions 2–5): the blur Will would accept, whether speed may be used, activation as speed, neighbouring cells. Hence: the whole blur sweep is reported with no blur privileged; the clocked and the clock-free versions are both reported with neither privileged; activation stays off; lone cells only (§11).

## 1. The question

**In Will's plain words:** *If cells in our made-up test worlds really move the way that shrinks their drawn region fastest, and we watch one cell at a time with its position blurred by a stated amount, how often would someone who does not know whether the tent, the sector or the sweep is in force guess wrong, and how many looks at moving cells would bring the wrong guesses under one in twenty?*

**Formally** (SCOPE §1, tier P only). A lone cell starts at a place drawn from a declared distribution identical for every drawing X ∈ {tent, sector, sweep}, moves under the declared law with X (§2), and is recorded at t = 0, 0.25, …, 1.25 (five windows). Every recorded place is blurred by independent Gaussian noise σ per coordinate (§3.3). A declared decision rule (§5) sees only the blurred records and returns X̂. Estimands:

- **E1.** The three-way error P(X̂ ≠ X), averaged over the three drawings and the declared start distribution, as a function of σ, the number of windows n ∈ {1, …, 5} used from one world, the decision arm (clock, clock-free, speed-law-mismatched, landing-height-only) and the start stratum.
- **E2.** The smallest n at which E1 ≤ 5%: n_world ∈ {1, …, 5} or "> 5" (consecutive windows of one world), and k_look ∈ {1, 2, 4, 8, 16, 32, 64, 100} or "> 100" (independent looks at the same start, grid stratum, window 0).
- **E3.** The confusion matrix (true × decided) and the three two-way errors (tent–sector, tent–sweep, sector–sweep: the same scores restricted to two hypotheses).

**The answer in the noise-free case is not an experimental finding.** With σ = 0 one informative window identifies the drawing from the equations alone (SCOPE §2.2). §8.2's check F1 tests this, and it tests the software, not the law. The estimand is how the error grows with σ, not whether X is recoverable.

**What a result means.** Within our declared synthetic system (the W-030 law, the speed law `gradient`, the package at the pinned blobs, this start distribution, this blur model), the stated decision rule tells the three drawings apart with the reported error at the reported blur and number of looks. The rule is a plug-in approximation (§5.5), not the optimal test. So the error is an upper estimate of what the data allow: a better rule could do better, and none could do worse than chance.

**What it does not mean.** Nothing about real systems: no real data enter. Nothing about which drawing is right: identification is only as good as the law, which is ours and chosen. Nothing about whether the law holds (the flow test, #26). Nothing about tiers G and R or a learned classifier (design B). Nothing about neighbouring cells, activation as speed, or speed laws other than the two declared ones.

## 2. The declared system

Every item is a declared choice. Names are the package's (`obelisk.flow.FlowSetting`, `obelisk.worlds.flow_world.generate_flow_world`, `obelisk.regions`).

### 2.1 Drawings

`FlowSetting.drawing` ∈ {`"tent"`, `"sector"`, `"sweep"`}. Each is the generating drawing on identical starts (paired worlds, §3.1); each is a hypothesis of every decision rule. No drawing is privileged; the tent's being the default for testing has no role here.

### 2.2 The law (generation)

velocity = − speed × ∇gap_X (Euclidean in x, y, height), a lone cell's gradient from the package's lone-cell branch (`flow.gradient`: central difference of `regions.gap_one_cell` in r and h, step 1e-6, horizontal part along the radius, so the azimuth is conserved exactly).

- **Speed law for generation: `speed_law="gradient"`**, everywhere. `"gradient_x_departure"` appears only on the decision side, in the speed-law arm (§5.3) and the clock-free check arm. Neither is selected by this test.
- **Activation: `activation="ignored"`.** The worlds carry the generator's seeded activations (`activation_range=(0.5, 1.0)`), unused; grid-stratum cells carry activation 1.0.

### 2.3 Boundaries

As the flow protocol §2.3: height held in [0, `h_max` = 0.999], a downward component dropped at the floor; a cell whose departure falls to `land_tol` = 1e-9 is landed and stops, a crossing step lands it on the surface along its radius.

### 2.4 Integrator and numerics (package defaults)

Explicit midpoint; `max_step = 0.005`; `surface_fraction = 0.1`; `fd_step = None` (1e-6 on the lone closed forms); `section_settings = {}`, `sector_settings = {}` (`polar.sector_rule` defaults); `run(..., max_steps=20000)` for windows, `max_steps=200000` and `max_time=50` for runs to landing.

### 2.5 Frozen software and interpreter

Package files at main 183ff62 (after the #28 fix; identical to the flow protocol v4 §12 and to the blobs its rerun `records/runs/20261025-flow-test-rerun/` checked), git blob ids, checked by the driver before running:

```text
regions.py 6fff659ebe70   flow.py 694ee7f4f492   polar.py 18dc8c661cb8   window.py 7b034de22895
normalize.py df955819509d   cells.py d38ca69ad3b9   geometry.py bfa15e79a747
worlds/flow_world.py cb0d33e1a421   worlds/reading.py 47b0e0d817c6
```

This folder's decision-side files and the loader, pinned by blob id in §13: `lik.py`, `build_cache.py`, and `records/runs/20261023-flow-tent-default/_load.py` (which loads the package without its `__init__` and decides which `package/src` is used). The driver also checks that `obelisk.flow.__file__` resolves inside the checkout whose blobs it verified. Interpreter `/usr/bin/python3` (3.9.6), standard library only. If any blob differs at run time, the run does not start. `flow.LAW_STATUS` is stale on "not ruled by Will" (flow protocol §2.6); RESULTS quotes W-030's scope as the current status.

The driver (`run_ident.py`, in the future run folder `records/runs/<date>-ident-run/`) is written by ratchet against this protocol and checked by starscream for agreement with it before it runs. It may not modify the package or `lik.py`. If the package or `lik.py` raises on a job, that job FAILS and is recorded; nothing is patched mid-run.

## 3. The worlds

### 3.1 Starts (two strata, paired)

- **Default stratum (D):** seeds **0–199**, `generate_flow_world(seed, n_cells=1, n_records=6, interval=0.25, setting=FlowSetting(drawing=X))`, with the package defaults `height_range=(0.4, 0.85)`, `r_range=(0.6, 1.6)` (departure clamped to ≥ 0.05 by `_start`), azimuth jittered by the seed. These are the same 200 starts on which the scope review computed its prediction (review R4). Their noise-free window-0 ends have been computed (review R4; §12 `predict.py`, `timing.py` F). No decision on any noisy record of them has been formed (§12 disclosure). They are used here on purpose, so that the planning prediction of §7 is computed on the very starts it predicts.
- **Grid stratum (G):** the 25 starts of SCOPE `check.py`: heights 0.1, 0.3, 0.5, 0.7, 0.9 × departures 0.05, 0.2, 0.5, 1.0, 2.0 (r = 1 − h + departure), azimuth 0, supplied as `start=Configuration([FlowCell("c1", r, 0, h).to_cell()])` to the same call. Index g = 0..24 in that order (height outer).

**Paired:** each start is run under each of the three drawings with every other setting identical, so starts, records-0 and L2 lists are identical across classes.

### 3.2 Records and windows

Six records at t = 0, 0.25, …, 1.25: five windows w = 0..4, window w = (record w, record w + 1). The records are `world.configurations[k]` and nothing else of the world object: never `world.trajectory`, `world.landed`, `world.setting`, `world.scale`, `world.driving_gaps()` or any reader output (SCOPE §3.4 items 1, 2, 8, 9).

**Landing record (for the landing arm only):** `run([FlowCell("x", x0, y0, h0)], FlowSetting(drawing=X), max_time=50, max_steps=200000)` from the record-0 place; the observed quantity is the end place. A generating run that has not landed by t = 50 is recorded as "not landed" and that world is excluded from the landing arm, counted per true drawing (an exclusion depends on the truth, so it is reported by drawing). The pilot (§12) found every run landed.

**Informative windows (a label for reporting, computed by the driver from the noise-free paired worlds, never passed to a decision):** window w of start i is *informative* if, under none of the three paired drawings, the cell is landed at record w + 1 or has height 0 at any trajectory row with time in (t_w, t_{w+1}]. A world prefix of n windows is informative if windows 0..n − 1 all are. This definition (any trajectory row at height 0) is the one the driver uses. `predict.py` used a looser one (landed, or height 0 at the window's end), under which window 0 is informative at all 200 D starts and 19 of 25 G starts; the driver's count can be lower, and the record reports both counts.

### 3.3 The blur (declared noise model)

The observer sees each recorded place (x, y, h) plus independent N(0, σ²) noise on each of the three coordinates, independently at every record and for the landing record. The noise is added after simulation, so one noise-free world serves every σ and every draw. The noisy place is not clipped or projected for observation: a noisy height may be negative or above 1 (the decision side projects for prediction only, §5.1). Consecutive windows share a noisy record: the end of window w is the start of window w + 1.

**σ ∈ {0.001, 0.003, 0.01, 0.03, 0.05, 0.1}** (cone height = 1), plus **σ = 0** for the fidelity check F1 (§8.2).

**Draws.** D: **24** independent noise draws per start per σ; G: **48**; G window-0 looks (E2's k_look): **800** independent draws of record 0 and record 1 per start per σ, in a separate stream. σ = 0: one draw.

**Common random numbers, keyed without the truth.** Every draw's noise comes from `random.Random(key)` with key = `"ident27|{stratum}|{i}|{sigma!r}|{j}"` (looks: `"ident27-look|G|{g}|{sigma!r}|{j}"`), consumed in the fixed order record 0 (x, y, h), record 1, …, record 5, then the landing record. The key does not contain the drawing, so the three paired worlds of a start receive the **same** noise vectors: record 0 is then bit-identical across the three classes (checked, F2).

### 3.4 Trial counts

| block | starts | truths | σ values | draws | noisy worlds |
|---|---:|---:|---:|---:|---:|
| D | 200 | 3 | 6 | 24 | 86,400 |
| G | 25 | 3 | 6 | 48 | 21,600 |
| G looks (window 0, clock arm only) | 25 | 3 | 6 | 800 | 360,000 looks |
| σ = 0 (D and G) | 225 | 3 | 1 | 1 | 675 |

## 4. The observation boundary (leakage)

A **scoring job** receives exactly: an opaque job id; for each trial, the list of six noisy records and the noisy landing record; σ; Δt = 0.25; a tie seed (a SHA-256 hex digest of the noise key, which contains no drawing). Nothing else: no drawing name, no un-noised place, no world object, no trajectory, no landing time, no informative label, no scale, no reader output, no status string. The parent process keeps the map from job id to (stratum, start, σ, draw, true drawing) and joins the decisions back. `lik.py`'s scoring functions take only these inputs (their signatures are part of what the driver review checks). Each trial in a job carries an opaque trial id (a SHA-256 of the parent's random salt and a counter, not of the noise key or the truth), and trials are listed in the order of their ids, so position carries nothing. Each decision is computed by a function of that trial's own payload alone (`lik.score_windows`, `lik.score_landing`, `lik.decide`, called once per trial). No code in a job compares, sorts or groups trials, so the fact that a job's trials sharing a record 0 are one of each drawing cannot be used. Starscream's driver review checks both. The decision side may know σ and Δt: they are declared properties of the observation, not of the drawing.

Routes closed by construction (SCOPE §3.4): 1, 2, 7 (no reader output, scale or strings reach a job); 4 (paired starts, identical settings; checked by F2); 6 (no training, no split); 8, 9 (only `configurations`, then noise, then the job). Route 3 (planted sign) and 5 (landing status by record k) are not available to tier P jobs: landing status is not passed. A landed cell's records stop changing, and that is genuine motion information visible in the noisy places.

## 5. The decision rules

### 5.1 Projection of a noisy place for prediction (declared)

To predict from a noisy place, the decision side writes it as (r, θ, h) with r = √(x² + y²), θ = atan2(y, x). It clips h to [0, 0.999]. If then r − (1 − h) ≤ 1e-9, the place is put on the surface along its radius (r = 1 − h) and is landed: the predicted motion is none. Predictions keep θ (a lone cell's azimuth is conserved). The same projection applies under every hypothesis.

### 5.2 The forward model, and how the sector's cost is solved

The decision side predicts with `lik.py`: the package's lone-cell flow rewritten in (r, h) with the package's arithmetic. It uses the same gradient formula, the midpoint step, the step-size rule, the per-step move bound (dt shortened, up to 30 times, until the midpoint velocity's move is within the reach; #28), the floor and `h_max` rules, and the landing interpolation and projection, copied from `flow.py` at blob 694ee7f4f492. Its closed forms are the package's own (`regions.gap_one_cell`, imported), so the #28 near-surface series are in it. Measured on the v3 blobs: with exact gradients it reproduces the package's `run` to 3.5e-12 (tent), 2.1e-11 (sector), 4.8e-12 (sweep) in end place over 92 noisy one-window starts (§12 `timing.py` B; the same figures as on the v2 blobs).

**Step memo (v3).** A full (unclipped) integrator step is a pure function of the state (r, h), the hypothesis and the speed law. The clock prediction, the route and the landing forecast from the same noisy start, under the same hypothesis and speed law, walk the same full steps until the clock's last, clipped step. `lik.py` therefore memoises full steps per world (cleared at each `score_windows` call; the clipped step is never memoised). Results with and without the memo are bit-identical (400 synthetic noisy worlds, seeds 7000–7399, all arms and the landing arm: equal as Python objects); it saves about 10% of CPU.

**The sector's cost.** Under the sector the package falls back to quadrature (`polar.sector_rule`, 1.6 ms per evaluation; a gradient is 4 evaluations, 6.6 ms) wherever a difference point lies beyond distance √2 of the top point. **Method chosen: a precomputed grid of the package's own sector gradient.**

- **Where it is used:** only under the sector hypothesis, only when `lik.needs_quadrature(r, h)` (some difference point beyond √2), and only inside the grid's cover. Everywhere else the gradient is the package's closed form, evaluated exactly.
- **The grid:** nodes (q, h) with q = √departure ∈ {0, 0.005, …, 1.9} and h ∈ {0, 0.005, …, 0.98, 0.999} (381 × 198 = 75,438 nodes, 42,159 needing quadrature). Each node's value is `lik.exact_grad(1 − h + q², h, "sector")`, the package's gradient (quadrature included). The variable q = √d is chosen because the pull grows like √d off the surface (#20 W2), so the field is smooth in q down to the surface and the floor rim.
- **Interpolation:** tensor-product cubic Lagrange on the four nearest nodes in each variable (stencil shifted inward at the edges), for gr and gh separately. Cover: departure ≤ 3.61 and h ∈ [0, 0.999]. Outside the cover the package's quadrature is used (exact, slow) and counted.
- **Build:** `build_cache.py 0.005 0.005 1.9 5`, 5 worker processes, measured **65–70 s wall** on the v2 blobs and **65.1 s** on the v3 blobs (§12). The driver builds it at the start of the run (§9.3) and spot-checks 200 nodes against the package bit for bit (V1a).
- **Measured accuracy against the package** (§12 `timing.py` A, C; v3 blobs, identical figures to v2's): gradient error median 7.7e-10, 99th percentile 4.2e-6, largest 5.8e-3 (relative 3.7e-3), at h ≈ 0.992, where the last node row is 0.019 above the previous one (the uniform rows stop at 0.98), so the cubic stencil is stretched there (its effect on places is small: the review found at most 6.7e-6 against the package over 25 sector windows from h in (0.98, 0.999)); one-window end-place difference against the package's `run` under the sector: at most 1.4e-5 (60 default starts, blur 0.01), 1.8e-5 (60, blur 0.1), 2.1e-5 (25 grid starts); landing place at most 7.9e-6 (15 runs). That is ≤ 0.021 of the smallest σ. No call fell outside the cover.
- **Measured cost:** 7 µs per sector gradient (against 6.5 ms), so one forward window costs 0.1–0.3 ms under every hypothesis away from the surface (§12 D). Near the surface the package's closed forms now dominate (§9.1).

Rejected: linearisation (invalid at landing and floor contact, which the landing arm and later windows need); fewer noise draws alone (the sector's far quadrature would still cost about 0.1–0.8 s per window, 14 h at the scope's scale); a grid of the flow map itself (it depends on Δt and on the speed law, and the clock-free and landing arms need whole routes).

**Validation in the run (V1, before any scoring, §8.2):** (a) 200 grid nodes, chosen by `random.Random("ident27-V1")`, recomputed by the package equal the stored values exactly; (b) for every window of every noise-free world, `lik.predict_end(record w, X_true)` agrees with record w + 1 within 1e-9 under tent and sweep and within 1e-4 under the sector (that is 1,000 + 125 sector windows; the package's own records are the reference, at no extra cost); (c) 300 noisy starts, σ = 0.1: record 0 of D seeds 0–199, then the 25 G starts, then D seeds 0–74, noise drawn in that order from `random.Random("ident27-V1c")`: `lik.predict_end(·, "sector")` against the package's `run` within 1e-4; (d) for every noise-free world, `lik.predict_landing(record 0, X_true)` agrees with the package's landing record within 1e-4 (675 runs; the package's own records are the reference).

### 5.3 The arms

For each noisy world (records R_0..R_5, landing record L) and each hypothesis X:

- **clock (plug-in likelihood, speed law `gradient`).** Window score s_w(X) = |R_{w+1} − P_X(R_w)|², with P_X(R) the forward model's place after Δt = 0.25 from the projected R. Over the first n windows: S_n(X) = Σ_{w<n} s_w(X). Under the declared noise model with the noisy start taken as exact and windows taken as independent, −S_n(X)/(2σ²) is the log-likelihood up to a constant common to all X. So argmin S_n is the plug-in maximum-likelihood decision, and it does not depend on σ.
- **clock-free (route).** s_w(X) = (distance from R_{w+1} to the polyline of X's route from projected R_w)², the route followed (speed law `gradient`) from R_w' (the projected start), with m = 3σ + 0.01: (a) at least until its arc length reaches |R_{w+1} − R_w'| + m, and then (b) on, in pieces of arc length m, until it has receded from the end, that is until its last point is at least m farther from R_{w+1} than its closest point so far; it also stops when it lands, is still, or after 20,000 steps in all (v4; v1–v3 used (a) alone, §16). Time and speed play no role. The exact routes do not depend on the speed law (both laws scale the same gradient); this arm uses the direction and the place along the route, not the time.
- **clock-free check (route_dep).** As route, with routes integrated under `gradient_x_departure`. The exact routes coincide with route's; the integrated ones differ at the integrator's step error. Reported as the agreement of the route and route_dep decisions (expected ≥ 99% at every σ), recorded, not checked.
- **speed-law arm (clock_dep).** As clock, but every hypothesis is predicted under `gradient_x_departure` while the worlds were generated under `gradient`: a deliberately mis-specified clock. It measures how much the clocked separation rests on the speed law.
- **landing-height-only (landing).** One score per world: s(X) = |L − Λ_X(R_0)|², with Λ_X(R) the place where the forward model under X lands from the projected R (speed law `gradient`, horizon t = 50, up to 200,000 steps; if it has not landed, its place at the horizon). Time-free and speed-law-free (the landing place does not depend on the speed law). Only n = 1 exists.
- **start-only canary.** s(X) = |P_X(R_0) − R_0|², a function of record 0 alone (it reuses the clock arm's window-0 predictions). With paired starts and common noise its decision is identical across the three truths, so its accuracy is exactly 1/3 (F2).

### 5.4 Decisions and ties

X̂_n = argmin_X S_n(X). Exact ties (equal floating sums) are broken by `random.Random(tie_seed + "|" + arm + "|" + str(n) + "|" + pair)` choosing among the tied hypotheses (pair = "" for three-way, "tent-sector" etc. for two-way); ties are counted and reported per cell. Two-way decisions use the same S_n restricted to the two hypotheses, on trials whose truth is one of the two.

### 5.5 Declared approximations and the assumptions they hide

1. **Plug-in start.** The noisy start is used as if it were the true start; the exact likelihood integrates over the unobserved true start. Effect: the effective noise on the end is about σ²(I + J Jᵀ), with J the flow map's Jacobian over Δt, not σ² I. The rule is not optimal, and where J differs between hypotheses the comparison is biased toward the hypothesis with the more contracting flow. Reported as part of the result (the error is an upper estimate, §1).
2. **Independent windows.** S_n sums windows that share records, so successive terms are correlated (the noise on R_w enters s_{w−1} and s_w with opposite roles). The sum is not the joint likelihood. For n > 1 this overstates the evidence a world carries and changes how quickly the error falls with n; n_world is a property of this rule, not of the data.
3. **Isotropic, Gaussian, known σ, no clipping.** Declared; the decision side uses σ only in the route arm's length target and receding margin (both m = 3σ + 0.01).
4. **Projection.** Noisy places inside the cone or off the slab are projected (§5.1). Near the surface and the floor this throws away the sign of the noise. The procedure is the same under every hypothesis, but its effect is not: from a start projected just outside the surface, a hypothesis that lands within Δt predicts "no further motion" and matches a landed cell better than a slow one. On information-free windows (landed or floor-riding cells) the rule therefore leans toward particular drawings (measured by the review on synthetic landed cells: route arm sector 37–46%, tent 18–25% of the non-tied decisions; clock arm toward sector and sweep, up to 185 and 151 against 64 for the tent at σ = 0.003, heights 0.05–0.3). The "all trials" rows at n > 1 and the non-informative G starts carry this lean; the informative-prefix rows largely do not. The landed-cell null control (§6) measures it in the run. (The route-arm figures here were measured under the v1–v3 route rule; v4 adds a lean on floor windows, §16.)
5. **Forward model.** The sector grid (§5.2) differs from the package by ≤ 2.1e-5 in end place (measured). F1 and V1 bound its effect.
6. **Route arm.** The squared distance to a polyline is not a likelihood under any stated model of an unknown clock; it is a declared statistic. The route length target and the receding margin use σ. The receding rule (v4) stops once a route has moved m farther from the end than its closest approach so far. It is not guaranteed to find the route's closest approach. Routes go in and down (flow C3), but a route that turns at the floor can recede from a point and come back nearer. The review found such ends, all at least about 6m from the whole route (σ = 0: 0.06; σ = 0.003: 0.10; σ = 0.01: 0.21; σ = 0.03: 0.53; none at 0.1), where the statistic exceeds the whole-route minimum by up to 0.16. On every noise-free window of the stopped run #29, and on 81,000 blurred statistics from far, low starts that are not the run's, the statistic equalled the minimum over the whole route to landing. The statistic is the declared rule, not the distance to the whole route. The route is the integrator's step polyline; near floor contact the true path can lie up to about 1.8e-3 off it (1.2e-3 on seeds 5010 and 5035; 1.81e-3 on D seed 111, sweep, window 3 of run #29), within 10% of F1(i)'s 2e-3, comparable to the smallest blur and working against the true hypothesis.
7. **Landing arm.** The noisy start is propagated to landing as if exact. Starts that land on the floor's rim under all three drawings give near-equal scores and carry little information. That is reported, not excluded. A decision-side prediction that has not landed by the horizon is scored at its place at the horizon (counted, not excluded).

## 6. What the record reports (the answer)

Per stratum (D, G), σ (0 and the six), arm, and n (1..5; landing and canary n = 1), over all trials and separately over trials whose n-window prefix is informative:

- trials, three-way errors, error rate with its exact (Clopper–Pearson) 95% interval, exact ties;
- the 3 × 3 confusion matrix (counts);
- the three two-way error rates with intervals;
- for D: per-start error at n = 1 for the clock arm (so the starts that carry the error are visible), as one table per σ.

E2: n_world per (stratum, σ, arm): the smallest n with point error ≤ 5%, and the smallest n whose 95% upper bound is ≤ 5% (both; "> 5" if none). k_look per σ: G, clock arm, window 0, k ∈ {1, 2, 4, 8, 16, 32, 64, 100}. Each k-look decision sums the window-0 scores of k distinct draws (draws grouped consecutively, ⌊800/k⌋ groups per start, truth and σ). Pooled error over the informative G starts, and per start the smallest k with point error ≤ 5% and the smallest k whose 95% upper bound is ≤ 5% (or "> 100"; at k = 100 a start has 24 decisions, so one error is 4.2%).

**Landed-cell null control** (reported, no pass or fail): per σ, 1,200 synthetic landed windows (heights uniform in [0, 0.9] on the surface, azimuth uniform; place and noise from `random.Random("ident27-null|{sigma!r}|{j}")`, j = 0..1199: height, azimuth, then the start's and the end's noise), both records blurred, scored by every window arm; the decision distribution over tent / sector / sweep and the tie count, beside the confusion matrices.

Also: landing-arm exclusions on the generating side, per true drawing; decision-side predictions not landed by the horizon (scored, counted); calls outside the sector grid's cover; route/route_dep decision agreement; wall and CPU time per job.

**The headline**, frozen now so that none is chosen after the run: the D-stratum clock-arm three-way error at n = 1 and n = 5 at each σ, beside the same for the clock-free arm. No blur is singled out (Will has not said which he would accept).

## 7. Predictions, written before running

### 7.1 Clock arm, one window (computed now, §12 `predict.py`, planning formula SCOPE §2.2)

Per pair, P(error) = Φ(−Δ/(2√2 σ)), with Δ the distance between the two drawings' noise-free window-0 ends from the true start; three-way = the sum over the two wrong drawings, capped at 2/3, averaged over truths and starts. It is a linear, isotropic union-bound approximation, not a simulation of the rule.

| σ | D, three-way, n = 1 | D: tent–sector / tent–sweep / sector–sweep | G, informative starts (19), n = 1 | G, all 25 |
|---:|---:|---|---:|---:|
| 0.001 | 0.000% | 0.000 / 0.000 / 0.000% | 2.4% | 8.6% |
| 0.003 | **0.050%** | 0.001 / 0.073 / 0.000% | 8.4% | 14.3% |
| 0.01 | **2.60%** | 2.69 / 1.09 / 0.12% | 19.1% | 26.6% |
| 0.03 | 24.1% | 21.9 / 9.1 / 5.4% | 37.8% | 43.4% |
| 0.05 | 42.3% | 31.6 / 18.4 / 14.5% | 49.0% | 52.7% |
| 0.1 | 62.1% | 40.4 / 31.6 / 29.0% | 61.5% | 62.8% |

This agrees with the brief's figures (below 1% at σ ≤ 0.003; about 2–3% at σ = 0.01) and with the scope review's R4 (2.6% and 0.05% on the same 200 starts). Separations on D (window 0): smallest tent–sector 0.026, tent–sweep 0.012, sector–sweep 0.038; medians 0.063, 0.138, 0.164.

**k_look (G, informative starts, pooled; planning formula with √k Δ):** at σ = 0.001 below 5% from k = 1 (2.4%); 0.003 at k = 4 (4.3%); 0.01 at k = 64 (3.4%); 0.03, 0.05, 0.1 not by k = 100 (8.4%, 12.2%, 19.1%). Per start, some starts never reach 5% by k = 100 at σ ≥ 0.01 (2 of 19 at 0.01; 10 of 19 at 0.1).

### 7.2 Recorded expectations (no pass or fail)

- Error falls with n in every arm, but more slowly than √n would give (later windows have smaller separations; windows share records, §5.5 item 2).
- The clock-free arm errs more than the clock arm at every σ > 0: much of the separation is speed (SCOPE §2.1(b)).
- The speed-law arm errs more than the clock arm and may be worse than chance in places, because a wrong speed law makes the true drawing's clock predictions wrong.
- The landing arm is weak on the D stratum where starts land on the floor's rim under all three drawings, and strong where the landing heights differ (SCOPE §2.1(d)). Expect its error to exceed the clock arm's at small σ and to fall below the clock-free arm's at large σ.
- The tent–sector pair carries most of the D error at σ = 0.01; tent–sweep at σ = 0.003.
- Route and route_dep decisions agree in ≥ 99% of trials at every σ.
- The rule's measured error is below the planning union bound at σ ≥ 0.03, where the bound is loose and capped.
- On landed and floor windows the decisions lean toward the sector (route arm; v4: on floor windows at blur ≤ 0.003 also toward the sweep, §16) and the sweep or sector (clock arm), so in the all-trials rows at n > 1 the tent's error exceeds the sector's by more than the informative rows show (§5.5 item 4).

### 7.3 The stop rule (frozen)

**S1.** After block J3 (§9.3: the D stratum at σ = 0.003 and σ = 0.01, all draws), take the clock arm's three-way error at n = 1 over all 14,400 trials at each of the two σ. With p = 0.050% (σ = 0.003) and p = 2.598% (σ = 0.01) from §7.1: **if, at either σ, the exact 99% Clopper–Pearson interval of the measured error lies entirely outside [p/2, 2p], the run stops for review.** No later block starts. The record reports what was measured and attributes the failure (§8.4).

In counts (14,400 trials each): **σ = 0.003: stop if 26 or more errors** (the 99% lower bound first exceeds 0.1% at 26); a low-side stop is impossible (zero errors still has a 99% upper bound of 0.0368% > 0.025%), and that is stated now. **σ = 0.01: stop if 152 or fewer (1.06%) or 819 or more (5.69%) errors.** Expected under the planning figure: about 7 and 374.

This is a deliberate change from the brief's and the scope's literal "outside a factor of 2". At σ = 0.003 the literal rule would stop a correct run with probability about 7% if the expected count is 7.2 (three or fewer errors), and about 50% if the rule's true error is half the planning figure. The review's calibration on other seeds (5000–5199, its own noise keys) found measured / planning = 0.52 at σ = 0.003 (1 error in 14,400), 0.75 at 0.01 (307) and 0.82 at 0.03. The three truths of a draw share noise, so the 14,400 trials are not independent Bernoulli draws. With 281 expected against a stop at 152, the margin at σ = 0.01 is ample.

## 8. Criteria and outcomes

### 8.1 Kinds

- **F (fidelity):** follows from the declared equations and the construction; tests the software, the forward model and the driver, not the law or the drawings.
- **S (stop):** a frozen comparison with the prediction; if it fails, the run stops.
- **Reported quantities** (§6): the answer. They have no pass/fail threshold. "≤ 5%" in E2 is a reporting threshold fixed now, not a criterion that can fail.

### 8.2 Checks

| id | kind | what | pass | when |
|---|---|---|---|---|
| **V1** | F | the forward model is the package's | (a) 200 grid nodes recomputed equal exactly; (b) every noise-free window: tent/sweep ≤ 1e-9, sector ≤ 1e-4 in end place; (c) 300 noisy σ = 0.1 starts, sector, ≤ 1e-4 | after J1, before any scoring |
| **F1** | F | with no blur, every arm and every window sum behaves as the equations say | σ = 0, every world of both strata, arms clock, route, route_dep and landing, every n = 1..5 (landing n = 1): (i) the true drawing's score satisfies S_n(X_true) ≤ n·(1e-8)² for clock under tent and sweep, ≤ n·(1e-4)² for clock under the sector, ≤ n·(2e-3)² for route and route_dep, and ≤ (1e-4)² for landing; (ii) 0 errors among the windows (n = 1) and prefixes (n > 1) whose smallest pairwise distance between the three noise-free predictions (clock: predicted ends; landing: predicted landing places) exceeds 1e-3, and, for route and route_dep, among informative windows where every wrong drawing's distance exceeds 1e-2; the others reported. (clock_dep is mis-specified on purpose and has no σ = 0 criterion.) | J2 |
| **F2** | F | paired starts and truth-free noise | for every (stratum, start, σ, draw): noisy record 0 bit-identical across the three truths, and the start-only canary's decision identical across them (so its accuracy is exactly 1/3) | every scoring job |
| **F3** | F | nothing outside the observation boundary reaches a job | the driver's job payload holds only the fields of §4 (checked by starscream's driver review, and asserted by the driver on every job: a payload key outside the whitelist is a FAIL), and the trials of a job are ordered by opaque id and decided one at a time (§4) | every job |
| **S1** | S | the measured one-window error agrees with the planning prediction within a factor of 2 | §7.3 | after J3 |

### 8.3 Adversarial score table (the checks must reject these)

| adversary | caught by |
|---|---|
| decision side reads the generating drawing (via payload, file or global) | F3 (structurally); S1 (error far below p/2 at σ = 0.01: 0 in 14,400 has 99% upper bound 0.037% < 1.3%) |
| decision side uses the un-noised places, or predicts from the true start | S1 at σ = 0.01 (the error falls below the band: from the true start the review measured 0.75% on seeds 5000–5199, about 108 errors in 14,400, 99% interval 0.58–0.96%, against a stop at ≤ 152; caught with less margin than the formula Φ(−Δ/2σ) suggests) |
| the same noise on every record of a world | S1 (the review measured 0.007%) |
| a bug in the route, route_dep or landing arm, or in the n-window sum (wrong windows summed, records misaligned) | F1 (i): the true drawing's σ = 0 score is not near zero |
| a job that reads the label from trial position, or assigns the three paired trials jointly | F3 (opaque ids, one-trial-at-a-time decisions; driver review) |
| unpaired starts, or noise keyed by the truth | F2 |
| a broken or misaligned sector grid, or an integrator that is not the package's | V1, F1 |
| a decision that always says one drawing, or has its sign flipped | F1; S1 (about 67% against 2.6%) |
| σ mis-scaled (variance for deviation, or σ per record applied once per world) | S1 |
| a world run under a different drawing than its label | V1(b) (records do not match the labelled drawing's forward model) |
| a timeout that drops the hard trials | §9.4: incomplete cells are reported INCOMPLETE, never as partial error rates |

S1 cannot detect a leak whose effect is small at σ = 0.01 and σ = 0.003. F3 is the guard for that.

### 8.4 Attribution of a failure

- **V1 or F1 fails:** the forward model or the driver is wrong (or, if the package's records disagree with its own `run`, the package): diagnose before anything else; no scoring result is reported as an answer.
- **F2 or F3 fails:** a pairing or leakage bug in the driver; results void.
- **S1 fails high** (more error than predicted): either the plug-in rule is worse than the planning bound assumes (start noise through a non-identity Jacobian, §5.5 item 1), or the forward model or driver is wrong. The record separates the two by the per-start table (§6). If the excess sits on starts where the hypotheses' Jacobians differ most, it is the approximation; if it is spread evenly, suspect the software.
- **S1 fails low:** leakage first (F3 re-checked by starscream), then the planning formula's pessimism.

A stopped run is a result, kept as a record.

### 8.5 Freezing rules

Seeds, grid, σ values, draws, keys, arms, scores, tie rule, strata, reporting thresholds (5%, the k grid) and the headline are frozen at this version. A change after the run starts is a new version with a dated reason; results under the old version are kept and reported. No trial is dropped except as §3.2 (landing horizon) and §9.4 (INCOMPLETE) say, and both are counted.

The run's outcome is **COMPLETE** (V1, F1, F2, F3 and S1 pass; every block finished), **STOPPED** (a check failed; which, and the numbers) or **INCOMPLETE** (a cap or timeout cut a block; the cells affected are named). There is no pass or fail for the answer itself.

## 9. Budget

### 9.1 Measured (this machine, `/usr/bin/python3` 3.9.6, 10 cores shared with arkenOS and other sessions; load average 3–8 during the measurements; §12). v3: re-measured on the v3 blobs, 2026-10-25

| item | measured |
|---|---|
| sector gap by quadrature (beyond √2) | 1.6 ms per evaluation; gradient 6.4–6.6 ms |
| tent / sweep / near sector closed forms | order 0.4–0.6 µs per evaluation for R = r/(1 − h) ≥ 1.1; **1.3 µs (sector) and 2.8 µs (tent, sweep) below R = 1.1**, where the #28 near-surface series are used (a scratch loop on the v3 blobs, not in timing.py) |
| package `run`, one sector window from noisy default starts | 0.086–0.098 s mean, 0.84 s max; grid starts 0.23–0.25 s mean |
| package worlds (5 windows): tent / sector / sweep | 2 ms / 85 ms (0.71 s max) / 3 ms |
| package runs to landing: tent, sweep / sector default / sector grid (25) | ≤ 10 ms / 10–60 ms mean, 0.75 s max / 44.7 s total, 10.6 s max |
| sector grid build (75,438 nodes, 5 workers) | 65–70 s wall |
| `lik` forward window, per hypothesis (clock / route / clock_dep / to landing), v3 blobs, no memo | tent 0.12 / 0.19–1.75 / 0.09 / 2.8–3.0 ms; sector 0.24 / 0.31–1.44 / 0.20–0.21 / 1.9–2.0 ms; sweep 0.28–0.30 / 0.44–2.20 / 0.20 / 3.2 ms (route rising with σ) |
| **per noisy world, all arms** (5 windows × 4 arms × 3 hypotheses + landing × 3), 5 workers, v3 blobs, with the memo, **v4 route rule** | **D: 56.8 ms CPU** (29.5 at σ = 0.001, 31.0, 40.1, 63.5, 80.0, 96.7 at σ = 0.1); **G: 57.3 ms CPU** (38.7, 41.4, 47.6, 59.9, 71.0, 85.0). v3 rule: D 45.9, G 50.5; v2 blobs: D 27.0, G 31.8 |
| per window-0 look (3 clock predictions), v3 | D starts 0.92 ms, **G starts 1.33 ms** CPU (v2: 0.82–0.85) |
| truth generation (worlds + runs to landing), 5 workers, v3 | D: 10.6 s CPU per 120 worlds; G: 67.6 s CPU, 18.2 s wall for all 75 |
| whole-process CPU against in-job CPU (pilot, `/usr/bin/time`) | v4: D 191.1 s against 175.1 s (+9%); G 185.0 s against 170.9 s (+8%) |
| parallel efficiency, 5 workers | CPU/wall = 4.85–4.9 |

### 9.2 Estimate (from 9.1, single-core CPU)

| block | count | each | CPU |
|---|---:|---|---:|
| J0 checks; grid build | 75,438 nodes | — | 5.4 min (65 s wall) |
| J1 truth: D 600 worlds + landings; G 75 | — | 10.6 s / 120; 67.6 s total | 2.0 min |
| V1 | 1,125 windows (free) + 300 package sector windows + 675 landing forecasts | 0.1 s; 3 ms | 0.5–1 min |
| J2 σ = 0 | 675 | ~30 ms | 0.3 min |
| J3 D at σ 0.003, 0.01 | 28,800 | 31.0, 40.1 ms | 17.1 min |
| J4 D at σ 0.001, 0.03, 0.05, 0.1 | 57,600 | 29.5–96.7 ms | 64.6 min |
| J5 G, all σ | 21,600 | 38.7–85.0 ms | 20.6 min |
| J6 G looks | 360,000 | 1.33 ms | 8.0 min |
| process startup, imports, cache loads in every worker, parent | — | about 10% over in-job CPU (§9.1) | about 10 min |
| **total** | | | **about 124–130 CPU-minutes (about 2.1–2.2 core-hours)** (v3 rule: about 111; v2 blobs: about 73) |

**Expected wall with 5 workers: about 29 minutes** (130 / 4.85 plus about 2 minutes of serial work). Under heavy load from arkenOS, allow double: about 60 minutes.

### 9.3 Execution order (a fixed queue; 5 workers)

J0: interpreter and blob check (package and `lik.py`, `build_cache.py`), gate check (§10), grid build and V1(a). J1: truth, D (seed 0..199, tent, sector, sweep), then G (g = 0..24). V1(b), (c). J2 (σ = 0; F1). J3 (D, σ = 0.003 then 0.01, seed order), then S1. J4 (D, σ = 0.001, 0.03, 0.05, 0.1). J5 (G, σ in the order of §3.3). J6 (G looks, same σ order). Barriers: V1 before J2; F1 before J3; S1 before J4. A job is one (stratum, start, σ) with all its draws and the three truths (D 72 noisy worlds, G 144, looks 2,400 looks).

### 9.4 Caps, timeouts and stop propagation (frozen; enforced by the driver)

- **Hard cap: 2 hours of wall time** (from the driver's start to its end), enforced by the driver. Will's words were "at most two hours of computer time" (2026-10-24); the brief reads them as wall time. At the cap, running jobs are killed and no job starts. **Exceeding it needs Will's word again.** The estimate is about 24% of the cap (about 50% under doubled load).
- **CPU is reported, not capped (v3).** v2 also enforced a 2 core-hour CPU cap, the owner's own addition so that neither reading of "computer time" was exceeded. On the v3 blobs the run measures about 1.85 core-hours (§9.2), 93% of that cap, so it would probably cut the last block. The lead, as budget owner on Will's approval, dropped it as an enforced cap on 2026-10-25: "the 2 core-hour CPU cap was your own addition and I, as budget owner on his approval, drop it as an enforced cap". CPU is still measured as the parent's and every worker's whole-process CPU (`resource.getrusage(RUSAGE_SELF)` plus `RUSAGE_CHILDREN` after each pool is joined, sampled between blocks, and a running per-worker total including pool start and cache load), not the in-job `process_time`, and RESULTS reports it beside the estimate.
- **Departure from the scope (A7).** SCOPE §5 set "2 hours of wall time for A and B together" and "No parallel jobs". This protocol runs 5 workers and spends the approval on design A alone; from v3 only the wall reading of Will's words is enforced (above). Design B is not scoped against any remaining budget and would need its own approval.
- **Per-job timeouts (wall):** grid build 15 min; truth job 5 min; scoring and look jobs 2 min (expected 2–5 s; 25–60× margin). A timed-out job is INCOMPLETE and is not rerun with other settings.
- **Stop propagation:** a FAIL of V1, F1, F2 or F3, or an S1 stop, ends the run: no further job starts. A timeout does not stop other jobs. A cell (stratum × σ × arm × n) with any INCOMPLETE job is reported INCOMPLETE as a whole; its partial counts are kept in the record and not used for any reported rate. Because the order is fixed and nothing is rerun or replaced, timing cannot select which evidence survives; a cap reached late cuts G and the looks first, and the record says so.
- **Budget owner:** the lead, on Will's approval.
- **Outputs:** per job, a gzip JSON with the decisions (three-way and the three two-way, every arm and n), ties and timings; the noise-free records and landing places of every world; a log with wall and CPU per job; `RESULTS.md` with the tables of §6 and the outcome of §8.5; then starscream's review. No per-trial scores are required in the record (they are recomputable from the seeds and keys).

## 10. The gate

The run starts only after the flow test reports **PASS for every drawing** on the flow protocol §5.3 criteria this test leans on, on the package blobs of §2.5. **Gate evidence (v3):** `records/runs/20261025-flow-test-rerun/` (tracker #28, the flow protocol v4 rerun on the v3 blobs; `RESULTS.md`, overall answer yes; `criteria.json`). Its table shows every row below PASS under tent, sector and sweep (C1 lone-only 1206/1204/1297 checks, 0 violations; C7(a) 54/0 in both inequalities, C7(b)–(d) PASS). The first flow test (`records/runs/20261024-flow-test/`, #26) ran on the v2 blobs and found the defects #28 fixed; it is not the gate evidence. The criteria:

| flow-protocol criterion | why this test needs it |
|---|---|
| **C0** activation does not enter the law | generation ignores the carried activations |
| **C1**, its *lone-only* stratum | the driving gap does not rise in lone-cell windows (the law is descended as declared) |
| **C2** a lone cell sets off inward and downward | the clock and route arms' predictions near the start |
| **C3** a lone cell keeps going in and down | the routes and the landing arm |
| **C4** a lone cell keeps its azimuth | §5.1 keeps θ; the forward model is two-dimensional (C4 is degenerate as built, azimuth-0 starts; conservation at the D stratum's jittered azimuths is evidenced by V1(b): the review measured 6e-12 to 1e-11 under tent and sweep) |
| **C5** finite-time landing (square-root pull) | the landing arm's horizon and the grid's choice of q = √departure |
| **C6** step adequacy | the generating integrator at `max_step` 0.005 is adequate (if C6 marks C7 INCOMPLETE, the gate is closed) |
| **C7** the landing-height map | the scope asked for it ("its landing-map and step-adequacy checks", SCOPE §3.1); the measurement does not lean on C7's ordering claims, so this is conservative |
| **C8** regression of #21's landing table | the package reproduces the numbers the scope's argument used |
| **C9** the slowing speed law, same path | the clock_dep and route_dep arms use `gradient_x_departure` |

Not needed: C1's interacting stratum, C10–C12 (interacting and tucked cells), C13 (a lone-only law-side criterion about the non-driving drawings' gaps, which this test does not use), R1–R5 and R4b (the reading pipeline, which design A does not use). Their failure does not close the gate, but the record notes it. If any listed criterion is FAIL or INCOMPLETE for any drawing, this run does not start; the lead takes it back to scoping. **Mechanism:** the driver reads the flow test's machine-readable criteria file (`criteria.json` from its `run_protocol.py evaluate`: rows of criterion, stratum, drawing, verdict) and requires PASS on every listed row; it also requires the flow test's pinned package blobs to equal §2.5 (the v4 rerun's `RESULTS.md` header and `run.log` record regions.py 6fff659ebe70, flow.py 694ee7f4f492, polar.py 18dc8c661cb8, others unchanged). If that file does not exist in that form, the lead's written confirmation, quoting the rows, goes in the run's brief. The run folder quotes the rows either way.

## 11. Out of scope, and Will's open questions

**Out of scope:** design B (a learned classifier on tiers G and R, gaps and readings); neighbouring cells (design C, 8–17 hours, over the cap); activation as speed (W-030: off unless Will says otherwise); any speed law beyond the two declared; any claim about real systems or real data; choosing the drawing (Will's, tracker #8); whether the law holds (#26); the exact likelihood (integrating over the true start) or any optimal rule; Lean or theory carriers; any package change.

**Will's open questions (SCOPE §6), and what each answer would change:**

2. *How much blur would you accept?* Now: all six blurs are reported and none is the headline. An answer would pick the row of the table that is "the" answer, and if he named a blur outside 0.001–0.1, a new version would add it.
   *Answered 2026-10-26 (W-032, after the run; the protocol text above stays as frozen):* "positions known to a hundredth of the cone's height; three hundredths only with five looks in a row" (the head's recommendation, Will: "Ok"). The 0.01 row is the bar; 0.03 counts only at n = 5. Within the swept range; no new version needed for it.
3. *May the test use how fast cells move, or only which way they go?* Now: the clocked and the clock-free (and landing-only) arms are both reported, neither privileged. If "only which way", the clock-free and landing arms become the answer and the clocked arm a reference; the speed-law arm already shows how much the clocked answer rests on our speed choice.
   *Answered 2026-10-27 (W-033, after the run; the protocol text above stays as frozen):* speed may be used, with the route-only answer reported beside it every time (the head's pick, Will: "go"). Already what this record does: both arms reported, neither privileged; from here on the clocked arm is the answer and the route arm the standing companion.
4. *Should a cell's activation set its speed?* Now: no, as Will agreed ("okay agreed", W-030). If yes, the clocked arm's separations would be confounded with activation unless activation is observed; the test would need activation as a second unknown (a new protocol), and the clock-free and landing arms would be unaffected for lone cells (a speed factor does not change the route).
   *Put 2026-10-27; Will: "we can determine later" (W-034). Deferred; activation stays off.*
5. *Neighbouring cells?* Now: lone cells only. If yes, design C needs its own scope and budget (8–17 hours of computing), beyond this approval.
   *Put 2026-10-27; Will: "ok" to lone cells only for the first real-motion test, pairs later as their own test (W-035).*

## 12. Measurements run while writing (scripts and outputs in this folder)

All on `/usr/bin/python3`, standard library, package loaded from this worktree (main 5fe2714):

- `build_cache.py` (output in `build-cache-output.txt`): grids at 0.02 (4.3 s), 0.01 (16 s) and 0.005 (65–70 s wall, 5 workers); 0.005 chosen.
- `timing.py` (`timing-output.txt`, 102 s): A gradient accuracy (grids 0.005 and 0.01); B integrator copy against the package; C forward model against the package (sector windows, grid starts, runs to landing); D per-run likelihood cost by drawing, arm and σ; E generating cost; F the planning prediction on seeds 0–199.
- `pilot.py` (`pilot-output.txt`, 22 s and 34 s): truth generation and all-arm scoring of 2,880 (D, seeds 0–39) and 1,800 (G) noisy worlds plus 14,400 and 9,000 window-0 looks, 5 workers, wall and CPU. **Outcome-blind:** scores are discarded, no decision is formed, no error is printed.
- `predict.py` (`predict-output.txt`, 32 s): the §7.1 table, from noise-free package ends only.
- **v3, on the v3 blobs (2026-10-25):** `build-cache-output-v3.txt` (65.1 s), `timing-output-v3.txt` (100 s; sections A–F; B, C, F identical to v2's figures; D slower near the surface), `predict-output-v3.txt` (identical to `predict-output.txt` apart from the run time), `pilot-output-v3.txt` (with the step memo; `/usr/bin/time` whole-process CPU). The v2 outputs are kept as they were measured. `memo_check.py` (`memo-check-output-v3.txt`): the step-memo equality check (400 synthetic worlds, seeds 7000–7399, no protocol seed or key). No decision on any noisy record of the run's starts was formed.
- **v4 (2026-10-25):** `route_check.py` (`route-check-output-v4.txt`, 124 s): the new route rule against v3's on every noise-free window of the stopped run #29 (its `state.json.gz`, noise-free records only) and on blurred synthetic windows of seeds 5000–5199 (not the run's); `pilot-output-v4.txt` (cost with the v4 rule: it scored seeds 0–39 and the 25 G starts with blur again, outcome-blind, no decision formed; `pilot.py` unchanged since v3). Run #29 itself formed σ = 0 decisions on all 225 of the run's starts (its J2, as F1 prescribes; route arm 3 errors in 75 G worlds at zero blur under v3). No decision on any blurred record of the run's starts was formed.

**Disclosure.** The run's D starts (seeds 0–199) had their noise-free window-0 ends computed (scope review R4; `predict.py`; `timing.py` F). Seeds 0–299 (`timing.py` C: 0–59 and 0–14; D: 0–299 at blur 0.001, 0.01, 0.1, route distances computed and discarded) and 950–989 (B) had noisy starts propagated by the package and by `lik.py`, with `random.Random(901..905)` noise; section A used random points. Seeds 0–39 and all 25 G starts were scored by `pilot.py` without forming decisions. The review (§14) formed decisions only on seeds 5000–5199 and synthetic landed cells, with its own keys. No error rate of any arm on any noisy record of the run's starts has been computed. The noise keys of §3.3 (prefix `ident27`) were not used by any script here (the scripts used `random.Random(900..905)`, `"pilot-…"` and `"look-…"`).

## 13. Pins and changes

Decision-side pins (v4; the driver checks them with the package blobs of §2.5): `lik.py` **c94086e7cf8a**, `build_cache.py` **9f6ead3aa121**, `records/runs/20261023-flow-tent-default/_load.py` **c7c55fb3b956**. History of `lik.py`: v1 (f54813a) 6fecd26915c3; v2 370fc2593f22 (two docstrings, review A9); v3 28d99db2b2fc (the integrator copy updated to flow.py 694ee7f4f492, and the step memo; §15); v4 c94086e7cf8a (`route_distance`'s stopping rule; §16).

## 14. What changed after review (v1 → v2; review.md, starscream, pass with changes)

- **R1 (required)** F1 now covers every arm (clock, route, route_dep, landing) and every n = 1..5, with bounds on the true drawing's σ = 0 score (catches window misalignment, arm swaps and route or landing bugs) and the zero-error condition on well-separated windows (§8.2); V1(d) compares the landing forecast with the package's landing record (§5.2); adversarial rows added (§8.3).
- **R2 (required)** §5.5 item 4 no longer claims the projection is neutral: it states the measured lean on information-free windows; a landed-cell null control is reported (§6); an expectation added (§7.2).
- **R3 (required)** opaque trial ids, trials in id order, one decision per trial from its own payload, no grouping in a job (§4); F3 extended (§8.2).
- **R4 (required)** §12 disclosure corrected (seeds 0–299 and 950–989 had noisy starts propagated; no decisions); `timing.py` and `pilot.py` docstrings corrected.
- **R5 (required)** CPU cap measured as whole-process CPU including startup (§9.4); budget restated at about 73 CPU-minutes, 61% of the CPU cap, 15–17 min wall (§9.2).
- **R6 (required)** pins filled (§13), `_load.py` pinned, and the driver checks where `obelisk.flow` resolves (§2.5).
- **A1** S1 written in counts (σ = 0.003: stop at ≥ 26; σ = 0.01: ≤ 152 or ≥ 819), the departure from the literal factor-of-2 rule and the review's calibration stated (§7.3); the true-start adversary corrected to 0.75% (§8.3). **A2** the reason for the largest grid error corrected (§5.2). **A3** the route polyline's corner cutting at floor contact (§5.5 item 6). **A4** gate: machine-readable `criteria.json`, matching blobs, why C7 is gated, C4's degeneracy and V1(b) evidence, C13 described correctly (§10). **A5** the driver's definition of "informative" fixed and the difference from `predict.py` stated (§3.2). **A6** per-start k_look with its 95% upper bound (§6). **A7** departure from the scope's "no parallel jobs" and "A and B together" stated (§9.4). **A8** landing exclusions only on the generating side, per true drawing; decision-side non-landings scored at the horizon (§3.2, §5.5, §6). **A9** `lik.py` docstrings (tie key, section reference). **A10** V1(c)'s starts and noise order fixed (§5.2). **A11** §11 item 4 quotes Will's own words.

## 15. Version 3 (2026-10-25): re-pin to the package after the #28 numerics fix

**Reason.** The flow test (#26) found three numerics defects in the package. They were fixed under #28 (`records/runs/20261024-flow-test/fix2/RESULTS.md`, `fix-review.md`): near-surface series for the sector's and the tent's one-cell closed forms below R = 1.1; `flow.drawn_gap` now `regions.drawing_gap`; a covered cell's gradient exactly zero; the per-step move bound applied to every moving cell; a near-point hit test in the theta splitter. The flow protocol is at v4, and its rerun on the new blobs (`records/runs/20261025-flow-test-rerun/`) answers yes, with every gate criterion of §10 PASS under all three drawings. The flow test's fix-and-rerun chain ran on Will's word of 2026-10-25; this measurement rests on his "yes i want that measured" (2026-10-24). v3 is issued at the lead's request.

**What changed:**
- **§2.5** pins regions.py 6fff659ebe70, flow.py 694ee7f4f492, polar.py 18dc8c661cb8 (others unchanged); base main 183ff62.
- **§10** names the v4 rerun as the gate evidence, read against these blobs.
- **`lik.py` changed and is re-pinned (§13).** Its copy of the lone-cell integrator now includes the per-step move bound of flow.py 694ee7f4f492. For lone cells the bound rarely binds: the lead reports 0 of 11,889 lone moves in the rerun, and `timing.py` here counted 8 shortened steps, none exhausted. The copy was updated anyway, so that the forward model is the pinned package's integrator, not an argument that a difference never matters. Its closed forms are imported from `regions`, so the near-surface series come in unchanged. The step memo was added (§5.2), with results bit-identical with and without it (`memo_check.py`).
- **Re-measured on the v3 blobs (§12):** the integrator copy against the package (3.5e-12 / 2.1e-11 / 4.8e-12, as before), the sector grid against the package (one-window end place ≤ 2.1e-5, landing place ≤ 7.9e-6, gradient error figures as before; built in 65.1 s), and the timings. V1 re-measures the grid's and the forward model's agreement in the run with the unchanged thresholds (tent and sweep ≤ 1e-9, sector ≤ 1e-4, landing ≤ 1e-4).
- **The predictions stand (§7.1):** `predict.py` on the v3 blobs prints the same table digit for digit (the window-0 ends of the default starts are far from R = 1.1; the fix moved lone-cell landing heights by at most 1.8e-10, fix2/RESULTS.md).
- **Budget (§9.2, §9.4).** The near-surface series make the package's closed forms about 7× slower below R = 1.1 (2.8 µs against 0.4 µs for tent and sweep). In a profile of 150 noisy worlds, `polar.tan_minus_angle` took about 60% of the CPU time. Cells in landing tails and near-surface windows spend their steps there. With the step memo (about 10% saved, already counted), the per-world cost is 45.9 ms (D) and 50.5 ms (G), against 27.0 and 31.8 on the v2 blobs. The run is now about 1.85 core-hours and about 25 minutes of wall time with 5 workers. The 2 h wall cap stays, enforced. The 2 core-hour CPU cap is dropped as an enforced cap by the lead's decision (budget owner on Will's approval, 2026-10-25, quoted in §9.4), and CPU is reported.
- **Unchanged:** every threshold, grid, seed, σ value, noise draw and look count, key, arm, score, tie rule, horizon, the wall cap and the stop rule S1 with its counts. No criterion's reading changes, so per the lead no starscream pass is needed for this re-pin.

**Software observation for ratchet (a follow-up, not for this run).** Since #28, `regions.gap_one_cell` below R = 1.1 costs 1.3 µs (sector) to 2.8 µs (tent, sweep) per call, against 0.4–0.6 µs above it. `polar.tan_minus_angle` is about 60% of this run's decision-side CPU. Any lone-cell work that integrates to landing (landing maps, routes, tails at 10% of the departure per step) pays this. A faster near-surface evaluation would cut this run's cost by about a third, for example fewer series terms where they are not needed, or a cached `tan_minus_angle`. Its agreement with the current series would have to be shown first.

## 16. Version 4 (2026-10-25): the route arm follows a route past the end

**Reason.** The run under v3 (tracker #29, `records/runs/20261025-ident-test/RESULTS.md` on branch `claude/flow-test-run-f86d00`) STOPPED at F1(i) after 157 s, before any blurred trial was scored. Everything before it passed: pins, gate, grid, V1(a)–(d), and F1(ii) with 0 errors in 8,088 separated windows. F1(i) failed 34 of 10,800 bounds, all in the route and route_dep arms. They come from four windows (start, truth, window) of three grid starts at departure 2.0: start 4 (height 0.1) under sector and sweep, window 0; start 9 (0.3) under sector, window 1; start 19 (0.7) under sweep, window 2. In each, the true cell turns sharply at or near the floor (the sector cases reach it; the sweep cases come within about 0.001 of it), so its path is longer than the chord by 0.0156–0.0242. v3's route stopped at arc length chord + 3σ + 0.01, before the end record, and the true drawing's route distance was 4.6e-3 to 1.4e-2 against the bound 2e-3. The forward model passed V1, and the driver's distances were `lik.route_distance`'s own. The fault was the frozen statistic's stopping rule. §5.5 item 6 anticipated a corner-cutting error of about 1e-3 near floor contact; this is a different and larger effect, the route stopping short. F1 caught it, as §8.3 says it should.

**The change (a rule change).** §5.3's route arm, and `lik.route_distance` (pinned blob c94086e7cf8a): after the v3 minimum arc length |R_{w+1} − R_w'| + m (m = 3σ + 0.01), the route is followed on, in pieces of arc length m, until its last point is at least m farther from the end than its closest point so far, or it lands, is still, or has used 20,000 steps. The pieces are the same integrator steps as one long run, because a full step is a pure function of the state. A route that turns at the floor is followed until it is past the end.

**Why this rather than exempting floor-contact windows from F1(i).** An exemption would leave the statistic short exactly where cells turn. Under blur, the true drawing's route would be cut off before the end on those windows, and the arm would be biased against the truth there. The lead asked for the lengthened target in preference, and I agree. A fixed larger margin was also rejected: it would have to be tuned to the largest turn seen, and any fixed number can be beaten by a longer slide. The receding rule adapts to the path.

**Verification** (`route_check.py`, `route-check-output-v4.txt`; noise-free records of the stopped run, every window of all 675 worlds, all hypotheses, both route arms):
- **The four failing windows now pass F1(i):** true-drawing distances route / route_dep: start 4 sector 8.4e-4 / 1.0e-3; start 4 sweep 0 / 1.6e-4; start 9 sector 0 / 0; start 19 sweep 0 / 1.6e-4 (bound 2e-3).
- **No window anywhere exceeds 2e-3.** The largest true-drawing distance is 1.81e-3 (route, D seed 111, sweep, window 3) and 1.72e-3 (route_dep). These are corner cutting, unchanged from v3. F1(ii) for the route arms: 0 errors in 3,368 windows informative under the true drawing's label (stricter than the driver's paired label) where every wrong drawing is more than 1e-2 away. Because v4 was chosen after F1 was seen on these records, and σ = 0 is deterministic, F1(i)'s route rows in the rerun repeat this check rather than test the rule blind. The rule's independent evidence is the review's (review-v4.md).
- **What changed:** only windows where the path turns at the floor. 10 true-drawing statistics changed, in the four failing windows and in start 14 sweep window 1 (6.3e-5 and 2.5e-4 → 0). 24 wrong-drawing statistics changed, all at grid starts 3, 4, 9, 14 and 19 near or on the floor, where every drawing's route slides along the floor toward the rim. There the wrong drawings now also come close to the end (for example start 4 window 0: 2e-5 to 1e-3). That is genuine: once on the floor the routes coincide, and the window carries little information clock-free. All but one of these windows are labelled non-informative. G start 19, window 2 (sweep truth) is labelled informative: its cell turns just above the floor, and there the clock-free arm cannot tell the sector from the sweep (route distances 0 against 1.9e-5). Every other statistic is equal to v3's (|difference| ≤ 1e-12).
- **Blurred synthetic windows** (seeds 5000–5199, not the run's; 6,000 windows × 3 hypotheses × 2 arms at each blur): at blur 0.001, 0.01 and 0.1, **0 of 18,000 route statistics changed and 0 of 6,000 decisions changed**. On default-range starts the v3 target was already long enough. The change matters only on the grid's far, low starts.
- **Far, low starts** (review, 30 starts that are not the run's, departures 1.2–3.0, heights 0.05–0.6): the rule changes 3.9% of single-window route decisions at blur 0.001 and 1.6% at 0.003. Every change is toward the sector or the sweep, none toward the tent. The tent's window error rises (72 → 145 of 1,800 at 0.001) and the sweep's falls (1,501 → 1,466); on informative windows the changes are a few in 336. From blur 0.01 up, at most 1 of 5,400 decisions changes. The mechanism: sector and sweep cells reach the floor sooner, and once routes are followed on, a fast drawing's floor slide passes near the end of a slower cell's window. **Expected in the run:** on the grid stratum at blur ≤ 0.003, the route arm's lean on floor and landed windows moves further toward the sector and the sweep than under v3.
- **Cost:** 56.8 ms (D) and 57.3 ms (G) CPU per noisy world, against 45.9 and 50.5 under v3. At large blur the receding margin 3σ + 0.01 extends every route. The run is about 130 CPU-minutes (2.2 core-hours) and about 29 minutes of wall time with 5 workers (§9.2), 24% of the 2 h wall cap. CPU is reported, not capped (§9.4, v3).

**Review:** starscream, `review-v4.md`, pass with changes; required R1–R4 and advisory A1–A4 applied (§5.5 items 3, 4, 6; §7.2; §9.2; §12; this section).

**Unchanged:** every threshold (F1's bounds included), σ value, draw and look count, seed, key, the other arms, tie rule, horizon, the wall cap, S1 and its counts. F1(i)'s reading is unchanged; the statistic it bounds changed.

## 17. Version 5 (2026-10-27): re-pin after the #34 housekeeping (tracker #39)

**Status: PREPARED, NOT IN FORCE.** Written on branch `claude/obelisk-head-handover-a8d468` (package at c0f5c20) by quintus-prime for tracker #39. It is put to Will before it is used, as the earlier re-pins were: the flow protocol's v3 (its §11) on Will's "Yes, put the fix and the identifiability protocol on main, re-pin the protocol, and start the motion test" (2026-10-24), and its v4 (its §12), the last re-pin, on his "Yes: fix the three numerics defects, re-date the protocol, and rerun only the affected jobs." (2026-10-25). This protocol's own re-pin, v3 (§15), was issued at the lead's request within that chain. Until Will's word covering v5 is recorded here, quoted and dated, v4 governs, and no run under this protocol can start from this branch (its package no longer matches the v4 pins; the driver refuses). v5 moves together with the flow protocol's v5 (its §13); neither is in force without the other, because §10 ties this protocol's pins to the flow test's recorded blobs.

**Reason.** Housekeeping, tracker #34 (`records/runs/20261026-software-housekeeping/`; owner ratchet, review starscream pass with changes, errata applied; the recheck (pass) reviewed 4139367, and c0f5c20 records it; the package is identical in the two commits): the law's status strings now state W-030, and `polar.tan_minus_angle` and `polar.tent_solid_angle` read their series coefficients from tuples built once at import (about 60% of this run's decision-side CPU went to recomputing them, §15). **No criterion, check, threshold, seed, grid, σ value, draw or look count, key, arm, score, tie rule, horizon, stop rule (S1 and its counts), headline, cap, timeout, queue order or budget changes.**

### 17.1 The pins

§2.5's package list reads, from v5:

| file | v4 pin | v5 pin | what changed |
|---|---|---|---|
| flow.py | 694ee7f4f492 | **e95d53385ea6** | docstrings, comments, and the three status string constants; no other executable line |
| polar.py | 18dc8c661cb8 | **d218bc27c520** | via 2cfb7bebe382 (851ee06, tracker #7, docstring only, on main); then the two Horner loops read precomputed tuples of the same floats (#34) |
| worlds/flow_world.py | cb0d33e1a421 | **f2e499c779e5** | docstring only |

Unchanged, and still pinned: regions.py 6fff659ebe70, window.py 7b034de22895, normalize.py df955819509d, cells.py d38ca69ad3b9, geometry.py bfa15e79a747, worlds/reading.py 47b0e0d817c6. The decision-side pins of §13 are unchanged: `lik.py` c94086e7cf8a, `build_cache.py` 9f6ead3aa121, `_load.py` c7c55fb3b956. Interpreter `/usr/bin/python3` 3.9.6, as before.

Verified for #39 with `git hash-object` on the committed files at c0f5c20, and on HEAD and the working tree, which agree (`records/runs/20261027-protocol-repin/verify_repin.py`, `verify-output.txt`). On `main` (779d15c at the time of writing) flow.py and worlds/flow_world.py are at their v4 blobs and polar.py at 2cfb7bebe382, neither a v4 nor a v5 pin; the v5 pins match `main` only once c0f5c20's package files are merged, on Will's word.

**`lik.py`'s integrator copy (§5.2).** §5.2 says the copy was taken from flow.py at blob 694ee7f4f492. With docstrings removed, flow.py e95d53385ea6 differs from 694ee7f4f492 only in the three status string constants, which the integrator never reads, so `lik.py` remains a copy of the v5 flow.py's executable code. `lik.py` is unchanged and needs no re-pin; §5.2's blob reference stays as history.

### 17.2 Why no outcome changes

The argument is the flow protocol's §13.2, restated for this protocol's inputs:
- **Whole scope:** between this protocol's v4 run base (main 20830bb) and c0f5c20, the only files changed under `package/src`, and among the decision-side pins, are the three above (`verify-output.txt` section 3).
- **flow.py and worlds/flow_world.py:** no executable change apart from the three strings; none of them reaches a job (§4 passes no strings; F3 enforces the whitelist).
- **polar.py:** bit-identical by construction on every input (same floats, same operations, same order), confirmed from the diff by the reviewer (`review.md`).
- **Measured, as corroboration:** `compare-after-errata-output.txt`, 2,633,302 values, 0 differing, on the final tree. The comparison includes this protocol's strata: D seeds 0–199 (tent, sweep) and 0–19 (sector), and the 25 G starts × 3 drawings. For each it compared every record and trajectory number of `generate_flow_world(seed, 1, 6, 0.25)` and the landing record `run(max_time=50, max_steps=200000)`; for D tent and sweep it also compared `lik.predict_landing` and `lik.predict_end(0.25)` with exact gradients. In all, 3,465 items.
- **The sector grid, checked whole:** the #34 measurement did not exercise the sector decision side through the grid (the cache). The grid is checked as a whole instead. Rebuilt on the v5 files (`build_cache.py 0.005 0.005 1.9 5`, the driver's grid arguments, `/usr/bin/python3`, package resolving to this worktree), it hashes to **5ec09901ab5199ccddd8946c2c515a40c839dfb9** (`git hash-object`), the cache blob both v4-era runs of this protocol logged (`records/runs/20261025-ident-test/run.log` and `records/runs/20261025-ident-test-v4/run.log`, line 3: 5ec09901ab51). starscream rebuilt it first (`records/runs/20261027-protocol-repin/review.md`, item 10); the owner reproduced it for #39 (64.6 s wall, same blob; `errata-applied.md` there). The whole sector grid the forward model reads is therefore byte-identical under v5.
- **Not exercised by any check:** the sector generating side at D seeds 20–199, which rests on the construction argument. V1(a)–(d) are not a backstop for this: they compare the cache and the forward model with the same package in one run, so they cannot see a difference between v4 and v5.

So **no outcome on any frozen start or grid changes**: the truth records, the forward model's predictions, the sector grid (byte-identical, above), and every decision of the v4 run (`records/runs/20261025-ident-test-v4/`, COMPLETE) are what the v5 blobs give. The §7.1 predictions, S1's counts and the §9 estimates stand. The speedup can only lower the estimates; they are not re-measured, and the 2-hour wall cap is unchanged.

### 17.3 The gate under v5 (a rule)

§10 requires the flow test's recorded pinned blobs to equal §2.5. The gate evidence, `records/runs/20261025-flow-test-rerun/`, recorded the v4 blobs (`run.log`, CHECK line; `RESULTS.md` header). Read literally under v5, the gate would fail against evidence whose every number the v5 blobs reproduce. There are two honest ways out: rerun the flow test on the v5 blobs, or accept the v4-blob evidence by an explicit rule. **v5 takes the rule.**

**Rule G5 (frozen; bound to the v5 pins).** The gate's row check is unchanged. Its blob check passes if and only if, for each of the nine package files of §2.5, the blob recorded in the gate run's `run.log` CHECK line equals the v5 pin. There is one exception: for exactly these three files, the recorded blob may instead be the v4 blob in this table.

| file | v5 pin | accepted recorded v4 blob |
|---|---|---|
| flow.py | e95d53385ea6 | 694ee7f4f492 |
| polar.py | d218bc27c520 | 18dc8c661cb8 |
| worlds/flow_world.py | f2e499c779e5 | cb0d33e1a421 |

- No other recorded blob is accepted, including polar.py 2cfb7bebe382: no gate run recorded it, and the rule covers only the transitions the cited record covers.
- The gate evidence stays `records/runs/20261025-flow-test-rerun/` unless a later version names another.
- The run folder of any v5 run quotes the gate rows, as §10 already asks, and states that the gate evidence ran on the v4 blobs and is accepted under G5.
- **Bound to v5, no chaining.** G5 holds only for the v5 pins. It does not carry into a later version unless that version restates it, and it does not chain: no recorded v4 blob is accepted for a later pin through v5.
- **Will's word.** G5 is not in force until Will's own word covering it is recorded with v5's (status line above). Accepting evidence recorded on other files is his decision, not a consequence of the re-pin.

**Why the gate may accept this evidence.** The gate is satisfied by verdicts, and each verdict is a function of numbers. §17.2 and flow §13.2 show that every number is the same double under the v4 and v5 blobs. The two pin lists name the same computation. The acceptance rests on the cited record, and on nothing weaker.

**Why not a rerun.**
1. A rerun recomputes the same 151 jobs on the same finite set of starts. It is weaker evidence of identity than the construction argument, which covers every input, and than the measured comparison, which already covers the flow C7 grid and this protocol's strata. #34 itself declined a faster series on the same principle: identity shown only by measurement on finite grids is weaker than identity by construction.
2. Every start of the flow rerun is already a repeat (its RESULTS, review F1). A rerun on the v5 blobs would cost about 37 minutes of wall time and 3 core-hours (the v4 rerun's `run.log`: 2,229 s wall, 10,658 s CPU) and produce no new information about the law or the software.
3. Its only visible change would be the status text (§17.4), which no criterion reads.

**The standard (frozen; what G5 meets, and what any later acceptance of this kind must meet).** A version of this protocol may let the gate accept a blob recorded on files other than its own pins only for files whose change is one of:
- (a) **text that never reaches a number or verdict:** docstrings, comments, or constants shown not to reach any number or verdict, checked on the parsed source (source compared with docstrings removed, and every use of each changed constant traced); or
- (b) **bit-identical by construction on every input:** the same floats meet the same operations in the same order, argued from the diff and independently reviewed.

Measured equality on finite grids corroborates (a) or (b) but never suffices on its own. Any such acceptance needs Will's own word. G5 meets the standard: flow.py and worlds/flow_world.py by (a) (§17.1, flow §13.2 item 2, `verify-output.txt` section 4; starscream's review traced the strings, `review.md` item 5), polar.py by (a) for 18dc8c6 → 2cfb7be and (b) for 2cfb7be → d218bc2 (the #34 owner's argument, confirmed from the diff by the #34 reviewer and again by the #39 reviewer, `review.md` item 4). A later change that meets neither (a) nor (b) needs the flow test rerun on its own files.

**What keeps the rule honest.**
- **It is narrow.** It accepts exactly three recorded ids, named here, on exactly the evidence named in §17.2. Any other change to a pinned file makes the gate fail as §10 says.
- **It can lapse, and one detector runs in every v5 run.** If any computation on the v5 blobs of a value the cited record covers differs from the v4 record at any bit, G5 lapses at once, the gate is closed, and the lead takes both protocols back to scoping. Such a computation could be a flow-protocol job or any other recomputation. The scheduled detector is the cache: after J0's grid build, the v5 driver computes the cache's `git hash-object` and requires it to equal 5ec09901ab5199ccddd8946c2c515a40c839dfb9 (§17.2). Any other hash means G5 has lapsed: the driver stops after J0, no scoring job starts, and the record says so.
- **The evidence is on the final files.** The v4 re-pin (flow §12.1) required a carry check that recomputed jobs, because that fix's bit-identity comparison had run on pre-errata blobs. Here the comparison ran on the final, post-errata tree (`compare-after-errata-output.txt`, 2026-10-27), and polar.py, the only file with an executable change, is untouched since the #34 reviewer's independent reproduction at 2212968.

**Mechanism.** Driver changes for ratchet, checked against this text by the driver review before any v5 run, as §2.5 says:
- `run_ident.py`'s `PINS` take the v5 list;
- its `check_gate` blob comparison implements G5 (the table, and nothing else);
- after J0's grid build it logs the cache's `git hash-object` and stops the run if it is not 5ec09901ab5199ccddd8946c2c515a40c839dfb9 (G5 lapsed);
- its selftest includes a recorded polar.py 2cfb7bebe382, and a recorded flow.py at any id other than the two in the table, and expects a gate failure for each, and a cache of another hash and expects the stop.

### 17.4 The existing v4 run, and the status text

- **The v4 run** (`records/runs/20261025-ident-test-v4/`) ran on the v4 blobs and stays a v4 record. Nothing in it is relabelled, and it is not rerun. Its numbers stand for the v5 blobs unchanged, by §17.2. Any later citation of it as describing the v5 package cites this section.
- **Status text.** The run's outputs carry no status string: 0 occurrences of the old string in its 1,956 job files, `state.json.gz` and `report.json`. Its RESULTS.md quotes the old string once, as stale, and that dated remark stays as written. §2.5's note that `flow.LAW_STATUS` is stale is retired for v5 runs: the string now states W-030. RESULTS of any v5 run still quotes W-030's scope from §0.
- **The gate file.** The flow rerun's `criteria.json` carries the old string 24 times, all under `recorded/worlds/<drawing>/per_world[]/law_status`, and none in the `criteria` rows that the gate reads. The same string appears in 48 of its 151 job JSONs. This is a text difference only. The gate reads verdict rows and the run.log CHECK line, never `law_status`.

### 17.5 Review

The pins, §17.1, §17.2 and §17.4 change no check's reading. G5 (§17.3) changes how the frozen gate of §10 is read. Both v5 amendments, with G5, were reviewed by starscream (`records/runs/20261027-protocol-repin/review.md`, pass with changes, six findings). The owner's errata are in `errata-applied.md` there. In this section they state G5's standard positively and bind G5 to v5 (F1), replace the V1(a) backstop with the cache-hash check (F2), and correct the quoted authority (F3) and the recheck's commit (F5).
