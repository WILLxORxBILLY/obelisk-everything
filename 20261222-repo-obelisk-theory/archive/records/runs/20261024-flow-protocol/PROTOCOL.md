# Frozen protocol: the first synthetic test of the declared "shrink fastest" law (tracker #24)

```text
owner: quintus-prime (worker session, worktree blissful-wing-0015ba, branch claude/flow-protocol-5dca77)
reviewer: starscream          tracker: #24          base: main e482549
status: PROTOCOL, frozen before any run. Nothing here has been run beyond the smoke checks in §9.
  Nothing is adopted. The run itself needs Will's approval as a bounded item (§7).
version: 4 (2026-10-25): re-pin after the #28 numerics fix, the rerun set, and C10's second clause
  replaced by (ii′), subject to Will's word (§12.2, "Authority"); no threshold or setting changed. v3 (2026-10-24) was a re-pin (§11);
  v2 the reviewed version (review.md; errata in §10). Any change after the run starts is a new
  version with a dated reason (§5.6).
pending: version 5 (2026-10-27, tracker #39), a re-pin after the #34 housekeeping (§13), PREPARED and NOT IN
  FORCE until Will's word is recorded; v4 governs until then.
```

## 0. Authority and scope of the law

Will, 2026-10-24, W-030 (`theory/APPROVALS.jsonl` on `claude/obelisk-main-takeover-33ceb4`, 77c60c5), verbatim **"okay agreed"**, to the question *"Do we adopt 'each cell moves to shrink its drawn region fastest' as our own declared rule for test worlds?"*. The recorded scope, quoted:

