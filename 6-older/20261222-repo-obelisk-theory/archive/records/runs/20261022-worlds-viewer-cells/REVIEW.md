# Review: worlds and viewer for cells (tracker #7)

```text
reviewer: starscream (independent; owner was ratchet / session worlds-viewer-cells-bfbf0b)
reviewed: merge e887e9e (branch tip 6743c9b) and FINDINGS errata dfce7e5, as on main at 87ee839
checkout: .claude/worktrees/status-check-406531 (HEAD 87ee839 = main), read only
date: 2026-10-22
note: overdue. The work was merged to main before this review.
```

## Verdict

**Accept with fixes.** The work does what #7 asks. Cells carry a per-record (height, azimuth,
departure). The FINDINGS §8 viewer check runs and comes out as #7 states it. The sorting world's
"cell" is renamed. No open decision (D2, D5, D6, D13) is settled in code. All three numerical points
against FINDINGS §11 hold under my own independent computation.

The known failing test is a test-tolerance defect, not a geometry or labelling defect (F1). It has
to be fixed because main is red. The other findings are wording and record problems. One of them
(F3) states the candidate field for D6 more narrowly than TC-020 records it, which brushes against
an open question. No finding needs a change to the theory.

## What I ran

- `.venv/bin/python -m pytest package/tests --ignore=package/tests/repository/test_retained_obelisk_integrity.py`:
  122 passed, 8 failed. Six failures are `repository/test_obelisk_coordinate_reader_harness.py`
  (files outside git). One is `test_installed::test_console_example_writes_a_synthetic_reading`
  (the known baseline). One is `test_planted_cells.py::test_planted_changes_recovered_by_shadow_and_hull`
  (F1). The other numpy-gated tests, which the owner could not run, now pass.
- `drawing.self_check()` passes. The largest shadow error is 4.6e-4, at P (h = 0, R = 3), so the
  declared 2e-3 tolerance holds. The owner had not verified this. `polar.self_check()` passes
  (8 cases).
- `node --test package/viewer/tests/*.test.mjs` with `PYTHON=.venv/bin/python`: 7/7 pass.
- Scratch scripts (session scratchpad, not committed): quadrature sweeps on the failing window;
  an independent Monte Carlo of Ω(R) and of the sector gap that does not use `obelisk.polar`
  (fan membership by direct minimisation over t ≥ 0 of ‖(v − t·u)_xy‖ − (v − t·u)_z); a sweep of
  planted worlds; and the viewer's numeric `shadowGap` along paths (a), (b) and P → P′.

## Independent check of the three numerical points

1. **The sector closed form holds for s ≤ √2: confirmed.** Argument: a direction in the tent
   (tilt γ > 45°) reaches the base plane at distance 1/cos γ > √2. So for s ≤ √2 the ball of radius s
   is cut by the base plane only along the cone's own directions (γ < 45°), and those directions add
   no gap. My Monte Carlo used my own fan test, not `obelisk.polar`, and took R = 3 with about 1.5M
   samples per point. Closed form against MC: s = 0.95: 0.0804 / 0.0807; s = 1.2: 0.1621 / 0.1616;
   s = 1.4: 0.2574 / 0.2569; s = 1.5: 0.3166 / 0.3083 (departs); s = 1.8: 0.5470 / 0.4164 (departs).
   `test_polar.py::test_sector_closed_form_domain_is_sqrt2` also passes.
2. **Ω(5) = 0.40589: confirmed.** arcsin(√26/(5√2)) = 0.805404, which gives Ω(5) = 0.4058927. An
   independent MC of the tent solid angle (400k directions) gives R = 1.8: 0.1307 ± 0.0020 (closed
   0.1314); R = 3: 0.2868 ± 0.0030 (closed 0.2814); R = 5: 0.4045 ± 0.0035 (closed 0.4059). All are
   within 2σ. The quoted products (P′ 0.0179, P″ 0.1230) are correct, but see F6: the FINDINGS hand
   check reaches them through two compensating slips.
3. **Two cells at Q′, same → opposite azimuth: confirmed.** One-cell share at R = 3: 0.291791. The
   opposed wedges are centred at θ + π with half-angle arccos(1/3) = 70.53°. At opposite azimuths
   they are disjoint (141° < 180°), so the share is 0.583583. The old column's 0.306 → 0.611 equals
   share × π/3 = 0.30556 → 0.61113, so the errata's diagnosis (irv values, not shares) is right.
   Sector: 0.08008 → 0.16017 (`test_polar` checks the doubling to 1e-12).

