# Results: a surface that records arrivals by cell and step (tracker #189)

Agent-written 2026-11-12 by alpha-trion (Claude Code subagent for the session `e13cf057`), tracker #189. Brief: `records/runs/20261112-keeps-time/brief.md`. Reviewer named in the brief: starscream (not yet run). Nothing here is adopted, and nothing here is theory text. A surface that records what arrives at each cell at each step is an encoding stated for its consequences; nothing here says the surface does that. Nothing is read as, or measures, activation. No meaning is proposed for any item Will holds open (whether arrivals add, which medium acts). No definition comes from Canonicle or any other application.

## The picture first

Draw the places of one flat slice as a staircase: a place is the stretch of surface between its across cell and its down cell, and its departure d is the number of cells between the two. Under C-042's walk, what a place sends reaches the surface after exactly d steps, spread over its own stretch. The spread depends only on d (and on the switching chance and the split), not on where the stretch sits. So at step d the surface receives one fixed spread, slid along the line and weighted by the amounts at the places of departure d.

Before: one summed landing. A patch adds up everything that reaches it, whenever it arrives. C-069 says that at one landing with arrivals added the surface registers n things out of n(n + 1)/2. A little square of four places, with plus and minus at opposite corners, is invisible.

After: the same arrivals, kept apart by step. Take the leftmost place of departure d. Its spread's first non-zero entry lands on a cell that every other place of departure d reaches, if at all, only through an offset where its spread is zero, so that one arrival gives its amount. Remove it, go one cell to the right, and repeat. Every place of departure d is read off, and every departure has its own step, so every place is read off. The little square is no longer invisible: its four corners have departures D, D + 1, D + 2, D + 1, so they arrive at three different steps, and each of the four cells it touches hears two corners of opposite sign one step apart.

The shape that survives changes, not just a count: at one summed landing what survives is one number per cell (C-069 item 5); with arrivals kept by step, nothing is lost, provided the shares sent down and across do not cancel.

## Coordinates and conventions (all ADDED)

- Places are C-057's lattice `ConeSwitch.Place n`: `z.1.1` the down cell i, `z.1.2` the across cell j, j ≤ i. The departure is `dep z = i − j`. The hand-off brief's `(ac, dn)` is `(j + 1, i + 1)`.
- The medium is C-042's walk `MediumWalk.walk a pD pX`. Its strip index m counts down steps; m = 0 is the across cast point. A place of departure d ≥ 1 is the walk after d steps, `walk a pD pX (d − 1)`. Strip index m is surface cell j + m: index 0 is the across cell j (the across end), index d is the down cell i (the down end). With a = 0 the down share sits at index d and the across share at index 0 (`MediumWalk.cast_points`, and `walk_sharp` here). This is the same convention as the pinned `mix_check.py` (`walk_kernel`, `cast`), checked line by line: its first step puts pD at m = 1 heading down and pX at m = 0 heading across, as `MediumWalk.init` does, and its later steps switch then move, as `MediumWalk.step` does.
- Everything from a place of departure d arrives at step d (C-042 item 1 for the geometry; `MediumWalk.walk_support` for the amounts). The step is recorded as d.
- **A surface place (d = 0) is not covered by the walk**, which starts after one step. Convention: it lands whole, pD + pX, on its own cell at step 0. This agrees with the pinned script (`walk_kernel(0, …) = {0: 1}`, with pD + pX = 1 there). Statements 3 and 4 depend on this convention, as said below.

