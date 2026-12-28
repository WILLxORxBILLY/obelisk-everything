# StokesCone and FoldClosure: notes and build record (tracker #225)

Agent-written 2026-11-14 UTC by Claude Code subagent alpha-trion for the worker session on branch `claude/stokes-hermitian-cone-c382c2` (worktree base `c0ac4efc`, not lead). **tracker #225.** Brief: `LEAN-BRIEF.md` in this folder. Both modules are ADDED candidate encodings and adopt nothing. Nothing here gives a meaning to A, to either 45° angle, to departure, to activation, to L3 or to V, and nothing says any matrix here is a state of the theory. No law of motion is chosen. No definition is motivated by Canonicle or any other application.

Files written (and nothing else):

- `theory/proofs/lean/Obelisk/StokesCone.lean`, 1150 lines, sha256 `f462bc82b3f4b5a76482ea7d164913a6e4ec73e2db14a260bc763c5e47a18a4d` as first written and as reviewed; after the review's two docstring corrections, 1153 lines, sha256 `d4e10a4a5a81b49d0d10907d66d4fcd5a1d1def430597f57ab484cbf167a24fb` (see "After the review" at the end)
- `theory/proofs/lean/Obelisk/FoldClosure.lean`, 266 lines, sha256 `173ea348fd4a5bd79dd5b6b3ce86706352106d592bd4f6bd59ebe1dabca25496`
- this file

Both compile standalone against the main checkout's existing build with exit 0, no errors, no warnings, no `sorry`, `admit`, `axiom`, `native_decide` or `unsafe`, and every axiom report within `propext`, `Classical.choice`, `Quot.sound`. `lake` was not run (the brief forbids it). Nothing is committed.

## Pictures first

**The cone gains a third horizontal direction, and its shape on the old slice does not change.** Take the place from the T6 notes: height 0.5, distance 0.8 from the axis, departure 0.3. *Before* (`ConeStateSpace`, real only): the block it asks for is ½[[0.5 + 0.8, 0], [0, 0.5 − 0.8]] = diag(0.65, −0.15), least value −0.15 = −departure/2. *After* (`StokesCone`): the arrow may point in three directions instead of two; the new one is the imaginary part of the off-diagonal entry. Point the arrow of length 0.8 in the new direction, (S1, S2, S3) = (0, 0.8, 0): the matrix is ½[[0.5, −0.8i], [0.8i, 0.5]], and its least value is again −0.15 (`place_isLeast_complex`). The least value sees only the arrow's length, so at a fixed total the allowed arrows fill a round ball, not a disc; on the slice S2 = 0 the matrix and its form are exactly the old block and form (`stokesJ_real_slice`, `stokesQ_real_slice`). The surviving shape on the old slice is the same cone; what is new is the extra direction round it.

**Two different 45° angles.** The pair (1, 0) has arrow (0, 0, 1), straight up the third axis. The pair (cos 45°, sin 45°), the equal real superposition, has arrow (1, 0, 0): it lies at 90° to the third axis, not 45° (`jones_linear`: angle θ between the components becomes 2θ for the arrow). Both, and the circular pair (√2/2, i√2/2) with arrow (0, 1, 0), lie on the slope-one surface r = S0 (`jones_on_cone`, `two_angles`). So "45° between the two components" and "the cone's 45° side" are two different facts.

**The shadow gap.** The equal real superposition ½[[1, 1], [1, 1]] and the half-and-half mixture ½[[1, 0], [0, 1]] both have third component 0, so reading along the third axis gives a fair coin, one bit, for both. The superposition's own entropy is 0 bits (arrow length 1), the mixture's is 1 bit (arrow length 0). The gap between what the reading axis sees and what the matrix itself holds is 1 for the first and 0 for the second (`pure_mixed_example`). In general the gap is zero exactly when the arrow lies along the reading axis and one exactly when the arrow has length one and is at right angles to it (`shadow_gap_zero_iff`, `shadow_gap_one_iff`).

