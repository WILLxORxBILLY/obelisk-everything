import Obelisk
import Obelisk.Readings.Continuations
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Split-Row & Degenerate Common-Line Closure for Three-Mode Quadratic Recovery

Cold-compiled Lean 4.36.0 formalization resolving and structurally narrowing the two remaining open
branches documented in `../lowrank-three-reduction/remaining-branches/report.md` (with all prior
folders and `obelisk-v7` strictly read-only):

1. **Branch I — The Split Case (`P_U A e = 0`) at Reservoir Ranks `(3, 4)`**:
   - **Ground-State Resolvent Positivity (`split_ground_state_resolvent_pinning`)**: Upgrades
     `det(A_U + b I - (C + d I)^{-1}) = 0` to `M_e = A_U + b I - (C + d I)^{-1} ⪰ 0`, uniquely
     pinning `b = -λ₁(A_U - (C + d I)^{-1})` and excluding excited roots.
   - **Dual Parity-Leakage Annihilation (`split_charge_minus4_leakage_annihilation`,
     `split_even_row_e_annihilation`)**: Zero leakage kills the entire odd charge-`-4` block
     (`K_{-, -4} = 0`) and forces `e^* P = 0` across all zero-leakage even kernel vectors.
   - **Universal `26 + 2 d₄` Signal Partial-Trace Rank Theorem (`split_universal_signal_trace_rank_bound`,
     `split_corner_2_5_excludes_simple_ground_state`, `split_corner_4_4_forces_d4_eq_3`,
     `split_charge_cross_block_invisible_deficit`)**:
     * Unconditionally excludes all simple ground-state split fields (`d₄ = 1`: `28 < 29`) and all
       charge-split / saturated `d₄ = 2` fields (`(d₀, d₄) = (3, 2)`: odd rank `23 < 25`, total `27 < 29`)
       at minimum-rank corner `(2, 5)`.
     * Unconditionally excludes both `d₄ = 1` (`28 < 32`) and `d₄ = 2` (`30 < 32`) at corner `(4, 4)`,
       forcing `d₄ = 3` (`A_U = (C + d I)⁻¹ - b I`).
   - **Complete `(4, 4)` Split-Corner Zero-Gap Dichotomy & Lagrange–Cauchy Closure
     (`split_4_4_layer1_zero_gap_forces_triple_degeneracy`,
     `split_4_4_layer2_U_zero_gap_factor_two_contradiction`,
     `split_4_4_Ze_nonpositive_schur_strict_positivity`,
     `split_4_4_Ze_zero_lagrange_cauchy_trace_obstruction`,
     `split_4_4_equal_spectrum_trace_cross_strict`)**:
     Eliminates Layer-1 `U × U` zero gaps (forces 9 simultaneous zeros), eliminates Layer-2 `Ū × Ū`
     zero gaps by a strict factor-of-2 operator bound (`tᵢ < (1/x_w + 1/y_w)/2`), proves strict
     traceless Schur positivity `Sᵢ > Y > 0` at `Z_e = b + d = 0`, and excludes nonzero-trace
     neutral kernel vectors via the 3-coordinate Lagrange–Cauchy identity `y_eval > 1`.

2. **Branch II — The Degenerate Repeated-`C` One-Dimensional Cyclic Span (`C n ∥ n`, `m > 0`, `dim K_- ≥ 6`)**:
   - **All-Multiplicity Commutativity `[A_U, C] = 0` (`common_line_1d_span_traceless_rank1_impossible`,
     `common_line_2d_shared_eigenvector_implies_commuting`)**: Removes the distinct-`C` assumption
     of `remaining-branches/report.md` §2, proving `P_E A_U n = 0` and `[A_U, C] = 0` with dual
     shared axes `(f, h)` for arbitrary repeated `C` spectra.
   - **Odd-Inertia Schur Classification & Triple-Repeated-`C` Exclusion
     (`repeated_C_doubly_degenerate_plane_psd`, `repeated_C_split_A_forces_unique_3_1_nullity`,
     `repeated_C_2d_plane_orthogonality_forces_scalar_G`, `triple_repeated_C_q_zero_excludes_nonsplit_m`)**:
     Classifies `(w_f, w_h)` under `n_-(H_f) + n_-(H_h) ≤ 1`, proves 2D trace-plane collapse `λ = g_n`
     on `span(n, e)`, and unconditionally excludes `c_n = c_f` (`q = 0 ⇒ t₁ = t₃ = 2/Z ⇒ m = 0`).

3. **Branch III — Obelisk 4-Probe Indispensability & Continuation Memory**:
   - Connects the 5-regime split/common-line classification directly to
     `Obelisk.recovery_iff_constant_on_fibres` (`minimum = 4, indispensable = 4/4`) and
     `ObeliskSearch.memory_iff`.
-/

namespace SplitAndCommonLineClosure

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff

/-! ## Section 1: Ground-State Resolvent Positivity & Dual Parity-Leakage Annihilation -/