Lean definitions: `kappa a pD pX d m` (the spread of departure d at offset m), `dep`, `coef a pD pX z k` (the spread slid to start at the place's across cell), `arrT a pD pX e k s` (the arrival at cell k at step s, a linear map from patterns over the places to numbers indexed by cell and step), `slide κ` (a profile slid along a line, for statement 2).

## Statement by statement

### 2. Sliding a spread that is not zero loses nothing: **true, and sharp**

- `slide_eq_zero`, `slide_injective`: for any profile κ on the offsets 0, 1, 2, … that is not identically zero, the map taking weights x on positions 0, 1, 2, … to the arrivals (slide κ x)(k) = Σ_{j ≤ k} κ(k − j)·x(j) is one-to-one. Weights on finitely many positions are the case x zero beyond them. Proof from the first non-zero offset m₀, by strong induction on the position: the arrival at j + m₀ sees x(j) through κ(m₀), earlier positions (zero by induction) and nothing else.
- `slide_injective_iff`: it is one-to-one exactly when κ is not identically zero.
- Hypotheses: none beyond the profile not being identically zero. No sign, no finiteness of κ's support is needed.

### 1. The spread of one departure: **true** (with the hypotheses each part needs)

- `kappa_support`: nothing lands beyond the down end: κ_d(m) = 0 for m > d. No hypothesis. `coef_outside` says the same on the lattice: a place lands only on cells from its across cell to its down cell.
- `kappa_sum`: the total of κ_d over its d + 1 offsets is pD + pX, for every real switching chance and every split (from `MediumWalk.walk_mass`; for d = 0 by the convention).
- `kappa_nonneg`: κ_d is non-negative when 0 ≤ a ≤ 1, pD ≥ 0 and pX ≥ 0 (from `MediumWalk.walk_nonneg`).
- `kappa_ne_zero`: if pD + pX ≠ 0, κ_d is not identically zero, with a non-zero entry at some offset at most d. No hypothesis on a.
- `kappa_ends`: at departure d = t + 1 the across end holds pX(1 − a)^t and the down end pD(1 − a)^t (from `MediumWalk.cast_points`). No hypothesis.
- `kappa_sharp` (with `walk_sharp`): at a = 0, κ_d is pX at offset 0 plus pD at offset d (for d = 0 both: pD + pX). No hypothesis on the split.
- "The same for every place of that departure up to a slide" holds by construction: `coef z k` is κ_{dep z}(k − j) on cells k ≥ j and 0 below, where j is the place's across cell.

### 3. Arrivals recorded by cell and step recover every place: **true, corrected (wider range, exact hypothesis)**

- `step_block`: if pD + pX ≠ 0 and the arrivals at step s vanish at every cell, the pattern vanishes at every place of departure s. The arrivals at one step determine the places of that departure.
- `arrT_injective`: if pD + pX ≠ 0, for **every real** switching chance a, the map from patterns over the places to arrivals indexed by (cell, step) is one-to-one.
- `eq_of_arrT`: two patterns with the same arrivals at every cell and every step are equal (same hypothesis).
- `arrT_finrank`: in rank form, what the arrivals register has dimension n(n + 1)/2, the number of places (stated as 2·rank = n(n + 1)).
- `arrT_not_injective`: if pD + pX = 0 and there is at least one cell, the map is **not** one-to-one: under the convention a surface place sends nothing (`coef_dg`: it lands pD + pX on its own cell), so its amount is lost.
- Hypotheses in plain words: the two shares do not cancel (pD + pX ≠ 0). Nothing about the switching chance; nothing about signs. The brief asked for "pD + pX > 0, switching chance in [0, 1]"; the result is wider. The necessity of pD + pX ≠ 0 rests on the convention for surface places; for places off the surface the spread can be non-zero even when pD + pX = 0 (for example a = 0, pD = 1, pX = −1 gives −1 at the across end and +1 at the down end), so with a different convention for d = 0 the necessity statement would change.

### 4. Summed over steps it is one landing: **true; the count n proved at every switching chance**

- `sum_arrT`: the arrivals at a cell summed over all steps are C-069's landing `LandingKernel.landing (fun _ => 1) (coef a pD pX)`: unit weights, and shares given by the slid spreads κ. No hypothesis.
- `summed_sharp` (with `coef_sharp`, `coef_sharp_coneK`): at a = 0 with shares p and 1 − p, the summed arrivals are C-069's added arrivals `addArr p`, i.e. sharp casting with C-057's `coneK p`; `LandingKernel.addArr_finrank` then gives the count n (C-069 item 5).
- `summed_finrank`: if pD + pX ≠ 0, for **every real** switching chance, the summed arrivals register exactly n things and lose n(n − 1)/2 dimensions. `landing_finrank`'s hypothesis (each surface place lands whole on its own cell) holds here at every a, but only because of the convention for surface places (`coef_dg`); the walk itself says nothing about d = 0. The proof rescales by pD + pX (`landing_coef_eq`) and applies `landing_finrank`.
- `summed_area_finrank`: the same count with C-057's area weights (a surface place counting half), when pD + pX = 1.
- So the scripts' finding (n things at every setting, 12 of 78 at 12 cells) is a theorem for every switching chance, given the convention.

### 5. A turning square: **true, corrected (absolute value)**

Encoding (hand-off A6, stated exactly). Sharp casting (a = 0), even split (pD = pX = 1/2). A unit square is C-069's: named by a place w = (a, b) of the lattice on n − 2 cells, corners (down, across) = (a + 1, b + 1), (a + 2, b + 1), (a + 2, b), (a + 1, b) with signs +1, −1, +1, −1 (`LandingKernel.sq`). Their departures are D, D + 1, D + 2, D + 1 with D = a − b (`dep_c0` to `dep_c3`). "None of whose corners is a surface place" is b < a; "a corner on the surface" is b = a (then the first corner is the surface place (a + 1, a + 1)). The turning pattern weights each corner c by u^(dep c) with u = z⁻¹, z = e^{iθ} (the hand-off's z^(−d(c))), and `turnArr w u k` is its summed landing at cell k: Σ_c coef(c, k)·sq(c)·u^(dep c).