**Folding.** Two columns of two cells; put +1 at (column 0, depth 0) and −1 at (column 0, depth 1). Folding onto the columns (summing down each column) gives 0 and 0. A law that does the same at every depth folds to a law on the columns (`depth_independent_closes`). The shear, which swaps the columns at depth 1 only, sends that distribution to +1 at (0, 0) and −1 at (1, 1), which folds to (1, −1): the fold saw nothing before and something after, so no law on the folded view can predict the shear (`shear_breaks_closure`, `shear_no_closure`). That is F1 in its smallest case: a law closes on a view exactly when it keeps what the view cannot see invisible.

## `Obelisk.StokesCone`

Conventions: `cj` is local notation for `starRingEnd ℂ` (complex conjugation); `rad S1 S2 S3 := Real.sqrt (S1^2 + S2^2 + S3^2)` is the brief's `r`; a unit vector is a pair `u0 u1 : ℂ` with `normSq u0 + normSq u1 = 1`; `inner ℝ s n` is the Euclidean inner product on `EuclideanSpace ℝ (Fin 3)`.

| Lean name | Plain statement |
|---|---|
| `stokesJ`, `rad`, `rad_nonneg`, `rad_sq` | The matrix ½[[S0 + S3, S1 − S2 i], [S1 + S2 i, S0 − S3]]; the arrow length r ≥ 0 with r² = S1² + S2² + S3². |
| `stokesJ_isHermitian`, `stokesJ_trace`, `stokesJ_det` | A2 to A4: Hermitian, trace S0, determinant (S0² − (S1² + S2² + S3²))/4. |
| `stokesQ`, `hopf_sq`, `stokesJ_quad` | A5, A6: with p = conj u0 · u1, a = ‖u0‖² − ‖u1‖², b = 2 re p, c = 2 im p: b² + c² + a² = (‖u0‖² + ‖u1‖²)²; the form u*Ju is (S0 s + S1 b + S2 c + S3 a)/2. |
| `cs3`, `arrow_abs_le` | Cauchy–Schwarz in three real dimensions, and its use on (b, c, a). |
| `stokesQ_ge_hom`, `stokesQ_le_hom` | A7: ((S0 − r)/2)·s ≤ u*Ju ≤ ((S0 + r)/2)·s, s = ‖u0‖² + ‖u1‖². |
| `rad_add_S3_nonneg`, `S12_zero_of` | S3 + r ≥ 0; if S3 + r = 0 then S1 = S2 = 0. |
| `stokesJ_eigen_min`, `stokesJ_eigen_max` | A8: (S0 ∓ r)/2 are eigenvalues with the brief's eigenvectors (and (1, 0), (0, 1) when S3 + r = 0). |
| `stokesQ_smul`, `attain_of_eigen` | The form scales by c² under a real factor c; an eigenvector gives a unit vector at which the form takes the eigenvalue. |
| `stokesQ_isLeast`, `stokesQ_isGreatest` | A8: over unit vectors the least value is (S0 − r)/2 and the greatest (S0 + r)/2. |
| `stokesJ_sq` | A8: J·J = S0·J − ((S0² − r²)/4)·1 (Cayley–Hamilton). |
| `stokesJ_eigenvalue` | A8: every complex eigenvalue (with a non-zero eigenvector) is (S0 + r)/2 or (S0 − r)/2. |
| `stokesJ_posSemidef_iff`, `stokesJ_posDef_iff`, `normSq_sum_pos` | A9: no negative value exactly when r ≤ S0; positive definite exactly when r < S0. |
| `r_eq_zero_iff` | r = 0 exactly when S1 = S2 = S3 = 0. |
| `stokesJ_entries`, `stokesJ_inj`, `stokesJ_axis` | The four numbers are read back from the entries, so `stokesJ` is one to one; stokesJ S0 0 0 0 = (S0/2)·1. |
| `apex_iff` | A10: J = 0 exactly when S0 = 0 and the arrow is zero. |
| `axis_iff` | A10: the arrow is zero exactly when J = (S0/2)·1. |
| `interior_iff` | A10: 0 < r < S0 exactly when J is positive definite and the arrow is not zero. |
| `boundary_iff` | A10: r = S0 > 0 exactly when J has no negative value, zero determinant, and is not zero. |
| `boundary_iff_rankOne` | A10: r = S0 > 0 exactly when J = v v* for some non-zero v. |
| `exterior_iff` | A10: S0 < r exactly when J has a negative value. |
| `regions_real`, `regions_exhaustive` | A10: for S0 ≥ 0 (and r ≥ 0) at least one of the five regions holds, and no two hold together (ten exclusions). |
| `place_isLeast_complex` | A10: with S0 = 1 − height and r the place's axis distance, the least value over unit vectors is −departure/2. |
| `place_outside_least_nonpos` | A10: for a place on or beyond the surface that value is ≤ 0, and < 0 exactly when coneRadius height < axis distance. |
| `stokesJ_real_slice`, `stokesQ_real_slice` | A11: stokesJ t x 0 z is `ConeStateSpace.blockM t z x` with real entries; at real u0, u1 the form is `blockQ t z x u0 u1`. |
| `jonesStokes`, `jones_outer` | B1: the four numbers of a pair (a, b); its outer product with itself is `stokesJ` of them. |
| `jones_on_cone`, `jones_rad` | B1: every pair has S1² + S2² + S3² = S0², so r = S0. |
| `jones_linear` | B2: the pair (cos θ, sin θ) has numbers (1, sin 2θ, 0, cos 2θ). |
| `jones_horizontal`, `sqrt2_half_sq`, `jones_diag`, `jones_circular` | B2: (1, 0) ↦ (1, 0, 0, 1); (√2/2, √2/2) ↦ (1, 1, 0, 0); (√2/2, i√2/2) ↦ (1, 0, 1, 0). |
| `two_angles` | B2: the three arrows have length one (r = S0 = 1); (cos 45°, sin 45°) is the diagonal pair; (cos 0, sin 0) is the horizontal one; the diagonal arrow (1, 0, 0) has zero inner product with (0, 0, 1); every real-angle pair has S2 = 0 while the circular one has S2 = 1. |
| `jones_perp` | B3: (−conj b, conj a) has numbers (S0, −S1, −S2, −S3), and conj a · (−conj b) + conj b · conj a = 0. |
| `h2`, `shadowH`, `log_two_pos'` | C1: binary entropy in bits; H(c) = h2((1 + c)/2). |
| `shadowH_neg`, `shadowH_abs`, `shadowH_zero`, `shadowH_one`, `shadowH_le_one`, `shadowH_nonneg`, `shadowH_eq_one_iff`, `shadowH_eq_zero_iff`, `shadowH_strictAntiOn` | C2: H is even; H(0) = 1, H(1) = 0; H ≤ 1 always; H ≥ 0 for |c| ≤ 1; H = 1 exactly at c = 0; H = 0 exactly at c = ±1; H strictly decreasing on [0, 1]. |
| `shadow_entropy_scalar`, `gap_eq_zero_iff`, `gap_eq_one_iff` | C3: for 0 ≤ m ≤ 1, |c| ≤ m: 0 ≤ H(m) ≤ H(c) ≤ 1; the gap is 0 exactly when |c| = m, and 1 exactly when c = 0 and m = 1. |
| `abs_inner_le`, `abs_inner_eq_iff` | C4: for a unit n, |⟪s, n⟫| ≤ ‖s‖, with equality exactly when s = ⟪s, n⟫·n. |
| `shadow_entropy`, `shadow_gap_zero_iff`, `shadow_gap_one_iff` | C4: 0 ≤ H(‖s‖) ≤ H(⟪s, n⟫) ≤ 1 for ‖s‖ ≤ 1; gap 0 exactly when s lies along n; gap 1 exactly when ‖s‖ = 1 and ⟪s, n⟫ = 0. |
| `pure_mixed_example` | C5: the two matrices above; H(0) = 1 for both readings; own entropies H(1) = 0 and H(0) = 1; gaps 1 and 0. |
| `gap_strictMono_transverse` | C6: for |c| < 1, t ↦ H(c) − H(√(c² + t²)) is strictly increasing on [0, √(1 − c²)]. |
| `gap_at_zero_shadow` | C6 at c = 0: t ↦ 1 − H(t) strictly increasing on [0, 1], zero exactly at t = 0 and one exactly at t = 1 there. |
| `projN`, `trace_mul_projN`, `projN_idem` | D1: projN n = stokesJ 1 n; trace(J·projN n) = (S0 + S·n)/2 for any n; projN n is idempotent for a unit n. |
| `dephase` | D2: for a unit n, P(n) J P(n) + P(−n) J P(−n) = stokesJ S0 (c n), c = S·n. |
| `down_eq`, `across_eq`, `mirror_eq`, `half_arms_eq` | E1: with Jm = stokesJ D (r n): stokesJ r (r n) = Jm + ((r − D)/2)·1; stokesJ D (D n) = Jm − ((r − D)/2)·stokesJ 0 (2n); stokesJ r (D n) = down + across − Jm; ½(down + across) = ((r + D)/2)·projN n. No condition on n. |
| `unit_scale`, `rad_unit_scale` | For a unit n and t ≥ 0, the arrow t·n has length t. |
| `mirror_sq_eq`, `mirror_posSemidef`, `mirror_eq_abs` | E1: for a unit n, mirror·mirror = Jm·Jm; for 0 ≤ D ≤ r the mirror has no negative value; so the mirror is `CFC.abs Jm` (Mathlib's absolute value, by uniqueness of the square root with no negative value). |
| `mirror_trace`, `departure_eq_trace_diff` | E1: traces r and D; with D = 1 − height, r = axis distance, trace(mirror) − trace(Jm) = departure. |
| `mirror_least` | E1: for a unit n and 0 ≤ D ≤ r: least values (r − D)/2 for the mirror and (D − r)/2 for Jm, and the first is minus the second. |
| `congr_det` | E2: det(T J Tᴴ) = ‖det T‖²·det J. |
| `hermitian_eq_stokesJ` | E2: every Hermitian M equals stokesJ (re(M00 + M11)) (2 re M10) (2 im M10) (re(M00 − M11)). |
| `step_posSemidef` | E2: if J and C have no negative value then neither has T C Tᴴ + K J Kᴴ, for any T, K. |
| `tangent_inward` | E3: if J and C have no negative value and J v = 0 then re(v*(T C Tᴴ − (K J + J Kᴴ)) v) ≥ 0, for any T, K. |

## `Obelisk.FoldClosure`

| Lean name | Plain statement |
|---|---|
| `closure_iff` | F1: for a surjective linear P and linear L, some linear Lbar has P ∘ L = Lbar ∘ P exactly when P x = 0 implies P (L x) = 0. Lbar is built from a right inverse of P chosen as a function, as the brief says; no quotient is used. |
| `closure_unique` | F1: such an Lbar is unique. |
| `closure_pow` | F2: then P ∘ Lᵏ = Lbarᵏ ∘ P for every k. |
| `family_closure_iff` | F3: a family closes member by member exactly when every member keeps the kernel. |
| `projectable_iff` | F4: any map f (not necessarily linear) has fbar with P (f x) = fbar (P x) exactly when P k = 0 implies P (f (x + k)) = P (f x). |
| `push`, `pushL`, `pushL_apply` | F5: the fold along f : X → Y, summing over fibres; as a linear map. |
| `push_total` | F5: the total is kept, for every distribution. |
| `push_add`, `push_smul` | F5: the fold is linear. |
| `push_eq_zero_iff` | F5: its kernel is the distributions summing to zero over every fibre. |
| `pushL_surjective` | F5: onto when f is. |
| `push_fst` | F6: folding Θ × Wd onto Θ sums down each column. |
| `depth_independent_closes` | F6: a law (Lρ)(θ, w) = Σθ' A θ θ' ρ(θ', w) folds to Σθ' A θ θ' (fold ρ)(θ'). |
| `shear`, `shearDelta`, `shear_breaks_closure` | F6: on Fin 2 × Fin 2, the shear and the brief's δ: fold δ = 0 and fold (shear δ) ≠ 0. |
| `shearL`, `shear_no_closure` | F6 with F1: the shear as a linear map; no linear Lbar on the fold satisfies fold ∘ shear = Lbar ∘ fold. |

## Changes from the brief, and why

No statement in the brief was false as written; none was weakened. Formulation choices:

1. `r` is the definition `rad S1 S2 S3`, which is by definition `Real.sqrt (S1^2 + S2^2 + S3^2)`; it keeps statements short.
2. `stokesJ_sq` writes the scalar as `(((S0^2 − r^2)/4 : ℝ) : ℂ)` (a real number cast), the same value as the brief's complex scalar.
3. Conjugation is `starRingEnd ℂ` (shown as `cj`), Mathlib's `conj`.
4. `regions_exhaustive` is stated as the disjunction of the five regions together with all ten pairwise exclusions (the brief allowed this form), derived from the general `regions_real`.
5. `place_outside_least_nonpos` is one theorem with two conjuncts: the least value is ≤ 0, and it is < 0 exactly when `coneRadius P.height < P.axisDist`.
6. `two_angles`: "only the diagonal one is the 45° superposition" is encoded as: the diagonal pair equals `(cos 45°, sin 45°)`, the horizontal pair equals `(cos 0, sin 0)`, and the circular pair is not of the form `(cos θ, sin θ)` (every such pair has S2 = 0; the circular one has S2 = 1). "All three satisfy r = S0" is stated as the three arrows (0, 0, 1), (1, 0, 0), (0, 1, 0), read off by `jones_horizontal`, `jones_diag`, `jones_circular`, having length 1 = S0. The inner product statement is the literal `1·0 + 0·0 + 0·1 = 0`.
7. C5 states the "own entropies" as `shadowH (rad 1 0 0)` and `shadowH (rad 0 0 0)`, tying them to the arrows' lengths 1 and 0.
8. C6 `gap_at_zero_shadow` states the zero and one cases for `t ∈ [0, 1]`.
9. E1 is stated with explicit `stokesJ` terms rather than new definitions of the arms; `mirror_trace` is a conjunction (mirror, then Jm); `departure_eq_trace_diff` is the complex equation trace(mirror) − trace(Jm) = departure for any n; `mirror_least` is a conjunction of both least values and the relation between them.
10. `mirror_eq_abs` (wanted if at hand) is proved, with Mathlib's `CFC.abs` under `open scoped MatrixOrder`.
11. F5 writes the fibre sum as `∑ x ∈ univ.filter (fun x => f x = y), μ x` (what `∑ x with f x = y` unfolds to). `DecidableEq X` is assumed only for `pushL_surjective`, `Fintype Y` only where a sum over `Y` appears.
12. F6 adds a named `shear`, `shearDelta`, the linear map `shearL` and `shear_no_closure` (the brief's "so by F1 no Lbar exists", proved directly from the kernel direction of F1).

Helper theorems not in the brief: `rad_nonneg`, `rad_sq`, `cs3`, `arrow_abs_le`, `rad_add_S3_nonneg`, `S12_zero_of`, `stokesQ_smul`, `attain_of_eigen`, `normSq_sum_pos`, `stokesJ_entries`, `stokesJ_inj`, `stokesJ_axis`, `regions_real`, `jones_rad`, `sqrt2_half_sq`, `log_two_pos'`, `unit_scale`, `rad_unit_scale`, `pushL_apply`.

## Not done

- Everything in the brief's priority list (A, C, B, E1, D1, F1 to F5, E2, E3, D2, F6) is done, including the optional D2 and F6 and the wanted `stokesJ_sq`, `stokesJ_eigenvalue` and `mirror_eq_abs`.
- `lake build` not run (forbidden by the brief); no `check/*Axioms.lean` file and no `reproduce.sh` step added (the brief forbids editing `check/` and the build root). If these modules are later admitted to the build, both need adding.
- No environment scan of every constant in the namespaces (the in-file `#print axioms` covers every theorem; definitions carry no proofs beyond those in `shearL` and `pushL`, whose fields are used by `shear_no_closure` and `pushL_surjective`).
- No independent review (starscream) yet.
- Not established, by design: any reading of these objects in the theory (see each file's header), and the size of the predictive leak when a law does not keep the kernel (only non-zero, in one example).

## Kept apart

- **Approved by Will:** the cone, the apex as A, `Place.departure` (Geometry.lean, approved encoding, not ratified). Nothing new is approved.
- **Research consequence:** the theorems above, under the brief's encodings.
- **Carriers:** unchanged. No edit to `CURRENT-POSITION.md`, `RULES.md`, `CLAIMS.jsonl`, `APPROVALS.jsonl`, any existing Lean module, `Obelisk.lean`, `lakefile.toml`, the claim map or `check/`.
- **Lean verifies:** the statements as written, compiled standalone with plain `lean` (not by `lake build`).
- **Flag:** with S0 = 1 − height the apex (height 1, on the axis) is the zero matrix (`apex_iff`); in `ConeStateSpace` the apex is the state with all weight on "neither", whose is/isn't block is zero. The two agree; neither is a reading of A.

## Known law (not opened; for skyfire)

Two by two Hermitian matrices as total plus Pauli arrow (Stokes parameters, Poincaré or Bloch sphere); the map (a, b) ↦ arrow is the Hopf map (A5, B1); r ≤ S0 is, as a shape, the cone that in four real dimensions goes by the name forward light cone; it is used here only as the cone of matrices with no negative value, and nothing about space or time is claimed; binary entropy of a measured qubit against its von Neumann entropy (C); dephasing along an axis (D2); positivity-preserving steps of the form T C Tᴴ + K J Kᴴ and the inward-pointing condition at the boundary (E2, E3) are the standard shape of completely positive maps and of Lindblad generators; F1 to F4 are the factor-through-a-quotient lemma, and for Markov chains lumpability (Kemeny and Snell). No source was opened for this work.

## Build record

- Host macOS arm64. Toolchain `leanprover/lean4:v4.34.0` (Lean 4.34.0, arm64-apple-darwin24.6.0, commit `293d5d0c0c3f3dded4688b3ccd6a33939ac5102b`), from `~/.elan`. Mathlib `5ed2965256430c3649e86755f9576b54eca72435` (main checkout's `lake-manifest.json`). Nothing installed or downloaded.
- Worktree commit `c0ac4efca0fe1a5b910dd82db230830c0990d81a`; both modules untracked, not committed. `Geometry.lean` is byte-identical to the main checkout's (the script checks this) and its prebuilt `.olean` was copied into the scratch directory; `ConeStateSpace.lean` was compiled into the scratch directory by the script.
- Final command, from a clean scratch directory (it did not exist before the run), in the worktree root:

      sh records/runs/20261114-stokes-fold-breakthrough/leanc.sh /private/tmp/claude-501/-Users-will-Developer-obelisk--claude-worktrees-stokes-hermitian-cone-c382c2/fa4dbc12-50bb-4a1c-addf-69a05a54b4f2/scratchpad/sc225-final StokesCone FoldClosure

- Ran 2026-11-14 16:54:30Z to 16:54:51Z (all three compiles, including `ConeStateSpace`); script exit 0.
- Verdict lines printed by the script:

      leanc: ConeStateSpace: exit 0, errors 0, warnings 0, axiom reports 35, non-standard axiom reports 0, sorry/admit/native_decide words in source 0
      leanc: StokesCone: exit 0, errors 0, warnings 0, axiom reports 90, non-standard axiom reports 0, sorry/admit/native_decide words in source 0
      leanc: FoldClosure: exit 0, errors 0, warnings 0, axiom reports 15, non-standard axiom reports 0, sorry/admit/native_decide words in source 0

- Job counts: not applicable (single-file `lean`, no Lake jobs).
- Axiom reports: `StokesCone` 90 lines, all `[propext, Classical.choice, Quot.sound]`. `FoldClosure` 15 lines: 13 `[propext, Classical.choice, Quot.sound]`, 2 `[propext, Quot.sound]` (`closure_unique`, `closure_pow`). No `sorryAx`, no other axiom.
- Log SHA-256 (logs in the scratchpad, not kept): `StokesCone.log` `79e7b80b433b0f5e579c3b6be49291391f5b3fe68b38207cd72ded8f084bbc62`; `FoldClosure.log` `84e6099cba58b11084ff192494baec46e55334f7dffe89fb089d662fc9b33937`. Each log is exactly its axiom lines (no other output).
- To check: run the command above with any fresh scratch directory and compare the three verdict lines; `grep -n "sorry\|admit\|native_decide\|^axiom\|unsafe"` on both files returns nothing.

## After the review (owning session, 2026-11-14; tracker #225)

Agent-written by the worker session that owns tracker #225, after starscream's review (`review.md`, findings 14 and 15).

- **Two docstrings corrected in `StokesCone.lean`, comments only.** `mirror_posSemidef` said that uniqueness of the square root "is not proved here"; it is, by `mirror_eq_abs`, and the docstring now says so. `two_angles` now says that its inner-product clause is plain arithmetic on (1, 0, 0) and (0, 0, 1), and that the 90° statement rests on it together with `jones_diag`. No statement and no proof changed. The file is now 1153 lines, sha256 `d4e10a4a5a81b49d0d10907d66d4fcd5a1d1def430597f57ab484cbf167a24fb`. `FoldClosure.lean` is unchanged (sha256 `173ea348fd4a5bd79dd5b6b3ce86706352106d592bd4f6bd59ebe1dabca25496`).
- **Axiom report files.** `theory/proofs/lean/check/StokesConeAxioms.lean` (97 names) and `FoldClosureAxioms.lean` (20 names) were written by the owning session, not by the specialist: every definition and theorem the sources declare, read off the sources with `check_proofs.py`'s own declaration pattern. This is not an environment scan (tracker #203's reports were), so proof auxiliaries and equation lemmas are not listed; `#print axioms` on a theorem covers its auxiliaries, and the reviewer found that this meets `check_proofs.py`'s rule.
- **Registration** as out-of-root candidates, on tracker #203's pattern: two lines in each of the two lists of `.github/scripts/check_proofs.py`, entries in the three blocks of `theory/proofs/claim-map.json`, and eight lines in `theory/proofs/reproduce.sh`. `check_proofs.py` passes.
- **Recompiled after the docstring change**, from a clean scratch folder, with `sh leanc.sh <scratch>` (plain `lean`, never `lake`), 2026-11-14 17:55:09Z to 17:58:46Z, script exit 0:

      leanc: ConeStateSpace: exit 0, errors 0, warnings 0, axiom reports 35, non-standard axiom reports 0, sorry/admit/native_decide words in source 0
      leanc: StokesCone: exit 0, errors 0, warnings 0, axiom reports 90, non-standard axiom reports 0, sorry/admit/native_decide words in source 0
      leanc: StokesConeAxioms: exit 0, axiom reports 97 of 97 asked, sorryAx or compiler-trust reports 0, axioms other than the three standard ones: none
      leanc: FoldClosure: exit 0, errors 0, warnings 0, axiom reports 15, non-standard axiom reports 0, sorry/admit/native_decide words in source 0
      leanc: FoldClosureAxioms: exit 0, axiom reports 20 of 20 asked, sorryAx or compiler-trust reports 0, axioms other than the three standard ones: none

  Log sha256: `StokesCone.log` `79e7b80b433b0f5e579c3b6be49291391f5b3fe68b38207cd72ded8f084bbc62`, `FoldClosure.log` `84e6099cba58b11084ff192494baec46e55334f7dffe89fb089d662fc9b33937`, `StokesConeAxioms.log` `ea2ba2edf008b87ebf48a307c4155513e426f33b4bd344748cea9d4cec709a7e`, `FoldClosureAxioms.log` `a66fb1d1ebc3051625b47e08a8b4dc2b25c244ea5ef2782ba10b5120932e4bd0`. The logs are in the session scratchpad, which is not kept.
- **Still not done:** `lake build` and `reproduce.sh` (no Lake build in this worktree; the main checkout's is not to be written). By the standing rule a proof counts as done after `lake build`; until then: compiled standalone.

## The continuation: `FoldBridge.lean` (owning session, 2026-11-14; tracker #225)

Agent-written by the worker session that owns tracker #225. This module was written and compiled in the session itself, with no Lean specialist: the second mission allowed one investigator and one refuter.

- **File:** `theory/proofs/lean/Obelisk/FoldBridge.lean`, 308 lines, sha256 `27df04cdfaf119ef64d7164ce50238dfea3b877b085004ad54e59a05eb3ce380`. 15 theorems, 7 definitions (`blochDiag`, `transposeAvg`, `TwoPositive`, `E00`, `E01`, `E10`, `E11`). It imports `Mathlib`, `Obelisk.StokesCone` (for `stokesJ`) and `Obelisk.FoldClosure` (for `push`); it changes neither.
- **What it proves:** `no_coherence` (with `row_zero_of_diag_zero`), `reading_factors_iff`, `blochDiag_stokesJ`, `transposeAvg_eq`, `transposeAvg_stokesJ`, `transposeAvg_idem`, `transposeAvg_trace`, `transposeAvg_posSemidef`, `omega_form`, `omega_posSemidef`, `image_form`, `blochDiag_bounds`, `blur_bound`, `transposeAvg_not_twoPositive`. The plain-word statements are in the module's header and in theorems 2, 4 and 6 of `FOLD-INFORMATION-MAP.md`.
- **What it does not prove:** the converse of `blochDiag_bounds`; the classification of the idempotent positive maps; anything continuous. "Two-positive" is defined in the file (a map applied to each block of a two by two block matrix); that two-positivity is the whole of complete positivity for two by two matrices is Choi's theorem and is not proved.
- **Mathlib lemmas relied on by name** (found by reading the main checkout's Mathlib sources, read only): `Matrix.PosSemidef.submatrix`, `.det_nonneg`, `.transpose`, `.add`, `.smul`, `Matrix.posSemidef_iff_dotProduct_mulVec`, `Matrix.IsHermitian.apply`, `Finset.sum_fiberwise`.
- **Compiled** with `sh leanc.sh <scratch> StokesCone FoldClosure` and then `sh leanc.sh <scratch> FoldBridge` (plain `lean`, never `lake`; the same scratch folder, so that the two imported modules' compiled files are found). Last run 2026-11-14 20:25Z, script exit 0:

      leanc: FoldBridge: exit 0, errors 0, warnings 0, axiom reports 15, non-standard axiom reports 0, sorry/admit/native_decide words in source 0
      leanc: FoldBridgeAxioms: exit 0, axiom reports 22 of 22 asked, sorryAx or compiler-trust reports 0, axioms other than the three standard ones: none

  All 15 axiom lines are `[propext, Classical.choice, Quot.sound]`. Log sha256 (logs in the scratchpad, not kept): `FoldBridge.log` `2bbc098c5db468d94e55b16f08f59d647564b00d0c89b4fae95d63c495c0b4eb`, `FoldBridgeAxioms.log` `3c53cd80129b838d34de8372e467f092f4eba9f13e61d8133ae372ae74a88f23`.
- **How it got there.** First compile: two errors (a rewrite under a function application in `reading_factors_iff`; squares of casts left unsimplified in `image_form`) and six unused-argument warnings. Second: no errors, one style warning. Third: clean.
- **Axiom report file** `theory/proofs/lean/check/FoldBridgeAxioms.lean` (22 names, sha256 `9eb6b4ff688bed93dd37522404800ba9dbbc7cb486748ad38ffdfcbe33fc4e17`), generated from the source with `check_proofs.py`'s own `qualified_declarations`.
- **Registration**, appended next to the two earlier modules of this tracker: the module's name in the two lists of `.github/scripts/check_proofs.py`; entries in the three blocks of `theory/proofs/claim-map.json`; four lines in `theory/proofs/reproduce.sh`. `check_proofs.py` passes with the files staged.
- **Still not done:** `lake build` and `reproduce.sh`. Until then: compiled standalone.

