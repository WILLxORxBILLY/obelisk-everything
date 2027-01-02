# Review: worlds and viewer for cells (tracker #7)

```text
reviewer: starscream (independent; not the owner)
date: 2026-10-22
reviewed: branch claude/worlds-viewer-cells-bfbf0b, c926833..6743c9b
  (b36c801 package, 7284a75 viewer, b19af9d checks, 6743c9b record). dfce7e5 (lead's FINDINGS
  errata) read for context only.
verdict: PASS WITH CHANGES
```

## Verdict in one paragraph

The mathematics is right. I derived the fan boundary, the tilt antiderivative, the interior-share
integrand and the one-cell shadow closed form independently, and checked them against my own
numerical code, which does not use `obelisk.polar`'s fan formula. The owner's three corrections to
FINDINGS §11 hold. The sector closed form is valid for s ≤ √2; Ω(5) = 0.405893; the two-cell shares
at Q′ are 0.2918 → 0.5836. FINDINGS' 0.306 → 0.611 were IRV values (share × π/3), as the lead's
errata says. The planted-world certificates are sound. No open item (D2, D5, D6, D13) is decided
in code, and no TC-020 ruling is contradicted. Two changes are needed before the instrument is
used for readings:

- `read_cells_window` books routes on ungated configurations but reads geometry on gated ones, so
  with a presence gate it can report a gap fall with no shrink event.
- The record does not say that the §8 measurement contradicted FINDINGS' prediction for path (b).

The rest is low severity.

## What I reran

- `python3 -m unittest discover -s package/tests` (stub metadata, no numpy, scipy or pytest).
  Result: 124 tests, 7 failures and 4 errors, all in `test_installed`, 27 skipped. The baseline
  c926833, exported with `git archive`, gives 75 tests, 7 failures, 4 errors, 20 skipped. Both
  match the record.
- `node --test tests/*.test.mjs` in `package/viewer`: 7 of 7 pass.
- `polar.self_check()`: 8 cases. Largest differences are 5.2e-15 for the share and 4.1e-16 for the
  sector gap.
- `python3 .github/scripts/check_proofs.py`: PASS. The diff touches nothing under `theory/`.
- The record's viewer table, recomputed from `cells.js`. All 20 numbers reproduce, including the
  2.4e-3 shadow-quadrature shortfall at P.
- Independent checks, in the session scratchpad under `rev/`:
  - `indep.py` and `sec.py`. Fan membership by a concave 1-D search on v − λu ∈ cone, which does
    not use `_fan_tilt`. Ω(R) from that membership agrees with the closed form to ≤ 2e-7 at
    R = 1.2, 1.8, 3, 5 and 12. Sector gaps on a direction grid agree with `sector_rule` to grid
    resolution for one cell at s = 1.19, 1.40, 1.6 and 3.16, and for two- and three-cell
    configurations with overlapping fans. At s = 1.6 the closed form (0.0458) departs from both
    (0.0353), as the √2 bound predicts. Shares by a 1500² cross-section grid agree with
    `interior_share` to 4e-6 for {Q′, Q′ opposite} (0.58359) and for a three-cell case.
  - `adv.py` and `shadow.mjs`. Adversarial test of `plant_changes`: 400 random configuration
    pairs not made by `generate_cells`, with 1–3 cells, surface cells, near-surface cells,
    overlapping wedges, s > √2, appearances and cessations.
    - Sector and interior against the numeric estimators: 0 true mismatches. One flagged mismatch
      was estimator noise (6e-9 on a certified "holds"; see finding 5).
    - Shadow against the JS slice quadrature at nz = 96, nφ = 360, nμ = 96: 215 planted changes
      checked, 0 mismatches. 52 were skipped because |Δ| < 4e-3.
- `route_book` against gated `places()`, to demonstrate finding 1.

## Answers to the five questions

**1. Mathematics.**

- **Fan boundary.** The tangent plane to the 45° cone along the generator at azimuth β has normal
  (cos β, sin β, −1). It contains u ∝ (R cos θ, R sin θ, 1) iff cos(θ − β) = 1/R, which gives
  φ_t = arccos(1/R). Within that plane, tan g = sec(ψ − β), which is the code's formula for
  |ψ − θ| ≤ φ_t. Because the fan is a convex cone containing the axis, each azimuth's section is a
  tilt interval [0, g]. This justifies the "step function S(γ)" construction in
  `_sector_azimuth_density`.
- **Tilt antiderivative.** 1/(6 cos² g) below arccos(1/s), and −s³ cos g/3 + s²/2 above it. It is
  continuous, and the code's form is algebraically equal.