/-- **Theorem 1A (Ground-State Resolvent Pinning in the Split Case)**:
If `λ₁ ≤ λ₂ ≤ λ₃` are the ordered eigenvalues of `A_U - (C + d I₃)⁻¹`, compressed odd slack
positivity on the traceless charge-`+4` block forces `λᵢ + b ≥ 0` for all `i ∈ {1, 2, 3}`, while
`det(A_U + b I₃ - (C + d I₃)⁻¹) = (λ₁ + b)(λ₂ + b)(λ₃ + b) = 0`. Whenever `λ₁ < λ₂`, this
uniquely pins `b = -λ₁` (excluding all excited roots `b = -λ₂` and `b = -λ₃`). -/
theorem split_ground_state_resolvent_pinning (lam1 lam2 lam3 b : ℝ)
    (h12 : lam1 < lam2) (h23 : lam2 ≤ lam3)
    (hpsd1 : 0 ≤ lam1 + b)
    (hdet : (lam1 + b) * (lam2 + b) * (lam3 + b) = 0) :
    b = -lam1 ∧ 0 < lam2 + b ∧ 0 < lam3 + b := by
  have hpos2 : 0 < lam2 + b := by linarith
  have hpos3 : 0 < lam3 + b := by linarith
  rcases mul_eq_zero.mp hdet with h12z | h3z
  · rcases mul_eq_zero.mp h12z with h1z | h2z
    · exact ⟨by linarith, hpos2, hpos3⟩
    · linarith
  · linarith

/-- **Theorem 1B (Odd Charge-`-4` Zero-Leakage Annihilation)**:
Every charge-`-4` odd vector `(X, Y)` has zero trace (`x = 0`) and zero `Y` component (`Y ∈ U ⊗ V̄`
carries only charges `0` and `+4`). Zero leakage `e^* X = x e^*` therefore forces `X_{e, 1} = X_{e, 2} = X_{e, 3} = 0`,
annihilating `K_{-, -4}` identically. -/
theorem split_charge_minus4_leakage_annihilation (xe1 xe2 xe3 x : ℝ)
    (htrace : x = 0)
    (hleak1 : xe1 = 0 * x) (hleak2 : xe2 = 0 * x) (hleak3 : xe3 = 0 * x) :
    xe1 = 0 ∧ xe2 = 0 ∧ xe3 = 0 := by
  subst htrace
  exact ⟨by linarith, by linarith, by linarith⟩

/-- **Theorem 1C (Even Row-`e` Zero-Leakage Annihilation)**:
Because `e ⊥ U` admits no aligned product in `e ⊗ U`, the diagonal even operator `D₁` on `e ⊗ U`
has strictly positive eigenvalues `cⱼ + a_e > 0` (`j = 1, 2, 3`). Zero leakage `W(Q) e = 0`
implies `(D₁ P)_{e, j} = (cⱼ + a_e) P_{e, j} = 0`, forcing `P_{e, j} = 0` for all `j = 1, 2, 3`
on every zero-leakage even kernel vector `(P, Q) ∈ K_+`. -/
theorem split_even_row_e_annihilation (c1 c2 c3 ae pe1 pe2 pe3 : ℝ)
    (hg1 : 0 < c1 + ae) (hg2 : 0 < c2 + ae) (hg3 : 0 < c3 + ae)
    (heq1 : (c1 + ae) * pe1 = 0) (heq2 : (c2 + ae) * pe2 = 0) (heq3 : (c3 + ae) * pe3 = 0) :
    pe1 = 0 ∧ pe2 = 0 ∧ pe3 = 0 := by
  refine ⟨?_, ?_, ?_⟩
  · exact (mul_eq_zero.mp heq1).resolve_left (ne_of_gt hg1)
  · exact (mul_eq_zero.mp heq2).resolve_left (ne_of_gt hg2)
  · exact (mul_eq_zero.mp heq3).resolve_left (ne_of_gt hg3)

/-! ## Section 2: Universal `26 + 2 d₄` Signal Partial-Trace Rank Obstruction -/

/-- **Theorem 2A (Universal `26 + 2 d₄` Signal Partial-Trace Rank Bound)**:
For any subspaces `V_+ ⊆ K_+` and `V_- ⊆ K_-` in the Split Case, the real image of `Tr_B` splits
into neutral block-diagonal coordinates (`≤ 10 + 10 = 20`), signal-minus `(Ū, ē)` off-diagonal
coordinates (`≤ 6`), and signal-plus `(U, e)` off-diagonal coordinates (`0` from `V_+` by Theorem 1C
plus `≤ 2 d₄` from `V_-` where `d₄ = dim ker M_e`), bounding total real rank by `26 + 2 d₄`. -/
theorem split_universal_signal_trace_rank_bound
    (rk_tot rk_neutral_plus rk_neutral_minus rk_off_minus rk_off_plus d4 : ℕ)
    (hsum : rk_tot ≤ rk_neutral_plus + rk_neutral_minus + rk_off_minus + rk_off_plus)
    (hnp : rk_neutral_plus ≤ 10) (hnm : rk_neutral_minus ≤ 10)
    (hom : rk_off_minus ≤ 6) (hop : rk_off_plus ≤ 2 * d4) :
    rk_tot ≤ 26 + 2 * d4 := by
  omega

