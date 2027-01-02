# Results: stores round the axis, do they bring a threshold back (tracker #175)

Agent-written 2026-11-12 by the Claude Code subagent alpha-trion for the session `e13cf057`. Owner: alpha-trion. Reviewer: starscream (not yet reviewed). Nothing here is adopted, nothing is approved by Will, and no way of counting and no scale of arrivals is chosen for the theory: two counts are encoded side by side and this says what each implies. Nothing is read as, or measures, activation; no meaning is proposed for A, for the 45° angle or for any held item. Every result is a research consequence of an ADDED candidate encoding, with Lean proof status only. Nothing is committed.

Lean: `theory/proofs/lean/Obelisk/StoresRoundTheAxis.lean` (outside the core build, 1078 lines, 68 written declarations, 158 in the environment scan), axiom report `theory/proofs/lean/check/StoresRoundTheAxisAxioms.lean`. No existing file was edited.

## The picture first

Before (C-059): round the axis, with every patch sending back the same share, the band of surface touching A is a small ring onto which a whole column of places casts across; per unit of surface it receives and returns the most, so however weak the places' answer, a fine enough lattice switches on. After (this run): put the memory family's hardening store beneath every band. A store that starts empty sends nothing back, so silence is now a resting state at every gain, and nothing small is at rest. But the question the brief asked, whether the store brings a threshold back, has two different answers depending on how a store counts what arrives, and the shape of the surviving lit state differs with it.

- **If a store counts arrivals per unit of its band's area (density)**, the band at A sees a density that grows with the number of bands, so its store fills at a low level of sending and the loop "column of places to band at A and back" closes at a gain that falls like 1/n. The threshold is back on every given lattice (silence alone below a gain), but it still falls to zero as the surface is divided: between (1 + 2√(λ/(κ·sc)))/(p + (1 − p)(n − 1/(2n))) and (1 + 2√((1 − p)λ/(κ·sc)))/((1 − p)²(n − 1/(2n))). The lit state sits, at least, on the column of places casting across to the band at A.
- **If a store counts the total that arrives at its band**, the small ring at A collects little in total, its store barely hardens, and a threshold that does not depend on n comes back: no lit state while γ²(1 + p)κ·sc < 8λ, on every lattice; and a lit state once the gain passes a bound whose limit is a constant.
- **If the bands within δ of A are left out**, a threshold independent of n comes back under either count.

So the surviving shape changes, not only a readout: under density counting the lit region concentrates onto the column feeding A and needs ever less gain; under total counting or with a cut-off the cone keeps a gain threshold that refining the surface does not remove.

## The encoding (statement 1)

`axisSys n p sc ω χ P g` is a C-052 `System` on C-057's lattice places (weighted by `volP`, C-059) and the n bands:

- what place z sends counts at band k's store as `K z k = sc · volP z · coneK p z k · ω k`;
- what band k sends back reaches place z with weight `R k z = χ k · coneK p z k · wA k / (sc · ω k)` (`wA k = 1/area k`);
- every patch is P, every place answers g, no drive.

