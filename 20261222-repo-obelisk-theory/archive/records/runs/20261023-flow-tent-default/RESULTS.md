# Results: tent default, sweep and reach in the package, a flow module, viewer trajectories (tracker #21)

```text
owner: ratchet (worker session, worktree loving-vaughan-7a9d78)   reviewer: starscream
tracker: #21     branch: claude/flow-tent-default-4ec11e     base: main 1a773e1
brief: plan step 4 of records/runs/20261023-carry-forward-plan/PLAN.md (branch
  claude/research-packet-905ad9), approved by Will: "Run the tests with tent as default".
status: software and evidence. Nothing adopted. The drawing rule is not selected: the tent is the
  default *selection for testing* (Will's stated preference, not a ruling) and every number below
  is given under tent, sector and sweep. The law of motion is a declared synthetic law under test,
  not a truth about systems; Will has not ruled on it (PLAN §2 item 2).
```

## 1. What was built

**`package/src/obelisk/regions.py`** (new, pure Python), beside `polar.py`:

- The three drawings by name, `DRAWINGS = ("tent", "sector", "sweep")`, `DEFAULT_DRAWING = "tent"` with the status string "the default selection for testing; D6 / #8 open". The tent is the package's older "shadow" (same region, conv(K ∪ {p})).
- Sweep membership `in_sweep_of` (the #17 run's golden-section test) and the one-cell closed form t E(R)(3 − 3t + t²)/3; `gap_one_cell(r, h, drawing)` for all three.
- **Deterministic N-cell tent and sweep volumes.** Both drawings' sections at height z are hulls of two discs, disc(0, 1 − z) and disc(μ p_xy, 1 − z − μt), differing only in μ_max (tent min(1, z/h, (1 − z)/t); sweep min(1, (1 − z)/t)), so the sweep keeps the full disc straight below the cell. The union of sections is star-shaped about the axis, and its excess area is integrated *in closed form* along each branch of the radial function (tangent segment: (a²/2)[tan(θ − φ) − θ]; small arc: (1/2)[b²ψ + b(c_x sin ψ − c_y cos ψ)]; big arc: 0), splitting where the winning cell or branch changes. Only the height integral is numerical (composite Gauss–Legendre between the cells' heights). This replaces the 48-gon / 240-gon polygon sections of the #17 and #20 scripts; a polygon-union routine (`polygon_union_area`, exact for convex polygons) is kept as an independent check.
- Covered cells: a cell inside another cell's region is dropped before integrating (all three drawings are hereditary), so it contributes exactly nothing. Cells whose wedges (half-width arccos(1/R), the same at every height for tent and sweep and equal to the sector fan's) do not overlap are disjoint outside the cone, so the gap is additive over wedge groups (`components`).
- **Reach from A** (#19 T1): `reach`, `cell_reach` (sector exact: min(s, floor) on the fan; tent and sweep by bisection on exact membership), `gap_by_reach`, and `window_split` (the direction-wise split of a window's change into gained and lost).

**`package/src/obelisk/flow.py`** (new, pure Python): steepest shrinking of the drawn region for N cells under each drawing. Velocity = −speed × ∇gap, speed law `"gradient"` (the default *for testing*, not a selection; PLAN §2 item 3 is open) or `"gradient_x_departure"`. Activation does **not** enter the law by default (`activation="ignored"`): how activation would enter motion is unspecified, and PLAN §4 admits it only as an assumption put to Will. `activation="speed_factor"` is available, labelled "an assumption not accepted by Will (PLAN §4)" (review F1). Labelled `LAW_STATUS = "a declared synthetic law under test (not ruled by Will; not a truth about systems)"` in the module docstring, every result object and the viewer. Declared domain choices: cells stay in the slab (slide along the floor), land on the cone surface at departure 1e-9 and stop, never enter the cone. Integrator: explicit midpoint, each step moving a cell at most `max_step` (default 0.005) and at most 0.1 of its departure. Starts outside the slab are refused, not clipped. Gradients: closed form in (r, h) for a cell alone in its wedge (so a lone cell's azimuth is conserved exactly), else central differences (step 1e-4) of the N-cell volume over the cell's wedge group. Conveniences: `one_cell_landing`, `landing_map`, `pull_size`, `tent_pull_asymptote`.

**`package/src/obelisk/worlds/flow_world.py`** (new) and **`worlds/reading.py`** (extended): `generate_flow_world` takes records at moments of the flow (seeded start or supplied configuration; activation per cell carried on the records but not used by the default law; L2 a separate supplied scalar per window, D5 open; L1 = 1 unless declared inoperative; normalization scale declared from the first record). `read_flow_world` reads every window through the new `reading.read_drawings_window`, which is `read_cells_window`'s chain (State Law via `window.assess`, interior share, routes) under tent, sector and sweep, tent first, pure Python. The planted truth is the gradient-flow inequality: the driving drawing's gap cannot rise, so its L3 > 0 in every window where a cell moved. `reading.py` now imports `obelisk.drawing` (numpy/scipy) only if available; `read_window` and `read_cells_window` are unchanged when it is.

**Viewer** (`package/viewer/`): `src/flow.js` ports regions and flow (Python parity test `tests/flow.test.mjs`); `flow.html` + `src/flow-view.js`, linked from the main page's footer, draw lone-cell trajectories in a side view (click to add a start), two cells 60° apart in a top view, and the landing map (tent / sector / sweep in every cell, tent bold), with the drawing (tent default, or all three overlaid) and the speed law as visible choices and the law's status as a banner. The Cells tab's rule selector gains the sweep as a third rule (envelope from `flow.js` sections, gap in the readout and series plot) and labels the tent (shadow) as the default selection for testing. `vite.config.js` adds `flow.html` as a second build input.

**Tests** (standard-library `unittest`, runnable uninstalled): `package/tests/test_regions.py` (17), `test_flow.py` (14), `test_flow_world.py` (6); two long tests behind `OBELISK_LONG=1`. `run_tests.py` in this folder registers `package/src/obelisk` without its `__init__` (which needs an install) and runs them.

## 2. Commands

```bash
python3 records/runs/20261023-flow-tent-default/run_tests.py                  # the three new modules, ~20 s
OBELISK_LONG=1 python3 records/runs/20261023-flow-tent-default/run_tests.py   # with the two long tests, ~10 min
python3 records/runs/20261023-flow-tent-default/run_tests.py all              # every package test, uninstalled
python3 -u records/runs/20261023-flow-tent-default/report.py                  # all numbers below, ~20 min
(cd package/viewer && PYTHON=python3 node --test tests/*.test.mjs)            # viewer logic, no npm install needed
python3 -m pytest package/tests                                               # the CLAUDE.md check (pytest absent here)
```

Outputs kept beside this file. Before the review: `report-output-ABDEHI-before-review.txt`, `report-output-CFGJK-before-review.txt`, `tests-long-output-before-review.txt` (with its failure), `tests-long-rerun-output.txt`. After the review errata: `report-output-after-review.txt` (sections A, B, D, E, H, I, K rerun), `tests-output.txt`, `tests-long-output.txt`, `tests-all-output.txt`, `node-tests-output.txt`. Sections C, F, G, J were not rerun after the errata: they are one-cell or equal-height two-cell runs, which the probe change does not move at the printed precision (review: largest change 7e-6 on the equal-height grid) and in which activation was never used (one cell, activation 1).

## 3. Test results (verbatim summaries)

- New modules, default, after the errata: `Ran 42 tests in 26.506s  OK (skipped=2)` (`tests-output.txt`; 37 before the review).
- New modules, `OBELISK_LONG=1`, first run: `Ran 37 tests in 581.544s  FAILED (failures=1)`: `test_two_cells_land_before_they_meet` under the sector, `AssertionError: False is not true : sector` (§5 F1). Rerun of that test after the fix: `Ran 1 test in 633.018s  OK`. After the review errata, the whole long run: `Ran 42 tests in 3140.847s  OK`.
- All package tests, uninstalled (`run_tests.py all`), after the errata: `Ran 170 tests  FAILED (failures=6, errors=13, skipped=31)`. The same 19 failures and errors occur on `main` (1a773e1) run the same way (`Ran 128 tests  FAILED (failures=6, errors=13, skipped=29)`; set difference empty): all are `test_cli` and `test_installed` tests that need the installed `obelisk` console script and package metadata. The 29 skips on main are numpy/scipy tests; the 2 extra skips here are the long tests.
- `python3 -m pytest package/tests`: `No module named pytest`. Not run; nothing installed (brief).
- Viewer, `PYTHON=python3 node --test tests/*.test.mjs` (after the errata as before): 10 pass, 2 fail. The 2 failures are pre-existing (`cells.test.mjs` "Python parity with obelisk.polar" and `reading.test.mjs` "missing L2 ... Python parity"), both `importlib.metadata.PackageNotFoundError: obelisk`: they import the package through its `__init__` and need the install the viewer README asks for. The 5 new `flow.test.mjs` tests pass, including parity with Python to 1e-10.
- The viewer's `npm run build` and browser checks were **not run**: `node_modules` is absent and `npm ci` is an install. `flow.html` was smoke-tested in node with a stub DOM (the whole page script runs; the landing map and readout render; the two-cell button runs all three drawings in 37 s). The built-in browser pane was blocked on a site-permission prompt for the local server, so the page has not been seen rendered. `src/app.js` passes `node --check` only; the Cells-tab sweep option has not been exercised in a browser.

## 4. Numbers, and whether #20's sign conclusions survive the finer setting

The #20 setting was 48-gon discs, 80 slices, Euler path steps of 0.02 and difference steps of 0.02 on two-cell volumes. Here: exact sections, closed forms for lone cells, midpoint steps ≤ 0.005 (two cells: 0.01), difference step 1e-4 (1e-6 on closed forms).

**Sections and #17** (report A, B). One cell, sections vs closed forms: agreement to 1e-15 for tent and sweep at six points. #17 Example 1: tent {o} 0.94820, {o, p} 0.94820 (exactly equal: p is covered), {o, p′} 0.97452 (packet 0.9744; 0.97433 before the review's F3, a crossing missed at 8 probes), rise 0.02632 (packet sections 0.0263, Monte Carlo 0.0262 ± 0.0007); sweep 2.56961 in all three (F1); sector 2.09580 in all three. Example 2: tent 0.48002 → 0.52546 (packet 0.4799 → 0.5253), sector 0.76942 → 0.77447 (0.7694 → 0.7745), sweep unchanged. Doubling distance: ×2.0000, ×7.1534, ×1.6066 (packet 2.000, 7.153, 1.607). Polygon check (64-gon): 0.97411 tent, 2.56833 sweep.

**Reach** (report C). One cell (0.8, 0, 0.8), grid 90 × 90 over tilts 45–90°: tent 0.17025, sector 0.06641, sweep 0.41529; at 180 × 180: 0.17030, 0.06648, 0.41565; closed 0.17032, 0.06651, 0.41559 (the packet's grid over the whole hemisphere gave 0.1693, 0.0663, 0.4146). Two cells {o, p′} at 90 × 90: tent 0.96728 against sections 0.97452 (0.7% low), sector 2.08457 against 2.09580: the grid is coarse where the reach jumps. The #10 move: tent gains in no direction and loses 0.02226 (180²; closed net −0.02229); sector gains 0.00209 and loses 0.00111, net +0.00098 (closed +0.00103), so the cancellation the packet found is confirmed (packet 0.00234 / 0.00107 / +0.00127); sweep gains nothing, loses 0.06514 (closed 0.06518).

**Lone cells** (report E, F, G).

| start (r, h) | tent | sector | sweep |
|---|---|---|---|
| start direction off "toward surface" / "toward apex" | identical to #20 to 0.1° at all five starts (5.4/77.0 … 9.9/64.4) | identical (14.6/56.9 … 27.2/81.6) | identical (7.7/79.3 … 31.1/85.6) |

Inward and downward at every one of 112 starts (heights 0.02–0.92, departures 0.01–3) under all three: **0 violations**. Landing map (heights on the surface; "rim" = the floor's rim):

| h \ r | 0.6 | 1.0 | 1.5 | 2.0, 3.0 |
|---|---|---|---|---|
| 0.9 tent / sector / sweep | 0.627 / 0.706 / 0.608 | 0.403 / 0.552 / 0.348 | 0.124 / 0.353 / 0.001 | rim |
| 0.7 | 0.543 / 0.573 / 0.535 | 0.324 / 0.422 / 0.287 | 0.047 / 0.222 / rim | rim |
| 0.5 | 0.449 / 0.452 / 0.448 | 0.238 / 0.288 / 0.217 | rim / 0.056 / rim | rim |
| 0.3, 0.1 | in | 0.146 / 0.163 / 0.138; 0.050 / 0.051 / 0.049 | rim | rim |

and (0.3, 0.9): 0.793 / 0.820 / 0.790. Every finite landing is 0.001–0.014 higher than #20's (the coarse Euler steps cut the corner), except sector (1.0, 0.5), 0.288 against 0.290; the rim/surface pattern is the same except sweep (1.5, 0.9), which lands at height 0.001, just short of the rim (#20: rim). Landing heights converge to 5 digits between steps 0.005 and 0.001. The ordering sector above tent above sweep holds in every finite cell of the table.

Finite time: pull ratios per tenfold of departure at h = 0.5, from d = 0.1 to 1e-5: tent 2.880, 3.130, 3.159, 3.163; sector 3.562, 3.192, 3.165, 3.164; sweep 2.986, 3.140, 3.160, 3.163 (√10 = 3.162); tent asymptote (2/3)√(d/t) = 0.02981 at d = 1e-3 against 0.02978 computed. Landing time from (0.8, 0.8) at steps 0.02 / 0.005 / 0.001: tent 1.32628 / 1.32613 / 1.32600, sector 4.97514 / 4.97131 / 4.97030, sweep 0.67120 / 0.67093 / 0.67081: finite and converging. Under gradient × departure the same cell has not landed by t = 400 (departure 0.30, 0.017, 2.2e-4, 1.5e-5 at t = 1, 10, 100, 399). These two, and "activation 0.5 doubles the landing time" under the optional speed-factor assumption, are analytic consequences of the equations (the √d pull proved in #20 W2; d′ ∝ −d^{3/2}; dt ∝ 1/speed): the runs show the software reproduces them, not independent evidence.

**Two cells** (report D, H, I, J). Union gap at (2, 0.6) by angle rises monotonically under all three (tent 0.59142 at 10° … 0.94121 at 157°; sector 0.94028 … 1.50331; sweep 1.19282 … 1.84477). The regions separate at 2 arccos(1/5) = **156.9°**, not "near 150°" as #20 W3 read from 48-gon sections: at 150° the union is still 2e-5 (tent) below the sum. Tucked cell: gradient on p exactly (0, 0, 0) under all three; on o tent (0.3331, 0, 0.5125), sector (0.9357, 0, 2.5540), sweep (0.9028, 0, 4.0438) (packet tent (0.3333, 0, 0.5222) at step 0.02). Azimuthal pull at 60° / 120°: tent −0.07326 / −0.00839 (packet −0.0690 / −0.0076), sector −0.10619 / −0.00929 (packet −0.1062 / −0.0093), sweep −0.10619 / −0.00929. On a grid of equal-height, equal-distance pairs (h 0.3, 0.6, 0.85; r 1.2, 2, 3; angles 30–120°) the pull is toward the neighbour in 35 of 35 overlapping cases under each drawing, and absent in the 1 case whose wedges are apart. Unequal pairs were not in the owner's checks; the reviewer's 18 asymmetric pairs gave toward or zero (covered), never away. Descent from 60° apart until both land: tent 60 → 56.4 → 54.0 → 53.6, end 53.60°; sector 60 → 57.8 → 55.8 → 55.3, end 55.34°; sweep 60 → 58.2 → 56.5 → 55.7, end 55.70°; all four cells land on the floor's rim (packet: 53.4°, 55.2°).

**Answer: the sign conclusions survive the finer setting**, under all three drawings: lone cells start inward and downward (0 exceptions), land on the surface and never at the apex, far cells on the floor's rim, with finite-time landing under gradient speed (√d pull) and none under gradient × departure; a tucked cell is exactly frozen; neighbours attract around the axis, weakly, and land 53.6–55.7° apart rather than meeting. What moved: landing heights up by up to 0.014, the two-cell end separations by 0.1–0.5°, and the regions' separation angle (156.9°, not ~150°).

Two computed observations not in #20, recorded without a claim: (i) at (2, 0.6) the sweep and the sector have identical azimuthal pulls and identical union-minus-sum overlaps from about 60° outward (sweep − sector gap constant at 0.341463 from 60° to 180°); (ii) the sweep's start direction is the most downward of the three at every start.

**The flow-driven world** (report K, after the errata: activation carried, not used): three cells (seed 3), tent driving, records at t = 0, 0.2, …, 0.8; one interacting pair (c1, c3), c2 alone in its wedge, landing at t = 0.369. All four windows read under all three drawings: tent L3 +0.1820, +0.1586, +0.1365, +0.1134 (V = L2·L3: +0.0708, +0.0448, +0.0706, +0.0367); sector L3 +0.2077 … +0.1157; sweep L3 +0.3530 … +0.1775; every result status "reading". The planted sign (+1, tent) holds in every window; the sector and the sweep, which do not drive this world, also fall here, but no sign is planted for them. (Before the errata, with activation as speed, tent L3 was +0.1485 … +0.1035.)

## 5. Failures found, and what changed

- **F1** (test tolerance). The long test of the two-cell descent asserted the separation never rises by more than 1e-9°. Under the sector it rose once by 3e-8° (55.3405452443 → 55.3405452760), after both cells reached the floor, where the separation has plateaued: the sector quadrature's gradient noise. Tolerance set to 1e-6° with a comment; the rerun is in `tests-long-rerun-output.txt`.
- **F2** (method). The first tent/sweep section quadrature (Gauss–Legendre in θ between breakpoints) was 0.3% wrong for a near-apex cell (0.9455 against 0.9482 at (3, 0.9)): the tangent-segment integrand is sharply peaked. Replaced by the branch-wise closed-form θ integral before any number was recorded.
- **F3** (speed). A three-cell flow took 150 s for three records; the gradient now works on wedge groups and the flow skips the error estimate (93 s for five records with step 0.01).
- **F4** (time resolution). Landing times converged slowly (first order in the step) when a step could move a cell half its departure; the default fraction is now 0.1 (times converge to 4–5 digits, §4).

### Review errata (review.md, starscream: pass with changes), commit 3010d6f

- **F1** (error) activation entered the law by default. Now `activation="ignored"` is the default in `flow.py`, the flow world and `flow.js`; `"speed_factor"` is labelled an assumption not accepted by Will. Tests for both.
- **F2** (error) two near-identical cells (1e-13 apart) each counted as covered by the other and both were dropped (gap 0). Mutual coverage now keeps the first; regression test at ε = 0, 1e-13, 1e-11, 1e-9. Same fix in `flow.js`.
- **F3** (should fix) 8 θ probes missed crossings (volume errors to 6e-5, gradient components off 7–10%; no sign changed). Default now 32 probes (Python and JS); the error estimate takes the larger of the half-z and half-probes differences. Three unequal cells now tested against a 128-probe value and the polygon method.
- **F4** `tests-long-rerun-output.txt` committed; the complete long run after the errata passed (§3).
- **F5** `flow.py` no longer says the law "may drive" worlds: its use is under the #21 brief and whether it may is open (PLAN §2 item 2). The speed-law default is labelled "default for testing, not selected" in code, `flow.html` and the README.
- **F6** the old rule statuses now live once, in `polar.RULE_STATUS` (re-exported by `drawing.py`, imported by `reading.py`); the viewer README lists three candidates. Left for the lead: `reading.CANDIDATES` (shadow, sector, for the old readers) beside `regions.DRAWINGS` (tent, sector, sweep), and whether the sweep is TC-020's "Minkowski".
- **F7** a place level with A now raises a ValueError in every drawing (it divided by zero in tent and sweep); a flow start above `h_max` is refused instead of clipped.
- **F8** RESULTS wording corrected (scope of the attraction check, analytic consequences presented as such, 0.001–0.014, the reach-grid two-cell value, one interacting pair in the world).
- **F9** no `brief.md`: the records README makes it the lead's file; not written by the owner.

## 6. What is not done or not verified

- The law is not ruled; nothing here supports it as a description of systems. The speed law is Will's choice (PLAN §2 item 3), and both are parameters.
- No numpy/scipy, so `obelisk.drawing`'s grid shadow and hull were not run, and `read_cells_window` was not run here; `read_drawings_window` covers the three drawings without them.
- The sector's N-cell volume is `polar.sector_rule` (quadrature, error 1e-9 to a few 1e-6 per the existing docstring); its gradient carries that noise (F1).
- The tent's N-cell error estimate is about 2e-5 where one cell's section starts covering another's (a kink in height that is not a breakpoint); differences in the flow are taken at fixed nodes, so this shifts values, not signs.
- No three-cell interaction outside the long overlapping-world test and report K's one interacting pair; unequal pairs only in the reviewer's check; other heights and distances for the two-cell descent; a proof of any sign (all computed).
- Viewer: not built, not seen in a browser (§3).

## 7. Reproduce

See §2. No third-party packages. `report.py` sections A–K can be run separately (`report.py C F`).