## Findings

### A. Defects in the code

**F1 (medium; main is red). The shadow "holds" tolerance in the recovery test is below the
quadrature's resolution.** File: `package/tests/test_planted_cells.py:102`
(`tol = 1e-9 if want == "holds" else 0.0`).

The planted label is correct, and so is the turn. In seed 0, window 4 both cells turn at unchanged
height, departure, tilt and distance. The wedges are disjoint, so the planted truth comes from the
closed form, which is rotation-invariant: start 0.05177542579 equals end 0.05177542579 exactly. The
1.93e-7 comes from `drawing.shadow_rule`. It samples azimuth on a fixed grid,
φ_k = (k + ½)·2π/720, and a rotation by an angle that is not a multiple of the grid step samples the
radial function at different points. Evidence (gap_end − gap_start for this window, other settings
at their defaults):

| n_phi | 90 | 180 | 360 | 720 | 1440 | 2880 | 5760 |
|---|---|---|---|---|---|---|---|
| Δ | 3.1e-5 | 6.1e-7 | −1.1e-7 | 1.9e-7 | −5.6e-8 | −1.8e-8 | 3.4e-9 |

Δ alternates in sign and shrinks as the azimuth grid is refined. It does not move with the height
grid (n_z 64…512: 1.79e-7 to 1.93e-7). Changing the μ grid only reshuffles it (n_mu 24…384:
−1.5e-8 to 1.9e-7). That is the signature of azimuthal sampling noise. The estimator's absolute
error against the closed form on this configuration is about 2e-6, ten times the Δ.

Sweep: 8 seeds × 1–3 cells × 13 windows. The largest |Δ| on a planted "holds" was 8.7e-7, every
case a closed-form turn. There were 0 sign mismatches on planted rises/falls, at any magnitude.
The test is also asymmetric: rises and falls below 2e-3 are skipped as "below the quadrature's
resolution", while holds must agree to 1e-9.

*Fix spec (ratchet):* in `test_planted_changes_recovered_by_shadow_and_hull`, add a module
constant `SHADOW_RESOLUTION = 1e-5` with a one-line comment: "azimuth-grid noise of
drawing.shadow_rule at n_phi = 720; worst seen 8.7e-7 on rigid turns (REVIEW.md F1)". Replace the
`tol`/skip lines with:
`if want == "holds": self.assertLessEqual(abs(delta), SHADOW_RESOLUTION, ctx)`;
`elif abs(delta) <= SHADOW_RESOLUTION: continue`;
`else: self.assertEqual("rises" if delta > 0 else "falls", want, ctx)`.
Keep `ctx` as the existing tuple. Do not change `drawing.shadow_rule`, its grid, or the planted
labels. Acceptance: the full pytest command above shows only the 7 known failures (6 harness and
1 installed).

**F2 (low). `read_cells_window` reads the geometry on gated configurations but the routes on
ungated ones.** File: `package/src/obelisk/worlds/reading.py:133` against `:152`. With a
`presence_gate`, a cell that drops below the gate leaves both gaps and the interior share, yet the
route book still reports it as persisting with its geometric moves. The viewer instead computes
routes on the present cells (`app.js` `info(m).cs`). This does not decide D13, but the two
components report the same window differently.

*Fix spec:* do not gate the route book (that would make a gated cell "cease", which is a D13
reading). Instead add to the returned dict `"gated_out": {"start": [...], "end": [...]}`, the
labels removed by the gate at each endpoint, computed as the labels of `before`/`after` minus the
labels of `before.cells(presence_gate)`/`after.cells(presence_gate)`. Add one sentence to the
docstring: "routes are by label on all cells; `gated_out` lists cells the presence gate removed
from the geometry (D13 undecided)". Add one test in `test_worlds.py`: a two-cell configuration with
one activation 0.0 at the end and `presence_gate=0.04`; assert `gated_out["end"] == [label]`.

### B. Record and wording problems

