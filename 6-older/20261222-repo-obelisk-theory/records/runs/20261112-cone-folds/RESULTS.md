# Results: the cone folds — one profile used twice, and resting states that are not level (tracker #183)

Agent-written 2026-11-12 by alpha-trion (Claude Code subagent for the session `e13cf057`). Brief: `brief.md` in this folder. Reviewer: starscream. Nothing here is adopted; no law is chosen. The store law, the answer law and the scale are encoding choices used as hypotheses. Nothing here is read as, or measures, activation, and no meaning is proposed for any held item, for the 45° angle or for A.

Deliverables: `theory/proofs/lean/Obelisk/ConeFolds.lean` (new, outside the core build, header "ADDED candidate encoding, adopts nothing"), `theory/proofs/lean/check/ConeFoldsAxioms.lean` (new), and in this folder `build.log`, `axioms.log`, `example_check.py`, `example_check.log`. No existing file was edited; nothing was committed.

## The picture

Take the flat slice at an even split with four surface cells. Before: a resting state of the whole cone is a number at each of the ten places of the triangle (i, j), j ≤ i, and nothing says those numbers must all be equal, but nobody had seen one that was not. After: every place's sending is fixed by one number per cell, the cell's patch number B (what that patch sends back, per sc·n). Place (i, j) sends g((B i + B j)/2), the answer to the mean of its two cells' numbers: one profile used twice. And the triangle folds onto the square: the places that feed cell k are exactly the places (k, l) and (l, k) for all cells l, each once, the diagonal place included, so the patch numbers satisfy one equation in which every cell is treated alike.

A concrete one, now proved in Lean: four cells, scale 1/4, uptake 1, loss 120/7, gain 480/11 (well above the fold, which is at about 18.56). Put the patch number 1/14 on one cell and 1/35 on the other three. Then the places with both cells low send 40/33 ≈ 1.21, the three places that touch the high cell once send 160/77 ≈ 2.08, and the corner place on the high cell sends 32/11 ≈ 2.91. The middle level resting state sends about 1.72 at every place and the upper level state about 39.9. So the surviving shape is not a flat sheet at one height: it is a low plateau with one raised ridge along the row and column of the high cell, and a peak where they cross, sitting astride the middle level state's height and far below the upper's. That shape rests exactly; it is not an artefact of rounding (`example_check.py` rebuilds the ten-place system in exact fractions without the surface equation, and Lean proves it from the encoding). The ridge can be on any of the four cells, giving four distinct resting states of this shape. What does not change: on two cells, or for gain at most four, no such ridge can rest; every resting state there is flat.

## Statements, status and theorem names