> Adopts the law ONLY as a declared synthetic law for driving test worlds and experiments: it is labelled ours and is not a claim about real systems; it says nothing about H1 (the surface as an asymptotic limit stays as written; the law's finite-time landing is a property of the law); the speed law (gradient, or gradient scaled by departure) and whether activation enters at all stay explicit declared choices, activation off unless Will says otherwise (standing fact: activation's relation to shape unspecified). The drawing rule stays unselected (D6, #8); the tent is the default selection for testing only (Will: 'tent as well', then 'Idk').

Everything below is inside that scope. The test asks whether a declared synthetic system behaves as declared and computed in advance, and whether the reading pipeline reads it correctly. It does not ask what real cells do, which drawing is right, or whether H1 holds.

## 1. The question

**In Will's plain words (one sentence):** *If every cell in a made-up test world moves the way that shrinks its drawn region fastest, does the software's record of that world show what we worked out beforehand (the drawn region never grows; a lone cell heads in toward the cone and down toward the floor and lands on the cone in a limited time, at the height the earlier map gives; two neighbours drift a little toward each other but land apart), and does the reading step give back the answer we built into the world, under each of the three ways of drawing the region?*

**What a yes means for the record.** Every acceptance criterion in §5 passes in every stratum it claims. The record then says: under the three drawings and the declared settings, the package's implementation of our declared law behaves as the earlier computations and short proofs predicted, on starts not used in development (C8 and C9's start (0.8, 0.8) excepted: they repeat #21 on purpose); and, on gaps produced by that dynamics, the reading step applies the declared sign convention and normalizations, routes the declared-off, missing-L2 and contradictory windows to the right status, and reports the numbers it was given. W-030 already permits using the law as a declared driver for test worlds; a yes adds only that the implementation is faithful at these settings, so later synthetic tests (for example the identifiability scope, #22, out of scope here) can rely on it. It is simulation success plus semantic fidelity of the reading pipeline on a declared synthetic system. It is not empirical validation, not evidence about real systems, not evidence for any drawing, and not a ruling on H1, the speed law or activation.

**What a no means for the record.** At least one criterion fails, in a named stratum (drawing × criterion). The record states which, with the numbers. A failed law-side criterion means either the software does not implement the declared law faithfully or an earlier computed claim (#20 W1–W3, #21 §4) is wrong for that drawing; the run record must say which, by diagnosis, before the law is used as a driver again under that drawing. A failed reading-side criterion means the pipeline misreads a dynamics-driven world, with one attribution rule: a window that fails both C1 and R1 is a law-side or numerical failure, not a reading failure (R1 is equivalent to C1 plus the sign convention in resolved windows). No threshold is moved after the run (§5.6). A no is a result, kept as a record.

An INCOMPLETE stratum (coverage short, or a job stopped by the budget, §7) is neither yes nor no for that stratum; the overall answer is then "not established".

## 2. The declared system

Every item here is a declared choice, not a consequence of the geometry. Parameter names are the package's (`obelisk.flow.FlowSetting`, `obelisk.worlds.flow_world.generate_flow_world`, `obelisk.regions`), confirmed by the smoke check (§9).

### 2.1 The drawing

`FlowSetting.drawing`. Three arms, run on identical starts: **`"tent"`** (the default selection for testing; not a ruling), **`"sector"`**, **`"sweep"`** (comparison arms). The *driving* drawing is the one whose gap the cells descend; every world is also read under the other two. Tent results are reported first; no arm is privileged in any criterion.

### 2.2 The law

velocity_i = − speed_i × grad_i gap(configuration), gradient in the cell's Euclidean coordinates (x, y, height). The metric that makes "steepest" mean this (Euclidean in x, y, h) is a declared choice (research-packet review F3).

- **Speed law:** `speed_law="gradient"` (speed equals the pull) for every criterion except C9. This is the default *for testing*, not a selection. `speed_law="gradient_x_departure"` (speed dies at the surface) is run only in C9, a small side arm. Neither is selected by this test.
- **Activation:** `activation="ignored"` everywhere. `"speed_factor"` is never used. Activation values are carried on world records (seeded, §3.1) and must not move any cell (C0).

### 2.3 Boundaries (the package's declared domain choices)

- The floor: height held in [0, `h_max`]; at the floor a downward component is dropped and the cell slides. `h_max = 0.999` (default `H_MAX`). Starts outside [0, `h_max`] are refused.
- The cone: cells never enter it. A cell whose departure falls to `land_tol = 1e-9` (default `LAND_TOL`) is landed and stops; a crossing step lands it on the surface along its radius.
- "Landed on the floor's rim" (used in C7) is declared here as: landed with height ≤ 1e-6.

### 2.4 Integrator and numerics (defaults unless stated)

- Explicit midpoint (RK2); each step moves a cell at most `max_step` and at most `surface_fraction = 0.1` of its departure.
- `max_step = 0.005` for lone-cell runs (C3, C5–C9); `0.0025` for the step-halving check (C6); `0.01` for two-cell and three-cell runs (C1, C10, C12, worlds), as in #21's two-cell runs and its report K.
- `fd_step = None` (1e-6 on closed forms, 1e-4 on N-cell volumes).
- `section_settings = {}` → `regions.Z_SUB = 6`, `Z_ORDER = 8`, `PROBES = 32`; `sector_settings = {}` (`polar.sector_rule` defaults).
- `run(..., max_steps=20000)` default, per call.

### 2.5 Choices this test inherits and does not vary (listed so none reads as forced)

The world distribution (§3.1: `height_range=(0.4, 0.85)`, `r_range=(0.6, 1.6)`, even azimuths jittered by ±15 % of the spacing, the package's `_start`); three cells per world; the record interval and horizon (§3.2); the normalization scale (the driving drawing's gap at the first record, the package default, used for all three readings); both admissible normalizations (`signed_unit_fraction`, `signed_tanh`); `presence_gate=None`; the L2 values (§3.3); the resolution tolerance ε (§5.1); the grids in §5. (Listed for visibility, not a protocol setting: from v4 the package's covered-gradient convention, §12.2.) Changing any of them is a new protocol version.

### 2.6 Frozen software and interpreter

Package files at main 724b89b (v1–v2 pinned main e482549, v3 main 3bc4647; see §11, §12), git blob ids (the driver records and checks them before running):

```text
regions.py 6fff659ebe70   flow.py 694ee7f4f492   polar.py 18dc8c661cb8   window.py 7b034de22895
normalize.py df955819509d   cells.py d38ca69ad3b9   geometry.py bfa15e79a747
worlds/flow_world.py cb0d33e1a421   worlds/reading.py 47b0e0d817c6
```

Interpreter `/usr/bin/python3` (3.9.6), standard library only; modules loaded from the run's own worktree without the package `__init__`, as `records/runs/20261023-flow-tent-default/_load.py` does. If any blob differs at run time, the run does not start.

`flow.LAW_STATUS`, which `read_flow_world` writes into every result, reads "a declared synthetic law under test (not ruled by Will; not a truth about systems)". The string predates W-030 and is stale on "not ruled by Will"; the driver may not change it. RESULTS must quote W-030's scope (§0) as the current status and say that the string is stale.

The driver (`run_protocol.py`, in the future run folder `records/runs/<date>-flow-test/`) is written by ratchet against this protocol and checked by starscream for agreement with it before it runs. It may not modify the package. If the package raises on a job, that job FAILS and is recorded; nothing is patched mid-run.

## 3. The worlds

### 3.1 Starts

Three-cell worlds from `generate_flow_world(seed, n_cells=3, ...)` with the package's seeded `_start` and the defaults of §2.5; activations seeded by the same generator in `activation_range=(0.5, 1.0)`, carried, unused.

**Seeds 101, 102, 103, 104, 105, 106, 107, 109**, each run under each driving drawing: **24 worlds**. Seed 3 (report K) and every seed below 101 are development seeds and are not used. The starts of seeds 101–110 were computed in the smoke check (positions only, no motion): seeds 101–107 and 109 each form a single wedge group of all three cells at t = 0, so every world begins with a three-cell interaction; seeds 108 and 110 start as two groups and are excluded by that positions-only rule, decided before any motion was computed. No seed is replaced or added after the run starts.

Expected coverage (starscream's lone-cell approximation, review F3: each cell evolved as if alone, so real attraction lengthens the interacting phase a little): over seeds 101–104, interacting windows tent 16, sector 21, sweep 8; still windows tent 68, sector 37, sweep 76. Over the eight seeds roughly double: about 32, 42 and 16 interacting windows, against the coverage threshold of 8 per drawing (C1), so the threshold is expected to be met with margin under every drawing.

Hand-made starts (lone cells, pairs, the tucked cell) are listed with their criteria in §5.

### 3.2 Moments and windows

`interval=0.2`, `n_records=31`: records at t = 0, 0.2, …, 6.0; **30 windows** per world, windows `w` = (t_w, t_{w+1}]. Cells not landed by t = 6 stay unlanded (reported). Every window is read forward; windows 0–29 are also read reversed (§4.1).

### 3.3 L1 and L2

- **L1** = 1 in every window except **window 4**, declared inoperative (`inoperative_windows=(4,)`).
- **L2** is a supplied scalar per window (D5 open; never computed from cell activation): `l2` supplied as the list the package would draw by default (`random.Random(seed + 1)`, uniform(0.2, 1.0), one per window, in order), except **window 4 set to `None`** and **window 6 set to `None`** (unsigned). An inoperative window carries no supplied L2: the State Law core reads L1 = 0 with a known positive L2 as *contradictory* (`window.assess`, pairing `inoperative_with_known_positive_activation`). `None` (not supplied) is chosen over 0.0 because 0.0 would assert a zero activation, which nothing here supplies.
- **Contradictory check (R4b):** window 4 is also read a second time with L1 = 0 and its default positive L2 (the value the list would have held); that reading is planted *contradictory*. The driver writes the list to its output before reading.

### 3.4 Strata of windows (for the driving drawing)

- *forward-moved*: L1 = 1, L2 given, some cell moved.
- *resolved*: forward-moved with |start gap − end gap| > ε (§5.1). *below resolution*: the rest of forward-moved.
- *still*: no cell moved (all landed or frozen), L1 = 1, L2 given.
- *interacting*: some wedge group (`regions.components`) of the unlanded cells, frozen covered cells included, has two or more members at the window's start; *lone-only*: otherwise.
- *inoperative*: window 4. *unsigned*: window 6.

## 4. Measurements

### 4.1 Per window (worlds)

`read_flow_world(world)` (which calls `reading.read_drawings_window`), giving per drawing (tent, sector, sweep): `start_gap`, `end_gap`, the bracket, and for each normalization in `ADMISSIBLE` the State Law result (`status`, `raw_change`, `l3`, `v`, `numeric_zero`); plus `interior_share`, `routes`, `planted_sign`. The **reversed** reading calls `read_drawings_window(conf[w+1], conf[w], ...)` with the same L1, L2, scale; its planted sign for the driving drawing is −1 where some cell moved.

**Direction-wise reach split:** `regions.window_split(before, after, drawing, n_tilt=45, n_az=45)` for windows 0, 1, 2, 3 of every world, under all three drawings: `gained`, `lost`, `net`; and the consistency gap |net − (end_gap − start_gap)|.

**Step-level gaps:** for seed 101 under each driving drawing, and for every C10 and C12 run, the driving drawing's `regions.drawing_rule` (gap and bracket, for ε) at every distinct step time in the trajectory (configurations rebuilt from the trajectories). `flow.drawn_gap` gives no bracket and is not used for ε.

**Driver guards (not criteria; a guard failure makes the world's criteria FAIL):** (i) `generate_flow_world` discards each interval's `run` status, so the driver checks that every interval's trajectory reaches t0 + interval or every cell is landed (no silent stop at `max_steps`); (ii) for the first window of each world in which a cell moves, `flow.run` from configuration w with `world.setting` and `max_time=interval` must reproduce configuration w + 1 to 1e-9 in every coordinate (not bit for bit: configurations store height, azimuth and departure, and x, y are rebuilt from them) (a world run under a different drawing than it reports would fail this).

### 4.2 Hand-made runs

Per run: the trajectory (time, x, y, height, departure) at every step; landing time and point; for pairs, the angular separation at every step; for the tucked cell, `regions.member(p, o_t, drawing)` at every step.

### 4.3 Derived statistics

Counts per stratum and drawing; the largest rise of the driving gap (absolute and in units of ε); the fraction of resolved windows in which each non-driving drawing also fell; per arm, the world cells' landing heights and times and the end separations; the split's gained share gained/(gained + lost).

## 5. Planted truths and acceptance criteria

### 5.1 Tolerance for "the gap rose"

For a pair of moments, ε = ½(upper − lower)_start + ½(upper − lower)_end + 2e-6, from the `RuleVolume` brackets (`regions.drawing_rule`; sector from `polar.sector_rule`). The 2e-6 floor is twice the agreement level of the tent/sweep sections with an independent code (#21 review, F3). A rise larger than ε is a violation; every rise above 0 is also counted and reported.

### 5.2 Kinds of criterion

- **F (fidelity)**: the outcome follows from the declared equations. It tests the software, not the law, and is labelled as such; it cannot fail except by a bug or inadequate numerics.
- **O (open prediction)**: computed, not proved, for at least the named drawings, on starts not used in development. The law-plus-drawing can fail it.
- **R (reading)**: semantic fidelity of the pipeline against planted truth.

### 5.3 Criteria

| id | kind | what | pass (fail is any violation) | runs needed |
|---|---|---|---|---|
| **C0** | F | activation does not enter the law | `velocity` identical (==) with each world's seeded activations and with all activations 1.0, at the t = 0 configuration of every world | 24 worlds (t = 0 only) |
| **C1** | O (F for the exact flow) | **the driving drawing's gap never rises** | 0 rises > ε: across every window of every world; at every recorded step of the seed-101 worlds, the pair runs (C12) and the tucked runs (C10); each drawing separately; interacting and lone-only separately | 24 worlds; coverage ≥ 8 interacting windows per drawing (expected about 16–42, §3.1) **or** ≥ 100 interacting steps in that drawing's step-level checks; else that stratum INCOMPLETE |
| **C2** | O for sector at s > √2; F otherwise | **a lone cell sets off inward and downward** | on the frozen grid (heights 0.025, 0.075, …, 0.975; departures 0.003, 0.03, 0.3, 3, 6; 100 starts, 43 with s > √2): `gradient` r- and h-components both > 1e-9, every start, each drawing. Prior record: the open part (sector, s > √2) already had 0 violations in 112 (#21) + 171 (smoke, §9) + 6772 (research-packet review) earlier checks, so a pass here is a repeat on fresh starts, not a new kind of success | 300 gradient calls |
| **C3** | O (sector s > √2), F (tent, sweep) | **a lone cell keeps going in and down the whole way** | in every lone run of C6–C8: height and departure non-increasing at every step (tolerance 1e-12) and landing height ≤ start height | 78 starts × 3 drawings |
| **C4** | F (plumbing; degenerate as built: lone runs start at azimuth 0 and the lone gradient is radial, so y stays exactly 0) | a lone cell keeps its direction around the axis | \|Δ azimuth\| ≤ 1e-12 rad in every lone run | as C3 |
| **C5** | F (all three: closed forms; the tent's expansion is #20 W2, the sweep's gap is the tent's times a factor smooth in h, the sector near the surface has s < √2 and a closed form; the sector's expansion is not written) | finite-time landing: the pull goes as the square root of the departure | expected: `pull_size` ratio between d = 1e-4 and 1e-5 equal to √10 = 3.16228 within 0.5 % at h = 0.2, 0.5, 0.8, each drawing (the h = 0.5 entries repeat #21's printed 3.163, 3.164, 3.163); tent `pull_size`/`tent_pull_asymptote` = 1 within 1 % at d = 1e-3 (#21: 0.02978 / 0.02981); every C7 run lands (status "landed") with a finite time | 9 + 162 runs |
| **C6** | F (numerics) | step adequacy | C7 runs at `max_step` 0.005 and 0.0025: \|Δ landing height\| ≤ 1e-3 and \|Δ time\|/time ≤ 2e-3 at every start; a drawing failing C6 has C7 marked INCOMPLETE (numerically inadequate), not FAIL; C3 and C5 on the same runs are unaffected (their claims do not depend on the step) | 54 × 3 × 2 runs |
| **C7** | O | **the landing-height map** on fresh starts | grid: heights 0.15, 0.25, …, 0.95 × departures 0.1, 0.3, 0.6, 1.0, 1.5, 2.5 (54 starts; r = 1 − h + d). (a) landing height sector ≥ tent − 1e-3 and tent ≥ sweep − 1e-3, each at every start (the number of starts that land on the rim under all three drawings, which pass (a) and (b) trivially, is reported); (b) at each start height, landing height non-increasing in departure (tolerance 1e-3); (c) at each start height, the rim landings form an upper set in departure; (d) every landing on the floor's rim or elsewhere on the cone surface, never at the apex (the surface part holds by construction: landing projects onto the surface; the open part is "never at the apex" and where on the surface) | 54 × 3 runs |
| **C8** | F (regression) | reproduce #21's landing table | the 24 starts of RESULTS §4's table that lie outside the cone (h 0.9, 0.7, 0.5 × r 0.6, 1.0, 1.5; h 0.3, 0.1 × r 1.0, 1.5; every h × r 2.0, 3.0; and (r, h) = (0.3, 0.9)) within 1.5e-3 of the printed three-decimal values, and rim where printed | 24 × 3 runs |
| **C9** | F | the slowing speed law never lands, on the same path | `speed_law="gradient_x_departure"`, starts (r, h) = (0.8, 0.8), (1.0, 0.5), (2.0, 0.6), each drawing, `max_time=50`: no landing; departure strictly decreasing; end point within 1e-3 of the `"gradient"` run's path (polyline distance) | 9 runs |
| **C10** | F | a tucked cell is frozen | o = (3, 0, 0.9), p = (2, 0, 0.6), each drawing, `max_time=1.0`: p's position bit-identical across every step whose start and midpoint configurations both have p covered with p at least 1e-4 (the fd step) inside o's region (membership of p shifted by ±1e-4 along each axis); and the first step at which p moves is within one step of the first step at which p is uncovered (v4 restates this second clause, §12.2). Uncovering time reported | 3 runs |
| **C11** | O | **neighbours never push apart** | 36 cases: the 6 unordered pairs of places (h, r) from {(0.3, 1.0), (0.6, 0.9), (0.6, 2.0), (0.85, 0.5)}, the first-listed place at azimuth 0, the other at 10°, 20°, 30°, 50°, 70°, 90°. Sign convention: velocity = −gradient; "toward" is the azimuthal component of a cell's velocity in the direction of the shorter arc to the other cell. Each gradient is computed at `fd_step` 1e-4 (default) and 5e-5; noise n = \|difference\|. Pass: for each uncovered cell, toward-component ≥ −max(1e-6, 3n); covered cells exactly 0. Coverage (geometry only, `geo2.py`): overlapping-uncovered / covered = 32 / 4 (tent), 32 / 4 (sector), 30 / 6 (sweep) | 36 × 3 × 2 gradients |
| **C12** | O | **two neighbours drift together a little and land apart** | starts (h₁, r₁; h₂, r₂; angle): (0.45, 1.4; 0.45, 1.4; 40°), (0.45, 1.4; 0.45, 1.4; 90°), (0.75, 1.0; 0.6, 1.3; 40°), (0.75, 1.0; 0.75, 1.0; 90°), each drawing, until both land or `max_time=12`: (a) separation non-increasing at every step (tolerance 1e-6°); (b) final ≤ initial − 1e-3° (set by noise, not magnitude: 30 000 times the sector's measured 3e-8° plateau noise, #21 F1; it rejects zero drift; the drift itself is reported, §5.5); (c) final ≥ 0.5 × initial (a weak bound: it fails only for a gross attraction bug or a meeting) | 4 × 3 runs |
| **R1** | R (equivalent to C1 plus the sign convention in resolved windows; see the attribution rule, §1) | the reading applies the declared sign convention | driving drawing, every resolved window: status "reading" and `l3` > 0 under both normalizations; below-resolution windows: never `l3` < −ε/scale | 24 worlds; ≥ 10 resolved windows per drawing |
| **R2** | R (adversarial control; the algebraic mirror of R1, not independent evidence) | reversed records read as the opposite sign | every resolved window reversed: `l3` < 0 under both normalizations | as R1 |
| **R3** | R (holds by identity if positions are exactly unchanged; tests that landed cells do not jitter) | nothing moved reads as exactly zero | every still window: `raw_change` == 0.0, `l3` == 0.0, `numeric_zero` True, all three drawings | ≥ 3 still windows per driving drawing (expected about 70–150, §3.1; else INCOMPLETE) |
| **R4** | R | declared-off and missing-L2 windows are not read as numbers | window 4 (L1 = 0, L2 None): status "inoperative", `l3` None; window 6 (L2 None): status "unsigned", `l3` None; every world, all three drawings | 24 worlds |
| **R4b** | R | a declared-off window with a known positive L2 is flagged | window 4 re-read with L1 = 0 and its default positive L2: status "contradictory", `l3` None; every world, all three drawings | 24 worlds |
| **R5** | R (plumbing) | the reported numbers are the declared ones | `start_gap`/`end_gap` equal `drawn_gap` of the configuration under that drawing to 1e-12; `l3` equals `ADMISSIBLE[name](start_gap − end_gap, scale)` and `v` = `l2`·`l3` to 1e-15 relative | 24 worlds |
| **C13** | O (sector s > √2), F otherwise (law-side, not a reading test; was R6 in v1) | in lone-only windows every drawing falls, not only the driving one | every resolved lone-only window (strata over all unlanded cells, covered cells included, §3.4): each non-driving drawing's gap does not rise by more than its own ε | 24 worlds |

**Why C1 can fail although the exact flow cannot raise its gap.** For an exact gradient flow of a smooth function, d gap/dt = −Σ|grad_i|² ≤ 0, so C1 is a theorem there. The implemented flow is not that: the drawn gap has kinks where a cell becomes covered or uncovered and where wedge groups split; gradients are central differences across those kinks; the midpoint step is finite; the floor drops a component; landing projects onto the surface. C1 tests whether these do not break the descent at the declared settings. It is the main law-side test, together with C2/C3 (sector beyond √2), C7, C11, C12 and C13 (sector beyond √2), which rest on computation only. C5 is not among them: it follows from closed forms (F).

**Why C13 is expected.** Wedge half-widths are the same in all three drawings, so a lone cell is lone in all of them. Each drawing's one-cell gap increases in the cell's distance out and in its height (tent and sweep proved, #20 W1 and the research-packet review's F9; sector for s ≤ √2 reduced to a one-variable inequality that was evaluated numerically, not proved (minimum 9.13 against the required 3), and computed beyond), and the driving velocity of a lone cell has both components inward and downward (C2/C3), so every drawing's gap falls along a lone cell's path. Lone cells stay lone (wedges only narrow as R = r/(1 − h) falls; landed cells have zero-width wedges). The strata count every unlanded cell, covered ones included, because coverage depends on the drawing: a cell frozen under the driving drawing may be uncovered under another, whose gap then is not a lone closed form. In interacting windows no sign is planted for the non-driving drawings: they are reported (§5.5).

### 5.4 Adversarial score table (the criteria must reject these)

| adversary | passes | fails |
|---|---|---|
| reader that always returns status "reading", `l3` = +1 | R1 | R2, R3, R4, R5 |
| reader that ignores L1 and L2 | R1, R2, R3 | R4, R4b |
| reader that returns 0 everywhere | R3 | R1, R2 |
| flow that moves each cell as if alone (no interaction) | C2–C9 | **C12(b)**, C10 and C11's covered cases (a covered cell would get its own lone pull) |
| flow whose drawing label is wrong (moves by sector, reports tent) | C1 in lone windows, C2 | C8 (e.g. start (1.0, 0.9): tent 0.403, sector 0.552) |
| flow toward the apex, or with the vertical sign flipped | C4 | C2, C3, C7(d) |
| software in which activation moves cells | — | C0 |
| a coarse integrator (large `max_step` or `surface_fraction`) | most | C6 (declared inadequate, not a law failure) |

The no-interaction flow passes C11's uncovered cases because a zero pull is not "away"; C12(b) is the criterion that requires the attraction to exist, and C10 and C11's covered cases catch the missing coverage.

### 5.5 Recorded, not checked (expectations written now, no pass or fail)

- The split: under the driving drawing, `gained` can be positive in a window although the net falls (a lowered far cell's tent can stick out below the old tent near the floor). Reported per window with the consistency gap; a consistency gap above 5 % of |net| marks the 45 × 45 grid inadequate for that window.
- Non-driving drawings in interacting windows: expected to fall in most resolved windows; the fraction is reported.
- Per-arm differences on the same starts: world cells' landing heights and times, the C12 end separations and drifts, C10's uncovering times; interior share and routes.
- Whether any two cells in any world end within 5° of each other (a cluster); whether a covered cell occurs in a world.

### 5.6 Freezing rules

- Thresholds, grids, seeds, settings and strata are frozen at this version. A change after the run starts makes a new version with a dated reason; results under the old version are kept and reported.
- No result is dropped. A job that errors is FAIL for every criterion it feeds; a job stopped by the budget is INCOMPLETE (§7).
- Each criterion and stratum ends PASS, FAIL or INCOMPLETE; there is no other outcome (C6's "numerically inadequate" is INCOMPLETE for C7).
- The overall answer is **yes** only if every criterion is PASS in every stratum; **no** if any is FAIL; otherwise **not established**.

## 6. Evidence about the drawing rule, and what is not

Kept apart, as CLAUDE.md principle 5 asks:

- **Simulation success** (C0–C13): the declared synthetic system does what was predicted. Differences between the arms (the sector lands higher, the sweep lower; different landing times) are properties of *each drawing combined with our declared law*. They are not evidence that any drawing is the right one, because the law is ours and was chosen, not found.
- **Semantic fidelity** (R1–R5, R4b): on gaps produced by the dynamics, the reading pipeline applies the declared sign convention and normalizations, routes the declared-off, missing-L2 and contradictory windows correctly, and reports the numbers it was given, under each drawing. These are narrow checks (R1 is C1 plus the sign convention; R2 its mirror; R3 an identity on unchanged positions). Passing under all three says the pipeline does not prefer a drawing; it says nothing about which drawing Will should choose.
- **Empirical validation**: none. No data from any real system enters. Nothing here can validate the law, a drawing, H1 or any theory claim.

What *would* bear on the drawing rule is outside this test: Will's rulings on meaning (the near-apex picture, PLAN §2 item 1), and, later, empirical records placed by the ratification-reader protocol over time, if the identifiability scope (#22) shows the drawing is recoverable from motion. One outcome here is relevant to the drawing choice only in a limited, practical way: if a drawing fails C1 or C6 because its gap is too kinked for the descent at these settings, the record says that drawing is a poor driver for this declared law at these settings. That is a fact about the software and the law, recorded as such, not a reason to select or drop the drawing.

## 7. Budget

### 7.1 Measured timings (this machine, `/usr/bin/python3`, 10 cores)

- Smoke check (§9), seed-101 start, three cells in one wedge group: one `gradient` call tent 4.8 s, sweep 4.6 s, sector 0.12 s; one `drawn_gap` tent 0.25 s, sweep 0.25 s, sector 0.01 s. Two cells (C12 first start), tent: 0.77 s. A midpoint step is two gradient calls.
- #21 RESULTS / report outputs: report K (three cells, one interacting pair, tent, `max_step` 0.01, to t = 0.8) 201 s after the review's probe change (93 s before); two-cell descent to landing at probes 8: tent 423 s, sweep 198 s, sector 16 s (×≈2.2 expected at probes 32, from report K's ratio); one-cell landing maps: tent and sweep under 1 s, sector 86 s for 30 starts; reach grid 90 × 90, one cell, three drawings: 16 s.

Interacting phases cost most; a cell close to the surface has a narrow wedge and separates from its group, after which its gradient is closed form.

### 7.2 Estimate per job (single core)

Starscream's timing check (review F10): a three-cell tent `velocity` call 4.3 s, first dt ≈ 0.02, so about 7 minutes of computing per time unit of three-cell interaction, which lasts about 0.2–1.2 time units (one to six windows) before the wedges separate and gradients become closed forms; a far sector lone landing 13.8 s; `window_split` 45 × 45, tent, three cells, 13.7 s per window.

| job | count | estimate each | total |
|---|---:|---|---:|
| world, tent or sweep driving (3 cells, to t = 6) | 16 | 10–30 min | 2.7–8 h |
| world, sector driving | 8 | 1–5 min | ≤ 0.7 h |
| reading per world: forward, reversed, R4b, guards, 4 splits × 3 drawings | 24 | 4–6 min | 1.6–2.4 h |
| step-level gaps with brackets (`drawing_rule`), seed 101 | 3 | 5–15 min | ≤ 0.75 h |
| step-level gaps with brackets, C12 and C10 runs (≈ 1000 steps per tent/sweep pair run at ≈ 0.75 s) | 15 | ≤ 15 min | ≤ 2.5 h |
| C12 pairs, tent / sweep / sector | 4 / 4 / 4 | 10–20 / 5–10 / 1 min | 1–2 h |
| C10 tucked | 3 | ≤ 10 min | ≤ 0.5 h |
| C11 attraction grid (two fd steps) | 216 gradients | ≤ 2 s | ≤ 0.15 h |
| C2–C9 lone cells (sector quadrature dominates) | ~900 runs | — | ≤ 0.5 h |

**Expected total 9–17 core-hours.** Run as 5 worker processes on the 10-core machine (shared with arkenOS): **expected wall 2.5–4 hours**.

### 7.3 Hard caps and stop rules (frozen)

- **Hard cap: 20 core-hours of CPU and 8 hours of wall time for the whole run**, enforced by the driver; at either cap, running jobs are killed and no further job starts.
- Per-job wall timeouts: world 2 h; pair (C12) 1.5 h; step-level check 1 h; reading 30 min; every other job 30 min. Under load from arkenOS a timeout can bind; the job is then INCOMPLETE, which does not select which results pass.
- **Execution order** (a fixed queue; 5 workers take jobs in this order): C0; the 24 worlds (seed 101 tent, sector, sweep; then 102, 103, 104, 105, 106, 107, 109 in the same drawing order); C2–C9; C10; C11; the 12 C12 runs; each world's reading as soon as its world finishes; the step-level checks last.
- **Stop propagation.** A world that times out or errors makes its reading and step-level jobs INCOMPLETE (timeout) or FAIL (error); it does not stop other jobs. No job's outcome changes which later jobs run. A timed-out job is not rerun with other settings and no seed is replaced, so timing cannot select the surviving evidence. Partial output of a killed job is kept in the record and not used for any criterion.
- **Budget owner:** the lead, on Will's approval. Exceeding the cap needs Will's word again.
- Outputs: one JSON per job and a log with wall and CPU time per job, in the run folder; `RESULTS.md` with the criteria table (PASS / FAIL / INCOMPLETE per drawing and stratum), then starscream's review.

## 8. Out of scope

- **Identifiability** of the drawing from motion (PLAN §6, tracker #22, another session). No classifier, no inference of the drawing from records.
- **Any claim about real systems**; any empirical data.
- **H1** (the surface as an asymptotic limit): unchanged; finite-time landing under gradient speed is a property of the declared law (C5), and C9's slowing speed law is a fidelity check, not a proposal.
- Selecting the **speed law**, the **drawing**, or how **activation** enters; "L2 as speed".
- Worlds of four or more cells; clusters beyond §5.5's report; other world distributions.
- Lean or any theory carrier change; the viewer.

## 9. Smoke checks run while writing (seconds; scripts kept here)

`smoke.py` (20 s) and `geo.py` (1 s), loading `package/src/obelisk` from this worktree:

- Names and defaults confirmed: `FlowSetting(drawing='tent', speed_law='gradient', activation='ignored', max_step=0.005, fd_step=None, land_tol=1e-09, surface_fraction=0.1, h_max=0.999, section_settings={}, sector_settings={})`; `SPEED_LAWS`, `ACTIVATION_MODES`, `H_MAX`, `LAND_TOL`; `regions.Z_SUB/Z_ORDER/PROBES` = 6/8/32; `ADMISSIBLE` = `signed_unit_fraction`, `signed_tanh`; signatures of `generate_flow_world`, `run`, `window_split`.
- Seed starts 101–110 (positions only); timings in §7.1; the 36-pair coverage and that the four C12 starts are overlapping and uncovered and that p is covered by o under all three drawings (geometry only).
- After review, `geo2.py` (1 s, geometry only): coverage of the v2 C11 grid.
- C0 at the seed-101 start: velocities identical with and without activations (True).
- **Disclosure:** while checking that `gradient` runs on lone cells, the smoke check computed the start direction on a 171-start grid (heights 0.05–0.95 by 0.05; departures 0.005, 0.02, 0.05, 0.1, 0.2, 0.5, 1, 2, 4): 0 violations under all three drawings. That grid's outcome is therefore known, and C2 uses a different, offset grid that has not been run. No other outcome was computed.

## 10. What changed after review (v1 → v2; review.md, starscream, pass with changes)

- **F1 (required)** window 4 now carries no L2 (`None`), so R4 can pass; R4b added: the same window with its positive default L2 must read *contradictory* (§3.3, §5.3).
- **F2 (required)** C5 relabelled F for all three drawings, expected values written, h = 0.5 marked as a repeat of #21, removed from the law-side list.
- **F3 (required)** seeds 105, 106, 107, 109 added (108, 110 excluded by the positions-only single-group rule): 24 worlds; expected coverage written (§3.1); C1's coverage may also be met by ≥ 100 interacting steps.
- **F4** R6 moved to the law side as C13; strata now count every unlanded cell, covered ones included; the sector inequality stated as evaluated, not proved.
- **F5** C12(b) threshold 1e-3° (noise-based); drift reported; C12(c) labelled a weak bound.
- **F6** C10 requires stillness only on steps whose start and midpoint keep p covered by at least the fd step, and the first move within one step of uncovering.
- **F7** C11 uses unordered pairs at six angles (36 distinct cases), a noise floor from a second fd step, and a written sign convention; coverage recomputed (`geo2.py`).
- **F8** §1 reworded (what R1–R5 test; W-030 already permits the use; C8 and C9's (0.8, 0.8) are repeats); attribution rule for C1 + R1 failures; R1–R3 labels say what they are.
- **F9** C6 failure → C7 INCOMPLETE; C7(a) split into two inequalities with rim count reported; the stale `LAW_STATUS` string noted (§2.6).
- **F10** step-level checks use `drawing_rule` brackets and are budgeted; budget re-estimated (9–17 core-hours) and the cap raised to 20 core-hours / 8 h wall with 5 workers; driver guards for silent step-limit stops and drawing wiring; C2's prior record, C4's degeneracy and C7(d)'s by-construction part stated; adversarial table corrected.

## 11. Version 3 (2026-10-24): re-pin of regions.py

**Reason.** Will, 2026-10-24: "Yes, put the fix and the identifiability protocol on main, re-pin the protocol, and start the motion test". While wiring the driver on development seed 3 and hand-made configurations (never a frozen start), the run session (tracker #26) found two defects in `package/src/obelisk/regions.py` and fixed them there only (`records/runs/20261024-flow-test/FINDINGS.md`, `fix/RESULTS.md`; reviewed in `fix/fix-review.md`): (1) the exact-section tent volume split theta pieces on rounding-level ties when a cell hovered just above the floor (40–146 s per configuration, now under a millisecond; values elsewhere bit-identical, moves at most about TIE_TOL · a² · width, measured ≤ 2.2e-14); (2) `regions.drawing_rule`/`drawing_gap` integrated all cells at once while `flow.drawn_gap` summed over wedge groups, so the reported and the descended gap differed by up to about 6e-9 (tent) and 8e-8 (sweep) on multi-group configurations; both now sum over groups. `regions.py` blob f065417530e8 → **479199403dd2**; every other pinned blob is unchanged (flow.py 37252adce6fa, polar.py d7cc584590d5, window.py 7b034de22895, normalize.py df955819509d, cells.py d38ca69ad3b9, geometry.py bfa15e79a747, worlds/flow_world.py cb0d33e1a421, worlds/reading.py 47b0e0d817c6). No outcome on any frozen start or grid was computed in finding or fixing these.

**Criteria and settings that touched the old behaviour; each stands unchanged.**

- **R5** (reported gaps equal `drawn_gap` to 1e-12): unchanged in wording and threshold. Under the old package it would have failed in every driving stratum for a bookkeeping reason (finding 2); with one decomposition it is expected to hold, as the driver's wiring run on development seed 3 showed (51 checks per drawing, PASS). It still tests the plumbing it was written to test.
- **ε (§5.1), and through it C1, C13, R1's resolution rule:** formula unchanged. Its values per window move, because brackets are now sums of the groups' error estimates (lone cells ±0): full widths seen moving e.g. tent 5.9e-6 → 7.2e-6, sweep 4.4e-8 → 3.1e-7, i.e. ε moves by up to about 1e-6 against the 2e-6 floor. No threshold is retuned to this.
- **Timeouts (§7.3: reading 30 min, step-level 1 h, world 2 h) and the budget (§7.2: 9–17 core-hours expected; cap 20 core-hours / 8 h wall):** unchanged. The v2 estimates assumed a tent volume of about 0.25–0.75 s per configuration, which the old package broke near the floor (finding 1); the fix restores that assumption (development seed 3: tent reading job 24 s, against more than 20 min before).
- **§7.1 timings** were measured on the old regions.py at a start with no cell near the floor, where values and cost are unchanged; they stand.
- `flow.LAW_STATUS` (§2.6) is in flow.py, which is unchanged; the stale-string note stands.

**The driver's two noted choices (tracker #26, `driver-review.md`), against this protocol:**

1. **One reading job per world.** The driver first split each world's reading into a forward and a reversed job (30 min each); after the driver review it is again one job per world, carrying the forward and reversed readings, R4b, the drawn gaps, the four splits and guard (ii). That is what §7.2 and §7.3 declare (one reading job per world, 30 min). v3 accepts the current driver as the protocol's reading; the two-job form is not accepted, and needs no further change since it is gone.
2. **C10 with no steps is FAIL.** A C10 job whose result has no step rows (or fewer rows than its trajectory has steps) gives no evidence that p stays still, so its whole-run checks cannot pass on it. §5.6 says nothing is dropped and a job's defect is FAIL for the criteria it feeds; a returned but empty result is such a defect, not missing coverage. v3 accepts FAIL as the protocol's reading; the driver need not change.

Also accepted as the protocol's reading, as listed by the driver review: a criterion short of its frozen check count with all its jobs done is FAIL, and an empty data-dependent stratum (C1 lone-only, C13) is INCOMPLETE; C9, C10, C12 must reach their declared horizon or land (a step-limit stop is FAIL, as guard (i)); C6 INCOMPLETE makes C7 INCOMPLETE; C11's covered cells need the whole gradient to vanish. None of these adds or moves a threshold.

No starscream pass for v3: no criterion's reading changed.

## 12. Version 4 (2026-10-25): re-pin after the numerics fix, rerun set, C10's second clause

**Reason.** Will, 2026-10-25: "Yes: fix the three numerics defects, re-date the protocol, and rerun only the affected jobs." The v3 run (`records/runs/20261024-flow-test/RESULTS.md`, overall "no") failed R5 in sector entries where a landed cell sits at departure about 1e-16, failed C10 under the tent and the sweep (the tucked cell moved one or two steps before it was uncovered), and timed out on C12 start 1 under the tent, which left C12 tent and the C1 tent strata INCOMPLETE. The #28 fix (`records/runs/20261024-flow-test/fix2/RESULTS.md`, `fix-review.md`, starscream pass with changes, errata applied) changed `polar.py`, `regions.py` and `flow.py`:
- near-surface series for the sector's and the tent's one-cell closed forms (Ω and E near R = 1);
- `flow.drawn_gap` is now `regions.drawing_gap`, one function;
- a covered cell's gradient is exactly zero, with coverage decided at the cell's own place (`regions.covered`);
- the per-step move bound applied to every moving cell, including cells pulled only at the midpoint;
- a near-point ray–disc hit test in the theta splitter.

New blobs: regions.py 6fff659ebe70, flow.py 694ee7f4f492, polar.py 18dc8c661cb8. window.py, normalize.py, cells.py, geometry.py, worlds/flow_world.py and worlds/reading.py are unchanged.

**No threshold, grid, seed, setting, cap or timeout changed.** The caps stay at v3's: 20 core-hours and 8 h wall, 5 workers, with the §7.3 timeouts and queue order.

### 12.1 The rerun set and the combination rule

"Affected" means: every job whose inputs pass through code the fix changed. By the owner's table (fix2/RESULTS.md, "Jobs of the protocol the fixes affect", checked by the fix review), that is **every job except C0 (all three drawings) and C11 tent and C11 sector**. The rerun set is therefore:
- all 24 worlds, their readings, and the seed-101 step-level checks;
- C2–C9, the lone-cell jobs;
- C10 under all three drawings, with its step-level checks;
- C11 under the sweep, whose noise-floor input changed by up to 3e-11;
- all 12 C12 runs, with their step-level checks.

All of them are rerun in the §7.3 queue order on the v4 blobs, into `records/runs/20261025-flow-test-rerun/`.

**Combination rule.** v3 results for the jobs `C0` (all three drawings), `C11-tent` and `C11-sector` may stand in the v4 record only if they are bit-identical on the v4 blobs. The fix's owner and the fix review both showed this. To keep every number from one software version on record, the driver recomputes those three jobs on the v4 blobs at the start of the rerun, as a carry check: C0 took 161 s wall in v3, C11 a few minutes. Exact equality of each job's `result`, `ok` and `error` fields with v3's JSON is required (timing, interpreter and start-time fields are not compared). The check is needed because the fix's bit-identity comparison ran on the pre-errata blobs. If equal, the v3 verdicts stand and the record says "carried, bit-identical on v4". If any field differs, the v4 result is used, the job counts as affected, and the record says so. Every other v3 result is superseded: v3's record stays as a record, and none of its numbers is combined with v4's. Under this rule every number in the v4 criteria table comes from the v4 blobs.

### 12.2 Readings that the fix touches

- **§2.4 (the step bound): reading unchanged.** §2.4 already declared that "each step moves a cell at most `max_step` and at most `surface_fraction = 0.1` of its departure". v3's implementation broke this for cells pulled only at the midpoint, by up to 1.3 × `max_step`. The fix makes the code do what §2.4 says. If the bound still does not hold after 30 shortenings, `FlowRun.bound_exhausted` counts it. The driver reports the count per run. A nonzero count is a breach of §2.4 and makes that run's criteria FAIL, the same way guard (i) does.
- **The covered-gradient convention: a documented package choice, not a protocol setting.** A covered cell's gradient is set to exactly zero, with coverage decided at the cell's own place (`regions.covered`). The choice is documented in `flow.gradient`'s comment and pinned through flow.py's blob. At the coverage edge it is a convention, not a consequence of the gap (fix review F1). For cells that cover each other (coincident to within the membership tolerance, 1e-10), it depends on cell order: `essential` keeps the first. **No protocol start has cells that cover each other.** The worlds' starts are three distinct seeded places; C10's o and p, C11's pairs and C12's pairs are distinct by construction; the lone runs have one cell. The driver reports, as a recorded quantity (§5.5), every configuration in which two cells cover each other (`regions.member` both ways), checked at every recorded step of every multi-cell run (worlds, C10, C12). Whether the convention needs Will is the lead's call.
- **C10, first clause: reading unchanged.** p is bit-identical across every step whose start and midpoint both keep p covered, at least the fd step inside. It now holds by the convention. C10 was already an F criterion.
- **C10, second clause: restated (a criterion change; starscream pass in `review-v4.md`).** v2's clause, "the first step at which p moves is within one step of the first step at which p is uncovered", was a proxy for what C10 means: p is still while covered and moves once uncovered. Under the declared midpoint integrator, two things break the proxy. First, a step moves p with the velocity of one configuration: the midpoint, or the start on the integrator's Euler fallback, used when the half step touches the surface. Second, near o's shrinking boundary p can be uncovered at a step start, covered again at the midpoint, and so stay still for several steps. That is the declared law, not a fault, and the one-step window would mark it FAIL. Conversely p can be covered at a start and uncovered at the midpoint, the fix's development check (sector, margin −4e-3). v4 replaces the second clause with a check of the same meaning, made exactly and on every step:
  - **(ii′) On every step while p is not landed, p moves if and only if p is uncovered in that step's driving configuration** (the midpoint configuration, or the start when the step fell back to Euler). "Uncovered" means p's entry of `regions.covered(places, drawing)` is False for that configuration, as the package decides it. "Moves" means p's position changes at all.
  - Pass: no step violates (ii′), and the run has at least one step.
  - Reported, not scored (§5.5): the uncovering time; the release lag (first step at which p moves minus first step uncovered at a start); the longest run of consecutive steps uncovered at the start but covered at the midpoint; and v2's clause verdict, with coverage read at step starts.
  - (ii′) and v2's clause are not comparable. (ii′) is stronger against a covered p moving: on every step, with no slack. That is the v3 defect, which v2's window missed in starscream's adversarial replay and (ii′) caught (review-v4.md). It no longer bounds the release lag, which is reported instead. A p that sits still while uncovered at step starts, because each midpoint re-covers it, passes (ii′). Under the declared integrator this is legitimate chattering on o's shrinking boundary; it is also what a too-long half step would look like, so the driver must replay the exact step loop (driver list below).
  - On a step where `bound_exhausted` fires, the driving configuration is ill-defined; that step's run is already FAIL by the bound rule above.
  - It can fail only through the convention's implementation or the integrator's bookkeeping. It uses the package's own `regions.covered` as its oracle, so a fault inside `covered` would pass. C10 is an implementation-consistency check, not evidence about the law.
  - First clause and (ii′) together: if p moved on a step that keeps it covered by at least the fd step at both start and midpoint, both would fail.
- **Expected C10 outcomes, written before the v4 run.**
  - *Tent:* PASS. In v3, p was not uncovered by t = 1. With a zero gradient while covered, p is expected never to move.
  - *Sector and sweep:* PASS. v3 saw uncovering at t = 0.234 (sector) and t = 0.177 (sweep), and (ii′) holds by the package's construction where the convention is applied as documented.
  - These expectations rest on v3's observations and the fix's construction. **Disclosure:** the v4 review replayed C10 on the frozen sector start on the v4 blobs (review-v4.md): 127 steps, `bound_exhausted` 0, 0 Euler steps, 0 (ii′) violations; p first uncovered at a start at step 50, first moved at step 51; 29 start-uncovered, midpoint-covered steps, the longest run six (118–123). That outcome is therefore known before the rerun; the rerun recomputes it and it counts as a repeat, not a new success. The tent and sweep outcomes are not known.
- **Authority for (ii′).** The restatement was asked for by the lead (2026-10-25), not by Will. Will's word of 2026-10-25 covers fixing the defects, re-dating and rerunning. It does not mention a criterion. The v3 record said this change needs his word. So, frozen now: if, before the rerun starts, Will's word covering (ii′) is recorded (quoted in the rerun's brief), C10 is scored on the first clause and (ii′). Otherwise C10 is scored on the first clause and v2's clause as v3 read it (coverage at step starts, one-step window), and (ii′) is reported but not scored.
- **Driver changes v4 needs (for ratchet; checked against this text before the rerun):**
  - the v4 pins;
  - the §12.1 carry check;
  - `bound_exhausted` read per run (§2.4 above). The lone jobs, C9, C10, C12 and the step-level checks call `flow.run` directly. For the worlds, `generate_flow_world` discards each interval's `FlowRun`, so the driver wraps the name `run` in `obelisk.worlds.flow_world` to sum `bound_exhausted` over intervals without changing the call. A nonzero world count fails that world's criteria, as guard (i) does;
  - C10 (both clauses): the full step loop replayed (max_time clip, shortening, Euler fallback), asserting a bit-for-bit match with the run's trajectory at every step, with any mismatch counting as FAIL. The v3 driver rebuilt each midpoint without shortening, which would test the wrong midpoint;
  - C10 recording, per step, p's coverage at the start and in the driving configuration, and whether the step fell back to Euler; then evaluating (ii′), and v2's clause, scored per the authority rule above, plus the reported quantities;
  - the coincident-coverage report.
- **R5: reading and threshold unchanged, now close to holding by construction.** `flow.drawn_gap` and the reading's gaps are the same function, up to the reading's cone-volume round trip (≤ 1e-15, inside 1e-12). R5 stays the plumbing check it was written as. The near-surface series removes the negative landed-cell sector gaps (−2.4e-9) that failed it in v3.
- **ε and the brackets:** formula unchanged. Lone-cell terms near R = 1 change at rounding level, so ε moves at about 1e-15 against its 2e-6 floor.
- **Budget:** v3's run took 2.0 h wall and 4.8 core-hours. The rerun is all jobs, with the former 5400-s timeout job now at about 161 s, so it is expected to cost less than v3, well inside the unchanged caps.

**Review.** C10's restated second clause (ii′) is a criterion change, so §12 gets a starscream pass (`review-v4.md`) before the lead merges. Everything else in v4 is a re-pin, the rerun set, or a documented package choice, and needs none.

### 12.3 Review of v4 (review-v4.md, starscream, pass with changes) and what changed

- **F1 (required):** the authority rule for (ii′) is added. It is scored only if Will's word covering it is recorded before the rerun; otherwise v2's clause is scored and (ii′) is reported.
- **F2 (required):** "not weaker than v2" is withdrawn. The clauses are incomparable. The release lag, the longest stall and v2's verdict are reported.
- **F3 (required):** the world-level `bound_exhausted` count now comes from a driver wrapper around `flow_world.run`.
- **F4:** C10 replays the full step loop with a bit-for-bit assertion.
- **F5:** (ii′) is limited to steps while p is not landed.
- **F6:** the header is corrected.
- **F7:** the carry check compares `result`, `ok` and `error` for the three job ids, and C0's v3 time is corrected to 161 s.
- **F8:** the scope of the coverage report is stated, and the set is "cover each other".
- **F9:** C10 is described as an implementation-consistency check.
- **F10:** the convention is listed in §2.5 for visibility, not as a setting.
- The reviewer's sector C10 replay is disclosed as a known outcome.

## 13. Version 5 (2026-10-27): re-pin after the #34 housekeeping (tracker #39)

**Status: PREPARED, NOT IN FORCE.** Written on branch `claude/obelisk-head-handover-a8d468` (package at c0f5c20) by quintus-prime for tracker #39. It is put to Will before it is used, as the earlier re-pins were: v3 (§11) on Will's "Yes, put the fix and the identifiability protocol on main, re-pin the protocol, and start the motion test" (2026-10-24), and v4 (§12), the last re-pin, on his "Yes: fix the three numerics defects, re-date the protocol, and rerun only the affected jobs." (2026-10-25). Until Will's word covering v5 is recorded here, quoted and dated, v4 governs. Because the branch's package no longer matches the v4 pins (below), no run under this protocol can start from this branch in the meantime: the driver's blob check refuses it, which is the intended state. v5 moves together with the identifiability protocol's v5 (its §17); neither is in force without the other.

**Reason.** Housekeeping, tracker #34 (`records/runs/20261026-software-housekeeping/`; owner ratchet, review starscream pass with changes, errata applied; the recheck (pass) reviewed 4139367, and c0f5c20 records it; the package is identical in the two commits). Two changes: the law's status strings now state W-030 instead of the stale "not ruled by Will"; and the near-surface series in `polar.py` reads its coefficients from tuples built once at import instead of recomputing them on every call. Three pinned files moved. **No criterion, start, seed, grid, threshold, setting, tolerance, stratum, stop rule, decision rule, cap, timeout, queue order or budget changes.** The §7 estimates are not re-measured; the speedup can only lower them, and the caps stand.

### 13.1 The pins

§2.6's blob list reads, from v5:

| file | v4 pin | v5 pin | what changed |
|---|---|---|---|
| flow.py | 694ee7f4f492 | **e95d53385ea6** | docstrings, comments, and the three status string constants (`LAW_STATUS`, `ACTIVATION_STATUS["ignored"]`, `ACTIVATION_STATUS["speed_factor"]`); no other executable line |
| polar.py | 18dc8c661cb8 | **d218bc27c520** | 18dc8c661cb8 → 2cfb7bebe382 at 851ee06 (tracker #7, docstring only, already on main); → d218bc27c520 at #34 (two Horner loops read precomputed tuples of the same floats) |
| worlds/flow_world.py | cb0d33e1a421 | **f2e499c779e5** | docstring only |

Unchanged, and still pinned: regions.py 6fff659ebe70, window.py 7b034de22895, normalize.py df955819509d, cells.py d38ca69ad3b9, geometry.py bfa15e79a747, worlds/reading.py 47b0e0d817c6. Interpreter and loader as §2.6 (`_load.py` c7c55fb3b956, unchanged).

Verified for #39 with `git hash-object` on the committed files at c0f5c20, and on HEAD and the working tree, which agree (`records/runs/20261027-protocol-repin/verify_repin.py`, output `verify-output.txt`). On `main` (779d15c at the time of writing) flow.py and worlds/flow_world.py are still at their v4 blobs and polar.py is at 2cfb7bebe382, which is neither a v4 nor a v5 pin; the v5 pins match `main` only once c0f5c20's package files are merged, on Will's word.

### 13.2 Why no outcome changes

Every outcome of this protocol on every frozen start and grid is a function of the package's executable code, the driver, the interpreter and the declared inputs. Of these, only the code changed, and it changed in no way that can move a number:

1. **Whole scope.** Between the base of the v4 rerun (main ee902c3) and c0f5c20, the only files changed under `package/src` are the three above (`git diff --name-only`; `verify-output.txt` section 3). No unpinned module the pinned ones import (for example `obelisk.drawing`) changed.
2. **flow.py and worlds/flow_world.py.** With docstrings removed, the parsed source of flow_world.py is identical, and flow.py's differs only in the three string constants (`verify-output.txt` section 4). Those strings are only copied into outputs (§13.4); no branch, number or criterion reads them.
3. **polar.py.** 18dc8c661cb8 → 2cfb7bebe382 is identical with docstrings removed. 2cfb7bebe382 → d218bc27c520 replaces two loops' coefficient expressions with tuples built at import by the same expressions over the same range; `acc = acc * u + c` meets the same floats in the same order, and CPython does not contract it, so every value is the same double by construction, on any input (owner's argument, confirmed from the diff by the reviewer: `review.md`, "What I reran" item 1).
4. **Measured, as corroboration.** `compare-after-errata-output.txt`: 2,633,302 values compared by exact `float.hex` equality, 0 differing, on the final tree against the pre-#34 package, covering a dense grid of R in (1.0, 1.2], the check points, `gap_one_cell` under all three drawings at four heights, this protocol's C7 grid (54 starts × 3 drawings, landing status, place, time, path length and steps), and the identifiability strata. The reviewer reproduced the comparison independently at 2212968 (`review.md`), and polar.py has not changed since. The reviewer's mutation test shows the comparison catches any change that moves a last bit on about 1 in 30,000 inputs below R = 1.1.

So **no outcome on any frozen start or grid of this protocol changes**: every number and every verdict of the v4 rerun (`records/runs/20261025-flow-test-rerun/`, overall "yes") is what the v5 blobs give. The limits are stated: the measurement exercised the C7 grid directly; the other criteria's grids rest on the construction argument; the driver itself was not rerun on the v5 blobs.

### 13.3 The v4 rerun under v5

The v4 rerun stays a v4 record: its recorded blobs are the v4 blobs, nothing in it is relabelled, and it is not rerun. Its numbers stand for the v5 blobs unchanged, by the argument of §13.2. v5 does not require a rerun of this protocol. How the identifiability protocol's gate reads this record under v5 is fixed in that protocol's §17.3, which accepts the v4 blob ids for exactly the three files above and for no other, only on the evidence cited in §13.2, only for the v5 pins, and only once Will's own word covers it. The standard any later acceptance of this kind must meet is frozen there too.

Any future run under v5 pins the v5 blobs in its driver (`run_protocol.py`'s pin list; a driver change for ratchet, checked against this text before the run, as §2.6 says). If such a run, or any other computation on the v5 blobs, gives a number on a frozen start or grid that differs from the v4 rerun's at any bit, §13.2's argument is refuted: the record says so, and the lead takes both protocols back to scoping.

### 13.4 The status strings: a text-only difference

The new `LAW_STATUS` reads "a declared synthetic law for test worlds only (Will, W-030, 2026-10-24); not a claim about real systems; the speed law and whether activation enters are unmade choices; activation off by default". It reaches outputs in three places (`worlds/flow_world.read_flow_world`, and the driver's reversed reading): `law_status`, `activation_in_law`, and the normalization `scope` string ("synthetic flow world; " + `LAW_STATUS`), which `window.assess` requires only to be non-empty.

In the v4 rerun's record the old string sits in 48 of the 151 job JSONs in `out/` (the `world-*` and `read-*` jobs of the eight seeds, three drawings each) and 24 times in `criteria.json`, all under `recorded/worlds/<drawing>/per_world[]/law_status`, none in the `criteria` rows. **These are text differences only.** No criterion reads the strings: R4 and R4b read `status`, R5 compares numbers, and the §12.1 carry jobs (C0, C11) carry no `law_status`. A run on the v5 blobs would differ from the v4 record in these strings, in run times, and in other text fields (for example the `scope` strings of the reversed and R4b readings, which the driver's `compact_reading` drops), and in no number or verdict.

§2.6's note that the string is stale is retired for v5 runs: the string now states W-030, in a paraphrase the #34 recheck found acceptable (`review.md`, recheck). RESULTS of any v5 run still quotes W-030's scope from §0 as the governing status. The v4 records' remarks that the string is stale are dated statements about the v4 string and stay as written.

### 13.5 Review

No criterion's reading changes in this protocol, so by the precedent of §11 it needs no starscream pass of its own. Both v5 amendments, with G5, were reviewed by starscream (`records/runs/20261027-protocol-repin/review.md`, pass with changes, six findings); the owner's errata are in `errata-applied.md` there. In this section they corrected the quoted authority (F3), the recheck's commit (F5) and the text-only statement of §13.4 (F6).