- **Interior share.** For a cone direction (t cos ψ, t sin ψ, 1), B < 0 iff t > 1/(R·(−cos Δ)).
  The opposed set is a cone from A, so share = (1/2π)∫(1 − T²)₊ dψ, with T the minimum over cells
  (union of opposed sets).
- **Shadow closed form.** For h_p ≥ 0, conv(p ∪ C) \ C is the cone from p over the lateral patch
  visible from p (|β − θ| < φ_t). The volume is (1/3)∫ n·(p − A) dA = (1−h)/3 · (R sin φ_t − φ_t)
  = (1−h)(√(R²−1) − arccos(1/R))/3. Correct for every s.
- **Sector closed form, s ≤ √2: correct, and tight.**
  - Directions outside the cone have tilt γ > 45°, so the base plane lies at distance sec γ > √2
    along them. For s ≤ √2 the radial extent is s on every gap direction, so gap = (s³/3)·Ω.
  - Every tilt is admissible there, because s cos α ≤ √2 · cos 45° = 1.
  - For s > √2, directions just above 45° are cut, and the formula overestimates (s = 1.6:
    0.0458 vs 0.0353).
  - The owner's widening is right, and FINDINGS' s ≤ 1 was conservative.
- **Ω(5)** = √2·1.369438 + 2·0.805397 − π = 0.405893. The FINDINGS products (0.0179, 0.1230) are
  unchanged at the precision shown.
- **Two cells at Q′.**
  - Opposed wedges have half-width φ = arccos(1/3) = 70.5° < 90°, so they are disjoint at opposite
    azimuths. The share doubles exactly: 0.29179 → 0.58358.
  - FINDINGS' 0.306 and 0.611 are 0.29179·π/3 and 0.58358·π/3, i.e. IRV values under the ι heading.
  - The owner's record calls them wrong shares. The lead's errata (dfce7e5) identifies them more
    precisely. Both agree on the correct shares.

**2. Planted cell world.** Both certificates are sound.

- **"Closed form".**
  - The shadow's extra region is a union of segments from p to visible points at azimuths in
    θ ± φ_t, so it lies in that wedge.
  - The sector's fan is confined to the same wedge.
  - The opposed set lies in θ + π ± φ.
  - Pairwise |θ_i − θ_j| ≥ φ_i + φ_j therefore makes all three quantities additive. The hull is
    correctly never certified by closed form (bridges).
- **"Inclusion".**
  - The shadow and sector regions are closure operators (o ∈ Sec(n) ⇒ Cdir(o) ⊆ Cdir(n) and
    s_o ≤ s_n). Old-in-new therefore gives space inclusion.
  - Strictness via an escaping cell is sound, because both regions have positive volume in every
    neighbourhood of the cell.
  - For the interior, u_o = a·u_n + b·c with c in the cone gives B(v, u_o) < 0 ⇒ B(v, u_n) < 0,
    because B(v, c) ≥ 0 for two directions within 45°. The witness-direction strictness is sound,
    because the unopposed set is a convex cone containing the axis.
  - The hull separation test's cone support max(w_z, 1) is right.
- **Residual risks** are in findings 5 and 6: tolerance-level edge cases and a shared fan helper.

**3. Open items.**

- D13 is a labelled parameter: package default off, viewer default on. Each matches that
  component's earlier behaviour.
- D2 is not used. Both rules contain every cell by construction, which is a property of the rules,
  not a decision.
- D5: no aggregation anywhere. The Cells tab supplies L2 = 0.6, labelled.
- D6: both candidates are reported, and the selector is labelled.
- The hull is kept out of L3 in `read_cells_window` (no `state_law` entry). The legacy
  `read_window` still emits a hull State Law result, unlabelled (finding 4).
- No TC-020 ruling is contradicted.
- `Configuration` permits two labels at one point (D8 open). That is permissive rather than
  decisive, but undeclared.

**4. Backward compatibility.**

- `generate`'s body is unchanged.
- `places()` and the sorting `places()` agree to 12 places. Azimuths are now wrapped through `Cell`,
  so expect last-bit differences, not identical bytes.
- `both_rules`, `RuleVolume` and `SURFACE_TOLERANCE` are still importable from `obelisk.drawing`.
  Only the private `_snap_to_surface` was removed, and it has no callers.
- `read_window` output for the old {hull, shadow} inputs keeps its shape. It gains a `sector` key
  when given `record_volumes` output, and its `normalization.assumptions` text changed (finding 4).