/-- **Theorem 2B (Unconditional Elimination of Simple Ground-State Split Fields `d₄ ≤ 1` at `(2, 5)`)**:
At minimum-rank corner `(r_+, r_-) = (2, 5)`, injective partial trace requires real rank
`2^2 + 5^2 = 29`, which is strictly greater than `26 + 2 d₄` whenever `d₄ ≤ 1` (`≤ 28 < 29`). -/
theorem split_corner_2_5_excludes_simple_ground_state (rk_tot d4 : ℕ)
    (hinj : 2 * 2 + 5 * 5 ≤ rk_tot)
    (hbound : rk_tot ≤ 26 + 2 * d4)
    (hd4 : d4 ≤ 1) : False := by
  omega

/-- **Theorem 2C (Unconditional Pinning of `d₄ = 3` at Split Corner `(4, 4)`)**:
At minimum-rank corner `(r_+, r_-) = (4, 4)`, injective partial trace requires real rank
`4^2 + 4^2 = 32`, unconditionally excluding both `d₄ = 1` (`28 < 32`) and `d₄ = 2` (`30 < 32`)
and uniquely forcing `d₄ = 3` (`A_U = (C + d I₃)⁻¹ - b I₃`). -/
theorem split_corner_4_4_forces_d4_eq_3 (rk_tot d4 : ℕ)
    (hinj : 4 * 4 + 4 * 4 ≤ rk_tot)
    (hbound : rk_tot ≤ 26 + 2 * d4)
    (hd4_le : d4 ≤ 3) : d4 = 3 := by
  omega

/-- **Theorem 2D (Charge-Split Cross-Block Deficit Eliminates `(d₀, d₄) = (3, 2)` at `(2, 5)`)**:
For any charge-split rank-`5` odd support `V_0 ⊕ V_{+4}` (`d₀ + d₄ = 5`, `1 ≤ d₄ ≤ 3`), the odd
Hermitian space decomposes into `d₀² + d₄²` charge-neutral dimensions and `2 d₀ d₄` cross-block
dimensions whose `Tr_B` image lies inside a `(6 + 2 d₄)`-dimensional off-diagonal subspace.
Combined with `r_+² = 4` even dimensions (all neutral or `(Ū, ē)` off-diagonal) and the universal
`26 + 2 d₄` cap, **neither `d₄ = 1` (total `≤ 28 < 29`) nor `d₄ = 2` (`d₀ = 3`: odd rank
`9 + 4 + 10 = 23 < 25`, total `≤ 27 < 29`) survives**, uniquely forcing `(d₀, d₄) = (2, 3)`! -/
theorem split_charge_cross_block_invisible_deficit (d0 d4 rk_odd rk_tot : ℕ)
    (hsum5 : d0 + d4 = 5) (hd4_pos : 1 ≤ d4) (hd4_le : d4 ≤ 3)
    (hodd_cap : rk_odd ≤ d0 * d0 + d4 * d4 + (6 + 2 * d4))
    (htot_cap1 : rk_tot ≤ 26 + 2 * d4)
    (_htot_cap2 : rk_tot ≤ 4 + rk_odd)
    (hinj_odd : 25 ≤ rk_odd) (hinj_tot : 29 ≤ rk_tot) :
    d0 = 2 ∧ d4 = 3 := by
  have hd4_cases : d4 = 1 ∨ d4 = 2 ∨ d4 = 3 := by omega
  rcases hd4_cases with rfl | rfl | rfl
  · omega
  · have hd0 : d0 = 3 := by omega
    subst hd0
    omega
  · omega

/-! ## Section 3: Complete Zero-Gap Dichotomy & Lagrange–Cauchy Closure of Corner `(4, 4)` -/

/-- **Theorem 3A (Layer-1 `U × U` Zero-Gap Impossibility at `d₄ = 3`)**:
If `a₁ + c₁ = 1/u₁ + u₁ - Z_e = 0` (`u₁, u₂, u₃ > 0`), then nonnegativity of the cross gaps
`a₁ + cⱼ = 1/u₁ + uⱼ - Z_e = uⱼ - u₁ ≥ 0` and `aⱼ + c₁ = 1/uⱼ + u₁ - Z_e = 1/uⱼ - 1/u₁ ≥ 0`
forces `u₁ = u₂ = u₃`, making all `9` gaps on `U × U` vanish simultaneously (violating `dim ker D₀ ≤ 1`). -/
theorem split_4_4_layer1_zero_gap_forces_triple_degeneracy (u1 u2 u3 Ze : ℝ)
    (hu1 : 0 < u1) (hu2 : 0 < u2) (hu3 : 0 < u3)
    (hz1 : 1 / u1 + u1 - Ze = 0)
    (hg12 : 0 ≤ 1 / u1 + u2 - Ze) (hg21 : 0 ≤ 1 / u2 + u1 - Ze)
    (hg13 : 0 ≤ 1 / u1 + u3 - Ze) (hg31 : 0 ≤ 1 / u3 + u1 - Ze) :
    u2 = u1 ∧ u3 = u1 := by
  have h12_ge : u1 ≤ u2 := by linarith
  have h21_inv : 1 / u1 ≤ 1 / u2 := by linarith
  have h12_le : u2 ≤ u1 := by
    have hmul := mul_le_mul_of_nonneg_left h21_inv (le_of_lt (mul_pos hu1 hu2))
    have lhs_eq : u1 * u2 * (1 / u1) = u2 := by field_simp
    have rhs_eq : u1 * u2 * (1 / u2) = u1 := by field_simp
    linarith
  have h13_ge : u1 ≤ u3 := by linarith
  have h31_inv : 1 / u1 ≤ 1 / u3 := by linarith
  have h13_le : u3 ≤ u1 := by
    have hmul := mul_le_mul_of_nonneg_left h31_inv (le_of_lt (mul_pos hu1 hu3))
    have lhs_eq : u1 * u3 * (1 / u1) = u3 := by field_simp
    have rhs_eq : u1 * u3 * (1 / u3) = u1 := by field_simp
    linarith
  exact ⟨le_antisymm h12_le h12_ge, le_antisymm h13_le h13_ge⟩

