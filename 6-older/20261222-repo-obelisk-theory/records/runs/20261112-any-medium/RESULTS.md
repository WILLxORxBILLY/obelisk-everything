# Results: the switch for any medium (tracker #181)

Agent-written 2026-11-12 by alpha-trion (Claude Code subagent for the session `e13cf057`), owner of tracker #181. Reviewer: starscream. Brief: `brief.md` in this folder. Nothing here is adopted: no medium and no way of counting is chosen for the theory, no carrier or approval was edited, nothing is read as activation, and no meaning is proposed for A, for the 45° angle or for any held item. Lean module: `theory/proofs/lean/Obelisk/AnyMedium.lean` (outside the core build, header "ADDED candidate encoding, adopts nothing"); axiom report: `theory/proofs/lean/check/AnyMediumAxioms.lean`. Nothing committed.

## The picture first

Before: C-057 proved the cone's switch only for sharp casting, where each place's sending lands at its two cast points. With an even split every patch of surface receives the same, one half per unit length, the round trip hands a level pattern back at half strength, and the loop lights exactly when gain times share sent back passes two. Every later record (C-058, C-059, C-061, C-062, C-064, C-066) carried "sharp casting" as a limit.

After: the medium no longer matters for the shape of the answer. Take any way a place's sending can be spread over the surface, as long as nothing is lost on the way. The total reaching the surface is the total sent, and that is fixed by the cone's shape alone: in a flat slice, one half per unit length on average, on every lattice, whatever the medium. A medium can only move arrivals about: leave them level (even sharp split), lean them toward the rim or toward A (uneven sharp split), or pile them up at mid-height (even smearing). The surviving shape of the result is a bracket:

- the round trip's largest value is at least the average arrival (one half) and at most the greatest arrival at any patch;
- it equals one half exactly when the arrivals are level;
- the loop lights exactly when gain × share × largest value passes one.

So the even-split threshold of two is the highest threshold any lossless medium can have, it is reached only by media whose arrivals are level, and any piling-up lowers it, never below one over the greatest arrival. Even smearing on three or more cells piles up, so its threshold is strictly below two; on one or two cells its strip is at most the two cast cells, it coincides with the even sharp split, and its threshold is exactly two.

Round the axis the same bracket holds with arrivals read per unit of ring area. The average there is two thirds (minus `1/(6n²)` on the lattice), and the level case is reached: spreading every place's sending over the whole surface in proportion to ring area gives level arrivals per unit area and the smallest largest value any lossless medium can have round the axis.

## Setting and plain-words hypotheses used throughout