- In the viewer, older scenarios pass no `d`, `shortArc`, `gapOf` or `drawRule`, so geometry,
  envelope name and L3 are unchanged.
- Visible differences in older scenarios, and other small changes:
  - With the gate off, below-gate cells are grey.
  - During interpolation, colour uses the start window's activation (finding 8).
  - `setBranch` now clamps the window.
  - One export name changed on an unreachable path (finding 8).

**5. The record's statements of what ran.** They are accurate where I could reproduce them: test
counts, baseline equality, the self-check, node tests, check_proofs and the viewer table. Not
reproduced: the 312-window and 60-world scratch runs (my own adversarial run covers the same
ground), and the browser session. The record has two omissions: finding 2, and the export
provenance claim in finding 3.

## Findings, ranked

### 1. Medium: `read_cells_window` books routes on ungated cells but reads gated geometry

**Where:** `package/src/obelisk/worlds/reading.py:133` vs `:152`.

**Evidence:**

- `p0, p1 = before.places(presence_gate), after.places(presence_gate)` feed the volumes.
- `book = route_book(before, after)` uses every cell, regardless of activation.
- Demonstration: cells a and b both at activation 0.9, then b's activation drops to 0.01, with
  gate 0.04. The sector gap falls 0.1956 → 0.0478, while the route book reports no ceased cell,
  no drew-in and no shrink event (`shrink_event: {departure: False, tilt: False}`).
- That is a two-routes violation manufactured by the instrument. In the Lean `Cells`, `Ceased` is
  defined through `present`.
- The viewer does it correctly: `cellsCfg` computes routes between gated sets (`info(m).cs`). So
  package and viewer disagree.
- The default `presence_gate=None` avoids the problem, but the parameter exists to be used.

**Fix:** compute `route_book` on the gated configurations (a cell below the gate counts as ceased
or appeared), or report both books, labelled. Add a test with a cell crossing the gate.

### 2. Medium: the §8 measurement contradicted FINDINGS' prediction, and the record does not say so

**Where:** `RESULTS.md` (viewer section and table), `package/viewer/README.md:40`,
`package/viewer/tests/cells.test.mjs:33-34`.

**Evidence:**

- FINDINGS §8 predicts that on path (b) "ι grows monotonically while the gap is not monotone".
- The one-cell shadow gap (= hull gap) at s = 0.9 is strictly increasing in tilt over the whole of
  (45°, 90°). I checked 3,500 steps of the closed form, and over the 41 viewer steps all three
  quantities rise.
- The README says "(all three rising)" and the test asserts it. The record never compares this
  with the prediction.
- Path (a)'s flat ι follows from the equations alone, because opposition depends only on
  direction. It is a correctness check of the instrument, not evidence about the theory, and the
  record should say so in those words.

**Fix:** add a sentence to RESULTS.md. Prediction (b) fails for the shadow and hull gap, and this
follows from the closed form. Prediction (a) holds by construction. Put the failed prediction to
the lead, as a FINDINGS errata item beside dfce7e5.

### 3. Low to medium: exports and saved views do not record the drawing rule or the gate

**Where:** `package/viewer/src/app.js` `csJson` (≈669), `hdrFields` (≈641), `csFile` (≈671);
`src/view-state.ts:2`.

**Evidence:**

- On the Cells tab, `gap_over_cone`, `L3` and `V` in the JSON and CSV exports are computed under
  `VC.rule`. No field and no file name says which rule. The gate state is missing too, on the
  Cells, Activation, H1 and Zero tabs.
- A saved view stores key, window and layers only. Reloading restores neither the rule, the gate
  nor the Free-branch edits.
- The record says "Exports carry the selected rule's envelope name". That is true of the scene
  export's mesh name only.
- With D6 and D13 open, an L3 number without its rule and gate cannot be attributed.

**Fix:**

- Add `drawing_rule` and `presence_gate` to `hdrFields` and `csJson`, and to the file name when
  the rule is not the default.
- Either extend the saved-view format (it is versioned) or have the Cells tab warn that saved views
  do not capture these choices.
- Correct the record sentence.

### 4. Low: legacy `read_window` still emits an unlabelled hull State Law result, and its output text changed

**Where:** `package/src/obelisk/worlds/reading.py:96-111` and `_payload` (`assumptions`).

**Evidence:**

- The docstring says the hull entry is "labelled by RULE_STATUS", but the returned dict carries no
  status.
- `normalization.assumptions` changed from "…both rules reported" to "…all rules reported", which
  is part of `assess`'s result, so old callers' outputs differ in text.