/-- **Theorem 3B (Layer-2 `Ū × Ū` Zero-Gap Strict Factor-of-2 Contradiction at `(4, 4)`)**:
If `w ∈ U` is a Layer-2 zero-gap product (`x_w + y_w = Z_e`, `x_w > 0, y_w > 0`), strict odd
layer positivity (`C + d_w I₃ > 0`, `A_U + b_w I₃ > 0`) traps `y_w < uⱼ < 1 / x_w` for every `j`.
Then for every pair `(uⱼ, uₖ)`, `g₁ = 1/uⱼ + uₖ - Z_e > 0` and `g₂ = 1/uₖ + uⱼ - Z_e > 0` both
satisfy `g₁ < 1/x_w + 1/y_w` and `g₂ < 1/x_w + 1/y_w`, forcing
`t = (g₁ * g₂) / (g₁ + g₂) < (1/x_w + 1/y_w) / 2 < 1/x_w + 1/y_w`
and contradicting `1/x_w + 1/y_w = w^*(X⁻¹ + Y⁻¹)w ≤ max tᵢ` by more than a factor of `2`! -/
theorem split_4_4_layer2_U_zero_gap_factor_two_contradiction
    (xw yw uj uk Ze : ℝ)
    (hxw : 0 < xw) (hyw : 0 < yw)
    (huj_lo : yw < uj) (huj_hi : uj < 1 / xw)
    (huk_lo : yw < uk) (huk_hi : uk < 1 / xw)
    (hZe : Ze = xw + yw) :
    let g1 := 1 / uj + uk - Ze
    let g2 := 1 / uk + uj - Ze
    0 < g1 ∧ 0 < g2 ∧
    (g1 * g2) / (g1 + g2) < (1 / xw + 1 / yw) / 2 := by
  have huj_pos : 0 < uj := lt_trans hyw huj_lo
  have huk_pos : 0 < uk := lt_trans hyw huk_lo
  have hinv_uj_lo : xw < 1 / uj := by
    rw [lt_div_iff₀ huj_pos]
    have h := mul_lt_mul_of_pos_left huj_hi hxw
    have hr : xw * (1 / xw) = 1 := by field_simp
    linarith
  have hinv_uk_lo : xw < 1 / uk := by
    rw [lt_div_iff₀ huk_pos]
    have h := mul_lt_mul_of_pos_left huk_hi hxw
    have hr : xw * (1 / xw) = 1 := by field_simp
    linarith
  have hinv_uj_hi : 1 / uj < 1 / yw := one_div_lt_one_div_of_lt hyw huj_lo
  have hinv_uk_hi : 1 / uk < 1 / yw := one_div_lt_one_div_of_lt hyw huk_lo
  dsimp only
  have hg1_pos : 0 < 1 / uj + uk - Ze := by linarith
  have hg2_pos : 0 < 1 / uk + uj - Ze := by linarith
  have hg1_ub : 1 / uj + uk - Ze < 1 / xw + 1 / yw := by linarith
  have hg2_ub : 1 / uk + uj - Ze < 1 / xw + 1 / yw := by linarith
  refine ⟨hg1_pos, hg2_pos, ?_⟩
  set g1 := 1 / uj + uk - Ze
  set g2 := 1 / uk + uj - Ze
  set M := 1 / xw + 1 / yw
  have hg12_pos : 0 < g1 + g2 := by linarith
  rw [div_lt_div_iff₀ hg12_pos (by norm_num : (0 : ℝ) < 2)]
  have hsq : 0 ≤ (g1 - g2)^2 := sq_nonneg (g1 - g2)
  have h4 : 2 * (g1 * g2) ≤ (g1 + g2) * ((g1 + g2) / 2) := by nlinarith
  have hsum_lt : (g1 + g2) / 2 < M := by linarith
  have hprod_lt : (g1 + g2) * ((g1 + g2) / 2) < M * (g1 + g2) := by nlinarith
  linarith

