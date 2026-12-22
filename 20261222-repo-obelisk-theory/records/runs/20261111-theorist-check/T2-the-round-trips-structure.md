# T2: the structure of the round trip, checked

> **Tracker #163.** Agent-written 2026-11-11 by the theorist check (group T2) for the worker session on branch `claude/activation-l2-answer-0de6a4`. Adopts nothing. No record, approval, claim, ledger or tracker entry was changed. Nothing here is read as activation or its measure; no law of change is chosen; no definition is motivated by Canonicle or any other application.

**Read.** `records/runs/20261111-structure-methods/FINDINGS.md` (section 2, C-044 bullets 6 and 7; section 3 bullets 2 and 3), `review-B.md` findings 10, 13, 20, sweeps 2, 5, 8; on `claude/session-e13cf057-20261111`: C-041, C-044, C-051, C-052 and `SurfaceLoop.lean`, `CastGeometry.lean`, `RecordSharpenings.lean`, `WholeSystem.lean`. Branch commit read first `c2a9ea2e92ae182f13f659b474896ab0d7a53133`; it moved during the work to `5b543b9472e776776dacd1187c75e1eaab64b31e` (adds C-052 and `WholeSystem.lean`; C-044, C-051 and the Lean I use are unchanged by that move). The main checkout's built library was at the same commit each time.

**Already proved elsewhere and not redone** (cited and checked against):
- C-051 item 3 (`RecordSharpenings.loopM_gram`, `loopM_quad_nonneg`, `loopM_cancel`, `loopM_quad_eq_zero_iff`, `nonneg_cancel_zero`): the form `K·diag(wρ)·Kᵀ`, a non-negative quadratic form, cancellation at **every** patch implies no return, and with **every** `wρ > 0` the form vanishes exactly on cancelling patterns.
- C-051 cautions: the shared-supply control is stated there as "Elementary; not in Lean"; the saturated-state caution is in Lean only as one example (`lit_looks_driven`, γ = 2, λ = 1).
- C-052 item 5 (`WholeSystem.System.fixed_iff_sub`, `restsEquiv`, `card_rests_pow`): under `RespectsDirections` (both tables respect directions), the resting states of the whole are free combinations of each direction's.

**Lean.** `lean/T2_RoundTrip.lean` (imports `Obelisk.SurfaceLoop`, `CastGeometry`, `RecordSharpenings`, `WholeSystem`; namespace `Obelisk.TheoristCheck.T2`). Exact script `t2_checks.py` (output `t2_checks.out`: ALL PASS). Build log `lean/T2_RoundTrip.build.log`.

---

## A picture first

Think of each place as a column of numbers, one per patch: how much of what it sends lands on each patch, each entry scaled by √(what that patch sends back). The round trip between two places is the dot product of their two columns. So:
- Two places whose columns overlap a lot couple strongly; two places with no patch in common do not couple at all (candidate 5).
- A pattern of sending that, patch by patch, adds up to zero on every patch that sends anything back is invisible to the round trip (candidate 4).
- The round trip can never have more independent patterns than there are patches that send something back (candidate 3).
- Turning up what patches send back pushes every value of the round trip up, not just the largest (candidate 2).

What changes the surviving shape and what does not: candidates 1 to 4 add no assumption; they read off the shape of the encoded round trip. Candidate 5 needs one added hypothesis about how patches are drawn on the surface, and that hypothesis is where the geometry enters (see 5).

---

## Candidate 1. The round trip as encoded is a Gram matrix

