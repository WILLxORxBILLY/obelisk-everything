# Worlds and viewer for cells (TC-020): results

```text
run: 20261022-worlds-viewer-cells (tracker #7)
owner: Claude session worlds-viewer-cells-bfbf0b (branch claude/worlds-viewer-cells-bfbf0b,
  worktree .claude/worktrees/worlds-viewer-cells-bfbf0b), started by the lead session
  local_e76f7293-6ccf-4928-8ec3-4bd0d51545c6 on 2026-10-22.
base: c926833 (main). Commits: b36c801 (package), 7284a75 (viewer), b19af9d (checks), and the
  record commit that adds this file.
inputs (read only): CLAUDE.md; records/runs/20261022-cell-integration/RESULTS.md;
  records/runs/20261022-what-occupies/FINDINGS.md sections 1, 2, 5, 8, 11; the package and
  viewer sources and tests named in the brief; theory/proofs/lean/Obelisk/Cells.lean (names
  of the bookkeeping predicates only).
status: done on this branch; not merged; nothing pushed; nothing written in the main checkout
  or other worktrees; no Lean touched. Nothing open is decided (list below). Reviewer per the
  tracker: starscream.
```

## What changed, and why

TC-020 makes the labelled cell the unit, lets its height and azimuth change between moments, and
rules that motion along a ray from A is measured change. The worlds and the viewer could not
represent any of that: they fixed one ray per content and moved only departure. The brief also
asked for the sector rule (FINDINGS §11) beside the shadow rule, on identical configurations.

**Package** (b36c801).

- `obelisk/cells.py` (new, pure Python). `Cell(label, height, azimuth, departure, activation=None)`
  with domain checks (height in [0, 1), departure ≥ 0) and the polar view at A (`tilt`,
  `distance`, `tan_tilt`, `relative_departure`, `from_a`, `unit_direction`), constructors
  `from_polar` and `from_place`, and `moved` / `moved_polar`. `Configuration` is a mapping
  label → cell for one moment; `places()` and `from_places()` keep the old `Place` API.
  `route` / `route_book` compare two configurations by label: appeared, ceased, persists; drew
  out / drew in (departure sense); tilt rose / fell (tilt sense); turned; rose / fell (height);
  farther from / nearer to A; along its A-ray; and the FINDINGS §11.4 A-dominance flags. Names
  follow `Obelisk/Cells.lean`, including the growth/shrink events in both senses.
- `obelisk/polar.py` (new, pure Python). The sector rule with the same interface as
  `hull_rule` / `shadow_rule` (returns a `RuleVolume`). Estimator: the sector space is
  star-shaped about A, so the gap is a solid-angle integral of (radial extent)³/3; along each
  azimuth the fan reaches the tilt g with tan g = sec(φ_t − |ψ − θ|), φ_t = arccos(1/R) (derived
  in the module docstring), and the tilt integral is done exactly; the azimuth integral is
  composite 8-point Gauss–Legendre between the breakpoints θ, θ ± φ_t. The error estimate is the
  difference from half the pieces (an estimate, not a bound). The interior share uses the same
  scheme (opposed cone directions at azimuth ψ are tan γ > 1/(R·(−cos(ψ − θ))), share =
  (1/2π)∫(1 − T²)₊ dψ). Reference closed forms: one-cell shadow (= hull) gap, one-cell sector gap,
  one-cell interior share; `self_check()`; exact point-membership tests (shadow by golden-section
  on a concave function, sector and fan exactly, opposition); a pure-Python Monte Carlo.
- `drawing.py`: `sector_rule` re-exported beside `shadow_rule`; the hull kept and labelled by
  `RULE_STATUS["hull"] = "reference only: not an L3 candidate (D16)"`; `all_rules`,
  `CANDIDATE_RULES = ("shadow", "sector")`, `self_check()` (shadow and sector against their
  closed forms), and a numpy sector membership for `monte_carlo_volume`. `RuleVolume` moved to
  `obelisk.polar` and is still importable from `obelisk.drawing`.
- `worlds/planted.py`: `generate_cells` plants labelled cells and per-window moves applied to every
  cell: `depart_out/in`, `rise/fall` (fixed axis distance), `turn`, `ray_out/in` (along the A-ray),
  `tilt_up/down` (fixed distance from A, FINDINGS §8 path b), `tilt_out_draw_in` /
  `tilt_in_draw_out` (the FINDINGS §5 move and its reverse), `hold`, `mixed`. The planted truth is
  recorded per quantity (shadow gap, sector gap, hull gap as reference, interior share) as rises /
  falls / holds / not planted, with its source: "closed form" when the cells' azimuth wedges are
  pairwise disjoint (then every quantity except the hull is a sum of one-cell closed forms), else
  "inclusion" (a set-inclusion certificate from exact membership tests, with a strictness witness),
  else "not planted". One move can be "out" for the interior share and "in" for a gap; both are
  recorded. The fixed-ray `generate` is kept unchanged so earlier runs reproduce, and its docstring
  says it encodes the withdrawn rule.