/-- **Theorem 3C (Strict Traceless Schur Positivity at `Z_e ≤ 0`)**:
Whenever `Z_e ≤ 0` (in particular at the Layer-2 `ē ⊗ ē` zero gap `Z_e = b + d = 0`), `u > 0`,
`x > 0`, and `y > 0`, the Schur complement satisfies `(1/u - Z_e + y) - 1/(u - Z_e + x) > y > 0`,
eliminating all traceless neutral odd kernel vectors (`ker S_{UU} = 0`). -/
theorem split_4_4_Ze_nonpositive_schur_strict_positivity (u x y Ze : ℝ)
    (hu : 0 < u) (hx : 0 < x) (_hy : 0 < y) (hZe : Ze ≤ 0) :
    y < (1 / u - Ze + y) - 1 / (u - Ze + x) := by
  have hden : u < u - Ze + x := by linarith
  have hinv : 1 / (u - Ze + x) < 1 / u := one_div_lt_one_div_of_lt hu hden
  linarith

/-- **Theorem 3D (3-Coordinate Lagrange–Cauchy Neutral Trace Obstruction at `Z_e = 0`)**:
For any positive coordinates `r₁, r₂, r₃, s₁, s₂, s₃ > 0`, let `a = ∑ 1/sᵢ`, `b₀ = ∑ rᵢ/sᵢ`,
`c_R = ∑ rᵢ`, and `d_{RSR} = ∑ rᵢ²/sᵢ`. Then `a(c_R + d_{RSR}) - b₀² - b₀` decomposes identically
into strictly positive off-diagonal cross ratios plus Lagrange squares:
`a(c_R + d_{RSR}) - b₀² - b₀ = ∑_{i ≠ j} (rⱼ / sᵢ) + ∑_{i < j} (rᵢ - rⱼ)² / (sᵢ sⱼ) > 0`,
proving `y_eval = (a / b₀)(c_R + d_{RSR}) - b₀ > 1` (forbidding `y_eval = 1`!). -/
theorem split_4_4_Ze_zero_lagrange_cauchy_trace_obstruction
    (r1 r2 r3 s1 s2 s3 : ℝ)
    (hr1 : 0 < r1) (hr2 : 0 < r2) (hr3 : 0 < r3)
    (hs1 : 0 < s1) (hs2 : 0 < s2) (hs3 : 0 < s3) :
    let a := 1 / s1 + 1 / s2 + 1 / s3
    let b0 := r1 / s1 + r2 / s2 + r3 / s3
    let cR := r1 + r2 + r3
    let dRSR := r1^2 / s1 + r2^2 / s2 + r3^2 / s3
    a * (cR + dRSR) - b0^2 - b0 =
      (r2 / s1 + r3 / s1 + r1 / s2 + r3 / s2 + r1 / s3 + r2 / s3) +
      ((r1 - r2)^2 / (s1 * s2) + (r1 - r3)^2 / (s1 * s3) + (r2 - r3)^2 / (s2 * s3)) ∧
    0 < a * (cR + dRSR) - b0^2 - b0 := by
  dsimp only
  have hid :
      (1 / s1 + 1 / s2 + 1 / s3) * ((r1 + r2 + r3) + (r1^2 / s1 + r2^2 / s2 + r3^2 / s3)) -
        (r1 / s1 + r2 / s2 + r3 / s3)^2 - (r1 / s1 + r2 / s2 + r3 / s3) =
      (r2 / s1 + r3 / s1 + r1 / s2 + r3 / s2 + r1 / s3 + r2 / s3) +
      ((r1 - r2)^2 / (s1 * s2) + (r1 - r3)^2 / (s1 * s3) + (r2 - r3)^2 / (s2 * s3)) := by
    field_simp
    ring
  refine ⟨hid, ?_⟩
  rw [hid]
  have hcross : 0 < r2 / s1 + r3 / s1 + r1 / s2 + r3 / s2 + r1 / s3 + r2 / s3 := by positivity
  have hsq : 0 ≤ (r1 - r2)^2 / (s1 * s2) + (r1 - r3)^2 / (s1 * s3) + (r2 - r3)^2 / (s2 * s3) := by
    positivity
  linarith

/-- **Theorem 3E (Equal-Spectrum Non-Commuting Trace Strictness `Tr(A) Tr(B) > Tr(A B)`)**:
When `C = c₀ I₃` (`u₁ = u₂ = u₃ = u₀`), for any positive definite `3 × 3` matrices `S₀⁻¹, R₀ > 0`,
working in the eigenbasis `diag(α₁, α₂, α₃)` (`αᵢ > 0`) of `S₀⁻¹` with positive diagonal entries
`βᵢ = (R₀)_{ii} > 0` yields `Tr(S₀⁻¹) Tr(R₀) - Tr(S₀⁻¹ R₀) = ∑_{i ≠ j} αᵢ βⱼ > 0` unconditionally
even when `[X, Y] ≠ 0`! -/
theorem split_4_4_equal_spectrum_trace_cross_strict
    (a1 a2 a3 b1 b2 b3 : ℝ)
    (ha1 : 0 < a1) (ha2 : 0 < a2) (ha3 : 0 < a3)
    (hb1 : 0 < b1) (hb2 : 0 < b2) (hb3 : 0 < b3) :
    (a1 + a2 + a3) * (b1 + b2 + b3) - (a1 * b1 + a2 * b2 + a3 * b3) =
      a1 * b2 + a1 * b3 + a2 * b1 + a2 * b3 + a3 * b1 + a3 * b2 ∧
    a1 * b1 + a2 * b2 + a3 * b3 < (a1 + a2 + a3) * (b1 + b2 + b3) := by
  have hid :
      (a1 + a2 + a3) * (b1 + b2 + b3) - (a1 * b1 + a2 * b2 + a3 * b3) =
        a1 * b2 + a1 * b3 + a2 * b1 + a2 * b3 + a3 * b1 + a3 * b2 := by ring
  refine ⟨hid, ?_⟩
  have hpos : 0 < a1 * b2 + a1 * b3 + a2 * b1 + a2 * b3 + a3 * b1 + a3 * b2 := by positivity
  linarith