- `arrT_sq` (the real statement): the arrivals of the still square by cell and step are ½·(A_k·[s = D] − (A_k + B_k)·[s = D + 1] + B_k·[s = D + 2]), where A_k counts how often k is one of the cells a + 1, b + 1 and B_k how often it is one of a + 2, b. So each cell of the first kind hears +½ at step D and −½ at step D + 1, each cell of the second kind −½ at step D + 1 and +½ at step D + 2: two corners of opposite sign one step apart. When b = a the cell a + 1 is of the first kind twice: it hears +1 (the surface place, both arms) at step 0 and two corners of −½ at step 1.
- `phase_landing`: for any medium of this module and any pattern, weighting each place by u^(its departure) and summing one landing gives Σ_s u^s·(arrival at step s): the turning pattern's single landing is the generating function, in u, of the still pattern's time record.
- `turnArr_eq`: turnArr = ½·u^D·(1 − u)·(A_k − u·B_k).
- `turnArr_norm`: with |u| = 1, |turnArr at k| = (|1 − u|/2)·(A_k + B_k). `four_cells`: for b < a the four cells a + 1, b + 1, a + 2, b are distinct and A_k + B_k is 1 on them and 0 elsewhere, so there are exactly four non-zero entries, each of modulus |1 − u|/2.
- `turnArr_length_sq`: with |u| = 1, Σ_k |turnArr at k|² = |1 − u|² for b < a, and (3/2)·|1 − u|² for b = a.
- `norm_one_sub_inv_exp`: |1 − (e^{iθ})⁻¹| = 2·|sin(θ/2)|.
- `turning_length`: the length of the arrival vector is **2·|sin(θ/2)|** for b < a and **√6·|sin(θ/2)|** for b = a, for every real θ. Each of the four entries for b < a has modulus |sin(θ/2)|.
- Correction: the brief and the hand-off write 2·sin(θ/2) and sin(θ/2). That is right for θ between 0 and 2π and wrong in sign outside it (a length cannot be negative); the statement is with the absolute value. The pinned script checked θ in [0, π] only, where the two agree.
- Hypotheses in plain words: no switching, even split, the lattice has room for the square (it is named by a place of the lattice on n − 2 cells), any real θ.

### 6. Anything false above

- Statement 5 as written (2·sin(θ/2), sin(θ/2)) is false for θ in (2π, 4π) and similar ranges: at θ = 3π, 2·sin(3π/2) = −2, while the length is 2. Corrected to the absolute value.
- Statement 3 as written is true but narrower than what holds (switching chance in [0, 1], pD + pX > 0); proved for every real switching chance with pD + pX ≠ 0, and shown to fail at pD + pX = 0 under the convention.
- Statement 1's non-negativity needs 0 ≤ a ≤ 1 and non-negative shares; the rest of statement 1 holds without them.
- Nothing in the brief was found false otherwise.

## Corrections to the brief

1. Statement 3: wider than asked (every real switching chance, pD + pX ≠ 0 instead of > 0), and the hypothesis pD + pX ≠ 0 is needed under the convention (`arrT_not_injective`).
2. Statement 4: the count n holds at every switching chance, not only at a = 0, because each surface place lands whole on its own cell; that holds by the convention for d = 0, not by the walk.
3. Statement 5: lengths with |sin(θ/2)|, not sin(θ/2). At a square with a corner on the surface the merged cell hears three corners, not two.
4. The hand-off's "everything from departure d arriving at tick d" and C-042 item 1's "after exactly d steps" agree; at d = 0 neither applies to the walk, and the convention above is what is used.