**F3 (medium; touches open D6). The code and viewer present shadow and sector as *the* candidates.
TC-020 records the field as shadow, sector, Minkowski and fin.** Sources:
`theory/changes/TC-020-cells-are-the-fundamental-units.md:74,118`; `CURRENT-POSITION.md:271`.
Places: `package/src/obelisk/drawing.py:8` ("The candidates in front are:") and `:232`
(`CANDIDATE_RULES = ("shadow", "sector")`); `package/viewer/index.html:7` ("shadow and sector are
the candidates; the convex hull is not one"); `app.js:148` (tab title "two candidate drawing
rules"); `drawing.py:228-229` / `reading.py` `CANDIDATES`. This narrows an open field by
implementation, which is the inverse of promoting a candidate.

*Fix spec:* keep the identifier names. In `drawing.py` add the comment above `CANDIDATE_RULES`:
"the candidates implemented here; TC-020 records the open field as shadow, sector, Minkowski and
fin (D6)", and change line 8 to "The candidates implemented here (TC-020 lists the open field as
shadow, sector, Minkowski, fin):". In `index.html` change the clause to "how that space is drawn is
not yet selected (shadow and sector are the two candidates computed here; Minkowski and fin are
also open; the convex hull is not a candidate)". In `app.js:148` change the title to "Cells: free
height and azimuth, two of the candidate drawing rules". Add the same one-clause note to the Cells
tab section of `package/viewer/README.md`.

**F4 (low). The sorting world's declaration 4 still names hull and shadow as "both candidate
drawing rules".** File: `package/src/obelisk/worlds/sorting.py:41`. This contradicts D16 and the
rest of the module.

*Fix spec:* replace declaration 4 with: "4. State space. The candidate drawing rules implemented
in obelisk.drawing, shadow and sector, are computed side by side; the hull is kept as a labelled
reference only, not an L3 candidate (TC-020, D16). No rule is selected (D6)." Do not change the
code, or declaration 7's choice of the shadow gap as the normalization scale.

**F5 (medium; record). The FINDINGS §8 prediction for the shadow gap on path (b) failed, and no
record says so.** FINDINGS §8 (line ~172) predicts that on path (b) "ι grows monotonically while
the gap is not monotone". Under the shadow rule the one-cell gap on path (b) is strictly increasing
over 50°–85°, in the closed form (0.0141 → 0.2589; monotone up to 88°: 0.2836) and in the viewer's
numeric `shadowGap` alike. The owner's tests assert that rise (`test_polar.py:141`,
`cells.test.mjs`), and the Cells tab text says "all three rising", but RESULTS.md reports neither
the prediction nor its failure. That is a measured result, not a theory change.

*Fix spec:* append to `records/runs/20261022-worlds-viewer-cells/RESULTS.md` an "Addendum after
review (REVIEW.md)" section of one paragraph. It should say that FINDINGS §8's path-(b) prediction
of a non-monotone shadow gap did not hold: the one-cell shadow gap rises strictly from 0.0141 to
0.2589 over 50°–85° (closed form and viewer quadrature agree), and ι rises from 0.0378 to 0.4444 as
predicted. In the same addendum, record the actual numpy-gated pytest result: all new tests pass
except F1 until it is fixed. The lead, as FINDINGS owner, decides whether to add a §12 item; that
is not ratchet's file.

**F6 (low; record, for the FINDINGS owner, not ratchet). The errata are correct but slightly
overstated, and they miss one slip.** File: `records/runs/20261022-what-occupies/FINDINGS.md:416-421`.

- (a) "verified by this session": the verification cited is `obelisk.polar`, the implementation
  that made the claim, plus a "Letta trace" that has no reference anywhere in the repository. The
  independent confirmation is this review.
- (b) §11.6's hand checks (line 377) also use wrong cubes. For P′, s³ is 0.13257, not 0.1327. For
  P″, s = 0.968814 and s³ = 0.90933, not 0.9102. The quoted P″ product 0.1230 comes out right only
  because the high s³ cancels the low Ω (exact: 0.30311 × 0.40589 = 0.12303). With the exact s³
  and the old Ω it would be 0.1229.
- (c) §11.8 item 3 (line 410) writes "IRV 0.2918 → 0.3735". Those are shares ι, the same label
  slip the errata fixed in §11.6.

*Fix spec (lead):* change the §12 heading's "verified by this session" to "reported by the
worlds-viewer-cells implementation; independently confirmed in
records/runs/20261022-worlds-viewer-cells/REVIEW.md". Drop the Letta clause or give it a path. Add
item 4: "§11.6 hand checks: s³ at P′ is 0.13257 (s = 0.509902) and at P″ 0.90933 (s = 0.968814);
the quoted products 0.0179 and 0.1230 are correct with Ω(5) = 0.40589." Add item 5: "§11.8 item 3:
'IRV 0.2918 → 0.3735' are shares ι; irv is 0.3056 → 0.3911."