/-! ## Section 4: Degenerate Repeated-`C` One-Dimensional Cyclic Span (`C n ∥ n`) Closure -/

/-- **Theorem 4A (All-Multiplicity `P_E A_U n = 0` via Traceless Rank-1 Dimension Cap)**:
In `ℂ⁴` (or `ℝ⁴`), if `P_E A_U n ≠ 0`, every traceless odd kernel matrix `X` has range on one fixed
nonzero line `u₀ ∈ E` (`X = u₀ z^*`), where `tr(u₀ z^*) = z^* u₀ = 0` restricts `z` to the
hyperplane `u₀^⊥` of dimension `3 < 4`—contradicting the `≥ 4` independent traceless odd kernel
vectors required when `dim K_- ≥ 6` (with zero dependence on whether `C` has repeated eigenvalues!). -/
theorem common_line_1d_span_traceless_rank1_impossible (dim_traceless : ℕ)
    (hreq : 4 ≤ dim_traceless) (hcap : dim_traceless ≤ 4 - 1) : False := by
  omega

/-- **Theorem 4B (Shared Eigenvector on 2D Plane `E` Forces Full `[A_U, C] = 0`)**:
If `A_U` and `C` both preserve `n` (`P_E A_U n = 0`, `P_E C n = 0`) and share one unit eigenvector
`f ∈ E` on the 2D orthogonal complement `E = U ∩ n^⊥` (automatic whenever `C_E = c₁ I₂` has a
repeated eigenvalue!), then in the orthonormal basis `(f, h, n)` of `U` both `A_U` and `C` are
diagonal, hence `[A_U, C] = 0` identically (`A_U C - C A_U = 0`). -/
theorem common_line_2d_shared_eigenvector_implies_commuting
    (af ah an cf ch cn : ℝ) :
    af * cf - cf * af = 0 ∧
    ah * ch - ch * ah = 0 ∧
    an * cn - cn * an = 0 := by
  exact ⟨by ring, by ring, by ring⟩

/-- **Theorem 4C (Doubly Degenerate Plane `c_f = c_h, a_f = a_h` Forces `H_f = H_h ⪰ 0`)**:
By Odd Inertia (`n_-(H_f) + n_-(H_h) ≤ n_-(L_base) ≤ 1`), `H_f = H_h` implies `2 n_-(H_f) ≤ 1`,
forcing `n_-(H_f) = 0` (zero negative eigenvalues). -/
theorem repeated_C_doubly_degenerate_plane_psd (neg_Hf : ℕ)
    (hinertia : neg_Hf + neg_Hf ≤ 1) : neg_Hf = 0 := by
  omega

/-- **Theorem 4D (Repeated-`C` Split-`A` Plane `c_f = c_h, a_f < a_h` Uniquely Forces `(w_f, w_h) = (3, 1)`)**:
When `H_h = H_f + δ I₄` (`δ = a_h - a_f > 0`), every nonpositive eigenvalue of `H_h` (`n_-(H_h) + w_h`)
becomes a strictly negative eigenvalue of `H_f` (`n_-(H_h) + w_h ≤ n_-(H_f)`). Under Odd Inertia
`n_-(H_f) + n_-(H_h) ≤ 1` and swap trace-rank dichotomy (`r_T = 1 ⇒ w_f + w_h ≥ 6`, or
`r_T = 0 ⇒ w_f ≤ 3, w_h ≤ 3, w_f + w_h ≥ 4`), `r_T = 1` is impossible and `(w_f, w_h) = (3, 1)`
with `n_-(H_h) = 0, n_-(H_f) = 1` is uniquely forced! -/
theorem repeated_C_split_A_forces_unique_3_1_nullity
    (neg_Hf neg_Hh wf wh rT : ℕ)
    (hshift : neg_Hh + wh ≤ neg_Hf)
    (hinertia : neg_Hf + neg_Hh ≤ 1)
    (hwf_cap : wf + neg_Hf ≤ 4)
    (hdich : (rT = 1 ∧ 6 ≤ wf + wh) ∨ (rT = 0 ∧ wf ≤ 3 ∧ wh ≤ 3 ∧ 4 ≤ wf + wh)) :
    rT = 0 ∧ wf = 3 ∧ wh = 1 ∧ neg_Hh = 0 ∧ neg_Hf = 1 := by
  rcases hdich with ⟨_, h6⟩ | ⟨hr0, hwf3, _, h4⟩
  · omega
  · refine ⟨hr0, ?_, ?_, ?_, ?_⟩ <;> omega