- There are no in-repo callers besides the numpy-gated tests.

**Fix:** either attach `RULE_STATUS[rule]` to each rule entry or drop the docstring claim. Keep
the old assumptions string when only hull and shadow are present, or note the change in the record.

### 5. Low: sector estimator smoothness is overclaimed, and the 1e-9 "holds" tolerance is tighter than the estimator

**Where:** `package/src/obelisk/polar.py:41-43` and `self_check` docstring (446-449);
`tests/test_planted_cells.py` (observed tolerance 1e-9).

**Evidence:**

- "For one cell the integrand is smooth on each arc" is true only for s ≤ √2 or for a cell on the
  base plane. With h > 0 and s > √2 the azimuth density has a kink where g(ψ) = arccos(1/s), which
  is not among the breakpoints.
  - One cell, h = 0.1, d = 1.0: n_sub = 24 is off by 4.3e-8; the estimate is 8.1e-8.
  - Crossing fans of two cells: off by 1.4e-7; the estimate is 2.2e-7.
- The half-pieces estimate bracketed the true error in every probe.
- My adversarial run produced a planted "holds" observed as −6.1e-9 (true change 0 to 1e-12).
  This is harmless for the certificate, but a recovery test at 1e-9 can flake on such worlds.

**Fix:**

- Add the kink azimuths as breakpoints. Solve tan g(ψ) = tan(arccos(1/s)), i.e.
  cos(φ_t − |ψ−θ|) = 1/√(s²−1). Also add pairwise fan crossings, or say "exact for one cell with
  s ≤ √2".
- Compare "holds" against the reported error estimate, not a fixed 1e-9.

### 6. Low: the planted certificates are not fully independent of the estimator, and use tolerances

**Where:** `package/src/obelisk/worlds/planted.py` docstring ("independent of the volume
estimators under test"); `polar.in_sector_of` / `in_fan_of`.

**Evidence:**

- The sector inclusion certificate calls `_ray` and `_fan_tilt`, the same helpers the sector
  estimator integrates. A wrong fan formula would pass `test_planted_changes_recovered_by_sector_rule`.
  I verified the formula independently (above), so no error results; the claim is still too broad.
- Membership tests accept up to 1e-10 (shadow) or 1e-12 (sector) outside. A deliberately
  constructed pair with one escape by ~2e-10 and one non-inclusion by ~1e-10 would get a
  "rises"/"falls" certificate whose true sign is not established. I did not find such a case at
  random.

**Fix:** narrow the wording ("independent of the quadrature; shares the fan formula, verified
separately"). Require a margin larger than the tolerance for escape witnesses, or report
"not planted" inside the tolerance band.

### 7. Low: `Configuration` orders by label lexicographically

**Where:** `package/src/obelisk/cells.py:245`.

**Evidence:** `from_places` names cells c1…cN. With N ≥ 10, `places()` returns them as
c1, c10, c11, …, c2, so the "old Place API" round trip does not preserve order. Volumes are
unaffected; any index-aligned use is not.

**Fix:** keep insertion order, or zero-pad generated labels. Document it either way.

### 8. Low: undisclosed small viewer changes

**Where:** `app.js`, the non-case branch (≈816) and `caseFrame` colouring (≈272).

**Evidence:**

- `exMesh.nameAt` changed from `unexpressed_not_in_state_N` to `below_presence_gate_N`. The path
  is unreachable, because every tab is a case, but it is an export name.
- In the Activation, H1 and Zero tabs, `colorOf` uses the start window's activation (`x.a`) during
  interpolation. A cell that rises above the gate mid-transition is drawn grey instead of in its
  group colour, which is a visual change to older scenarios.

**Fix:** mention both changes in the record, and use the effective window's activation for colour.

## Not checked

- Numpy-gated paths:
  - `drawing.shadow_rule` and `drawing.self_check` (its 2e-3 tolerance)
  - `hull_rule`
  - `drawing._in_sector_of`
  - `monte_carlo_volume`
  - the seven skipped tests
  - shadow and hull recovery on the planted cell world

  I checked shadow certificates only against the JS port, and the hull certificates only by
  argument, with no hull estimator.
- The browser, `npm ci`/`build`/`tsc`/browser and export scripts, and any visual inspection of
  meshes, labels or the sector envelope (`sectorRadius` read for correctness only).
- The owner's scratch runs (312 windows, 60 worlds).
- `sorting.py` beyond its new test and the `places()` equality.
- `cells.js` route parity beyond the existing test.
- Lean: none was touched, so there was nothing to build.