- `worlds/sorting.py`: the source paper's "cell" is now an *element* in names and docstrings
  (`element_wants`, with `cell_wants` kept as a deprecated alias); each element is one theory cell
  labelled `v<value>`. The placement is a declared `CellMapping`: `VALUE_MAPPING` (the earlier
  placement: height and azimuth by value, so a cell never turns) and `POSITION_MAPPING` (azimuth by
  array position, so a cell turns when its element moves). `configuration()` returns labelled cells;
  `places()` is unchanged in output.
- `worlds/reading.py`: `read_cells_window` reports the State Law for shadow and sector under each
  admissible normalization, the hull gap at both endpoints labelled "not an L3 candidate (D16)" with
  no State Law result, the interior share at both endpoints with its change, the route summary and
  per-cell detail, L2 as the supplied scalar, and the presence gate value. `read_window` now also
  reads the sector rule when its volumes are present; `RULES = ("hull", "shadow", "sector")`.

**Viewer** (7284a75).

- `src/cells.js` (new, no Three.js): a port of `obelisk.polar` and the route bookkeeping, a shadow
  slice quadrature (the same radial formula as `obelisk.drawing`), the closed forms, and the demo
  paths.
- `src/app.js`: a **Cells (TC-020)** tab (Mechanics) built on the existing case engine, so it gets
  windows, play/scrub, saved views and CSV/JSON/ZIP exports. Branches: *Path (a)* (one cell down a
  ray from A at tilt 70°, s 0.3 → 1.2), *Path (b)* (s = 0.9, tilt 50° → 85°), *P → P′* (FINDINGS §5)
  and *Free* (select, add and remove cells; sliders for height, azimuth, departure, activation;
  window 1 is the start, window 2 the edited state; "start := edited"). Points carry text labels;
  activation colours them grey → orange. A drawing-rule selector (shadow / sector) picks the
  envelope drawn and the gap read into L3; the readout always shows the interior share, the shadow
  gap and the sector gap, the one-cell closed forms when there is one cell, and each cell's route
  since the previous window. The presence gate is a checkbox labelled "presence gate: activation
  ≤ 0.04 leaves the geometry — undecided (D13), viewer choice", default on, on the Cells tab and on
  the Activation, H1 and Zero net tabs (where the 0.04 gate lived). The case engine now accepts a
  per-window height, departure and activation from a scenario (`at` may return `d` and `a`), a
  scenario colour function, a rule-dependent gap and envelope, and short-arc azimuth interpolation;
  every older scenario passes none of these and is unchanged. Scene exports carry the selected rule's
  envelope name (file names and the JSON export too, after review finding 3). A debug hook `window.__chk.caseText()` returns the readout without animation
  frames (used by the browser check).
- Comments that described expressions, "expressed iff a > 0.04" and "unexpressed content is
  stateless" now use the TC-020 wording; the About text in `index.html` says cells, free height and
  direction, A-ray motion, and that the drawing rule is not selected; `viewer/README.md` documents
  the Cells tab and the viewer choices.

Observed in the in-app browser on the Cells tab (readout text, before vs after):

| branch, window | interior share | shadow gap | sector gap | one-cell closed forms (shadow / sector / share) |
|---|---|---|---|---|
| Path (a), s = 0.30 | 0.2735 | 0.0465 | 0.0023 | 0.0465 / 0.0023 / 0.2735 |
| Path (a), s = 1.20 | 0.2735 | 0.1860 | 0.1478 | 0.1862 / 0.1478 / 0.2735 |
| Path (b), tilt 85° | 0.4444 | 0.2589 | 0.1299 | 0.2589 / 0.1299 / 0.4444 |
| P → P′, end (P′) | 0.3735 | 0.1176 | 0.0179 | 0.1177 / 0.0179 / 0.3735 |

## World or viewer choice, versus theory

Theory (TC-020 as ruled, not re-decided here): the cell is the unit; identity by label; height and
azimuth may change; nothing inside the cone; no cell at height 1; A-ray motion is measured change;
L2 is a supplied degree; the hull is not an L3 candidate.