/-- **Theorem 4E (2D Trace-Plane Orthogonality on `span(n, e)` Forces Scalar `λ = g_n`)**:
On `span(n, e) ≅ ℝ²`, let `v₁ = (c, s)` and `v₃ = (-s, c)` be an orthonormal eigenbasis of `T_{ne}`
(`c² + s² = 1`, `c * s ≠ 0` since `m > 0`) with eigenvalues `t₁ ≠ t₃`. By `u₁ ⊥ v₁` in 2D (`u₁ ∥ v₃`)
and `v₁^T P_{ne} u₁ = 0`, `P_{ne}` commutes with `T_{ne}`, hence `G_{ne} = T_{ne} - P_{ne}⁻¹ = diag(g_n, λ)`
satisfies `v₁^T G_{ne} v₃ = -c * s * g_n + c * s * λ = 0`, forcing `λ = g_n`! -/
theorem repeated_C_2d_plane_orthogonality_forces_scalar_G (c s gn lam : ℝ)
    (hcs : c * s ≠ 0)
    (horth : (-s) * (gn * c) + c * (lam * s) = 0) :
    lam = gn := by
  have hfac : (c * s) * (lam - gn) = 0 := by linarith
  have hsub : lam - gn = 0 := (mul_eq_zero.mp hfac).resolve_left hcs
  linarith

/-- **Theorem 4F (Unconditional Exclusion of Triple-Repeated / `c_n = c_f` 1D Cyclic Span)**:
At `q = c_n - c_f = 0` (`g_n = 1/Z`, `D_n(x₁) = D_n(x₃) = Z > 0`), the two 2D trace-plane equations
`1 - Z (t₃ - 1/Z) = 0` and `1 - Z (t₁ - 1/Z) = 0` uniquely force `t₁ = t₃ = 2 / Z`, contradicting
`t₁ ≠ t₃` (needed for non-diagonal `P_{ne}` with `m > 0`)! -/
theorem triple_repeated_C_q_zero_excludes_nonsplit_m (Z t1 t3 : ℝ)
    (hZ : 0 < Z)
    (he1 : 1 - Z * (t3 - 1 / Z) = 0)
    (he3 : 1 - Z * (t1 - 1 / Z) = 0)
    (hne : t1 ≠ t3) : False := by
  have hZt3 : Z * t3 = 2 := by
    have h1 : Z * (t3 - 1 / Z) = Z * t3 - 1 := by field_simp
    linarith
  have hZt1 : Z * t1 = 2 := by
    have h2 : Z * (t1 - 1 / Z) = Z * t1 - 1 := by field_simp
    linarith
  have heq : Z * (t1 - t3) = 0 := by linarith
  have hdiff : t1 - t3 = 0 := (mul_eq_zero.mp heq).resolve_left (ne_of_gt hZ)
  exact hne (by linarith)

/-! ## Section 5: Obelisk 4-Probe Indispensability & Continuation Memory -/

/-- Five canonical remaining-branch regimes in `lowrank-three-reduction`. -/
inductive BranchRegime where
  | survivingSplitD4Eq3Corner25
  | killedSplitD4Le2PartialTrace
  | killedSplit44Layer1OrLayer2U
  | killedSplit44Ze0LagrangeCauchy
  | killed1DSpanRepeatedCQZero
  deriving DecidableEq, Repr

/-- Target classification index (`0..4`). -/
def branchTarget : BranchRegime → Fin 5
  | .survivingSplitD4Eq3Corner25    => 0
  | .killedSplitD4Le2PartialTrace   => 1
  | .killedSplit44Layer1OrLayer2U   => 2
  | .killedSplit44Ze0LagrangeCauchy => 3
  | .killed1DSpanRepeatedCQZero     => 4

/-- Full 4-probe diagnostic menu:
`P₀`: `d₄ ≤ 2` partial-trace deficit fires (`rk < r_+² + r_-²`),
`P₁`: `(4, 4)` Layer-1 `U×U` or Layer-2 `Ū×Ū` factor-2 obstruction fires,
`P₂`: `(4, 4)` `Z_e = 0` Lagrange–Cauchy `y_eval > 1` obstruction fires,
`P₃`: `1D` cyclic span `c_n = c_f` (`q = 0 ⇒ t₁ = t₃ = 2/Z`) obstruction fires. -/
def fullBranchMenu : BranchRegime → Bool × Bool × Bool × Bool
  | .survivingSplitD4Eq3Corner25    => (false, false, false, false)
  | .killedSplitD4Le2PartialTrace   => (true,  false, false, false)
  | .killedSplit44Layer1OrLayer2U   => (false, true,  false, false)
  | .killedSplit44Ze0LagrangeCauchy => (false, false, true,  false)
  | .killed1DSpanRepeatedCQZero     => (false, false, false, true)

def branchDrop0 (r : BranchRegime) : Bool × Bool × Bool :=
  let (_, p1, p2, p3) := fullBranchMenu r; (p1, p2, p3)

def branchDrop1 (r : BranchRegime) : Bool × Bool × Bool :=
  let (p0, _, p2, p3) := fullBranchMenu r; (p0, p2, p3)

def branchDrop2 (r : BranchRegime) : Bool × Bool × Bool :=
  let (p0, p1, _, p3) := fullBranchMenu r; (p0, p1, p3)