Setting throughout: `ConeWithStores.coneSys n (1/2) sc P g` (C-058's flat-slice cone, even split; places `ConeSwitch.Place n`, cells `Fin n`). "Family" means patch `famPatch hκ hl` (uptake κ > 0, loss λ > 0, share equal to the store clamped to [0, 1]) and answer `answer γ` (γ·b/(1 + b) for b ≥ 0, zero below). New encodings (all ADDED, adopt nothing): `pl k l` (the place (max k l, min k l)), `surf` (the surface map), `liftB` (the sending built from a profile), `patchNum` (a sending's patch numbers), `famBack κ' λ a = κ' a/(κ' a + λ) · a` (what a family patch sends back per sc·n as a function of its arrival per sc·n), `midB`/`upB` (the patch numbers of the family's middle and upper level states), `exB`, `exE`, `exBc` (the example), `hyp1`, `famBackD`, `surfF` (for the linear part).

### 1. One profile used twice — **true**

- `returnAt_half`: for any n, any sc, any patch P, any answer g, any sending e and any place z = (i, j): what returns to z is (S i + S j)/(2·sc·n), where S k = P.sentBack(arrivals e k). No hypotheses.
- `arrivals_half`: for any n, sc, P, g, e and cell k: arrivals e k = (sc/2)·Σ_l e(pl k l). No hypotheses. Every l, including l = k, carries the same coefficient sc/2: the diagonal place (k, k) has half area but casts both arms onto k (`weight_half`: area × cast share is 1/2 exactly when k is one of the place's two cells, else 0; `sum_pl`: the places one of whose cells is k are exactly the pl k l, each once).

### 2. The surface reduction — **true; one correction (no condition on g is needed)**

- `sendMap_eq_liftB`: for any n, sc, P, g, e: the send map of e is liftB g (patchNum e). No hypotheses.
- `fixed_of_surface`: if a profile B solves surf B = B, then liftB g B is a resting state. No hypotheses beyond that.
- `surface_of_fixed`: if e is a resting state, then e = liftB g (patchNum e) and patchNum e solves the surface equation. No other hypotheses.
- `fixed_iff_surface`: e rests if and only if e = liftB g B for some B with surf B = B. No other hypotheses.
- `surface_unique`: if e = liftB g B and surf B = B then B = patchNum e: the profile is determined by the resting state. No other hypotheses.
- `level_iff_patch_level`: if e is a resting state, e is level exactly when its patch numbers are all equal. No condition on g (correction to the brief, which asked under what condition on g, for instance strictly increasing: none is needed, because the patch numbers are read off the arrivals, and a level sending has level arrivals).
- `patchNum_const`: the patch numbers of the level sending u are all P.sentBack(sc·n·u/2)/(sc·n). No hypotheses.
- Direction of construction: from a resting state e, B = patchNum e (what each cell sends back at rest, per sc·n); from a solution B, the resting state is liftB g B. The surface map is surf B k = P.sentBack((sc/2)·Σ_l g((B k + B l)/2))/(sc·n), which is the brief's equation.

### 3. Resting states that are not level exist — **true, with a smaller exact example than the brief's**

Example constants: n = 4, sc = 1/4, κ = 1, λ = 120/7, γ = 480/11; profile exB = (1/35, 1/35, 1/35, 1/14). (The brief's example, n = 4, L = 1/50, H = 2/25, γ = 3649968/89765, λ = 22712751468/1611551045, is not encoded; a scan over small rationals found this smaller one with the same shape, one high patch on four cells.)

- `ex_surf`: exB solves the surface equation (arrivals 5/7 at the low cells and 8/7 at the high cell; sent back 1/35 and 1/14).
- `ex_fixed`: exE = liftB (answer 480/11) exB is a fixed point of the whole cone's send map.
- `ex_not_level`: exE is not level (the place on cell 0 twice sends 40/33, the place on cell 3 twice sends 32/11).
- `ex_sendings`: the three sending values 40/33, 160/77, 32/11.
- `ex_above_fold`: 2 ≤ γ and 4λ/κ' < (γ/2 − 1)² with κ' = sc·n·κ = 1 (`ex_kEff`): above the fold.
- `ex_eMid_bounds`: for the family (1, 120/7, 240/11): 20/33 < e_mid < 80/77 and 16/11 < e_up. So the low sendings 40/33 are below the middle level sending 2·e_mid, the mixed 160/77 and the high 32/11 above it, and all below the upper level sending 2·e_up.
- `ex_positions`: patch numbers: 1/35 < midB < 1/14 < upB (midB ≈ 0.0410, upB ≈ 10.74 numerically).

### 4. By symmetry there are many — **true**

- `surf_perm`: for any n, sc, P, g, profile B and permutation σ of the cells: surf (B ∘ σ) = (surf B) ∘ σ. No hypotheses.
- `fixed_perm`: if surf B = B then liftB g (B ∘ σ) is a resting state, for every permutation σ.
- `ex_four`: for the example, the four profiles exBc c (high patch at cell c) all give resting states, the map c ↦ liftB (answer 480/11) (exBc c) is injective, and none of them is level. So the example gives exactly four distinct resting states that are not level by rearrangement (the arrangements of three equal numbers and one other). Not claimed: that these are all the resting states that are not level at these constants.

### 5. For gain at most four every resting state is level — **true, and sharpened**

- `fam_nonlevel_gain`: hypotheses: n ≥ 1, sc > 0, κ > 0, λ > 0, γ ≥ 0; e a resting state of the family cone; e not level; c ≥ 0 a lower bound of all of e's patch numbers. Conclusion: 4(1 + c)² < γ. The sharper condition the brief asked for: a resting state that is not level needs gain above 4(1 + L)², L its smallest patch number.
- `fam_level_of_le_four`: n ≥ 1, sc > 0, κ > 0, λ > 0, 0 ≤ γ ≤ 4, e a resting state: e is level.
- `fam_le_four_family`: same hypotheses: e is the level sending u for a u whose half rests in the one-place family (sc·n·κ, λ, γ/2); with C-058 item 3 (`ConeWithStores.level_fixed_*`) that is silence, the middle or the upper level state.
- Route as in the brief: H − L = famBack(a_H) − famBack(a_L) < a_H − a_L (`famBack_sub_lt`: the slope of what a family patch sends back is below one; hypotheses κ' > 0, λ > 0, 0 ≤ a < a') and a_H − a_L ≤ γ(H − L)/(4(1 + c)²) (`answer_sub_le`: hypotheses γ ≥ 0, 0 ≤ c ≤ x ≤ y; the answer rises by at most γ(y − x)/(1 + c)²).

### 6. A resting state that is not level straddles the middle level — **true**

- `fam_nonlevel_straddles`: hypotheses: n ≥ 1, sc > 0, κ > 0, λ > 0, γ ≥ 2, above the fold 4λ/κ' < (γ/2 − 1)² with κ' = sc·n·κ; e a resting state, not level. Conclusion: there are cells kL, kH with patchNum kL ≤ midB ≤ patchNum kH, every patch number between patchNum kL and patchNum kH, and every patch number at most upB (midB, upB those of the family (κ', λ, γ/2)).
- `fam_above_mid_upper` (the consequence): same hypotheses without "not level", and every patch number strictly above midB. Conclusion: e is the upper level state, every place sending 2·e_up.
- Supporting: `sign_up` (κ' > 0, λ > 0, γ' ≥ 1, above the fold; b > 0 with b ≤ famBack(answer γ' b): then midB ≤ b ≤ upB), `sign_down` (same constants; b ≥ 0 with famBack(answer γ' b) ≤ b: then b ≤ midB or b ≥ upB), `answer_midB`, `answer_upB`, `midB_pos` (same constants: the answer at the middle (upper) level patch number is e_mid (e_up); midB > 0).

### 7. The linear part at a level state — **true**

- `surfF_hasDerivAt`: hypotheses: n ≥ 1, κ' > 0, λ > 0, γ ≥ 0, b ≥ 0, any direction v, any cell k. Along the line b + t·v the smooth family surface map surfF has derivative (s/2)·(v k + (Σ_l v l)/n) at t = 0, where s = famBackD(γ·hyp1(b)/2)·(γ/(b + 1)²)/2, the slope of the level map b ↦ famBack(answer (γ/2) b) at b.
- `surfF_deriv_level` (v all ones: derivative s), `surfF_deriv_zeroSum` (Σ v = 0: derivative (s/2)·v k). Same hypotheses.
- `surf_hasDerivAt`: the same derivative for the cone's own surface map `surf` with the family patch and answer, κ' = sc·n·κ; hypotheses n ≥ 1, sc > 0, κ > 0, λ > 0, γ ≥ 0, b > 0 (strictly, so that the line stays in non-negative profiles near t = 0). `surf_eq_surfF` (same hypotheses with every B k ≥ 0) says the two maps agree on non-negative profiles.
- This is C-057 item 2's one half again: level patterns are multiplied by s, patterns of zero sum by s/2. Not proved: the observation in the mapping note that resting states that are not level are found where s > 2.

### 8. Two cells — **settled: none**

- `two_cells_level`: hypotheses: n = 2, sc > 0, κ > 0, λ > 0, γ > 0; e a resting state of the family cone. Conclusion: e is level. So on two cells every resting state is level, at every gain, loss, uptake and scale; C-061 item 7's open case is closed for the family.
- Route (`two_key`, `two_ineq`, `two_ineq_st`): with patch numbers x < y, eliminating the loss from the two rest equations gives x·b² − y·a² = x·y·(b − a) > 0 with a, b the two cells' arrivals per sc·n; but a and b are γ/4 times (h(x) + h(m)) and (h(m) + h(y)) with h(t) = t/(1 + t), m = (x + y)/2, and the inequality x·(h(m) + h(y))² ≤ y·(h(x) + h(m))² holds for all 0 ≤ x ≤ y (in square roots s, t it is (t − s) times a sum of squares).

### 9. Anything false in the brief — **nothing false; three readings corrected**

1. Statement 2: no condition on g is needed for "level exactly when B is constant".
2. Statement 1: "the place with l = k is counted once with its half weight" is right in the sense that its coefficient is the same sc/2 as every other place's (half area times a double cast); it is not weighted half relative to the others.
3. Statement 3: a smaller exact example replaces the brief's (the brief's numbers are not encoded). The brief's numbers remain checked in `records/runs/20261112-twoam-promotion/numerics/nonlevel_scan.log` only.

## Assumptions (all of them)

C-058's standing assumptions: one flat slice (C-057's lattice, places weighted by area, sharp casting), an even split p = 1/2, every patch the same patch, every place the same answer, no drive. Statements 1, 2 and 4 hold for any patch and any answer. Statements 3, 5, 6, 7 and 8 use the family patch (C-045's store law with share equal to the store, clamped to [0, 1]) and C-049's answer γ·b/(1 + b): these are unapproved laws used as hypotheses. The scale sc and uptake κ enter only through κ' = sc·n·κ. The example uses sc = 1/n (C-054's per-unit-length arrivals) and κ = 1.

## What this does not establish

- Not the dynamics: nothing here says whether the resting states that are not level are stable or reachable under the runs of C-056 or the flow of C-066 (the linear part, statement 7, is the first ingredient for that, not the answer).
- Not a census: not that the four arrangements are all the resting states that are not level for the example's constants, nor for which (γ, λ/κ') they exist in general (only: they need 4(1 + L)² < γ, and they straddle the middle above the fold).
- Not three or more cells in general: existence is shown for n = 4 in Lean; n = 3 examples exist in the exact scan (`nonlevel_scan.log`, for instance L = 3/187, H = 1/34) but are not encoded.
- Not anything off the even split, round the axis, or for other store or answer laws.
- Nothing about activation or about what any held item means.

## How to check

```bash
cd theory/proofs/lean
lake build Obelisk.ConeFolds
lake env lean check/ConeFoldsAxioms.lean
cd ../../../records/runs/20261112-cone-folds && python3 example_check.py
```

`theory/proofs/reproduce.sh` was not edited (the brief forbids editing existing files). Proposed step for the lead, in the form of the ConeFlow step:

```bash
echo "project-build: compiling out-of-root module ConeFolds (tracker #183)"
lake build Obelisk.ConeFolds
echo "axiom-report: check/ConeFoldsAxioms.lean"
lake env lean check/ConeFoldsAxioms.lean
```

## Build receipt

- Toolchain: Lean 4.34.0 (commit 293d5d0c), Lake 5.0.0-src+293d5d0, pinned Mathlib v4.34.0 (project lake-manifest). Machine: arm64-apple-darwin.
- Checkout: `/Users/will/Developer/obelisk`, branch `claude/session-e13cf057-20261111`, HEAD at build time `5eb398c8811123d84687ee5a922538b26b6e3dca` (the new files are uncommitted on top of it).
- Command: `lake build Obelisk.ConeFolds` (2026-11-12 17:36 UTC): `Build completed successfully (8962 jobs)`; only `Obelisk.ConeFolds` was compiled (18 s), every other job replayed. No warning from `Obelisk/ConeFolds.lean`; the log carries replayed warnings of existing modules only. No cache download was run; `OBELISK_FETCH_CACHE` was not set.
- Axiom report: `lake env lean check/ConeFoldsAxioms.lean`: 147 declarations (every constant the module adds, from an environment scan, proof auxiliaries and equation lemmas included); 95 depend on `[propext, Classical.choice, Quot.sound]`, 51 on `[propext]`, 1 on `[propext, Quot.sound]`; none on `sorryAx` or any other axiom. The module contains no `sorry`, `admit`, `native_decide` or `axiom` declaration, and no comment line begins with the word `import`.
- Declaration count: 147 constants in the environment; 80 user-named theorems and definitions (the rest are `_simp_*`, `_proof_*` auxiliaries and `.eq_1` equation lemmas).
- Log hashes (SHA-256): `build.log` 73b7f9983e591d6a40859210a60f03622c949652d61d7975ae4e94a9efd5221e; `axioms.log` 16cb597ef4993bede86fc0881f4af7c7711d440c70c4d14632636b2ec3c57ca1; `example_check.log` 1c1633ed438cc1505c361adcfc45c5ab1b0fac8c78e06bce2c674a27e54ce32e. Sources: `Obelisk/ConeFolds.lean` f06011d2a9cfd8d90b0bb1c61236dfd88a3e00a95917844d7e9a78253feb085f; `check/ConeFoldsAxioms.lean` 7f1c035b163a2a3e85e3becbb12d29e80e8c517146fa41940b07f789ca85087b.

## Carriers

Nothing here edits C-058, C-061, C-066 or C-057. Candidate updates for the lead (proposals only): C-058's first limit and C-066's limits ("whether the cone has resting states that are not level") can cite `ex_fixed`/`ex_not_level`/`ex_four` for yes on four cells; C-061 item 7's two-cell question can cite `two_cells_level` for no; the mapping note's sentence "(a) for gain at most four every resting state is level" can cite `fam_level_of_le_four` and its sharpening `fam_nonlevel_gain`; "(b) ... a patch at or below the middle level and a patch at or above it" can cite `fam_nonlevel_straddles`, which also gives the upper bound by the upper level state.

STATUS: done
