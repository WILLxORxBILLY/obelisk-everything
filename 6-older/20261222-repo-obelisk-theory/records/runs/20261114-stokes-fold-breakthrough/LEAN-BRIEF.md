# Lean brief for alpha-trion: `StokesCone.lean` and `FoldClosure.lean`

**tracker #225.** Written by the worker session that owns tracker #225 (branch
`claude/stokes-hermitian-cone-c382c2`, base `c0ac4efc`). Run folder:
`records/runs/20261114-stokes-fold-breakthrough/` (the run's `brief.md` is there).

## The job

Write two new Lean 4 modules, compile them standalone, and write a build record. The mathematics
is fixed below; you own the Lean formulation and the proofs. If a statement below is false as
written, do not bend it: prove the nearest true statement, and say exactly what changed and why in
`LEAN-NOTES.md`.

Files you may create or edit, and nothing else:

- `theory/proofs/lean/Obelisk/StokesCone.lean` (namespace `Obelisk.StokesCone`; imports `Mathlib`,
  `Obelisk.Geometry`, `Obelisk.ConeStateSpace`)
- `theory/proofs/lean/Obelisk/FoldClosure.lean` (namespace `Obelisk.FoldClosure`; imports `Mathlib`
  only)
- `records/runs/20261114-stokes-fold-breakthrough/LEAN-NOTES.md`

All paths are inside the worktree
`/Users/will/Developer/obelisk/.claude/worktrees/stokes-hermitian-cone-c382c2`. Work only there.

## Hard rules

- No `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`. Only `propext`, `Classical.choice`,
  `Quot.sound` may appear in any axiom report.
- Do not run `lake` in any form. Do not install or download anything. Do not touch the main
  checkout (`/Users/will/Developer/obelisk`) except to read it; do not edit `Obelisk.lean`,
  `lakefile.toml`, the claim map, any `check/` file or any existing Lean module.
- Compile with the run's script, which writes only into a scratch directory you choose under
  your scratchpad or `$TMPDIR`:

      sh records/runs/20261114-stokes-fold-breakthrough/leanc.sh <scratch-dir> StokesCone
      sh records/runs/20261114-stokes-fold-breakthrough/leanc.sh <scratch-dir> FoldClosure

  It compiles `ConeStateSpace.lean` to an `.olean` in the scratch directory on first use (about
  40 s), then the module (log in `<scratch-dir>/<Module>.log`). Mathlib sources for looking up
  names are under `/Users/will/Developer/obelisk/theory/proofs/lean/.lake/packages/mathlib/`
  (read only). Toolchain `leanprover/lean4:v4.34.0`.
- Compile early and often: get Part A compiling before writing Part B, and so on.
- End each file with one `#print axioms` line per theorem, as `ConeStateSpace.lean` does.
- Header docstring on the pattern of `ConeStateSpace.lean`: first line
  `ADDED candidate encoding, adopts nothing (tracker #225).`; who wrote it and when; what is
  encoded and what is not; what is proved in plain words; what is not established. Every `def`
  docstring starts `ADDED candidate encoding, adopts nothing.` Nothing in either file gives a
  meaning to A, to the 45° angle, to departure, to activation, to L3 or to V; say so. Do not write
  that anything "is" a state of the theory. No space-and-time language: the form
  `S0² − (S1² + S2² + S3²)` may be called "the cone's quadratic form", not a spacetime interval.
- Plain words in docstrings. No em dashes.

## Priority order

A, C, B, E1, D1, then `FoldClosure` F1 to F5, then E2, E3, D2, F6. If you cannot finish
everything, stop at a compiling state and list exactly what is not done. A smaller file that
compiles clean beats a larger one that does not.

---

## `StokesCone.lean`

Throughout: `S0 S1 S2 S3 : ℝ`, `r := Real.sqrt (S1^2 + S2^2 + S3^2)`.

### Part A: the matrix and the cone

- **A1** `stokesJ S0 S1 S2 S3 : Matrix (Fin 2) (Fin 2) ℂ :=
  !![(S0 + S3)/2, (S1 − S2·I)/2; (S1 + S2·I)/2, (S0 − S3)/2]` (real numbers cast to `ℂ`).
- **A2** `stokesJ_isHermitian`.
- **A3** `stokesJ_trace`: the trace is `S0`.
- **A4** `stokesJ_det`: the determinant is `(S0^2 − (S1^2 + S2^2 + S3^2))/4`.
- **A5** For `u0 u1 : ℂ` put `p = conj u0 * u1`, `a = normSq u0 − normSq u1`, `b = 2·re p`,
  `c = 2·im p`. `hopf_sq`: `b^2 + c^2 + a^2 = (normSq u0 + normSq u1)^2`.
- **A6** `stokesQ S0 S1 S2 S3 u0 u1 : ℝ :=
  (S0·(normSq u0 + normSq u1) + S1·b + S2·c + S3·a)/2`, and `stokesJ_quad`:
  `star u ⬝ᵥ (stokesJ S0 S1 S2 S3 *ᵥ u) = (stokesQ S0 S1 S2 S3 (u 0) (u 1) : ℂ)`.
- **A7** `stokesQ_ge_hom`: `(S0 − r)/2 · (normSq u0 + normSq u1) ≤ stokesQ …`;
  `stokesQ_le_hom`: `stokesQ … ≤ (S0 + r)/2 · (normSq u0 + normSq u1)`. (Cauchy–Schwarz in ℝ³ with A5;
  compare `ConeStateSpace.blockQ_ge_hom`.)
- **A8** Both bounds are attained at a unit vector, by eigenvectors:
  for `(S0 − r)/2` take `(−(S1 − S2·I), S3 + r)` when `S3 + r > 0`, else `(1, 0)`;
  for `(S0 + r)/2` take `(S3 + r, S1 + S2·I)` when `S3 + r > 0`, else `(0, 1)`.
  `stokesJ_eigen_min`, `stokesJ_eigen_max`: a non-zero `v` with
  `stokesJ … *ᵥ v = (((S0 ∓ r)/2 : ℝ) : ℂ) • v`. `stokesQ_isLeast`:
  `IsLeast {q | ∃ u0 u1, normSq u0 + normSq u1 = 1 ∧ q = stokesQ … u0 u1} ((S0 − r)/2)`, and
  `stokesQ_isGreatest` with `(S0 + r)/2`.
  Wanted if it goes through: `stokesJ_sq`: `J * J = (S0 : ℂ) • J − ((S0^2 − r^2)/4 : ℂ) • 1`
  (Cayley–Hamilton), and from it `stokesJ_eigenvalue`: if `J *ᵥ v = μ • v` with `v ≠ 0`
  (`μ : ℂ`) then `μ = (S0 + r)/2 ∨ μ = (S0 − r)/2`.
- **A9** `stokesJ_posSemidef_iff : (stokesJ S0 S1 S2 S3).PosSemidef ↔ r ≤ S0`.
  `stokesJ_posDef_iff : (stokesJ S0 S1 S2 S3).PosDef ↔ r < S0`.
- **A10** The five regions. With `allZero := S1 = 0 ∧ S2 = 0 ∧ S3 = 0` (equivalently `r = 0`;
  prove `r_eq_zero_iff`):
  - `apex_iff : stokesJ S0 S1 S2 S3 = 0 ↔ S0 = 0 ∧ allZero`.
  - `axis_iff : allZero ↔ stokesJ S0 S1 S2 S3 = ((S0/2 : ℝ) : ℂ) • 1`.
  - `interior_iff : (0 < r ∧ r < S0) ↔ ((stokesJ …).PosDef ∧ ¬ allZero)`.
  - `boundary_iff : (r = S0 ∧ 0 < S0) ↔ ((stokesJ …).PosSemidef ∧ (stokesJ …).det = 0 ∧ stokesJ … ≠ 0)`.
  - `boundary_iff_rankOne : (r = S0 ∧ 0 < S0) ↔ ∃ v : Fin 2 → ℂ, v ≠ 0 ∧ stokesJ … = vecMulVec v (star v)`.
    (For `⇒`: if `S0 + S3 > 0` take `v0 = √((S0 + S3)/2)` and `v1 = (S1 + S2·I)/(2·v0)`; otherwise
    `S3 = −S0`, `S1 = S2 = 0`, take `v = (0, √S0)`.)
  - `exterior_iff : S0 < r ↔ ¬ (stokesJ …).PosSemidef`.
  - `regions_exhaustive`: for `0 ≤ S0`, exactly one of: `S0 = 0 ∧ r = 0`; `0 < S0 ∧ r = 0`;
    `0 < r ∧ r < S0`; `r = S0 ∧ 0 < S0`; `S0 < r`. (State as the disjunction plus pairwise
    exclusion, or as an `∃!` over an index; your choice.)
  - `place_isLeast_complex (P : Place) (h : r = P.axisDist) :
    IsLeast {q | ∃ u0 u1, normSq u0 + normSq u1 = 1 ∧ q = stokesQ (1 − P.height) S1 S2 S3 u0 u1}
    (−P.departure / 2)`; and `place_outside_least_nonpos`: for `P.Outside` that least value is
    `≤ 0`, and it is `< 0` exactly when `coneRadius P.height < P.axisDist`.
- **A11** `stokesJ_real_slice : stokesJ t x 0 z = (ConeStateSpace.blockM t z x).map (algebraMap ℝ ℂ)`
  (or `Complex.ofReal`), and `stokesQ` at real `u0 u1` and `S2 = 0` equals
  `ConeStateSpace.blockQ t z x u0 u1`. This is the only place the two modules are tied.

### Part B: the two different 45° angles

- **B1** `jonesStokes (a b : ℂ) : ℝ × ℝ × ℝ × ℝ :=
  (normSq a + normSq b, 2·re (conj a * b), 2·im (conj a * b), normSq a − normSq b)`.
  `jones_outer`: `vecMulVec ![a, b] (star ![a, b]) = stokesJ` of those four numbers.
  `jones_on_cone`: for every `a b`, `S1^2 + S2^2 + S3^2 = S0^2` (so `r = S0`: the slope-one
  relation holds for every Jones vector, whatever it is).
- **B2** `jones_linear (θ : ℝ) : jonesStokes (cos θ) (sin θ) = (1, sin (2θ), 0, cos (2θ))`
  (the angle θ between the two components becomes the angle 2θ of the arrow from the third axis);
  `jones_horizontal : jonesStokes 1 0 = (1, 0, 0, 1)`;
  `jones_diag : jonesStokes (√2/2) (√2/2) = (1, 1, 0, 0)` (the 45° superposition: its arrow is at
  90° to the third axis);
  `jones_circular : jonesStokes (√2/2) (√2/2 · I) = (1, 0, 1, 0)`.
  One theorem `two_angles` that states together: all three of these satisfy `r = S0` (the cone's
  45° slope), while only `jones_diag` is the 45° superposition, and its arrow `(1, 0, 0)` has zero
  inner product with the third axis `(0, 0, 1)`.
- **B3** `jones_perp`: `jonesStokes (−conj b) (conj a) = (S0, −S1, −S2, −S3)` where
  `(S0, S1, S2, S3) = jonesStokes a b`, and `conj a * (−conj b) + conj b * conj a = 0` (the two
  Jones vectors are orthogonal; their arrows are opposite).

### Part C: the shadow-entropy theorem

- **C1** `h2 (p : ℝ) : ℝ := Real.binEntropy p / Real.log 2` (bits) and
  `shadowH (c : ℝ) : ℝ := h2 ((1 + c)/2)`. Mathlib:
  `Mathlib/Analysis/SpecialFunctions/BinaryEntropy.lean` (`binEntropy_one_sub`,
  `binEntropy_two_inv_add`, `binEntropy_le_log_two`, `binEntropy_eq_log_two`,
  `binEntropy_eq_zero`, `binEntropy_nonneg`, `binEntropy_strictAntiOn`).
- **C2** `shadowH_neg : shadowH (−c) = shadowH c`; `shadowH_abs : shadowH |c| = shadowH c`;
  `shadowH_zero : shadowH 0 = 1`; `shadowH_one : shadowH 1 = 0`; `shadowH_le_one`;
  `shadowH_nonneg (h : |c| ≤ 1)`; `shadowH_eq_one_iff : shadowH c = 1 ↔ c = 0`;
  `shadowH_eq_zero_iff : shadowH c = 0 ↔ c = −1 ∨ c = 1`;
  `shadowH_strictAntiOn : StrictAntiOn shadowH (Set.Icc 0 1)`.
- **C3** For `0 ≤ m`, `m ≤ 1`, `|c| ≤ m`:
  `shadow_entropy_scalar : 0 ≤ shadowH m ∧ shadowH m ≤ shadowH c ∧ shadowH c ≤ 1`;
  `gap_eq_zero_iff : shadowH c − shadowH m = 0 ↔ |c| = m`;
  `gap_eq_one_iff : shadowH c − shadowH m = 1 ↔ c = 0 ∧ m = 1`.
- **C4** For `s n : EuclideanSpace ℝ (Fin 3)` with `‖n‖ = 1` and `‖s‖ ≤ 1`, with
  `c = inner ℝ s n` and `m = ‖s‖`:
  `abs_inner_le : |c| ≤ m`; `abs_inner_eq_iff : |c| = m ↔ s = c • n`;
  `shadow_entropy : 0 ≤ shadowH ‖s‖ ∧ shadowH ‖s‖ ≤ shadowH (inner ℝ s n) ∧ shadowH (inner ℝ s n) ≤ 1`;
  `shadow_gap_zero_iff : shadowH (inner ℝ s n) − shadowH ‖s‖ = 0 ↔ s = (inner ℝ s n) • n`;
  `shadow_gap_one_iff : shadowH (inner ℝ s n) − shadowH ‖s‖ = 1 ↔ ‖s‖ = 1 ∧ inner ℝ s n = 0`.
- **C5** `pure_mixed_example`: `stokesJ 1 1 0 0 = !![1/2, 1/2; 1/2, 1/2]`,
  `stokesJ 1 0 0 0 = !![1/2, 0; 0, 1/2]`; both have third component 0, so the same
  `shadowH 0 = 1`; their own entropies are `shadowH 1 = 0` and `shadowH 0 = 1`; the gaps are 1 and 0.
- **C6** `gap_strictMono_transverse`: for `|c| < 1`, the function
  `t ↦ shadowH c − shadowH (Real.sqrt (c^2 + t^2))` is strictly increasing on
  `Set.Icc 0 (Real.sqrt (1 − c^2))`. Special case `c = 0`: `t ↦ 1 − shadowH t` is strictly
  increasing on `[0, 1]`, is 0 exactly at `t = 0` and 1 exactly at `t = 1`
  (`gap_at_zero_shadow`).

### Part D: reading along an axis

- **D1** `projN n1 n2 n3 := stokesJ 1 n1 n2 n3`. `trace_mul_projN`:
  `(stokesJ S0 S1 S2 S3 * projN n1 n2 n3).trace = ((S0 + (S1·n1 + S2·n2 + S3·n3))/2 : ℝ)` (any `n`).
  `projN_idem`: if `n1^2 + n2^2 + n3^2 = 1` then `projN … * projN … = projN …`.
- **D2** (optional) `dephase`: for unit `n`, with `c = S1·n1 + S2·n2 + S3·n3`,
  `projN n * J * projN n + projN (−n) * J * projN (−n) = stokesJ S0 (c·n1) (c·n2) (c·n3)`.

### Part E: the two arms, the mirror and the absolute value (algebra only)

Throughout `n1^2 + n2^2 + n3^2 = 1` where stated, `D r : ℝ`,
`Jm := stokesJ D (r·n1) (r·n2) (r·n3)`.

- **E1**
  - `down_eq : stokesJ r (r·n1) (r·n2) (r·n3) = Jm + (((r − D)/2 : ℝ) : ℂ) • 1` (no condition on `n`).
  - `across_eq : stokesJ D (D·n1) (D·n2) (D·n3) = Jm − (((r − D)/2 : ℝ) : ℂ) • stokesJ 0 (2·n1) (2·n2) (2·n3)`.
  - `mirror_eq : stokesJ r (D·n1) (D·n2) (D·n3) = down + across − Jm`.
  - `half_arms_eq : (1/2 : ℂ) • (down + across) = (((r + D)/2 : ℝ) : ℂ) • projN n1 n2 n3`.
  - `mirror_sq_eq` (unit `n`): `mirror * mirror = Jm * Jm`.
  - `mirror_posSemidef` (unit `n`, `0 ≤ D`, `D ≤ r`): the mirror is positive semidefinite.
    Together with `mirror_sq_eq` this says the mirror is the positive square root of `Jm * Jm`;
    say that in the docstring. If Mathlib's uniqueness of the positive square root is at hand,
    add `mirror_eq_abs`; otherwise leave it.
  - `mirror_trace : trace = r`; `Jm` has trace `D`; `departure_eq_trace_diff (P : Place)`:
    with `D = 1 − P.height`, `r = P.axisDist`, `P.departure = r − D`.
  - `mirror_least` (unit `n`, `0 ≤ D ≤ r`): the least value of the mirror's form over unit
    vectors is `(r − D)/2`, which is minus the least value of `Jm`'s form, `(D − r)/2`.
- **E2** `congr_det (T J : Matrix (Fin 2) (Fin 2) ℂ) : (T * J * Tᴴ).det = (normSq T.det : ℂ) * J.det`;
  `hermitian_eq_stokesJ`: every Hermitian `M` equals
  `stokesJ (re (M 0 0 + M 1 1)) (2·re (M 1 0)) (2·im (M 1 0)) (re (M 0 0 − M 1 1))`;
  `step_posSemidef`: if `J` and `C` are positive semidefinite then so is
  `T * C * Tᴴ + K * J * Kᴴ`, for any `T K`.
- **E3** `tangent_inward`: if `J` and `C` are positive semidefinite and `J *ᵥ v = 0`, then
  `0 ≤ re (star v ⬝ᵥ ((T * C * Tᴴ − (K * J + J * Kᴴ)) *ᵥ v))`, for any `T K`.

---

## `FoldClosure.lean`

- **F1** `closure_iff`. `R` a commutative ring, `V W` modules over it (additive groups),
  `P : V →ₗ[R] W` surjective, `L : V →ₗ[R] V`:
  `(∃ Lbar : W →ₗ[R] W, P ∘ₗ L = Lbar ∘ₗ P) ↔ ∀ x, P x = 0 → P (L x) = 0`.
  (For `⇐` no quotient is needed: pick a right inverse `g` of `P` as a function and put
  `Lbar w := P (L (g w))`; additivity and homogeneity hold because `g (w + w') − g w − g w'` and
  `g (c • w) − c • g w` lie in the kernel.) `closure_unique`: such an `Lbar` is unique.
- **F2** `closure_pow`: if `P ∘ₗ L = Lbar ∘ₗ P` then `P ∘ₗ L^k = Lbar^k ∘ₗ P` for every `k : ℕ`.
- **F3** `family_closure_iff`: for a family `U : ι → V →ₗ[R] V`,
  `(∀ t, ∃ Ubar : W →ₗ[R] W, P ∘ₗ U t = Ubar ∘ₗ P) ↔ ∀ t x, P x = 0 → P (U t x) = 0`.
- **F4** `projectable_iff`: for any function `f : V → V` (not linear),
  `(∃ fbar : W → W, ∀ x, P (f x) = fbar (P x)) ↔ ∀ x k, P k = 0 → P (f (x + k)) = P (f x)`.
- **F5** The fold as a sum over fibres. `X Y` finite types with decidable equality, `f : X → Y`:
  `push f (μ : X → ℝ) : Y → ℝ := fun y => ∑ x with f x = y, μ x`.
  `push_total : ∑ y, push f μ y = ∑ x, μ x` (the amount is conserved, for every `μ`; no constant
  enters). `push_add`, `push_smul` (it is linear; give it also as a linear map `pushL`).
  `push_eq_zero_iff : push f δ = 0 ↔ ∀ y, ∑ x with f x = y, δ x = 0`.
  `pushL_surjective` when `f` is surjective.
- **F6** (optional) The column fold: `X = Θ × Wd`, `f = Prod.fst`.
  `push_fst : push Prod.fst ρ θ = ∑ w, ρ (θ, w)`.
  `depth_independent_closes`: if `(Lρ)(θ, w) = ∑ θ', A θ θ' * ρ (θ', w)` then
  `push Prod.fst (L ρ) θ = ∑ θ', A θ θ' * push Prod.fst ρ θ'`.
  `shear_breaks_closure`: on `Fin 2 × Fin 2` with `(Lρ)(θ, w) = if w = 0 then ρ (θ, w) else ρ (1 − θ, w)`
  there is a `δ` with `push Prod.fst δ = 0` and `push Prod.fst (L δ) ≠ 0`
  (`δ (0,0) = 1`, `δ (0,1) = −1`, zero elsewhere), so by F1 no `Lbar` exists.

---

## `LEAN-NOTES.md` (your build record)

On the pattern of `records/runs/20261113-cone-state-space/T3-T6-NOTES.md`: a table
`Lean name | plain statement` for every theorem; anything changed from this brief and why; what
is not done; the build record (host, toolchain, the exact command, start and end times, exit
codes, warning and error counts, the sha256 of each `.lean` file, the number of axiom reports and
that each is within the three standard axioms). Cite **tracker #225** at the top.

End your report to me with one status line: `STATUS tracker #225: …`.