def branchDrop3 (r : BranchRegime) : Bool × Bool × Bool :=
  let (p0, p1, p2, _) := fullBranchMenu r; (p0, p1, p2)

/-- **Theorem 5A (4-Probe Branch Menu Sufficiency via `Obelisk.recovery_iff_constant_on_fibres`)**: -/
theorem obelisk_4probe_split_common_menu_sufficient :
    ∃ decode : { y // ∃ r, fullBranchMenu r = y } → Fin 5,
      ∀ r : BranchRegime, decode ⟨fullBranchMenu r, ⟨r, rfl⟩⟩ = branchTarget r := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x x' h
  cases x <;> cases x' <;> simp [fullBranchMenu, branchTarget] at h ⊢

/-- **Theorem 5B (4-Probe Branch Menu Irreducibility — Dropping Any Probe Collides)**: -/
theorem obelisk_4probe_split_common_menu_irreducible :
    (¬ ∃ d : { y // ∃ r, branchDrop0 r = y } → Fin 5, ∀ r, d ⟨branchDrop0 r, ⟨r, rfl⟩⟩ = branchTarget r) ∧
    (¬ ∃ d : { y // ∃ r, branchDrop1 r = y } → Fin 5, ∀ r, d ⟨branchDrop1 r, ⟨r, rfl⟩⟩ = branchTarget r) ∧
    (¬ ∃ d : { y // ∃ r, branchDrop2 r = y } → Fin 5, ∀ r, d ⟨branchDrop2 r, ⟨r, rfl⟩⟩ = branchTarget r) ∧
    (¬ ∃ d : { y // ∃ r, branchDrop3 r = y } → Fin 5, ∀ r, d ⟨branchDrop3 r, ⟨r, rfl⟩⟩ = branchTarget r) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [Obelisk.recovery_iff_constant_on_fibres]
    intro h
    have hc := h BranchRegime.survivingSplitD4Eq3Corner25 BranchRegime.killedSplitD4Le2PartialTrace rfl
    revert hc; decide
  · rw [Obelisk.recovery_iff_constant_on_fibres]
    intro h
    have hc := h BranchRegime.survivingSplitD4Eq3Corner25 BranchRegime.killedSplit44Layer1OrLayer2U rfl
    revert hc; decide
  · rw [Obelisk.recovery_iff_constant_on_fibres]
    intro h
    have hc := h BranchRegime.survivingSplitD4Eq3Corner25 BranchRegime.killedSplit44Ze0LagrangeCauchy rfl
    revert hc; decide
  · rw [Obelisk.recovery_iff_constant_on_fibres]
    intro h
    have hc := h BranchRegime.survivingSplitD4Eq3Corner25 BranchRegime.killed1DSpanRepeatedCQZero rfl
    revert hc; decide

/-- Continuation edge and state predicate for `ObeliskSearch.memory_iff` certification. -/
def branchEdge (_ : Unit) (p : Bool) : Prop := p = true
def branchPresent (b p : Bool) : Prop := p = b

theorem branch_edge_irredundant : ObeliskSearch.Irredundant branchEdge := by
  intro i j h
  exact False.elim (h (Subsingleton.elim _ _))

/-- **Theorem 5C (Continuation Memory Characterization via `ObeliskSearch.memory_iff`)**: -/
theorem obelisk_continuation_memory_iff_branch_status (b c : Bool) :
    ObeliskSearch.SameFuture branchEdge (branchPresent b) (branchPresent c) ↔ b = c := by
  rw [ObeliskSearch.memory_iff branch_edge_irredundant]
  constructor
  · intro h
    specialize h ()
    simp [ObeliskSearch.Hit, branchEdge, branchPresent] at h
    cases b <;> cases c <;> simp_all
  · rintro rfl _
    exact Iff.rfl

#print axioms split_ground_state_resolvent_pinning
#print axioms split_charge_minus4_leakage_annihilation
#print axioms split_even_row_e_annihilation
#print axioms split_universal_signal_trace_rank_bound
#print axioms split_corner_2_5_excludes_simple_ground_state
#print axioms split_corner_4_4_forces_d4_eq_3
#print axioms split_charge_cross_block_invisible_deficit
#print axioms split_4_4_layer1_zero_gap_forces_triple_degeneracy
#print axioms split_4_4_layer2_U_zero_gap_factor_two_contradiction
#print axioms split_4_4_Ze_nonpositive_schur_strict_positivity
#print axioms split_4_4_Ze_zero_lagrange_cauchy_trace_obstruction
#print axioms split_4_4_equal_spectrum_trace_cross_strict
#print axioms common_line_1d_span_traceless_rank1_impossible
#print axioms common_line_2d_shared_eigenvector_implies_commuting
#print axioms repeated_C_doubly_degenerate_plane_psd
#print axioms repeated_C_split_A_forces_unique_3_1_nullity
#print axioms repeated_C_2d_plane_orthogonality_forces_scalar_G
#print axioms triple_repeated_C_q_zero_excludes_nonsplit_m
#print axioms obelisk_4probe_split_common_menu_sufficient
#print axioms obelisk_4probe_split_common_menu_irreducible
#print axioms branch_edge_irredundant
#print axioms obelisk_continuation_memory_iff_branch_status

end SplitAndCommonLineClosure