**F7 (low). Small wording items in the viewer and package.**

- (a) `polar.py:68` says "This widening is this module's, for review". It should now cite FINDINGS
  §12 item 1 and this review.
- (b) The Cells tab description (`app.js:148`) says "P → P′: … gaps down". That holds endpoint to
  endpoint. Along the straight path the sector gap first rises (0.5325 → 0.5401 at step 3) and only
  then falls to 0.0179, so early per-window L3 under the sector rule is negative.
- (c) The viewer's route words "drew in / drew out" (`cells.js` `routeWords`) are in the departure
  sense. FINDINGS §11.4 uses "drew in" in the A-dominance sense. They coincide on the demo moves but
  not in general.
- (d) On the Activation/H1/Zero tabs the departure dynamics still update only when a > 0.04
  (`app.js:363`, `if (a > .04)`), even with the presence gate off. That is scenario dynamics, not
  presence, but it carries the same 0.04 without a label.

*Fix spec:*
- (a) Change the sentence to "Confirmed independently (FINDINGS §12 item 1;
  records/runs/20261022-worlds-viewer-cells/REVIEW.md)."
- (b) Change "gaps down" to "gaps lower at the end than at the start (the sector gap rises over the
  first steps, then falls)".
- (c) Add one line to the readout legend or the README: "drew in/out = departure fell/rose (Lean
  DrewIn/DrewOut); not FINDINGS §11.4's A-dominance sense".