Choices made here, each labelled where it appears: the planted world's starting ranges, move set,
magnitudes and domain clipping; the sorting world's two mappings; the presence gate (default on in
the viewer, off — every cell present — in the package, each matching that component's earlier
behaviour); the Cells tab's demo paths, presets and its supplied L2 = 0.6; the estimators and their
grids. The sector rule is reported as a candidate (FINDINGS §11's proposal), not selected.

## Remaining open (not decided in code)

D13 (presence at activation 0): a toggle and a parameter, labelled. D2 (envelope contains every
cell): not used. D5 (L2 from cells): no aggregation anywhere; `Cell.activation` is carried only.
D6 (drawing rule): both candidates reported, a selector in the viewer. The A-dominance flags and the
sector rule are FINDINGS §11 proposals, reported as such.

## Review and fixes (added after starscream's review)

Starscream's review is `review-of-branch-tip.md` beside this file (a second, independent starscream review of the merged main state is `REVIEW.md`): verdict **pass with changes**, two medium and
six low findings. The review confirmed the math, the planted-world certificates and the three
numerical points below. The owner fixed all eight findings in the commit that adds `review.md`:
*Note (2026-10-29, tracker #104):* that `review.md` is the file now named `review-of-branch-tip.md`; it was renamed in the merge de55162 because it differed from `REVIEW.md` only by case.

1. **Gated geometry, ungated bookkeeping** (medium). The branch-tip fix gated the route book so a
   cell dropping below the presence gate was reported as ceased. That was reversed at integration
   (Will, 2026-10-22, to the status-check session: keep routes ungated; the second review's F2 says
   gating the route book is a D13 reading). On main the route book is by label on all cells and
   `gated_out` lists the cells the gate removed from the geometry at each endpoint. Test:
   `test_worlds.py::test_routes_stay_ungated_while_geometry_is_gated`.
2. **A FINDINGS prediction failed, and this record did not say so** (medium). FINDINGS §8 predicts
   that on path (b) (fixed s, tilt rising) "the gap is not monotone". It is monotone: at s = 0.9 the
   one-cell shadow (= hull) gap rises strictly over the whole tilt range. This follows from the
   closed form, and the owner checked it on a 2000-point grid. The viewer and the tests show it.
   Path (a)'s flat interior share follows from the equations (the share depends only on direction),
   so it is an **instrument check**, not evidence for anything. This belongs in the FINDINGS
   errata, which the lead owns; it is passed to the lead, and FINDINGS is not edited here.
3. **Exports did not name the rule or gate** (low–medium). Cells-tab export file names now carry
   `<rule>-rule_gate-<on|off>`. The JSON export becomes `{viewer_choices, windows}` and records the
   rule, the gate and the supplied L2. The CSV departure column uses the cell's own departure.
   Older tabs' exports are unchanged. Saved views still store only case, window and layers.
4. **Legacy `read_window`** (low). Every result now carries `rule_status`, and the hull's says "not
   an L3 candidate (D16)". The old `assumptions` text ("both rules reported") is restored for old
   callers.
5. **Sector estimator accuracy overstated** (low). For s > √2, the azimuth where the extent switches
   from the base plane to the ball is now a breakpoint, in Python and JS. The docstring now says
   that crossing fans leave kinks of order 1e-7 (corrected by recheck R1 below: about 1e-9 to a few 1e-6, growing with s). The planted-world test uses a tolerance of 1e-6
   instead of 1e-9.
6. **Certificate independence overstated** (low). The planted docstring now says that the sector
   and fan membership tests share the fan formula with the estimator. It also says that signs
   inside the 1e-10–1e-12 membership-tolerance band are not proved.
7. **Label order** (low). `Configuration` orders labels with numbers numerically (c2 before c10).
   Its docstring notes that two labels may share a point and that this is open (D8).
8. **Unmentioned viewer changes** (low). The unused non-case branch renamed a mesh from
   `unexpressed_not_in_state_` to `below_presence_gate_`; that path is unreachable, because every
   tab runs through the case engine. During a transition in the older tabs, a point's colour now
   follows the nearer window's activation (it followed the start window's); presence follows the
   same window.

Checks after the fixes: `unittest` 127 tests, only the 11 baseline `test_installed`
failures/errors, 28 skipped (one new numpy-gated test). `polar.self_check()` passes. Node tests
pass 7 of 7, including Python parity. The in-browser recheck of the export changes was **not
run**: the browser tool hung.

## For the reviewer: three numerical points against FINDINGS

1. **Sector closed form holds to s ≤ √2, not only s ≤ 1.** FINDINGS §11.2 states (s³/3)·Ω(R) for
   s ≤ 1. The fan's directions outside the cone have tilt above 45°, where the base plane is farther
   than √2 from A, so the base-plane cut only touches the cone's own directions until s = √2. The
   numeric rule matches the closed form to ~1e-16 at s = 1.03, 1.19, 1.22 and departs from it beyond
   √2 (`tests/test_polar.py::test_sector_closed_form_domain_is_sqrt2`). `obelisk.polar` uses √2;
   this widening is mine and is flagged in the docstring for review.
2. **Ω(5) = 0.40589, not 0.4054.** The FINDINGS hand check rounds arcsin(√26/(5√2)) to 0.8052; it is
   0.80540. The products quoted there (P′ 0.0179, P″ 0.1230) are unaffected at the shown precision.
3. **Two cells at Q′, same → opposite azimuth.** FINDINGS §11.6 gives ι 0.306 → 0.611. The one-cell
   share at Q′ is 0.2918 (FINDINGS's own value), two coincident cells give 0.2918, and two opposite
   cells have disjoint opposed wedges (tangency half-angle 70.5° < 90°), so the exact values are
   0.2918 → 0.5836. The sector values there (0.0801 → 0.1602) agree.

## Checks: what ran and what did not

No interpreter here has pytest, numpy or scipy, and `obelisk` is not installed; nothing was
installed. To import the package from source I put a three-line `obelisk-0.0.0+scratch.dist-info/
METADATA` in the session scratchpad on `PYTHONPATH` (`obelisk/__init__` reads its version from
package metadata). Runs:

- `python3 -m unittest discover -s package/tests` (system Python 3.9.6, with the stub): 124 tests,
  11 failures/errors, 27 skipped. The 11 are all `test_installed` (no installed package or console
  script) and are the same 11 as at the baseline c926833 (75 tests, 20 skipped), checked by running
  the baseline tree exported with `git archive`. The 49 new tests: 42 pass here, 7 are numpy-gated
  and skipped (`test_drawing`: self-check, rule labels, sector vs numpy Monte Carlo, FINDINGS §5 move
  under all rules; `test_worlds`: sorting mapping, `read_cells_window`; `test_planted_cells`: shadow
  and hull recovery). `python -m pytest package/tests` was not run (no pytest).
- `obelisk.polar.self_check()`: passes (8 cases, sector and share to < 1e-9).
- Planted cell world against the numeric rules (pure Python, scratch script): 312 windows over 12
  seeds, 0 disagreements between planted and observed changes of the sector gap and interior share;
  where both certificates applied, the closed-form and inclusion routes agreed. Over 60 worlds
  (1–3 cells, 20 seeds each, 26 windows), 297 (window, gap rule) pairs plant opposite changes of
  the interior share and that gap.
- Not run: `drawing.self_check()` for the numpy shadow rule (its 2e-3 tolerance is unverified here;
  the JS port of the same radial formula at a coarser grid is within 2.4e-3 of the closed form at P
  and within 1e-4 elsewhere), every numpy-gated test above, and the shadow/hull recovery on the
  planted cell world.
- `node --test package/viewer/tests/*.test.mjs` (Node 26.12, `PYTHON=python3` with the stub): 7 of 7
  pass, including Python parity of the sector gap and interior share with `obelisk.polar` to 1e-10.
- Not run: `npm ci`, `npm run build` (`tsc`, Vite), `npm run test:browser`, `test:exports`,
  `test:production` (no `node_modules`; installing is not authorised). Instead I served a scratch
  copy of the viewer from the session scratchpad with a local static server, an import map to an
  existing Three.js 0.184.0 copy found on disk (same pinned version, read only), and a
  type-stripped copy of `view-state.ts`. In that page: every scenario and branch (19) went through
  select → seek(2) → save → load → scene export → CSV and JSON with no error; the church inspector
  and missing-L2 regressions behaved as in `browser-check.mjs`; a ZIP export of a Cells window
  built (651 kB); the rule selector, the gate toggle, the activation slider and the Free editor gave
  the readouts recorded above; the new `browser-check.mjs` probe returned `{iotaFlat, gateLabel,
  bothGaps}` all true. The pane was not visible, so no screenshot and no visual check of the meshes
  or labels.
- `python3 .github/scripts/check_proofs.py`: PASS.

## How to reproduce

```
python -m pytest package/tests                      # with the 'worlds' extra installed
python -c "from obelisk import polar, drawing; polar.self_check(); drawing.self_check()"
cd package/viewer && npm ci && npm test && npm run build && npm run test:browser
python3 .github/scripts/check_proofs.py
```

## Follow-ups (not done here)

- A Python environment with pytest, numpy and scipy, to run the 7 numpy-gated tests and the
  shadow self-check (needs Will's yes to install).
- The older viewer scenarios still hold most points at one height and direction and say
  "expression" in their texts; rebuilding them is a separate decision.
- The interior share in the older scenarios uses the coarse grid (`interiorShare` in `app.js`);
  the Cells tab uses the exact-in-tilt estimator.

## Addendum after review (REVIEW.md)

Starscream reviewed this work as merged (REVIEW.md, verdict: accept with fixes), and the fixes
F1–F5 and F7 were applied in one later commit on claude/status-check-406531 (F6 belongs to the
FINDINGS owner and is not applied here). One result belongs in this record and was missing from
it: FINDINGS §8's prediction for path (b), that ι grows monotonically while the gap is not
monotone, did not hold for the shadow gap. At fixed distance 0.9 from A with tilt rising 50°→85°,
the one-cell shadow gap rises strictly from 0.0141 to 0.2589 (it is still rising at 88°: 0.2836),
and ι rises from 0.0378 to 0.4444 as predicted. The closed form (`polar.shadow_gap_one_cell`,
eight 5° steps) and the viewer's numeric `shadowGap` (`cells.pathB(41)`, 41 windows) agree on
both endpoints and on strict monotonicity; I reran both for this addendum. This is a measured
result, not a theory change, and whether FINDINGS gets a §12 item is the lead's decision as
FINDINGS owner. The other part of the record is now the numpy-gated pytest result, which this
run first reported as "not run". In `.venv` (Python 3.14, numpy, scipy, pytest),
`.venv/bin/python -m pytest package/tests --ignore=package/tests/repository/test_retained_obelisk_integrity.py`
at the reviewed state (87ee839) gave 122 passed and 8 failed. The 8 were the six
coordinate-reader harness tests (files outside git), the baseline
`test_installed::test_console_example_writes_a_synthetic_reading`, and
`test_planted_cells.py::test_planted_changes_recovered_by_shadow_and_hull`, which failed on a
holds-tolerance of 1e-9 that is below the shadow quadrature's azimuth-grid noise (F1); the other
numpy-gated tests all passed. After the fixes (F1 tolerance `SHADOW_RESOLUTION = 1e-5`, and one
new F2 test), the same command at 2026-10-23T00:40Z gave 124 passed and 7 failed, the 7 being
only the six harness tests and the baseline console example (log:
`pytest-post-review.log` in this folder). `node --test package/viewer/tests/*.test.mjs` with
`PYTHON=.venv/bin/python`: 7/7 pass after the wording changes. The browser build and browser
tests are still not run (no `node_modules`).

## Recheck fixes R1–R3 (starscream recheck of the s > √2 breakpoint and export port)

starscream rechecked the 01db1c6 viewer-export and s > √2 breakpoint changes (the recheck section at
the end of REVIEW.md; it reviewed a hand port, 3285e8a on claude/status-check-406531, whose code is
identical to 01db1c6's and was dropped in favour of main's merge). Its findings, applied here, are
wording and one test input only; no computed behaviour changed.

- R1: the crossing-fan error at the defaults is about 1e-9 to a few 1e-6 in the configurations
  tested, growing with s, and the half-pieces estimate can miss it (`polar.py` docstring), not of
  order 1e-7.
- R2: the s > √2 point is a jump in the curvature of the azimuth density, not a kink (`polar.py`
  docstring, `cells.js` `sectorGap` comment, test comment); "kink" stays for fan crossings. The
  docstring adds a clause for the curvature jump where a lower-tilt, larger-s cell crosses another
  cell's arccos(1/s).
- R3: in `test_polar.py::test_sector_beyond_sqrt2_converges`, `Place(3.0, 0.0, 0.0)` (h = 0, adds no
  cut, passed on the old code) is now `Place(3.0, 0.0, 0.3)`. Against 6972755's `polar.py` (no
  breakpoint) all three cases now fail: misses 1.09e-7, 3.55e-9 and 5.23e-8
  (`r3-old-polar-6972755.log`; reproduce with `git show 6972755:package/src/obelisk/polar.py >
  /tmp/polar_old.py && .venv/bin/python records/runs/20261022-worlds-viewer-cells/r3-run-old-polar.py
  /tmp/polar_old.py` from the repository root).

Results: `pytest-recheck-R1-R3.log` (127 passed, 7 failed, rerun on the rebased tree per review T1: the six coordinate-reader harness tests
and `test_installed` console example) and `node-test-recheck-R1-R3.log` (7/7, run from
`package/viewer`; two viewer tests resolve paths from the working directory). Not verified: the
browser build (the cells.js change is a comment only).