## What this does not establish

- That any surface records arrival times. The encoding is stated for its consequences only.
- Anything about how faintly a pattern arrives. The pinned script's "smallest stretch factor" numbers (for example 1.31e-01 at d = 1, falling to near 1e-02 at switching chance 0.5) are numerical and are not stated or proved here. One-to-one is not the same as well-conditioned: at larger switching chances the recovery is exact in principle and can be very sensitive in practice.
- A link to C-055 item 25 (`first_dim_moments_iff`): the walk is not encoded here as a linear law acting on patterns over the places, so the time record is not cast as readings of a moving inside at successive moments; the rank form here (`arrT_finrank`) is direct.
- Round the axis, other weightings of the readings by step, the continuum limit, removal (C-042 item 3), and any medium other than C-042's walk.
- Which medium acts, and whether arrivals add: both stay Will's open items.

## Build receipt

- Host: macOS arm64. Toolchain: Lean 4.34.0 (commit `293d5d0c0c3f3dded4688b3ccd6a33939ac5102b`), Lake 5.0.0-src+293d5d0, pinned Mathlib from `lake-manifest.json`. Nothing downloaded or installed; no `lake exe cache get`; `OBELISK_FETCH_CACHE` not set.
- Checkout: `/Users/will/Developer/obelisk`, branch `claude/session-e13cf057-20261111`, HEAD `11768be5699d0be15769cef5d09d0e615a0478e7`, with this module and its axiom report uncommitted (nothing committed by this agent).
- Build: `cd theory/proofs/lean && lake build Obelisk.KeepsTime`, 2026-11-12T18:42:15Z to 18:42:27Z: `Build completed successfully (8987 jobs)`, KeepsTime built in 8.9 s. No warnings from `Obelisk/KeepsTime.lean`; the log's warnings are replayed ones from `Interior.lean` and `CheckWavesInsideCone.lean`. Log: `build.log`.
- Declarations: 61 in the source (10 definitions, 51 theorems); 164 by an environment scan of the built module (proof auxiliaries and equation lemmas included). No instances are declared.
- Axiom report: `lake env lean check/KeepsTimeAxioms.lean`, exit 0. 161 declarations named (every constant the module adds; 3 private match auxiliaries of `kappa` cannot be named and are listed in the file's header). 80 depend on `[propext, Classical.choice, Quot.sound]`, 62 on `[propext, Quot.sound]`, 14 on `[propext]`, 5 on none. None on `sorryAx` or any other axiom. Log: `axioms.log`.
- The source contains no `sorry`, `admit`, `native_decide` or `axiom` declaration, and no line of a comment or docstring begins with the word `import`.
- Hashes (SHA-256): `build.log` 5622ce43bb501e8f2b1cda53c0fb2e9cc38c483086e0959b4029f886222d905d; `axioms.log` 407d7c2146a04bceb3e9c67827d8b3905a3941a5e8bf9a6ac154a243a03ebffe; `Obelisk/KeepsTime.lean` ebb5b1a51e27c64793c0227d315ee22b1a44bdf8a8c2fcd6c116ca51a8e5849b; `check/KeepsTimeAxioms.lean` 81e3afae3bebea68386adc8f020947f71d934922f5e0be81b99b42bb1eb4d053.

## How to check

From `theory/proofs/lean/`:

1. `lake build Obelisk.KeepsTime` (expect success, no warnings from `KeepsTime.lean`).
2. `lake env lean check/KeepsTimeAxioms.lean` (expect only `propext`, `Classical.choice`, `Quot.sound` or none, on every line).
3. `grep -nE "sorry|admit|native_decide|^axiom" Obelisk/KeepsTime.lean` (expect nothing).

## Not done

- No step was added to `theory/proofs/reproduce.sh`: the brief forbids editing existing files. Proposed for the lead: a step `lake env lean check/KeepsTimeAxioms.lean` after `lake build Obelisk.KeepsTime`, in the form of the other modules outside the core build.
- No conjecture record was written (C-075 was proposed elsewhere as the record for this instance); that is the lead's to place.
- No independent review yet (starscream, per the brief).

STATUS: done, not run: starscream review; reproduce.sh step (existing file, not edited)