- A **medium** is a table `K(x, k) ≥ 0`, the share of place `x`'s sending that reaches surface cell `k`. **Lossless**: each place's shares add up to one (`Lossless`). Nothing else is assumed about `K`: not locality, not that it stays in the strip, not that it reaches the cast points.
- **Flat slice** (as in `ConeSwitch`): `n ≥ 1` equal cells on the surface, places = the lattice triangle `ConeSwitch.Place n`, place weight `coneA` (area share, `1` below the diagonal, `1/2` on it). Arrival at cell `k` under level sending: `arrival K k = (1/n)·Σ_x coneA(x)·K(x,k)`. Round trip seen from the surface: `surf K k l = (1/n)·Σ_x coneA(x)·K(x,k)·K(x,l)` (the brief's analogue of `latA`). Round trip between places: C-057's `placeT K coneA (1/n) σ`.
- **Largest value** `μ`: `IsTop M μ` means `μ` is a characteristic value of `M` (with a non-zero pattern) and every characteristic value is at most `μ`. It exists for every medium (`flat_top`), it is unique, and it bounds the quadratic form (`flat_top_spec`).
- **The loop** (C-044): a response `g` in C-044's class (`SurfaceLoop.Response g γ`: non-decreasing, zero at zero, bounded, `g(y)/y` strictly decreasing, slope `γ` at zero); every patch sends back the same share `σ ≥ 0` (`σ > 0` where stated). A "lit state" is a non-zero non-negative fixed point of the undriven loop.
- **Round the axis** (as in `RoundTheAxis`): place weight `volP` (volume), cell weight `area n` (ring area), patch weight `wA = 1/area`; constants `√2`, `2π` dropped as in C-059.

## Statement by statement

### 1. The mean arrival is one half for every lossless medium — TRUE

`mean_arrival` (and `sum_arrival`, `sum_coneA`, `sum_tri`). Hypotheses: `n ≥ 1`; `K` lossless (non-negativity not even needed). Statement: `(Σ_k arrival K k)/n = 1/2` exactly, on every lattice. The reason is the cone's shape: the places weigh `n²/2` in all (`sum_coneA`, from `tri(k,l) + tri(l,k) = 1`).

### 2. The largest value lies between the mean and the greatest arrival — TRUE

`flat_top`, `flat_top_spec`, `flat_half_le`, `flat_le_arrival`, `flat_between`; general forms `top_nonneg`, `lower_of_bound`, `bound_of_rows`, `top_le_of_back`. Hypotheses: `n ≥ 1`; `K ≥ 0`; `K` lossless (for the two bounds). Statements: the surface round trip is symmetric and non-negative (`form_symm`, `form_nonneg`); it has a largest value `μ` with a non-negative, non-zero pattern which bounds the quadratic form; `1/2 ≤ μ`; `μ ≤ B` for every `B` that bounds every arrival; so `mean ≤ μ ≤ max_k arrival(k)` (`flat_between`). Lower bound: the level pattern's quotient. Upper bound: Schur's test with the row sums, which for a lossless medium are the arrivals (`back_eq_reach`).

Extra, beyond the brief: a sharper lower bound from the arrival line itself, `μ ≥ (2/n)·Σ_k arrival(k)²` (`flat_cs`; general `cs_lower`, a Cauchy–Schwarz argument). For a lossless medium this is `1/2 + 2·(variance of the arrivals)`. Hypotheses: as above.

### 3. Two exactly when arrivals are level — TRUE

`flat_half_iff`, `flat_level_iff`, `flat_level_eigen`; general `level_iff`, `eig_of_attain`. Hypotheses: `n ≥ 1`; `K ≥ 0`; `K` lossless; `μ` the largest value. Statements: `μ = 1/2` if and only if `arrival K k = 1/2` at every cell; that holds if and only if the arrival is the same at every cell; and then the level pattern is a leading pattern with value one half.

### 4. The switch for any lossless medium — TRUE, and CORRECTED (no positivity hypothesis is needed)

`flat_switch`, `flat_switch_of_two`, `flat_no_switch_of`; general `switch_any`. Hypotheses of `flat_switch`: `n ≥ 1`; `K ≥ 0`; `K` lossless; `μ` the largest value; `σ ≥ 0`; `g` in C-044's class with slope `γ`. Statement: a lit state of `placeT K coneA (1/n) σ` exists exactly when `γ·σ·μ > 1`. Corollaries: lit whenever `γσ > 2` (`flat_switch_of_two`); dark whenever `γ·σ·B ≤ 1` for a bound `B` on the arrivals (`flat_no_switch_of`). So the threshold in `γσ` is `1/μ`, at most two and at least one over the greatest arrival.

Correction: the brief expected a positivity condition ("a positive leading pattern, or connectedness"). None is needed. C-057's and C-062's route (`weighted_switch_iff`, `weighted_switch_iff_w`) asks that every place see a positive amount of the leading pattern; `switch_any` avoids that by using C-059's `no_switch_of_surface` for the "dark" direction and C-044's `switch_on` with a merely non-negative pattern for the "lit" direction; the place pattern is non-zero because `μ > 0`. General hypotheses of `switch_any` (any finite places and cells): `K ≥ 0`, place weights `a > 0`, cell weights `s > 0` (patch weight `1/s`), `σ ≥ 0`, `μ > 0` a characteristic value with a non-negative non-zero pattern that also bounds the form against `Σ s u²`. Losslessness is used in the flat statement only to get `μ ≥ 1/2 > 0`.

### 5. One lit state where the round trip is connected — TRUE

`flat_irreducible_of_cast`, `irreducible_of_hub`, `flat_lit_unique`, `exists_pos_of_lossless`; for even smearing `smear_irreducible`. Two checkable conditions, each sufficient for the place round trip to be connected (`SurfaceLoop.Irreducible`) when `σ > 0` and `n ≥ 1` and `K ≥ 0`: (a) every place sends a positive share to both of its own cast cells, `K(x, down x) > 0` and `K(x, across x) > 0` (then any two places are linked through at most four shared cells, C-062's argument); (b) some cell receives a positive share from every place. Then `flat_lit_unique` (hypotheses: `n ≥ 1`, `K ≥ 0`, lossless, `μ` the largest value, `σ > 0`, the round trip connected, `g` in C-044's class): exactly one lit state when `γσμ > 1`, none otherwise, and every lit state is positive at every place. Losslessness gives the "every row lit" condition.

### 6. Sharp casting recovered — TRUE (exact form of the greatest arrival)

`coneK_lossless`, `surf_coneK`, `arrival_coneK`, `mid_dev`, `sharp_arrival_le`, `sharp_arrival_attained`, `sharp_level_iff`, `sharp_top`. Hypotheses: `n ≥ 1`; `0 ≤ p ≤ 1` for `sharp_top`. Statements: sharp casting is lossless; the general round trip at `coneK p` is exactly C-057's `latA n p`; the arrival is C-054's line `sharpDensity p (mid n k)`; the greatest arrival on the lattice is exactly `1/2 + |2p − 1|·(n − 1)/(2n)` (that is `max(p, 1 − p) − |2p − 1|/(2n)`), attained at the rim cell for `p ≥ 1/2` and at the cell nearest A for `p ≤ 1/2`; the arrivals are level exactly when `p = 1/2` or `n = 1`. Hence for C-057's largest value: `1/2 ≤ μ ≤ 1/2 + |2p − 1|·(n − 1)/(2n)`, `μ = 1/2` exactly when `p = 1/2` or `n = 1`, and `μ ≥ (2/n)·Σ_k sharpDensity²`. At an even split items 1–4 give C-057's `half_const` value and `cone_switch_half` threshold of two. Float check (`numerics/owner_checks.log`, `p = 0.7`): the greatest-arrival formula matches the computed greatest arrival at every `n` tried.

### 7. Even smearing — TRUE for `n ≥ 3`; CORRECTED for `n ≤ 2`; the closed form is NOT DONE beyond the cell nearest A

Encoding: `smearK` (via `smearF`): place `(i, j)` spreads evenly over cells `j..i`. An example only.

- Lossless and reaching both cast cells: `smearK_lossless`, `smearK_nonneg`, `smearK_cast_pos`; connected for `σ > 0`: `smear_irreducible`; so `flat_lit_unique` applies.
- Arrival at the cell nearest A in closed form: `smear_arrival_zero`, `n·arrival(0) = H_n − 1/2` with `H_n = Σ_{i<n} 1/(i + 1)` (hypothesis `n ≥ 1`).
- Not level on three or more cells: `smear_arrival_zero_lt` (`n ≥ 3`: `arrival(0) < 1/2`), hence `smear_half_lt`: `1/2 < μ`, threshold strictly below two.
- **Correction**: on one or two cells the arrivals are level and `μ = 1/2` exactly (`smear_small`, hypotheses `1 ≤ n ≤ 2`). The strip then has at most two cells and smearing coincides with the even sharp split. The brief's "1/2 < μ" needs `n ≥ 3`.
- Upper bound on the greatest arrival: `smear_arrival_le`, at every cell `arrival ≤ log 2 + (1/2 + log n)/n` (hypothesis `n ≥ 1`). Proof: the arrival is a double harmonic-type sum; each inner sum is bounded by a logarithm (`harm_log`, `harm_one`, from `log x ≥ 1 − 1/x`), and the outer sum of logarithms is `log C(n, k) ≤ n·log 2` (`log_choose_sum`, `prod_desc`). The bound tends to the continuum value `log 2` (C-054 item 2) but is weak on small lattices: 1.226 at `n = 3`, 1.016 at `n = 8`, below one from `n = 9` on, 0.817 at `n = 32`, 0.744 at `n = 100`. Computed greatest arrivals: 0.611, 0.651, 0.673, 0.683 at `n = 3, 8, 16, 32`.
- Together: `smear_top` (`n ≥ 3`): `1/2 < μ ≤ log 2 + (1/2 + log n)/n`, so the threshold `1/μ` lies strictly below two and at or above `1/(log 2 + (1/2 + log n)/n)`.
- Sharper lower bound: the general `flat_cs` gives `μ ≥ (2/n)·Σ arrival²` for smearing too, but its value for smearing is computed only numerically (0.512, 0.522, 0.541, 0.554, 0.562 at `n = 3, 4, 8, 16, 32`; true `μ` 0.519, 0.533, 0.561, 0.579, 0.590). No closed form for smearing's arrivals at every cell is proved, so no explicit number above one half is proved for smearing. NOT DONE.

### 8. Media with loss — CORRECTED (the brief's form is false)

`flat_lossy`, `back_le_reach`, `loss_counterexample` (with `lossK`, `lossK_sum`). The brief proposed "1 and 2 with the mean arrival in place of 1/2". That is false. Counterexample (`loss_counterexample`, hypotheses `n ≥ 1`, `0 < t < 1`): sharp casting at an even split with only the share `t` reaching the surface. The mean arrival is `t/2` at every cell, but the largest value is `t²/2 < t/2`. What holds instead (`flat_lossy`, hypotheses `n ≥ 1`, `K ≥ 0`, `μ` the largest value; no losslessness): with `ret K k` what a level surface pattern brings back to cell `k` (the round trip's row sum), `mean of ret ≤ μ`, `μ ≤` every bound on `ret`, `μ = mean of ret` exactly when `ret` is level, and if no place sends more than one unit then `ret ≤ arrival` at every cell. So with loss the upper end is still the greatest arrival, and the lower end is the mean of what comes back, which can sit below the mean arrival.

### 9. Round the axis — TRUE for the general statement; one question answered by an example

`sum_area` (ring areas add to `1/2`), `sum_volP` (volumes add to `1/3 − 1/(12n²)`), `axisLoop`, `IsAxisTop`, `axis_top`, `axis_top_spec`, `axis_mean_le`, `axis_le`, `axis_level_iff`, `axis_switch`, `areaK`, `areaK_top`. Hypotheses: `n ≥ 1`; `K ≥ 0`; lossless; `μ` the largest value of the volume-weighted surface form against ring areas. Statements: the mean arrival per unit area is `(total volume)/(total area) = 2/3 − 1/(6n²)`; `2/3 − 1/(6n²) ≤ μ` (`axis_mean_le`); `μ ≤ B` for every bound `B` on the arrival per unit area (`axis_le`); `μ = 2/3 − 1/(6n²)` exactly when the arrival per unit area equals `μ` at every cell (`axis_level_iff`); the loop `axisLoop K σ` (C-059's `axisT` when `K = coneK p`) lights exactly when `γσμ > 1` (`axis_switch`, `σ ≥ 0`). So round the axis the threshold is highest, `1/(2/3 − 1/(6n²))`, exactly when arrivals per unit area are level.

Does any lossless medium achieve it? Yes (`areaK_top`): spreading every place's sending over the whole surface in proportion to ring area is lossless, its arrival per unit area is `2/3 − 1/(6n²)` at every cell, and its largest value is exactly that. It ignores the strip and the cast points. Whether a medium confined to the two cast cells (with a split that varies from place to place) or to the strip can do it: a float max-flow feasibility check says yes at `n = 2, 4, 8, 12` for both (`numerics/axis_level_feasible.py`, `.log`); not proved in Lean, NOT DONE.

How it specialises to sharp casting: the lower end `2/3 − 1/(6n²)` holds but is far below C-059's own lower bound, which grows like `(1 − p)²·n` for `p < 1`: sharp casting piles arrivals per unit area toward A without bound. The general upper end, the greatest arrival per unit area, is consistent with that growth. No new sharp-casting bound round the axis is proved here; C-059 has the answer.

### 10. Anything false above

Three corrections, each stated with its counterexample or exact range above:

- Statement 4: no positivity hypothesis is needed.
- Statement 7: `1/2 < μ` for even smearing needs `n ≥ 3`. At `n = 1, 2` its arrivals are level and `μ = 1/2` (`smear_small`).
- Statement 8: "the mean arrival in place of 1/2" is false (`loss_counterexample`). The right replacement is the mean of what comes back.

Statement 6's "max(p, 1 − p)-ish" is made exact: `1/2 + |2p − 1|·(n − 1)/(2n)`.

## What this does not establish

- No medium is chosen for the theory. Sharp casting, even smearing, uniform loss and area-proportional spreading are worked examples, not proposals. In particular `areaK` is a mathematical witness (it ignores the cone's casting geometry), not a candidate medium.
- Everything is on the lattice. Continuum statements, including that even smearing's greatest arrival tends to `log 2` from below, are not proved. The bound proved here tends to `log 2` from above.
- Smearing's largest value is bracketed, not computed. The pre-brief paper value "about 0.60" (C-057's limits) is not proved. Computed values at `n = 32` are 0.590 for `μ` and 0.683 for the greatest arrival.
- The response class, the share sent back being the same at every patch, and the overlap round trip are C-044's and C-057's standing encodings, unchanged.
- Nothing measures or is read as activation. No meaning is given to A, the 45° angle or any held item. No definition is motivated by Canonicle or any other application.

## Carriers and staleness (flags for the lead, no edits made)

- C-057's limits say smearing's round trip "was derived on paper and its largest value computed as about 0.60, neither in Lean". After this run, Lean has a lattice bracket for it (`smear_top`), but still not the 0.60 value. If tracker #181 is accepted, that line is a candidate for a dated note. I made no edit.
- The "sharp casting" limit carried by C-058, C-059, C-061, C-062, C-064 and C-066 is now partly lifted for their switch statements, as a research consequence. The switch and the one-lit-state statements hold for every lossless medium, with the threshold bracketed by the arrivals. Their other results (patterns, leaning, order laws, flows) are not re-proved here for general media. Whether to record this is the lead's and Will's call.
- `theory/proofs/reproduce.sh` has no step for this module, because the brief forbids editing existing files. Proposed lines, in the form of the ConeLitState step:
  ```
  echo "project-build: compiling out-of-root module AnyMedium (tracker #181)"
  lake build Obelisk.AnyMedium
  echo "axiom-report: check/AnyMediumAxioms.lean"
  lake env lean check/AnyMediumAxioms.lean
  ```

## Build receipt

- Host: macOS arm64 (Darwin 25.6.0). Toolchain: Lean 4.34.0 (commit `293d5d0c0c3f3dded4688b3ccd6a33939ac5102b`), Lake 5.0.0-src+293d5d0, Mathlib as pinned in `lake-manifest.json`. Nothing installed or downloaded. `lake exe cache get` was not run and `OBELISK_FETCH_CACHE` was not set.
- Checkout: `/Users/will/Developer/obelisk`, branch `claude/session-e13cf057-20261111`, HEAD `94029c349b5fc6e8150fb507f33a883a6da50441`. The module and axiom report are uncommitted new files.
- Commands, from `theory/proofs/lean`:
  - `lake build Obelisk.AnyMedium` gave `Build completed successfully (8955 jobs)`, exit 0. Log: `build.log`.
  - `lake env lean check/AnyMediumAxioms.lean`, exit 0. Log: `axioms.log`.
- Warnings: 43 in `build.log`, all replayed from existing modules (for example deprecated names in `Obelisk/Cells.lean`). None is in `Obelisk/AnyMedium.lean`, which also compiles with no diagnostics under `lake env lean`.
- Declarations: the source has 93 theorems and 14 definitions. An environment scan of the module found 168 kernel declarations, proof auxiliaries and equation lemmas included, with no `_redArg` or `_boxed`. All 168 are listed in the axiom report.
- Axiom report: 168 lines. 121 depend on `[propext, Classical.choice, Quot.sound]`, 37 on `[propext]`, 9 on `[propext, Quot.sound]`, and 1 (`prod_desc.match_1_1`) on no axioms. No `sorryAx`. No `sorry`, `admit` or `axiom` declaration in the module. No comment or docstring line begins with the word `import`.
- SHA-256: `build.log` `c295fb4d59920d0d7e8f34070e62698ebe335a740ca90d726a8d45bb6b470118`; `axioms.log` `90f465a30c53a93ee337dc4f6d8af9765c91b111c4fcec37a9af84debc94262d`; `Obelisk/AnyMedium.lean` `97dfbd74016ef306f5801fe883358d2ffd83538cc58979fd70227d4bc4b571b6`; `check/AnyMediumAxioms.lean` `f66209a1e79b45d87b723a98050e17203899f00424e09afe8e30898b9a9b63bb`.
- Finished 2026-11-12, about 11:55Z.

A passing build shows that the stated Lean theorems follow from their encoded assumptions. It does not show that any medium of the theory meets those assumptions, and it adopts nothing.

## How to check

1. From `theory/proofs/lean`: `lake build Obelisk.AnyMedium`, then `lake env lean check/AnyMediumAxioms.lean`. Expect the build to succeed and every line of the report to name only `propext`, `Classical.choice`, `Quot.sound`, or no axioms.
2. `grep -n "sorry\|admit\|^axiom" Obelisk/AnyMedium.lean` should return nothing.
3. Float checks of the encoding (no data): `python3 numerics/owner_checks.py` compares the proved formulas with power-iteration values (sharp greatest arrival, the Cauchy–Schwarz bound, smearing's `arrival(0)` and log bound, the total volume and area round the axis). `python3 numerics/axis_level_feasible.py` is the max-flow check for statement 9. Logs are beside them.
4. A reviewer's first targets: `switch_any` (the dropped positivity hypothesis), `eig_of_attain` (copied from the argument inside C-059's `exists_top`), `smear_arrival_le` (index bookkeeping from lattice sums to ranges), and `loss_counterexample`.

STATUS: done, not run: reproduce.sh step (brief forbids editing existing files), a smearing closed form at every cell, and a strip-confined level medium round the axis in Lean (numerics only)