1. **Exact.** `X`, `S` finite; `K : X → S → ℝ`, `w, ρ : S → ℝ` with `w s ρ s ≥ 0` for every `s`. `M = loopM K w ρ`, `B x s = K x s · √(w s ρ s)`. Then `M = B Bᵀ`; `M` is symmetric; `uᵀMu = Σ_s w s ρ s (Σ_x K x s u x)² ≥ 0`; every characteristic value of `M` is `≥ 0`.
2. **Verdict: TRUE AS STATED**, for C-044 item 7's overlap encoding only (not for the general `T` of items 4 to 6; C-051 item 3 already says so). `K ≥ 0` is not needed; `wρ ≥ 0` is.
3. **Proof.** `(BBᵀ)xy = Σ_s K x s √d_s · K y s √d_s = Σ_s K x s d_s K y s` with `d_s = w s ρ s`, since `√d·√d = d` for `d ≥ 0`. The form is `loopM_quad`. For a characteristic pair `Mu = μu`, `u ≠ 0`: `μ|u|² = uᵀMu ≥ 0`. For Mathlib's sorted values, `λ_k = ⟪M b_k, b_k⟫ ≥ 0` for the `k`-th orthonormal eigenvector.
   Lean: `Mρ_eq_B_Bt`, `Mρ_isHermitian`, `Mρ_inner` (Euclidean inner product = C-044's `quad`), `Mρ_eigenvalues_nonneg` (on `Matrix.IsHermitian.eigenvalues₀`), `loopM_eigen_nonneg` (on C-044's `HasEigen`), general `eigenvalues_nonneg`.
4. **Check.** 30 random rational cases: quadratic-form identity and no value below zero (exact inertia count).
5. **For the record.** C-051 item 3 can say "its values are all non-negative and it factors as `BBᵀ` with `B x s = K x s √(w s ρ s)`" with these theorem names. Beyond C-051: the explicit square-root factorisation and the statement about every sorted value.

## Candidate 2. The full ordering of its values

1. **Exact.** With `w ≥ 0` and `ρ ≤ ρ'` at every patch: `M_ρ' − M_ρ` is positive semi-definite (`uᵀ(M_ρ' − M_ρ)u = Σ_s w s(ρ' s − ρ s)(Σ_x K x s u x)² ≥ 0`, which is `loopM_quad_gap`/`loopM_quad_mono`), and therefore `λ_k(M_ρ) ≤ λ_k(M_ρ')` for every `k = 1..|X|`, values sorted in decreasing order with multiplicity. Also `trace M_ρ ≤ trace M_ρ'`.
2. **Verdict: TRUE AS STATED.** Note: `ρ ≥ 0` is not needed for the ordering, only `w ≥ 0`.
3. **The theorem used.** Weyl's monotonicity theorem, in the form: *if `T`, `S` are self-adjoint on a real inner product space of finite dimension `n` and `⟪Tx, x⟫ ≤ ⟪Sx, x⟫` for every `x`, then `λ_k(T) ≤ λ_k(S)` for every `k`.* Hypotheses: finite dimension, both self-adjoint, the form order for all `x`. No positivity, no invertibility.
   **Mathlib**: has the spectral theorem with sorted eigenvalues (`LinearMap.IsSymmetric.eigenvalues`, `eigenvalues_antitone`, `eigenvectorBasis`) but, by a search of the pinned source, no Courant–Fischer and no Weyl inequality. So I proved the min-max step myself:
   **Proof (paper and Lean).** Let `b` be `T`'s orthonormal eigenbasis (values decreasing), `c` be `S`'s. `V = span{b_0..b_k}` (dimension `k+1`), `W = span{c_k..c_{n−1}}` (dimension `n−k`). `dim V + dim W = n + 1 > n`, so `dim(V ∩ W) ≥ 1` (from `dim(V+W) + dim(V∩W) = dim V + dim W` and `dim(V+W) ≤ n`); take `x ≠ 0` in it. Writing `x = Σ ⟪b_i, x⟫ b_i`, `⟪Tx, x⟫ = Σ λ_i(T)⟪b_i, x⟫²` and `|x|² = Σ⟪b_i, x⟫²`; on `V` the coordinates past `k` vanish and `λ_i(T) ≥ λ_k(T)` for `i ≤ k`, so `⟪Tx,x⟫ ≥ λ_k(T)|x|²`. Likewise on `W`, `⟪Sx,x⟫ ≤ λ_k(S)|x|²`. Chain: `λ_k(T)|x|² ≤ ⟪Tx,x⟫ ≤ ⟪Sx,x⟫ ≤ λ_k(S)|x|²`; divide by `|x|² > 0`.
   Lean: general `eigenvalues_mono` (with `rq_expand`, `norm_expand`, `spanOf`, `coord_zero_of_mem`, `finrank_spanOf`, `card_le_add_card_ge`); for the round trip `Mρ_eigenvalues_mono`; trace `loopM_trace_mono`. The `k = 1` case is the existing `top_mono`/`eigen_le_of_absorb`.