`ω = dens = wA` is the **density count** (total arriving over the band's area, times the scale `sc`); `ω = total = 1` is the **total count** (total arriving, times `sc`). `χ = keep = 1` keeps every band; `χ = cutχ δ` leaves out (sends nothing back from) the bands at distance less than δ from A. Under the density count, what returns to a place from a band is `coneK · sentBack(arrival density · sc) / sc`; with the family store this equals the density times the store's share at uptake constant κ·sc, so **the scale enters only through κ·sc**. Under the total count the effective uptake at band k is κ·sc·area k, which tends to zero at the band at A like 1/(2n²): that is why the two counts differ in kind, not by constants.

## Statements, verdicts, theorems and every hypothesis

Throughout: n bands, n > 0 where stated; split p with 0 ≤ p ≤ 1 (some share cast across means p < 1); scale sc > 0; family patch `famPatch` with uptake κ > 0 and loss λ > 0 (C-045's store, share equal to the store, clamped to [0, 1]); answer `answer γ` (C-049's γb/(1 + b) for b ≥ 0, 0 below) with gain γ > 0.

**1. The cone round the axis as a joined system: true.**
- `returnAt_uniform`: with every patch sending back the same share σ ∈ [0, 1] (`ConeWithStores.shareP`), for any split in [0, 1], any sc > 0, any count ω with every value positive, any χ, and any non-negative sending, the return at every place is C-044's overlap round trip with patch weight χ·wA, weighted by the sending place's volume.
- `sendMap_uniform`: under the same hypotheses with every band kept, the system's map on non-negative sendings is C-059's `loopMap (axisT n p σ) 0 g`, for both counts and every scale (the analogue of `ConeWithStores.returnAt_uniform`).
- `sendMap_uniform_cut`: the same with the cut-off is C-059's `loopMap (axisTcut n p σ δ) 0 g`.
- The other count: it differs in kind (see statements 3, 4 and the total-count theorems below), so the main result is not merely rescaled; both are proved.

**2. Silence is at rest, and nothing small is: true (hypothesis corrected, weaker than the brief's).**
- `silence_rest`: for every patch whatsoever, every count, every χ, every split and scale, if the answer is zero at zero then silence is a resting state, at every gain. The brief's hypothesis "share zero at an empty store" is not needed: in the encoding a patch sends back its share times what arrives, which is zero when nothing arrives (`Patch.sentBack_zero`).
- `small_rest_zero_axis`: for the family patch and answer, n > 0, every band kept, any count ω with ω > 0 and ω·area ≤ 1 at every band (both counts satisfy this: `dens_area`, `total_area`): a resting state at which every place sends less than λ/(γ·κ·sc·n²) is silence.
- `small_rest_zero` is the general form (any bounds M, κe on what a kept band sees).

**3. For every gain, a lit resting state once the bands are fine enough (density count): true, with the bound in the form asked.**
- `lit_dens`: n > 0, 0 ≤ p < 1, sc, κ, λ, γ > 0, and `1 + 2√((1 − p)λ/(κ·sc)) ≤ γ·(1 − p)²·(n − 1/(2n))`. Then the greatest resting state is at least `x = (γA − 1)/(2A)`, with A = (1 − p)²(n − 1/(2n)), on every place casting across onto the band nearest A, and it is not silence. So the least gain with a lit resting state is at most **C/((1 − p)²(n − 1/(2n)))** with **C = 1 + 2√((1 − p)λ/(κ·sc))**.
- `lit_dens_eventually`: the explicit number of bands: if n ≥ C/(γ(1 − p)²) + 1, then n > 0 and the greatest resting state is not silence.
- `memory_dens`: under `lit_dens`'s hypotheses the least resting state is silence and there are two different resting states (C-052's `memory_iff`).
- Route as the brief proposed: `colPat_le` (the column pattern e₀, x on every place casting across onto the band at A and 0 elsewhere, satisfies e₀ ≤ sendMap e₀), then `lit_core` (C-052's `gfpBox_spec`, `greatest_ne_zero_iff`). `colPat_le` and `lit_core` hold for any count ω > 0 under the conditions `γA > 1` and `4Aλ ≤ κ·a·(γA − 1)²`, with a = sc·ω(band at A)·(1 − p)·Vcol n.
- Comparison with the one-loop estimate: C is exactly the brief's one-loop constant (with κ·sc for κ); the proved bound has n − 1/(2n) where the estimate has n, because the column's volume is exactly (n² − 1/2)/(2n³). At the brief's constants (κ = 1, λ = 1/4, sc = 1, p = 1/2) the proved bound is 1.3936, 0.6863, 0.3418, 0.1708 at 5, 10, 20, 40 bands against the numerical least gains 1.3247, 0.6782, 0.3409, 0.1706 (reproduced, `numerics/owner_check.log`). n times the bound tends to C/(1 − p)² = 6.83.

**4. A lower bound on the fold, per lattice: true; scales as 1/n.**
- `no_lit_dens`: n > 0, 0 ≤ p ≤ 1, sc, κ, λ, γ > 0, every band kept, any count with ω > 0 and ω·area ≤ 1 (density and total both), and `γ·(p + (1 − p)(n − 1/(2n))) < 1 + 2√(λ/(κ·sc))`. Then silence is the only resting state. So the least gain with a lit resting state is at least (1 + 2√(λ/(κ·sc)))/(p + (1 − p)(n − 1/(2n))), proportional to 1/n when p < 1: 0.678, 0.365, 0.191, 0.098 at 5, 10, 20, 40 bands at the brief's constants, about 4/n against the numerical 6.83/n. The constant is not sharp; the gap is not closed.
- General form `no_lit_axis` (any M bounding the density a kept band receives per unit level sending, any κe bounding κ·sc·ω·(that cast)): silence alone when γM ≤ 1 or κe(γM − 1)² < 4Mλ. Supporting: `returnAt_le` (the return bound), `fold_arith`, `wA_S_le` (the density a level unit sending brings to band k is at most p·ρ_k + (1 − p)(n − 1/(2n))), `S_eq` (its exact form).

**5. Where the lit state sits just above the fold: partly proved, the rest numerical only.**
- Proved (`lit_dens`, first part): whenever `lit_dens`'s condition holds, the greatest resting state sends at least (γA − 1)/(2A) from every place casting across onto the band nearest A.
- Not proved: that it is small elsewhere. The pre-brief numerics (`numerics/before_brief.log`, even split, 1.05 times the fold) give a largest sending off that column of 1.3·10⁻², 3.9·10⁻⁴, 1.2·10⁻⁵, 3.7·10⁻⁷ at 5, 10, 20, 40 bands, against a column mean of 0.49, 0.24, 0.12, 0.058. At p = 0.8 the column is reached only from about 20 bands on.

**6. A cut-off near A: true, for both counts.**
- `no_lit_cut`: 0 ≤ p ≤ 1, sc, δ, κ, λ, γ > 0, any count with ω > 0 and ω·area ≤ 1, the bands at distance less than δ from A sending nothing back, and `γ·(p + (1 − p)/(2δ)) < 1 + 2√(λ/(κ·sc))`. Then silence is the only resting state, on every lattice (n does not appear). Supporting: `wA_S_le_cut`. This is a statement about the encoding, not a proposal that the surface stops short of A.

**The total count (statement 1's other convention), proved:**
- `no_lit_total`: n > 0, 0 ≤ p ≤ 1, sc, κ, λ, γ > 0, total count, every band kept, and `γ²(1 + p)κ·sc < 8λ`. Then silence is the only resting state, on every lattice. (1.155 at the brief's constants and p = 1/2.) Supporting: `S_le_total`.
- `lit_total`: n > 0, 0 ≤ p < 1, total count, and `1 + 2√(2n²(1 − p)λ/(κ·sc)) ≤ γ(1 − p)²(n − 1/(2n))`. Then the greatest resting state is not silence. The gain this requires tends, as n grows, to 2√(2(1 − p)λ/(κ·sc))/(1 − p)² (= 4 at the brief's constants; this limit is computed from the formula, not a Lean theorem). Numerically the least gain is 4.66, 4.38, 4.20, 4.10 at 5, 10, 20, 40 bands, against the proved upper bound 4.90, 4.42, 4.21, 4.10.

**7. Flat slice, even split, resting states that are not level: two cells partly proved, the exact answer not proved.**
- `flat2_fixed`: the three sendings of a resting state of C-058's two-cell cone (`ConeWithStores.coneSys 2 (1/2) sc`, family patch and answer) in terms of what the two cells send back.
- `flat2_sym_level`: any sc, family patch and answer: a resting state that is the same at the two corner places is level. (This is the lattice's own symmetry, the reflection exchanging the two cells; positivity is not needed.)
- `flat2_ordered`, `flat2_not_level`: γ > 0, sc > 0: a resting state that is not level has its three sendings strictly ordered along the slice, one way or the other (the corner place on one cell below the middle place, below the corner place on the other).
- Not proved: whether a resting state that is not level exists for two cells at any gain. Numerically (`numerics/owner_check.log`, part C, Newton's method from a 220 × 220 grid of starts at ten gains from 3 to 1000, sc = 1/2 so that the effective uptake is κ): only level states were found, agreeing with C-058's closed form (for example 0.6417 and 1.5583 at gain 4.2; none at gain 3, below the fold 4; one at the fold). The search starts from positive sendings, so it does not list silence, and at gain 1000 the middle level state lies below the grid and was missed; it is a search, not a proof. Why it resists a short proof: writing P, Q for what the two cells send back and m for their mean, a non-level state needs two distinct points with the same value of φ⁻¹(X) − G(X)/2, both equal to G(m)/2, and neither the concavity of the answer nor the convexity of the store's return settles that by itself.
- General n: not proved, and nothing general is claimed from the small case. The lattice has the same reflection for every n at an even split (band k to band n − 1 − k, place (i, j) to (n − 1 − j, n − 1 − i)); that a resting state symmetric under it is level does not follow as it does for two cells, and is not proved. The pre-brief runs (n = 4, 8) reached only level states and silence, which says nothing about states that do not attract.

**8. Anything false in the brief: nothing false; corrections below.**

## Corrections to the brief

1. Statement 2's hypothesis ("a patch whose share is zero at an empty store") is not needed; silence is at rest for every patch (`silence_rest`).
2. Statement 1: the total count does not differ from the density count by constants. It changes the kind of result: the density count has a threshold on each lattice that falls like 1/n; the total count has one bounded below independently of n.
3. Statement 3: the one-loop estimate's n should read n − 1/(2n) for a proved bound; the constant C is unchanged.
4. The brief's expectation for the density count ("the least gain falls as the surface is divided") is proved in both directions, as order 1/n bounds above and below, but with different constants (about 4/n and 6.83/n at the brief's constants), so the exact constant is not proved.
5. Statement 6 holds for both counts, not only the density count.

## Carriers that become stale if this is accepted (candidates only; nothing edited)

- C-059's limits say "With stores that set the share (C-052, C-058) nothing is proved round the axis"; this run would replace that.
- C-058's limits say whether the cone has resting states that are not level is not proved; for two cells this run proves symmetric resting states are level and non-level ones ordered, and still does not settle existence.
- `theory/proofs/reproduce.sh` has no step for this module; the brief forbids editing existing files, so the candidate step is: `echo "project-build: compiling out-of-root module StoresRoundTheAxis (tracker #175)"; lake build Obelisk.StoresRoundTheAxis; echo "axiom-report: check/StoresRoundTheAxisAxioms.lean"; lake env lean check/StoresRoundTheAxisAxioms.lean`.

## Application leakage

None. No definition or assumption is motivated by Canonicle or any other application. Both counts, the scale, the family store, the answer law and the cut-off are encoding choices made to isolate the geometry.

## What was not done

- No proof that the lit state is small away from the column (statement 5); no exact constant for the fold under either count; no Lean limit for the total count's upper bound; no answer to existence of non-level resting states for two cells or any n (statement 7).
- Runs in time were not treated; resting states only.
- Not reviewed.

## Build receipt

- Toolchain: Lean 4.34.0 (commit 293d5d0c), Lake 5.0.0-src+293d5d0, pinned Mathlib (lake manifest unchanged).
- Repository HEAD at the build: `280bcd1f06833c6fde41f5d8f08190c84d6221d5` on branch `claude/session-e13cf057-20261111`; the module, the axiom report and this run's files are uncommitted.
- Commands, in `theory/proofs/lean`: `lake build Obelisk.StoresRoundTheAxis` (exit 0, "Build completed successfully (8961 jobs)", the module built in about 10 s); `lake env lean check/StoresRoundTheAxisAxioms.lean` (exit 0). No `lake exe cache get`, no download, `OBELISK_FETCH_CACHE` not set. Other modules being written in the same folder by other agents were not built or touched.
- Warnings: none from `Obelisk/StoresRoundTheAxis.lean`; 54 replayed from other modules (BalancedOrDriven 11, Cells 9, CircleSegment 5, Interior 29).
- Axiom report: 158 declarations (every constant the module adds, from an environment scan, including proof auxiliaries, equation lemmas and four equation lemmas of other modules' definitions generated here); 85 depend on [propext, Classical.choice, Quot.sound], 2 on [propext, Quot.sound], 71 on [propext]; none on anything else. No `sorry`, `admit`, `sorryAx` or `axiom` in the change; no comment or docstring line begins with the word `import`.
- Logs: `build.log` sha256 `79ded9f15acafc37750cdc96f8edddb0581502af7a68e49946698c1a17920004`; `axioms.log` sha256 `de9bac03d86ecd77064f1a1645d3ccb656dffeacb69e16cedaf3010202fb5e50`. Module sha256 `22e1f27239e41a1ee1e959a8c545c978b22c274dd6d5ca4bd2f87ca262831332`; axiom report sha256 `b44070cdb5a1ccc601a20596138f440ee3dfa1a8cf65b2e4444062c24096582d`.
- Numerics: `numerics/owner_check.py` sha256 `602195fa49f726c09653f184f21066bdf68dd028b5bde96171cbd9450e3f3bc8`, `numerics/owner_check.log` sha256 `e3ad5dc006ff3987b0d955b95eebd1987d9f9220757742b2878f961b5ef561ca`. A first run of part C had a factor-2 slip in the arrivals of the two-cell check (it disagreed with C-058's fold); it was fixed and the whole log regenerated before use.

## How to check

1. `cd theory/proofs/lean && lake build Obelisk.StoresRoundTheAxis` then `lake env lean check/StoresRoundTheAxisAxioms.lean`; every line should name only propext, Classical.choice, Quot.sound.
2. `python3 -I records/runs/20261112-stores-round-the-axis/numerics/owner_check.py` (pure Python, a few minutes) reproduces the pre-brief least gains and prints the proved bounds beside them, the total count's least gains, and the two-cell search.
3. Read the hypotheses above against the theorem statements; in particular that ω·area ≤ 1 holds for both counts (`dens_area`, `total_area`).

STATUS: done, not run: proofs for statement 5 off the column and for statement 7's existence question (numerics only); review