- (d) Add a code comment on that line: "scenario dynamics: content below a = 0.04 does not move
  (this scenario's rule; unrelated to the presence gate, D13)".

### C. Open theory questions

None encoded. I checked each open item:

- **D13.** The package defaults to no gate; the viewer defaults to the gate on. Both reproduce the
  component's earlier behaviour, and the viewer labels the gate "undecided (D13), viewer choice" on
  every tab that uses it. This matches TC-020:122 and RECORD-PROPOSAL:202.
- **0.04.** It is a named viewer constant (`GATE_THRESHOLD`), not a package rule. The only unlabelled
  use is F7(d), which is scenario dynamics.
- **D5.** L2 stays one supplied scalar (`CELL_L2 = 0.6`, planted `l2`). `Cell.activation` is carried
  and never aggregated.
- **D6.** No selection is made. The narrowing of the field is F3.
- **D2.** Not used.
- **Sector rule and A-dominance flags.** These are labelled as FINDINGS §11 proposals. The sector
  rule's candidate status is recorded in TC-020:118.

The planted world's "closed form" and "inclusion" certificates are sound as stated:

- Disjoint wedges confine each cell's shadow, sector and opposed set to its own wedge, because the
  shadow lies inside the fan.
- Old-in-new membership gives region inclusion, because each rule's per-cell region is a closure
  operator.
- Fan inclusion orders opposition, because B(w, v) ≥ 0 for any two cone directions.

As an adversarial case I ran 30 seeds with 4 cells and tilts of 60–78°, so the wedges overlap and
the inclusion route is exercised. That gave 1092 planted sector/interior changes and 0 mismatches
against the numeric rules.

## Against #7's done-criteria

- **Per-record (height, direction, departure) per cell:** met. Covered by `Cell` / `Configuration`
  and `generate_cells`. In the viewer, the case engine takes per-window `ph` and `d`
  (`app.js:514`), interpolates them linearly, and uses short-arc azimuth (`:700`). Linear
  interpolation in (h, d) keeps path (a) on its A-ray.
- **§8 check:** met. I ran it on the viewer's numeric quadrature, not only the closed forms the
  tests use. Path (a): ι is flat at 0.273512 across 41 windows, while the shadow gap rises from
  0.0465 to 0.1860 and the sector gap rises as s³. Path (b): ι rises from 0.0378 to 0.4444. See F5
  for the shadow-gap half of the §8 prediction.
- **Sorting "cell":** met, apart from F4.
- **No theory change:** met. See section C.

## What I did not check

- The browser build and browser tests (`npm ci`, `npm run build`, `test:browser`, `test:exports`,
  `test:production`). There is no `node_modules`, and installing was not authorised. I have no
  visual check of meshes, labels or the sector envelope drawing (`sectorRadius`), and did not
  exercise the rule selector or the Free editor in a page.
- The tracker state of #7 (no ArtifactData access in this run), so I have not checked whether the
  issue was closed with the merge.
- RESULTS's "297 (window, gap rule) pairs" count, and its record of 19 scenarios round-tripping in
  a scratch page.
- The Lean names that `cells.py` says it follows (`Obelisk/Cells.lean`). I compared names only by
  reading, with no build. No Lean was changed by this work.
- The older viewer scenarios beyond the gate wording. The dead non-case animation branch
  (`app.js` ~770–800) is marked unused by the owner, and I did not check it.

## Recheck of 3285e8a (port from 01db1c6)

Scope: `git diff 6972755 3285e8a` only (polar.py, test_polar.py, app.js, cells.js, RESULTS.md, the
committed first-pass review and the three logs). Nothing else was re-reviewed.

**Verdict: accept with fixes.** The port is faithful, no route gating came in, the s > √2 breakpoint
is correct and agrees between Python and JS, and the export labels are right. Two wording fixes are
needed (R1 and R2). Neither changes any number the code produces.

### What I reproduced

- Tests from this worktree: `.venv/bin/python -m pytest package/tests --ignore=...integrity.py` gave
  125 passed and 7 failed (the six coordinate-reader harness tests and `test_installed` console
  example, as expected). `cd package/viewer && PYTHON=../../.venv/bin/python node --test
  tests/*.test.mjs` gave 7/7.
- Hunk match. I compared the changed lines of `git diff 01db1c6^ 01db1c6` with those of
  `git diff 6972755 3285e8a` for each of the four code files. Base 01db1c6^ = 6743c9b is the merge
  base, so the comparison is like for like. polar.py, test_polar.py and cells.js are identical. app.js
  differs in one line only, the JSON `viewer_choices` (app.js:671), and only in three places: the
  declared `rule_status` wording, `0.04` → `CJ.GATE_THRESHOLD` and `0.6` → `CELL_L2`. Both
  constants exist with those values (cells.js:15 `GATE_THRESHOLD = 0.04`; app.js:526
  `CELL_L2 = 0.6`). The CSV departure change (cell: rho - (1 - h)), the file name change (app.js:673)
  and the nearer-window colour (`tt < 0.5 ? x.a : y.a`) match 01db1c6 exactly.
- No gating slipped in. The diff does not touch `reading.py`, `reading.js`, `cells.py` or the
  `routes` code in cells.js. The one cells.js line added is inside `sectorGap`.
- Breakpoint derivation. The fan tilt is g = atan(1/cos(phi_t - d)), and the extent switches at
  g = arccos(1/s), i.e. tan g = sqrt(s² - 1). So cos(phi_t - d) = 1/sqrt(s² - 1), which needs s ≥ √2.
  The kink lies inside the fan (0 < d < phi_t) exactly when R > sqrt(s² - 1). polar.py:242-246 and
  cells.js:87 implement this the same way, guards included. At h = 0, R = sqrt(s² - 1) exactly, so
  d = 0 and no cut is added. That is correct: a base-plane place reaches arccos(1/s) only at its own
  azimuth.
- Old-code failure. I re-ran the test cases against a copy of `sector_gap_estimate` without the new
  cuts, using reference n_sub=400. Results: Place(1.4,0,0.2) misses by 3.55e-9 and Place(2.0,0.5,0.1)
  by 5.23e-8, against 2.8e-17 and 1.7e-16 with the fix. This matches ratchet's 3.6e-9 / 5.2e-8.
  Place(3,0,0) misses by 2e-16 on the old code too (see R3). I tried more single cells with h > 0
  (s from 1.53 to 5.02). All converge to ≤ 5e-15 with the fix, while the old code misses by up to
  4.8e-6 (Place(5,0,0.5)). A deliberately marginal case, s = 1.4142 with R = 1.0002, adds no cut
  and is exact.
- JS/Python agreement. I compared `C.sectorGap` with `polar.sector_rule(...).gap` on six more
  configurations: four single cells with s from 1.44 to 4.53 and h > 0, plus two crossing pairs. All
  agree to ≤ 1.9e-15. The existing parity test (cells.test.mjs:53-58) reaches the new cut through
  `mk(1.5, 0.1, 4.0)` (s ≈ 1.75, R ≈ 1.67). Its `mk(3, 0)` case has h = 0 and adds no cut.

### Findings

**R1 (low; honesty of an error statement). "of order 1e-7 at the defaults" understates the
crossing-fan error for cells far outside.** polar.py:42-44; repeated in RESULTS.md:259-260. Two-cell
misses at the defaults, measured against n_sub=6400 (converged to ~1e-10):
(x=1.8, h=0.2) + (x=2.4, h=0.1, az 0.8): 4.3e-9. (x=0.9, h=0.3) + (x=0.9, h=0.4, az 0.4): 4.3e-8.
(x=1.5, h=0.1) + (x=5.0, h=0, az 0.9): 7.5e-7. (x=3, h=0) + (x=3.3, h=0.2, az 0.6): **3.2e-6**. The
error grows with s, and for s ≈ 3 it is about 30x the stated order. Separately, in the first pair the
half-pieces estimate is 3e-16 while the true miss is 4e-9, so `sector_rule`'s lower/upper bracket can
fail to contain the value. The docstring already says the estimate is "not a proved bound", so this
is consistent with the text, but it is worth knowing. *Fix spec:* replace "there the error is of
order 1e-7 at the defaults" with "there the error at the defaults ranges from about 1e-9 to a few
1e-6 in the configurations tested, growing with s, and the half-pieces estimate can miss it". Make the
same change to the RESULTS.md bullet.

**R2 (low; wording). The s > √2 point is a jump in the density's second derivative, not a kink.**
polar.py:41 ("a kink in the azimuth density") and the cells.js:87 comment. The tilt integrand
min(s, sec g)³ sin g / 3 is continuous at arccos(1/s), so the azimuth density F(s, g(psi)) is C¹
there. What jumps is the curvature, and that is enough to spoil Gauss-Legendre's high order, which is
why the fix works. Fan crossings, by contrast, are true kinks: the derivative jumps where the order
of g_i swaps. The text uses "kink" for both. *Fix spec:* polar.py:41 → "a jump in the curvature of
the azimuth density"; the cells.js:87 comment → "curvature jump where the extent switches from base
plane to ball". Optionally, polar.py:43 can keep "kinks" for the crossings. Also unmarked, and smaller
than the crossings: a lower-tilt cell with larger s crossing another cell's arccos(1/s) gives a
further curvature jump. One clause would cover it.

**R3 (low; test hygiene). One of the three test cases does not discriminate, and the test comment
misdescribes it.** test_polar.py:67-68. The comment says "s > sqrt(2) with h > 0", but
`Place(3.0, 0.0, 0.0)` has h = 0. It gets no cut, and the old code passes it to rounding. RESULTS.md
already says "two of the three", so the record is honest. *Fix spec:* either change the case to an
h > 0 place, e.g. `Place(3.0, 0.0, 0.3)` (s ≈ 3.08, R ≈ 4.29; I checked: the old code misses it by 1.1e-7 and the fixed code by 1e-15),
or keep it as a declared control and edit the comment: "the h = 0 case adds no cut and is a control".

**No finding on the export labels (check 3).** app.js:671 labels the gate value as "presence_gate_status:
'undecided (D13), viewer choice'" and L2 as "supplied 0.6 per window, not computed from activation (D5
open)". The rule status uses the F3 wording and keeps D6 open and D16 as the hull exclusion. Nothing
here encodes an open decision. The gate text "activation <= 0.04 leaves the geometry" matches
`present()` (cells.js:39 keeps `activation > threshold`). The file name (app.js:673) records the rule
and gate state, but the CSV does not carry `viewer_choices` inside the file. That is acceptable,
because the name carries them, and it matches 01db1c6.

**No finding on the RESULTS integration note (check 4), with one caveat.** `core.ignorecase` is
`true` in this worktree. `review-first-pass-01db1c6.md` is byte-identical to
`git show 01db1c6:records/runs/20261022-worlds-viewer-cells/review.md` (checked with `cmp`). The
collision statement is correct, and so is the warning about merging 01db1c6's branch here. The
not-ported list matches what is absent from the diff. The 3.6e-9 / 5.2e-8 figures reproduce. The
working-directory note for the node tests is accurate: the root-run log shows 5/7. Caveat: Will's
quote ("Keep this branch's fixes (routes not gated) and port the viewer export and polar breakpoint
fixes from 01db1c6 onto it.") appears nowhere else in the repository, so I could not check it
against a primary record. It agrees with the brief I was given. If it is meant to stand as Will's
words, the lead should confirm it is verbatim from the session.

### Not checked in this recheck

The browser build and the exported files themselves (not opened). Anything outside
`6972755..3285e8a`. Whether 01db1c6's non-ported fixes (findings 1, 4, 6, 7) should be revisited:
they were out of scope by Will's choice. A closed-form check of multi-cell sector gaps. My references
are high-n_sub runs of the same density function, so they test quadrature convergence, not the
density formula itself.

## Review of R1–R3 fixes (tracker #13)

Scope: `git diff 0a681a9 eaa5d3b` only. Code files touched: polar.py (docstring), test_polar.py (one
input, one comment), cells.js (one comment). Nothing in `reading.py`, `cells.py`, `reading.js` or
the routes code moved; route gating stays as 0a681a9 left it (ungated, D13 open).

**Verdict: pass with one record correction (T1).** R1–R3 are correct and complete.

### What I reproduced

- `.venv/bin/python -m pytest package/tests --ignore=...integrity.py` at eaa5d3b: 127 passed, the 7
  known failures (six coordinate-reader harness tests, `test_installed` console example).
  `cd package/viewer && PYTHON=../../.venv/bin/python node --test tests/*.test.mjs`: 7/7.
- R3 old-code check: `git show 6972755:package/src/obelisk/polar.py` into the scratchpad, then
  `r3-run-old-polar.py` on it. Misses 1.09e-7 (Place(3.0, 0.0, 0.3)), 3.55e-9 and 5.23e-8, all far
  above the `places=11` tolerance; the script's `assert test_polar.polar is old` held, so the test
  really ran against the old module, and the test fails there. On HEAD it passes. The new case
  discriminates.
- 01db1c6 is an ancestor of 0a681a9, and 3285e8a survives only on `backup/status-check-pre-rebase`.
  Between 3285e8a and 0a681a9 polar.py, test_polar.py and cells.js are identical; only app.js differs
  (the one `viewer_choices` line described in the recheck). The RESULTS.md account of the drop is
  accurate.

### Checks

1. R1: polar.py:44-47 carries the spec wording verbatim. RESULTS.md:158 (item 5) keeps the historical
   "of order 1e-7" with an inline correction pointing at R1; that is the right way to amend a record.
   The RESULTS.md bullet the spec named (old 259-260) belonged to the dropped port's integration note
   and is not on main; no other "1e-7" claim remains (grep).
2. R2: polar.py:41, cells.js:87 and test_polar.py:67 now say curvature jump; "kinks" stays for fan
   crossings (polar.py:43). The added clause (polar.py:43-45) is accurate. From
   `_sector_azimuth_density`, the tilt band below cell m's tilt g_m uses S_lower = max(S_upper, s_m).
   If s_m <= S_upper nothing depends on g_m; if s_m > S_upper, d(density)/d(g_m) =
   f_upper(g_m) - f_lower(g_m), and f_upper = min(S_upper, sec g)^3 sin g / 3 has a derivative jump at
   arccos(1/S_upper). So the unmarked event is exactly a lower-tilt cell with larger s crossing a
   higher-tilt cell's arccos(1/s), and it is a curvature jump (density stays C^1), as the clause says.
3. R3: done (above). Comment and input now agree (h = 0.3 > 0).
4. RESULTS.md "Recheck fixes R1–R3" (RESULTS.md:275-299) describes the drop and reasons correctly,
   and "no computed behaviour changed" holds: the diff changes no executable line outside a test input.
5. Nothing else changed beyond the record files.

### Findings

**T1 (low; record accuracy).** RESULTS.md:296-298 and the committed `pytest-recheck-R1-R3.log` report
"125 passed" with 132 collected. At eaa5d3b the same command gives 127 passed (134 collected); 0a681a9
already reported 127. The log was evidently produced on the pre-rebase port tree, not on the commit
it sits in, so it does not evidence HEAD. Fix: rerun on eaa5d3b (or the landing commit), replace the
log and change "125" to "127". The node log matches (7/7).

### Not checked

The browser build (the cells.js change is a comment). Anything outside `0a681a9..eaa5d3b`. I did not
re-measure the R1 two-cell figures; they are from my earlier recheck. I did not numerically exhibit
the R2 clause's extra curvature jump; the check above is analytic from the code.