4. **Check.** 30 random rational cases, every threshold `t` on a grid: number of values above `t` for `M_ρ` ≤ that for `M_ρ'`, by exact inertia (Sylvester) counts.
5. **For the record.** C-044's limits line "Only the largest value is compared in item 7, not every value in order" is now superseded by a candidate proof: "every value in order" (Weyl). Item 7 could read: "the `k`-th largest value of the round trip is no larger, for every `k`". Strictness is not claimed (and fails as `strict_fails_across` shows).

## Candidate 3. The switch computed on the patch side

1. **Exact.** (a) For any `A : m×n`, `C : n×m`: if `(AC)v = μv`, `v ≠ 0`, `μ ≠ 0`, then `Cv ≠ 0` and `(CA)(Cv) = μ(Cv)`. With `A = B, C = Bᵀ` this carries place-side to patch-side; with `A = Bᵀ, C = B` back. (b) `X^{|S|}·χ(BBᵀ) = X^{|X|}·χ(BᵀB)`; hence every `μ ≠ 0` has the same multiplicity in both. (c) `(BᵀB)_{st} = √(w s ρ s)(Σ_x K x s K x t)√(w t ρ t)`, i.e. `D^{1/2}KᵀKD^{1/2}`. (d) `rank M ≤ #{s : w s ρ s > 0}`.
2. **Verdict: TRUE AS STATED**, with one precision: "the largest value of the round trip equals the largest of the patch side" holds when both index sets are non-empty (both matrices are positive semi-definite, their non-zero values coincide with multiplicity, so their largest values are both `0` or both the same positive number). Also usable without square roots: `χ(K D Kᵀ)` and `χ(D KᵀK)` obey the same identity (`D KᵀK` is similar to `D^{1/2}KᵀKD^{1/2}` when `D` is invertible, and has the same characteristic polynomial in any case by the same theorem).
3. **Proof.** (a) If `Cv = 0` then `μv = A(Cv) = 0`, so `v = 0`; and `CA(Cv) = C(ACv) = C(μv) = μCv`. (b) Mathlib `Matrix.charpoly_mul_comm'` (Sylvester's determinant identity via block matrices); then `rootMultiplicity μ (X^a p) = rootMultiplicity μ p` for `μ ≠ 0`. (c) computation. (d) `B = K·diag(√(wρ))`, `rank(BBᵀ) ≤ rank B ≤ rank diag = #{√(wρ) ≠ 0}`. The step "number of non-zero values (with multiplicity) ≤ rank" holds because a symmetric real matrix is diagonalisable, so its rank is the number of non-zero values with multiplicity: standard; **not in Lean** (Lean has the rank bound itself).
   Lean: `eigvec_transfer`, `place_patch_charpoly`, `place_patch_multiplicity`, `patch_side_entry`, `Mρ_rank_le`.
4. **Check.** 30 random cases: `x^{|S|}χ(KDKᵀ) = x^{|X|}χ(DKᵀK)` coefficient by coefficient (exact Faddeev–LeVerrier), and `rank M ≤` lit patches (exact elimination), including cases with patches that send nothing back.
5. **For the record.** C-044 could add: "the switch value λ is also the largest value of the patch-side table `D^{1/2}KᵀKD^{1/2}` (`D = diag(wρ)`), and the round trip has at most as many independent patterns as patches that send something back". Not shown: the Perron vector itself (still a hypothesis in C-044).

## Candidate 4. What never comes back

1. **Exact.** With `w s ρ s ≥ 0` for all `s` and any real `u` (a signed difference of sendings): `Mu = 0` **iff** `Σ_x K x s u_x = 0` at every patch with `w s ρ s > 0`; equivalently iff `Bᵀu = 0`.
2. **Verdict: TRUE AS STATED**, and stronger than C-051's form: C-051's `loopM_cancel` needs cancellation at **every** patch, and its converse `loopM_quad_eq_zero_iff` needs **every** `wρ > 0`; here only the patches that send something back matter, in both directions. FINDINGS' wording ("cancel at every patch never come back") is a special case and true. The review-B finding 20 point stands (`nonneg_cancel_zero` in C-051): with `K ≥ 0` a non-negative sending cancels only at places that land nowhere, so this is about signed differences.
3. **Proof.** (⇐) `(Mu)_x = Σ_s K x s (w s ρ s)(Σ_y K y s u_y)`: each term has a zero factor. (⇒) `0 = uᵀMu = Σ_s w s ρ s (Σ_x K x s u_x)²`, a sum of non-negative terms, so each is zero; where `w s ρ s > 0` the square is zero. `Bᵀu = 0` iff `√(w s ρ s)·Σ_x K x s u_x = 0` at each `s`, the same condition.
   Lean: `loopM_apply_eq`, `loopM_kills_iff`, `Bt_mulVec_eq_zero_iff`.
4. **Check.** 30 random cases with one patch sending nothing back: a `u` cancelling only at the patch that sends back is returned as exactly zero; changing it so it does not cancel there makes it return.
5. **For the record.** C-051 item 3 could be sharpened to "a difference of sendings never comes back exactly when it cancels at every patch that sends anything back".

## Candidate 5. One block per direction

1. **What is and is not proved.** `CastGeometry.cell_strips_disjoint`: two cells (height < 1) in different directions have disjoint **strips** (sets of surface points on their own generator line); `strips_meet_only_at_apex`: below or at A's height they can share only A, and only if both are at A's height. `loopM` is defined for **any** `K`; no theorem links `K x s` to strips. So "the round trip is block-diagonal by direction" is not a Lean theorem about `loopM` anywhere (review-B 13 is right), and C-044 item 8's "because directions share no surface (C-041)" rests on an unstated encoding link. C-052 item 5 has the same shape: it assumes `RespectsDirections` and cites C-041 for it in prose.
   **The missing hypothesis, exactly** (`OwnDirection`): direction labels `dirX : X → D`, `dirS : S → D`, and `dirS s ≠ dirX x → K x s = 0`. Under it: `loopM K w ρ x y = 0` whenever `dirX x ≠ dirX y`.
2. **Verdict: TRUE WITH CORRECTION.** The block statement holds under `OwnDirection`; it does **not** follow from the strips' disjointness alone. **The geometric point the records miss:** in the encoding, a direction is a ray (`Place.direction : Real.Angle`, a continuum) and a strip is a segment of one generator line. A patch of positive area contains points of a continuum of directions, so two places in nearby but different directions whose strips cross the same patch are coupled through it: with one patch covering both strips, `K x s > 0`, `K y s > 0`, `w ρ > 0` give `loopM x y > 0`. So the hypothesis holds in exactly two ways: (a) every patch lies on a single ray (degenerate, area zero); or (b) directions are coarse-grained into sectors, every patch lies within one sector, and "direction" in the block statement means the sector; then places in different rays of one sector are coupled. FINDINGS' wording "if each place's cast lands only on its own strip" is not the right condition (a cast always lands on its own strip); the condition is on the patches: no patch contains surface points of two directions (or two sectors). In short 7's "places in different directions share no patch of the surface" is stronger than C-041 proves: they share no surface **point**; whether they share a patch depends on how patches are drawn.
3. **Proofs (all Lean).**
   - `loopM_cross_zero`: for each `s`, either `dirS s ≠ dirX x` (kills `K x s`) or `dirS s = dirX x ≠ dirX y` (kills `K y s`).
   - Values are the blocks' values: `loopM_apply_restrict` (`M` commutes with restriction to a direction), `eigen_block` (every characteristic vector restricted to some direction is a characteristic vector with the same value, supported there; the converse is the same equation).
   - Largest value is the largest of the blocks' (form-bound form): `rayleigh_blocks` (`λ` bounds the form iff it bounds it on every direction's patterns; proof: `uᵀMu = Σ_d u_dᵀMu_d`, `|u|² = Σ_d|u_d|²`).
   - A change in one direction leaves others alone: `block_unchanged` (if `ρ, ρ'` differ only at patches of direction `d'`, `loopM` from any place not in `d'` is unchanged); `strict_fails_across` is its smallest instance.
   - The bridge to the cast: `cast_cross_zero` (places below A, single-ray patches, `K x s ≠ 0` only if the strip meets the patch, places not on one ray ⇒ `loopM x y = 0`; uses `SameRay` transitivity through the non-zero strip points, `strip_ne_zero`); `ownDirection_of_sectors` (strips inside the place's sector, patches inside one sector ⇒ `OwnDirection`).
   - Against C-052: `respects_iff_own` (`RespectsDirections` = `OwnDirection` of the sending table and of the return table); `respects_of_reciprocal` (when the return table is the sending table read backwards, as in C-044's overlap encoding, the first gives both).
4. **Check.** Five places, three directions, six patches: cross blocks exactly zero; raising ρ in direction 1 leaves rows of directions 0, 2 unchanged; inertia counts of the whole equal the sum over blocks at every threshold.
5. **For the record.** C-044 item 8 and C-052 item 5 should name the hypothesis: "if each patch lies within one direction (or one sector of directions, which then is what 'direction' means)". Flag for the lead: as encoded, directions are a continuum; C-041 item 5 concerns points, and its transfer to patches is an encoding assumption, not a consequence. C-052's own limits note the apex; they do not note patches straddling directions.

## Candidate 6. Rank of a cross-direction response as a lower limit on channels

1. **Exact.** If a matrix `R : m×n` (response of places in direction A to sending by places in direction B) equals `P·C·Q` with `P : m×r`, `C : r×r`, `Q : r×n` (or just `P·Q` with `P : m×r`), then `rank R ≤ r`; so any such factorisation uses at least `rank R` channels.
2. **Verdict: TRUE (linear algebra), with its presupposition stated.** It presupposes a model in which the response *is* a linear map that passes through an `r`-dimensional intermediate state. Under candidate 5's hypothesis the surface contributes nothing to this cross block, so in the records' terms it can only come from the inside or from direct links between places in different directions (which no record has).
3. **Proof.** `rank(PCQ) ≤ rank(PC) ≤ #columns of PC = r` (`Matrix.rank_mul_le_left`, `rank_le_card_width`). Lean: `rank_through_channels`.
4. **Check.** 30 random rational triples: `rank(PCQ) ≤ r`.
5. **Not shown, plainly:** that the theory has "channels" (no record defines the inside's state space in these terms); that the response is linear (C-044's loop is not; at best a linearisation near a resting state, which needs a law of change the records do not have); that a rank can be estimated from noisy records (numerical rank needs a noise model and a threshold); and that a measured cross response excludes shared outside supply (candidate 7). The sentence FINDINGS gives, "derived, not proved", can now say "proved as linear algebra; its presuppositions are not in the records".

## Candidate 7. Shared outside supply as a control

1. **Exact.** (a) Two places in two directions, `K2 x s = [x = s]`, `w = 1`, `ρ = λ > 0`: the round trip couples them not at all (`K2_uncoupled`, from `loopM_cross_zero`). Same response `g` in C-044's class, same positive drive `f(t)` at both at each time `t`. Then any non-negative resting states `e(t)` of the loop at each `t` have `e(t)_0 = e(t)_1` for all `t`, and such states exist for all `t`. (b) With no round trip at all and **any** non-decreasing responses `G_0`, `G_1`, one each: `(e(t)_0 − e(t')_0)(e(t)_1 − e(t')_1) ≥ 0` for all `t, t'` (they move the same way).
2. **Verdict: TRUE.** Conclusion exactly: co-movement between directions, even perfect, does not by itself show coupling of any kind, through the inside or otherwise. "At each time" here means a resting state for that time's drive: the records have no law of change. *If* a law of change is added whose solutions are unique (for instance relaxation `ė = −e + g(Te + f)`), two uncoupled identical places started equal stay equal for all time by uniqueness (paper, not Lean). Correction to review-B 10's wording: "by superposition" applies only to a linear law; for C-044's class it is symmetry plus uniqueness of the one-place state (a), or monotonicity (b). Part (b) is proved only without a self-return; with self-returns and different responses it would need the resting state to rise with the drive, not proved here.
3. **Proof.** (a) Each coordinate satisfies `e_x = g(λe_x + f(t))`; it is positive since `g` is positive at positive arguments; the one-place positive state is unique (`fixed_unique` on one place, via `loopMap_unit_iff`); so both equal it. Existence from `forced_exists`. (b) `e(t)_x = G_x(f(t))`; compare `f(t)`, `f(t')`. Lean: `shared_drive_equal`, `shared_drive_exists`, `shared_drive_comonotone` (with `loopMapP`, a per-place response step).
4. **Check.** For `γy/(1+y)`, `γ = 3`, `λ = 1/2`, 39 drives: exactly one positive state (the quadratic's root product is negative), the same at both places, rising with the drive.
5. **Against the record.** C-044 on the branch already has the caveat ("Item 8 predicts independence … only after shared outside supply is controlled: two unlinked places that follow the same varying supply move together with no coupling at all", added 2026-11-12, citing C-051), and C-052's test line repeats it. C-051 marks it "Elementary; not in Lean"; these theorems are a candidate Lean proof of it.

## Candidate 8. A saturated self-sustaining state seen through its local slope

1. **Exact.** One place, round trip `λ > 0`, no drive, `g` in C-044's class (`Response g γ`), lit state `e > 0` with `e = g(λe)`, `y* = λe`. If `g` is differentiable at `y*`: `g'(y*) ≤ g(y*)/y* = 1/λ`, so the linearised round-trip gain `g'(y*)·λ ≤ 1`, and a straight-line loop through the lit state with that slope infers an outside drive `e(1 − g'(y*)λ) ≥ 0`. For `g(y) = γy/(1 + y)` with `γλ > 1`: `e = (γλ − 1)/λ`, `g'(y*) = 1/(γλ²)`, gain exactly `1/(γλ) < 1`, inferred drive positive.
2. **Verdict: TRUE WITH CORRECTION. The strict inequality as worded is FALSE.** `g(y)/y` strictly decreasing gives only `g'(y*) ≤ g(y*)/y*`: a strictly decreasing function can have zero derivative at a point. **Counterexample** (in Lean, `g8_counterexample`): `g₈(y) = y(8 − (y − 1)³)` on `(0, 2]`, `14` above `2`, `0` at and below `0`. It is in C-044's class with slope `γ = 9` at zero (`g8_response`: non-decreasing, zero at zero, bounded by 14, `g(y)/y = 8 − (y−1)³` then `14/y` strictly decreasing, tending to 9). With `λ = 1/8` (so `γλ = 9/8 > 1`, past the switch) the lit state is `e = 8` (`g₈(1) = 8`), `g₈'(1) = 8 = g₈(1)/1`, and the local gain is exactly `1`. The fit then infers **zero** outside drive and a gain of exactly one: it reads the state as critical, not as driven. Correct statement: the local gain is `≤ 1`; it is `< 1` exactly where the ratio `g(y)/y` has non-zero derivative at the lit state (`d/dy(g/y) = (g' − g/y)/y`).
   Sweep 8's sentence "forces g′(y) < g(y)/y wherever g is differentiable; no concavity is needed" is false; "≤" is right. C-044's caution bullet ("a lit state with no drive, fitted with a straight-line loop that sees only the local slope, is read as driven from outside") and C-051's caution (b) are true for their example and for `γy/(1+y)` in general, but not for every member of the class: the general statement is "read as driven, or at best as exactly critical; never as self-sustaining with gain above one".
3. **Proof.** `φ(y) = g(y)/y` has derivative `(g'(y*)y* − g(y*))/y*²` at `y* > 0`. `φ` falls to the right of `y*`, so every right slope of `φ` at `y*` is `≤ 0` and their limit, the derivative, is `≤ 0` (`deriv_nonpos_of_right`). Hence `g'(y*) ≤ φ(y*) = e/(λe) = 1/λ`. Lean: `slope_le_secant`, `lit_local_gain_le`, `fitted_drive_nonneg`, `answer_local_gain`, `g8_response`, `g8_hasDerivAt`, `g8_counterexample`. (C-051's `lit_looks_driven` is the case `γ = 2, λ = 1` of `answer_local_gain`.)
   Many places (paper only, standard theorems recalled, not in Lean): at a lit state positive at every place with `y = Te* > 0` and `g` differentiable at each `y_x`, the linearisation `J = diag(g'(y_x))T` satisfies `0 ≤ J ≤ A := diag(g(y_x)/y_x)T` entrywise (`g' ≥ 0` since `g` is non-decreasing), and `Ae* = e*` with `e* > 0`, so the spectral radius of `A` is 1 (Collatz–Wielandt) and that of `J` is `≤ 1` (monotonicity of the spectral radius for non-negative matrices).
4. **Check.** `g₈` on a grid of 320 rationals: non-decreasing, `g/y` strictly falling; `g₈(1) = 8`, slope 8, gain exactly 1 at `λ = 1/8`. For `γy/(1+y)` at 12 rational `(γ, λ)`: gain exactly `1/(γλ) < 1`, inferred drive positive.
5. **What it does and does not imply about a fitted linear self-exciting model.** The theory has amounts, not events; the mapping from amounts to events (rates, counts, a point process) is **not part of the theory**, so nothing here is a statement about a fitted Hawkes model unless an application declares that mapping. In amount terms: a straight-line loop fitted around a lit state sees only the local slope and so reports a gain `≤ 1`; it reports a positive outside drive exactly when the gain is strictly below one. Telling self-sustained from driven needs the outside input to change (as the records already say). Suggested correction to C-044's and C-051's caution: replace "is read as driven from outside" by "is read as driven from outside, or at most as exactly at the switch; never as above it", citing `lit_local_gain_le` and `g8_counterexample`.

---

## Summary

| Candidate | Verdict | Proved on paper | Proved in Lean (theorem) | Not proved |
|---|---|---|---|---|
| 1 Gram matrix, PSD, values ≥ 0 | TRUE AS STATED (overlap encoding only; needs wρ ≥ 0) | yes | `Mρ_eq_B_Bt`, `Mρ_isHermitian`, `Mρ_inner`, `Mρ_eigenvalues_nonneg`, `loopM_eigen_nonneg` (PSD itself: C-051 `loopM_quad_nonneg`) | — |
| 2 every value in order | TRUE AS STATED (needs only w ≥ 0) | yes (Courant–Fischer step) | `eigenvalues_mono`, `Mρ_eigenvalues_mono`, `loopM_trace_mono` | strictness (false in general) |
| 3 patch side, multiplicity, rank | TRUE AS STATED (largest-value equality needs both sides non-empty) | yes | `eigvec_transfer`, `place_patch_charpoly`, `place_patch_multiplicity`, `patch_side_entry`, `Mρ_rank_le` | "# non-zero values = rank" for symmetric matrices (standard, paper) |
| 4 never comes back, iff | TRUE AS STATED; sharper than C-051 | yes | `loopM_kills_iff`, `Bt_mulVec_eq_zero_iff` | — |
| 5 one block per direction | TRUE WITH CORRECTION (needs patches within one direction or sector) | yes | `loopM_cross_zero`, `eigen_block`, `rayleigh_blocks`, `block_unchanged`, `cast_cross_zero`, `ownDirection_of_sectors`, `respects_iff_own`, `respects_of_reciprocal` | that the theory's patches satisfy the hypothesis |
| 6 rank ≥ channels | TRUE as linear algebra; presuppositions not in records | yes | `rank_through_channels` | linearity, channels, estimation from noisy records |
| 7 shared supply | TRUE | yes | `K2_uncoupled`, `shared_drive_equal`, `shared_drive_exists`, `shared_drive_comonotone` | dynamic version (needs an added law); comonotone with self-returns and unequal responses |
| 8 lit state looks driven | TRUE WITH CORRECTION (≤, not <; counterexample) | yes | `slope_le_secant`, `lit_local_gain_le`, `fitted_drive_nonneg`, `answer_local_gain`, `g8_response`, `g8_counterexample` | many-place spectral-radius form (paper only) |

## Statements in FINDINGS (and its sources) that are false or need correction

1. Sweep 8 / FINDINGS §3 bullet 3: "g(y)/y decreasing forces g′(y) < g(y)/y wherever g is differentiable" and "a saturated self-sustaining state … would look driven": **false as a strict statement**; `≤` holds, and a state can look exactly critical (`g8_counterexample`). The same applies to C-044's and C-051's caution wording.
2. FINDINGS §2 rank bullet: "splits into one block per direction if each place's cast lands only on its own strip": **wrong condition**; the condition is that no patch contains surface points of two directions (or that directions are sectors and patches lie inside sectors).
3. FINDINGS In short 7: "places in different directions share no patch of the surface": **stronger than proved**; C-041 item 5 is about surface points; sharing a patch depends on how patches are drawn.
4. Review-B 10: "by superposition" is right only for a linear law; the conclusion holds for C-044's class by symmetry and uniqueness (or monotonicity).
5. Minor: candidate 3's "largest value equal on both sides" needs both index sets non-empty; candidate 4's FINDINGS form ("cancel at every patch") is true but weaker than the exact condition.

## Stale encodings flagged (no Will decision involved)

- C-044 limits: "Only the largest value is compared in item 7, not every value in order" is stale against `Mρ_eigenvalues_mono` (candidate; not adopted).
- C-044 item 8 and C-052 item 5 both cite C-041 for direction-respecting tables; the link is an encoding assumption about patches, not a consequence of C-041.

## What I did not check

- The other groups' candidates, and FINDINGS items outside T2.
- That Mathlib truly lacks Courant–Fischer under another name (searched the pinned source for "Courant", "min-max", "minimax", "max-min", "Weyl": nothing relevant).
- Perron–Frobenius (still a hypothesis in C-044) and the many-place form of candidate 8.
- Any dynamic version (no law of change on file; none chosen).
- C-052's Lean beyond the direction section and the definitions it uses.

## How to check

```
sh records/runs/20261111-theorist-check/leancheck.sh records/runs/20261111-theorist-check/lean/T2_RoundTrip.lean
python3 -I records/runs/20261111-theorist-check/t2_checks.py
```

## Build record

- Toolchain: Lean 4.34.0 (commit 293d5d0c), pinned Mathlib of the main checkout; compiled with `leancheck.sh` against the main checkout's built library (read only), main checkout at `5b543b9472e776776dacd1187c75e1eaab64b31e`. No `lake`, nothing built or written outside this run folder.
- Result: exit status 0, 0 errors, 21 warnings (14 deprecations of `if_pos`/`if_neg`, 7 unused section variables), no `sorry`, `admit`, `native_decide` or `axiom` in the file.
- Axiom report: 52 `#print axioms` lines (36 new declarations, plus 16 cited theory theorems from SurfaceLoop, CastGeometry, RecordSharpenings, WholeSystem); every one is `[propext, Classical.choice, Quot.sound]`.
- SHA-256: `lean/T2_RoundTrip.lean` `898956f0b199d150cb3188fcee6553e379e7c630617f5380b5248a9bc3c56e78`; build log `lean/T2_RoundTrip.build.log` `25f76c1b8fdcef6ff2d9018f90eef11803a68f1c84355c63f3542ecd1f5f5670`; `t2_checks.py` `647e3ca304799d2716e96ddfd97310937b600cd97f56484de093b82fa9e57da6`.
- Not committed.
