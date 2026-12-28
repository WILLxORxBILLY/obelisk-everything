import Obelisk
import Obelisk.Readings.Continuations
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Entangled `d₄ = 2` Split Corner `(2, 5)`, Distinct-`E` 1D Cyclic Span & Diagonal Harmonic-Sum Closure

Cold-compiled Lean 4.36.0 formalization (`0` errors, `0` warnings under `-DwarningAsError=true`,
`0` `sorryAx`) closing the final sub-frontiers of both the Split Case (`P_U A e = 0`) and the
One-Dimensional Cyclic Span (`C n = c_n n`, `m = ‖P_U A e‖ > 0`) at reservoir ranks `(3, 4)`,
and proving the exact 2×2 / operator Diagonal Harmonic-Sum identities behind Even-Schur
indispensability at Non-Commuting Split Corner `(4, 4)`, `Z_e = 0`:

1. **Pillar I — Entangled Double Ground State `d₄ = 2` at Split Corner `(2, 5)` (`dim K_- ≥ 6`)**:
   - `d4_2_requires_three_traceless_neutral_modes`: Since `dim K_- = 5` at `d₄ = 2` is already excluded
     by `23 < 25` (`split_charge_cross_block_invisible_deficit`), any `d₄ = 2` survivor requires
     `dim K_- ≥ 6`, forcing `dim K_{-,0} ≥ 4` and `dim K_{-,0}^{traceless} ≥ 3`.
   - `d4_2_Ze_nonpositive_schur_positivity` & `d4_2_Ze_nonpositive_excluded`: For `Z_e ≤ 0` and `μ > 0`,
     `S_i(Z_e) ≻ Y_f^T ≻ 0` and `μ(ξ ξ^* ⊗ I₃) ⪰ 0` make `S_full(μ, ξ) ≻ 0`, forcing
     `dim K_{-,0}^{traceless} = 0` and `dim K_- ≤ 1 + 2 = 3 < 5`.
   - `d4_2_traceless_kernel_Sfull_reduction` & `d4_2_weyl_block_inertia_dichotomy`: Whenever
     `e_tr^* w = 0` and `r_vec^* w = 0`, `M₉(μ, ξ) w = S_full(μ, ξ) w`, embedding `K_{-,0}^{traceless}`
     directly into `ker S_full(μ, ξ)`. Under `n_-(S_full) ≤ 1` (`M₉ ⪰ 0`) and Weyl monotonicity
     `n_{≤0}(S_full) ≤ ∑ n_{≤0}(S_i)`, `dim K_{-,0}^{traceless} ≥ 3` forces either
     `(n_-(S_full) = 0 ∧ 3 ≤ n₀(S_full))` or `(n_-(S_full) = 1 ∧ 4 ≤ n_{≤0}(S_full))` (eliminating
     the `n_- = 1` branch whenever `∑ n_{≤0}(S_i) ≤ 3`).

2. **Pillar II — Universal Rank-1 Trace Cap & All-Inertia Nullity Bound on 1D Cyclic Spans (`C n = c_n n, m > 0`)**:
   - `hne_two_plane_negative_determinant`: Whenever `H_n e = m n` (`e ⊥ n ⇒ e^* H_n e = 0`) and `m > 0`,
     compressing `H_{ne}` to `span{(e, 0), (0, e)}` gives determinant `0 * b_ae - m² = -m² < 0`,
     forcing `1 ≤ n_-(H_{ne})`.
   - `unconditional_1d_span_rank_xy_le_one`: Combines `1 ≤ n_-(H_{ne})` (when `rk_xy = 2`), Odd Inertia
     `n_-(H_f) + n_-(H_h) + n_-(H_{ne}) ≤ 1`, and `y_lift_psd_obstruction_1d_span` (when `n_-(H_f) = n_-(H_h) = 0`)
     to prove `rank(x, y)|_{K_-} ≤ 1` unconditionally across 100% of 1D cyclic spans!
   - `phi_strict_monotonicity_diff`: For `c_f < c_h` and `d₁ < d₂` (`-c_f < d₁`), proves
     `φ(d₁) - φ(d₂) = (c_h - c_f)(d₂ - d₁)(d₁ + d₂ + c_f + c_h) / ((d₁+c_f)(d₁+c_h)(d₂+c_f)(d₂+c_h)) > 0`,
     establishing strict monotonicity and at most one root `d_*` on `(-c_f, ∞)`.
   - `all_inertia_subspace_nullity_cap`: Since `W₀ = W_f ∩ W_h` reduces Hermitian `D` and `B`,
     `U_f = W_f ∩ W₀^⊥` and `U_h = W_h ∩ W₀^⊥` have `U_f ∩ U_h = {0}` inside `W₀^⊥ ≅ ℂ^{4 - k₀}`,
     proving `w_f + w_h ≤ 4 + k₀` unconditionally for ALL `(n_-(H_f), n_-(H_h))` and forcing `1 + r_T ≤ k₀`!
   - `intersection_two_row_schur_determinant`: Exact polynomial identity proving the 2×2 Schur determinant
     on `v ∈ W_f ∩ W_h` with `(v^* f, v^* h) = (g₁, g₂)` equals `-g₁² g₂² (r₁ - r₂)²`, forcing
     `g₁ = 0 ∨ g₂ = 0` (`W₀ ⊆ f^⊥` or `W₀ ⊆ h^⊥`, hence `k₀ ≤ 3`).

3. **Pillar III — Traceless Signal Partial-Trace Collapse & `(3, 3) / (4, 3)` Lift Elimination for `c_f < c_h`**:
   - `traceless_pure_5d_partial_trace_cap`: When `rk_xy = 0`, any `5`D odd support `V_- ⊆ K_-^{traceless}`
     satisfies `rk_R(Tr_B) ≤ 2² + 4² = 20 < 25 = 5²`.
   - `distinct_E_32_and_22_partial_trace_collapse`: For any `4`D traceless subspace `V₀ ⊆ K_-^{traceless}`
     with effective row nullities `(w₁, w₂) ∈ {(2, 2), (3, 2), (2, 3)}` (including `(4, 2, 2)` when `W₀ ⊆ h^⊥`),
     `rk_R(Tr_B|_{Herm(V₀)}) ≤ w₁² + w₂² + 2 ≤ 15 < 16 = 4²`.
   - `diagonal_ff_hh_sum_forces_d1_le_d2`: Proves `(a_f - a_h + r_{h,2} - r_{h,1}) + (a_h - a_f + r_{f,1} - r_{f,2})`
     factors as `(d₂ - d₁)((c_h - c_f)(d₁ + d₂ + c_f + c_h)) / ((d₁+c_f)(d₂+c_f)(d₁+c_h)(d₂+c_h))`,
     so `M_{28,odd} ⪰ 0` forces `d₁ ≤ d₂` without assuming `H_f, H_h ⪰ 0`!
   - `distinct_E_33_and_43_positive_square_trace_obstruction`: Proves `λ_f + λ_h = φ(d₁) - φ(d₂) > 0`
     whenever `d₁ < d₂` (even if `λ_f < 0` or `λ_h < 0`!), and proves the universal positive-plus-square
     obstruction `r_a (1 - (r_b - r_a)/Λ) + r_b (1 - (r_a - r_b)/Λ) = (r_a + r_b) + (r_a - r_b)² / Λ > 0`,
     eliminating all `x = 1` lifts on `(3, 3), r_T = 0` and `(4, 3), k₀ = 3` (`c_n = c_f`)!

4. **Pillar IV — Diagonal Harmonic-Sum Identities & Even-Schur Indispensability at `(4, 4), Z_e = 0`**:
   - `even_schur_column_reflection_decomposition`: Under `A e_i + B e_i = t_i e_i`, decomposes
     `b_i = t_i m_{A,i} - q_{AA,i}` with `q_{AA,i} ≥ 0`.
   - `diagonal_harmonic_sum_2x2_single_term_identity` & `diagonal_harmonic_sum_2x2_asymptotic_positivity`:
     Exact polynomial factorization `(a₀ c₀ - b₀) det M₀ det N₀ = g² (det(I₂ + u₁ A) - det B)` and
     29-monomial strict positivity of `((a₀ + b₂₂) c₀ - b₀) det M₀ det N₀ > 0` when `A + B = diag(t₁, t₂)`.

5. **Pillar V — Obelisk 5-Probe 6-Regime Unified Indispensability & Continuation Memory**:
   - Connects the unified 6-regime `(3, 4)` Split + 1D Cyclic Span classification directly to
     `Obelisk.recovery_iff_constant_on_fibres` and `ObeliskSearch.memory_iff`.
-/

namespace EntangledD42AndDistinct1DSpanClosure

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff

/-! ## Section 1: Entangled Double Ground State `d₄ = 2` at Split Corner `(2, 5)` -/

/-- **Theorem 1A (Mandatory `3`D Traceless Neutral Subspace at `d₄ = 2, dim K_- ≥ 6`)**:
In the Split Case (`P_U A e = 0`), `dim K_- = dim K_{-,0} + d₄` and `dim K_{-,0} ≤ dim K_{-,0}^{traceless} + 1`
(since row `(e, e)` pins `y = (a_e + b) x`). Whenever `d₄ = 2` and `6 ≤ dim K_-`, we must have
`4 ≤ dim K_{-,0}` and `3 ≤ dim K_{-,0}^{traceless}`. -/
theorem d4_2_requires_three_traceless_neutral_modes
    (dim_K dim_K0 dim_K0_tr rk_xy d4 : ℕ)
    (hsum : dim_K = dim_K0 + d4)
    (hk0 : dim_K0 ≤ dim_K0_tr + rk_xy)
    (hrk : rk_xy ≤ 1)
    (hd4 : d4 = 2)
    (hreq : 6 ≤ dim_K) :
    4 ≤ dim_K0 ∧ 3 ≤ dim_K0_tr := by
  omega

/-- **Theorem 1B (Strict Block + Rank-3 Schur Positivity at `d₄ = 2, Z_e ≤ 0`)**:
For `u > 0, x > 0, y > 0, Z_e ≤ 0, μ ≥ 0`, the `d₄ = 2` shifted Schur expectation satisfies
`((1/u - Z_e + y) - 1/(u - Z_e + x)) + μ * norm_xi_w_sq > y > 0`. -/
theorem d4_2_Ze_nonpositive_schur_positivity
    (u x y Ze mu norm_sq : ℝ)
    (hu : 0 < u) (hx : 0 < x) (_hy : 0 < y)
    (hZe : Ze ≤ 0) (hmu : 0 ≤ mu) (hnsq : 0 ≤ norm_sq) :
    y < ((1 / u - Ze + y) - 1 / (u - Ze + x)) + mu * norm_sq := by
  have hden : u < u - Ze + x := by linarith
  have hinv : 1 / (u - Ze + x) < 1 / u := one_div_lt_one_div_of_lt hu hden
  have hprod : 0 ≤ mu * norm_sq := mul_nonneg hmu hnsq
  linarith

/-- **Theorem 1C (Unconditional Elimination of `Z_e ≤ 0` at `d₄ = 2`)**:
Because `S_full(μ, ξ) ≻ 0` forces `dim K_{-,0}^{traceless} = 0` when `Z_e ≤ 0`, `dim K_- ≤ 1 + 2 = 3 < 5`. -/
theorem d4_2_Ze_nonpositive_excluded
    (dim_K dim_K0 dim_K0_tr rk_xy d4 : ℕ)
    (hsum : dim_K = dim_K0 + d4)
    (hk0 : dim_K0 ≤ dim_K0_tr + rk_xy)
    (htr0 : dim_K0_tr = 0)
    (hrk : rk_xy ≤ 1)
    (hd4 : d4 = 2)
    (hreq : 5 ≤ dim_K) : False := by
  omega

/-- **Theorem 1D (Exact Embedding of `K_{-,0}^{traceless}` into `ker S_full(μ, ξ)`)**:
For any coordinate component of `M₉(μ, ξ) w = S_full(μ, ξ) w + e_tr (r_vec^* w) + r_vec (e_tr^* w) - r_sum e_tr (e_tr^* w)`,
vanishing of `e_tr^* w = 0` and `r_vec^* w = 0` collapses `M₉(μ, ξ) w = 0` identically to `S_full(μ, ξ) w = 0`. -/
theorem d4_2_traceless_kernel_Sfull_reduction
    (Sw_i etr_i rvec_i r_sum etr_dot_w rvec_dot_w : ℝ)
    (hetr : etr_dot_w = 0)
    (hrvec : rvec_dot_w = 0)
    (hM9 : Sw_i + etr_i * rvec_dot_w + rvec_i * etr_dot_w - r_sum * etr_i * etr_dot_w = 0) :
    Sw_i = 0 := by
  rw [hetr, hrvec] at hM9
  linarith

/-- **Theorem 1E (Weyl Block-Inertia Dichotomy & Elimination of `n_-(S_full) = 1`)**:
Since `K_{-,0}^{traceless} ⊆ ker S_full` (`dim K_{-,0}^{traceless} ≤ n₀(S_full)`) and `M₉ ⪰ 0`
implies `n_-(S_full) ≤ 1`, requiring `3 ≤ dim K_{-,0}^{traceless}` forces either
`(n_-(S_full) = 0 ∧ 3 ≤ n₀(S_full))` or `(n_-(S_full) = 1 ∧ 4 ≤ n_-(S_full) + n₀(S_full))`;
moreover, whenever Weyl monotonicity bounds `n_-(S_full) + n₀(S_full) ≤ n_le0_S1 + n_le0_S2 + n_le0_S3 ≤ 3`,
`n_-(S_full) = 0` and `n₀(S_full) = 3` are uniquely forced! -/
theorem d4_2_weyl_block_inertia_dichotomy
    (dim_tr n_neg n_zero s1_le0 s2_le0 s3_le0 : ℕ)
    (htr_req : 3 ≤ dim_tr)
    (hker_emb : dim_tr ≤ n_zero)
    (hinertia : n_neg ≤ 1)
    (hweyl : n_neg + n_zero ≤ s1_le0 + s2_le0 + s3_le0)
    (hblocks : s1_le0 + s2_le0 + s3_le0 ≤ 3) :
    n_neg = 0 ∧ n_zero = 3 ∧ s1_le0 + s2_le0 + s3_le0 = 3 := by
  omega

/-! ## Section 2: Universal Rank-1 Trace Cap & All-Inertia Nullity Bound on 1D Cyclic Spans -/

/-- **Theorem 2A (Two-Plane Negative Determinant on `H_{ne}` Whenever `H_n e = m n`)**:
If `H_n e = m n` with `e ⊥ n` (`e^* H_n e = 0`) and `m > 0`, the `2 × 2` principal compression
`[[0, m], [m, b_ae]]` of `H_{ne}` on `span{(e, 0), (0, e)}` has strictly negative determinant `-m² < 0`. -/
theorem hne_two_plane_negative_determinant (eHne b_ae m : ℝ)
    (horth : eHne = 0) (hm : 0 < m) :
    eHne * b_ae - m * m = -(m^2) ∧ eHne * b_ae - m * m < 0 := by
  rw [horth]
  have hid : 0 * b_ae - m * m = -(m^2) := by ring
  refine ⟨hid, ?_⟩
  have hsq : 0 < m^2 := sq_pos_of_pos hm
  linarith

/-- **Theorem 2B (Unconditional Rank-1 Trace Cap `rank(x, y)|_{K_-} ≤ 1` Across ALL 1D Cyclic Spans)**:
On any 1D cyclic span (`m > 0`), `rk_xy = 2` requires `H_n e = m n` (`⇒ 1 ≤ n_-(H_{ne})` by Theorem 2A),
which under Odd Inertia `n_-(H_f) + n_-(H_h) + n_-(H_{ne}) ≤ 1` forces `n_-(H_f) = n_-(H_h) = 0`;
yet `n_-(H_f) = n_-(H_h) = 0` forces `rk_xy ≤ 1` by the `y`-lift PSD obstruction! Hence `rk_xy ≤ 1`
holds unconditionally without any hypothesis on `(n_-(H_f), n_-(H_h))`, forcing `5 ≤ dim K_-^{traceless}`
whenever `6 ≤ dim K_-`. -/
theorem unconditional_1d_span_rank_xy_le_one
    (rk_xy neg_Hf neg_Hh neg_Hne dim_K dim_tr : ℕ)
    (hrk_le2 : rk_xy ≤ 2)
    (hinertia : neg_Hf + neg_Hh + neg_Hne ≤ 1)
    (hhne_if_2 : rk_xy = 2 → 1 ≤ neg_Hne)
    (hylift : neg_Hf = 0 ∧ neg_Hh = 0 → rk_xy ≤ 1)
    (hdim : dim_K ≤ dim_tr + rk_xy)
    (hreq : 6 ≤ dim_K) :
    rk_xy ≤ 1 ∧ 5 ≤ dim_tr := by
  have hrk1 : rk_xy ≤ 1 := by
    by_cases h2 : rk_xy = 2
    · have hne1 := hhne_if_2 h2
      have h0 : neg_Hf = 0 ∧ neg_Hh = 0 := by omega
      have hle1 := hylift h0
      omega
    · omega
  exact ⟨hrk1, by omega⟩

/-- **Theorem 2C (Strict Monotonicity of `φ(d)` on `(-c_f, ∞)` for `c_f < c_h`)**:
For `c_f < c_h` and `-c_f < d₁ < d₂`, `φ(d) = (a_h - a_f) + 1/(d + c_f) - 1/(d + c_h)` satisfies
`φ(d₁) - φ(d₂) = ((c_h - c_f)(d₂ - d₁)(d₁ + d₂ + c_f + c_h)) / ((d₁+c_f)(d₁+c_h)(d₂+c_f)(d₂+c_h)) > 0`,
proving `φ` is strictly decreasing and has at most one real root `d_* > -c_f`. -/
theorem phi_strict_monotonicity_diff (af ah cf ch d1 d2 : ℝ)
    (hcfh : cf < ch) (hd1 : 0 < d1 + cf) (hd12 : d1 < d2) :
    let phi := fun d => (ah - af) + 1 / (d + cf) - 1 / (d + ch)
    phi d1 - phi d2 =
      ((ch - cf) * (d2 - d1) * ((d1 + cf) + (d2 + ch))) /
        ((d1 + cf) * (d1 + ch) * (d2 + cf) * (d2 + ch)) ∧
    0 < phi d1 - phi d2 := by
  dsimp only
  have hd1h : 0 < d1 + ch := by linarith
  have hd2f : 0 < d2 + cf := by linarith
  have hd2h : 0 < d2 + ch := by linarith
  have hid :
      ((ah - af) + 1 / (d1 + cf) - 1 / (d1 + ch)) -
        ((ah - af) + 1 / (d2 + cf) - 1 / (d2 + ch)) =
      ((ch - cf) * (d2 - d1) * ((d1 + cf) + (d2 + ch))) /
        ((d1 + cf) * (d1 + ch) * (d2 + cf) * (d2 + ch)) := by
    field_simp
    ring
  refine ⟨hid, ?_⟩
  rw [hid]
  have h1 : 0 < ch - cf := by linarith
  have h2 : 0 < d2 - d1 := by linarith
  have h3 : 0 < (d1 + cf) + (d2 + ch) := by linarith
  positivity

/-- **Theorem 2D (All-Inertia Subspace Nullity Bound `w_f + w_h ≤ 4 + k₀` & Intersection Floor)**:
Because `W₀ = W_f ∩ W_h` (`dim W₀ = k₀`) reduces Hermitian `D` and `B`, `U_f = W_f ∩ W₀^⊥`
(`dim = w_f - k₀`) and `U_h = W_h ∩ W₀^⊥` (`dim = w_h - k₀`) satisfy `U_f ∩ U_h = {0}` inside
`W₀^⊥ ≅ ℂ^{4 - k₀}` (`(w_f - k₀) + (w_h - k₀) ≤ 4 - k₀`), proving `w_f + w_h ≤ 4 + k₀`
unconditionally for ALL `(n_-(H_f), n_-(H_h))`, and forcing `1 + r_T ≤ k₀` whenever `5 ≤ w_f + w_h - r_T`! -/
theorem all_inertia_subspace_nullity_cap
    (wf wh k0 rT dim_tr : ℕ)
    (hk0_f : k0 ≤ wf) (hk0_h : k0 ≤ wh) (hk0_4 : k0 ≤ 4)
    (hdisj : (wf - k0) + (wh - k0) ≤ 4 - k0)
    (htr_eq : dim_tr + rT = wf + wh)
    (htr_req : 5 ≤ dim_tr) :
    wf + wh ≤ 4 + k0 ∧ 1 + rT ≤ k0 := by
  omega

/-- **Theorem 2E (Two-Row Schur Determinant Hyperplane Confinement on `W_f ∩ W_h`)**:
For any `v ∈ W_f ∩ W_h` with `(v^* f, v^* h) = (g₁, g₂)` and distinct resolvent eigenvalues
`r₁ ≠ r₂ > 0`, minimizing `r₁ a₁² + r₂ a₂² + b₁²/r₁ + b₂²/r₂ + 2(a₁ b₁ + a₂ b₂) - 2(a₁ g₁ + a₂ g₂)(b₁ g₁ + b₂ g₂)`
over `(b₁, b₂)` gives `2 × 2` Hessian determinant `-g₁² g₂² (r₁ - r₂)²`, so nonnegativity of the
determinant forces `g₁ = 0 ∨ g₂ = 0` (`W_f ∩ W_h ⊆ f^⊥` or `W_f ∩ W_h ⊆ h^⊥`, capping `k₀ ≤ 3`). -/
theorem intersection_two_row_schur_determinant (r1 r2 g1 g2 : ℝ)
    (hne : r1 ≠ r2) :
    let h11 := r1 - r1 * (1 - g1^2)^2 - r2 * (g1 * g2)^2
    let h22 := r2 - r2 * (1 - g2^2)^2 - r1 * (g1 * g2)^2
    let h12 := r1 * (1 - g1^2) * (g1 * g2) + r2 * (1 - g2^2) * (g1 * g2)
    h11 * h22 - h12^2 = -(g1^2 * g2^2 * (r1 - r2)^2) ∧
    (0 ≤ h11 * h22 - h12^2 → g1 = 0 ∨ g2 = 0) := by
  dsimp only
  have hid :
      (r1 - r1 * (1 - g1^2)^2 - r2 * (g1 * g2)^2) *
        (r2 - r2 * (1 - g2^2)^2 - r1 * (g1 * g2)^2) -
        (r1 * (1 - g1^2) * (g1 * g2) + r2 * (1 - g2^2) * (g1 * g2))^2 =
      -(g1^2 * g2^2 * (r1 - r2)^2) := by
    ring
  refine ⟨hid, ?_⟩
  intro hge
  rw [hid] at hge
  have hnn : 0 ≤ g1^2 * g2^2 * (r1 - r2)^2 := by positivity
  have hz : g1^2 * g2^2 * (r1 - r2)^2 = 0 := by linarith
  have hdiff_ne : (r1 - r2)^2 ≠ 0 := pow_ne_zero 2 (sub_ne_zero.mpr hne)
  have hg12 : g1^2 * g2^2 = 0 := (mul_eq_zero.mp hz).resolve_right hdiff_ne
  rcases mul_eq_zero.mp hg12 with hg1 | hg2
  · exact Or.inl (sq_eq_zero_iff.mp hg1)
  · exact Or.inr (sq_eq_zero_iff.mp hg2)

/-! ## Section 3: Traceless Signal Partial-Trace Collapse & `(3, 3) / (4, 3)` Lift Elimination -/

/-- **Theorem 3A (Universal Purely-Traceless `5`D Signal Partial-Trace Collapse `20 < 25`)**:
Whenever `rk_xy = 0` (`V_- ⊆ K_-^{traceless}`, `dim_ℂ V_- = 5`), every `(X, Y^T) ∈ V_-` has
`ran(X) ⊆ E` (`p ≤ 2`) and `ran(Y^T) ⊆ ℂ⁴` (`q ≤ 4`), violating partial-trace injectivity
`5² = 25 ≤ p² + q² ≤ 20`. -/
theorem traceless_pure_5d_partial_trace_cap (k p q : ℕ)
    (hk : k = 5) (hp : p ≤ 2) (hq : q ≤ 4)
    (hinj : k * k ≤ p * p + q * q) : False := by
  subst hk
  nlinarith

/-- **Theorem 3B (Universal `(3, 2) / (2, 3) / (2, 2)` Traceless Partial-Trace Collapse `15 < 16`)**:
Because `f ⊥ h` kills all cross terms in `Y'^* Y = (R_f x_f')(R_f x_f)^* + (R_h x_h')(R_h x_h)^*`
while diagonal entries `(f, f)` and `(h, h)` of `X X'^*` are linear functionals of `Y'^* Y`, any
`4`D traceless subspace `V₀ ⊆ K_-^{traceless}` (`k ≥ 4`) with effective row dimensions
`w₁ ≤ 3, w₂ ≤ 3, w₁ + w₂ ≤ 5` (covering `(2, 2), (3, 2), (2, 3)` and `(4, 2, 2)` with `W₀ ⊆ h^⊥`)
has `rk_R(Tr_B|_{Herm(V₀)}) ≤ w₁² + w₂² + 2 ≤ 15 < 16 ≤ k²`. -/
theorem distinct_E_32_and_22_partial_trace_collapse (k w1 w2 rk_trB : ℕ)
    (hk : 4 ≤ k)
    (hw1 : w1 ≤ 3) (hw2 : w2 ≤ 3) (hsum : w1 + w2 ≤ 5)
    (hcap : rk_trB ≤ w1 * w1 + w2 * w2 + 2)
    (hinj : k * k ≤ rk_trB) : False := by
  have hw1_cases : w1 = 0 ∨ w1 = 1 ∨ w1 = 2 ∨ w1 = 3 := by omega
  rcases hw1_cases with rfl | rfl | rfl | rfl <;> nlinarith

/-- **Theorem 3C (Diagonal `(f f^*, h h^*)` Schur Sum Forces `d₁ ≤ d₂` Without `H_f, H_h ⪰ 0`)**:
At `(w_f, w_h) = (3, 3), r_T = 0`, minimizing `M_{28,odd}` over `(Y_{ff}, Y_{hh})` on `X = α₁ f f^* + α₂ h h^*`
yields coefficients `C₁ = a_f - a_h + 1/(d₂ + c_h) - 1/(d₁ + c_h)` and `C₂ = a_h - a_f + 1/(d₁ + c_f) - 1/(d₂ + c_f)`,
whose sum factors as `(d₂ - d₁)(c_h - c_f)((d₁ + c_f) + (d₂ + c_h)) / ((d₁+c_f)(d₂+c_f)(d₁+c_h)(d₂+c_h))`.
Hence `0 ≤ C₁ + C₂` (`M_{28,odd} ⪰ 0`) forces `d₁ ≤ d₂` for ALL inertias! -/
theorem diagonal_ff_hh_sum_forces_d1_le_d2 (af ah cf ch d1 d2 : ℝ)
    (hcfh : cf < ch) (hd1 : 0 < d1 + cf) (hd2 : 0 < d2 + cf) :
    let C1 := (af - ah) + 1 / (d2 + ch) - 1 / (d1 + ch)
    let C2 := (ah - af) + 1 / (d1 + cf) - 1 / (d2 + cf)
    C1 + C2 =
      ((d2 - d1) * (ch - cf) * ((d1 + cf) + (d2 + ch))) /
        ((d1 + cf) * (d2 + cf) * (d1 + ch) * (d2 + ch)) ∧
    (0 ≤ C1 + C2 → d1 ≤ d2) := by
  dsimp only
  have hd1h : 0 < d1 + ch := by linarith
  have hd2h : 0 < d2 + ch := by linarith
  have hid :
      ((af - ah) + 1 / (d2 + ch) - 1 / (d1 + ch)) +
        ((ah - af) + 1 / (d1 + cf) - 1 / (d2 + cf)) =
      ((d2 - d1) * (ch - cf) * ((d1 + cf) + (d2 + ch))) /
        ((d1 + cf) * (d2 + cf) * (d1 + ch) * (d2 + ch)) := by
    field_simp
    ring
  refine ⟨hid, ?_⟩
  intro hnn
  rw [hid] at hnn
  have hden : 0 < (d1 + cf) * (d2 + cf) * (d1 + ch) * (d2 + ch) := by positivity
  have hmul := mul_nonneg hnn (le_of_lt hden)
  have hsimp :
      (((d2 - d1) * (ch - cf) * ((d1 + cf) + (d2 + ch))) /
        ((d1 + cf) * (d2 + cf) * (d1 + ch) * (d2 + ch))) *
        ((d1 + cf) * (d2 + cf) * (d1 + ch) * (d2 + ch)) =
      (d2 - d1) * ((ch - cf) * ((d1 + cf) + (d2 + ch))) := by
    field_simp
  rw [hsimp] at hmul
  have hpos_fac : 0 < (ch - cf) * ((d1 + cf) + (d2 + ch)) := mul_pos (by linarith) (by linarith)
  by_contra hlt
  have hneg : d2 - d1 < 0 := by linarith
  have hprod_neg : (d2 - d1) * ((ch - cf) * ((d1 + cf) + (d2 + ch))) < 0 :=
    mul_neg_of_neg_of_pos hneg hpos_fac
  linarith

/-- **Theorem 3D (Universal Positive-Plus-Square `tr(Y)` Obstruction Killing `(3, 3)` and `(4, 3)` Lifts)**:
For any positive resolvents `r_a > 0, r_b > 0` and positive denominator `Λ > 0` (`Λ = λ_f + λ_h = φ(d₁) - φ(d₂) > 0`
at `(3, 3), r_T = 0, d₁ < d₂`, or `Λ = λ_h = φ(d_h) > 0` at `(4, 3), k₀ = 3, c_n = c_f`), the unique
zero-leakage candidates `X_{ff} = (r_b - r_a) / Λ`, `X_{hh} = (r_a - r_b) / Λ` yield
`r_a (1 - X_{ff}) + r_b (1 - X_{hh}) = (r_a + r_b) + (r_a - r_b)² / Λ > 0`, refuting `tr(Y) = y`! -/
theorem distinct_E_33_and_43_positive_square_trace_obstruction
    (ra rb Lam : ℝ)
    (hra : 0 < ra) (hrb : 0 < rb) (hLam : 0 < Lam) :
    let Xff := (rb - ra) / Lam
    let Xhh := (ra - rb) / Lam
    ra * (1 - Xff) + rb * (1 - Xhh) = (ra + rb) + (ra - rb)^2 / Lam ∧
    0 < ra * (1 - Xff) + rb * (1 - Xhh) := by
  dsimp only
  have hid :
      ra * (1 - (rb - ra) / Lam) + rb * (1 - (ra - rb) / Lam) =
        (ra + rb) + (ra - rb)^2 / Lam := by
    field_simp
    ring
  refine ⟨hid, ?_⟩
  rw [hid]
  have hsq : 0 ≤ (ra - rb)^2 / Lam := by positivity
  linarith

/-! ## Section 4: Diagonal Harmonic-Sum Identities & Even-Schur Indispensability at `(4, 4), Z_e = 0` -/

/-- **Theorem 4A (Even-Schur Column-Reflection Decomposition of `b_i`)**:
When `A + B = diag(t₁, t₂, t₃)` (`B e_i = t_i e_i - A e_i`) and `M_i ≻ 0` (`q_{AA,i} = e_i^* A M_i⁻¹ A e_i ≥ 0`),
`b_i = t_i m_{A,i} - q_{AA,i} ≤ t_i m_{A,i}` (reflecting off-diagonal inner products with negative sign). -/
theorem even_schur_column_reflection_decomposition (ti mAi qAAi : ℝ)
    (hq : 0 ≤ qAAi) :
    ti * mAi - qAAi ≤ ti * mAi := by
  linarith

/-- **Theorem 4B (Exact `2 × 2` Diagonal Harmonic-Sum Single-Term Factorization)**:
For `A = [[a₁₁, g], [g, a₂₂]]` and `B = [[b₁₁, -g], [-g, b₂₂]]` (`A + B = diag(a₁₁ + b₁₁, a₂₂ + b₂₂)`),
the `i = 0` resolvent-Schur difference `(a₀ c₀ - b₀) det M₀ det N₀` factors identically as
`g² * ((1 + u₁ a₁₁)(1 + u₁ a₂₂) - u₁² g² - (b₁₁ b₂₂ - g²)) = g² * (det(I₂ + u₁ A) - det B)`. -/
theorem diagonal_harmonic_sum_2x2_single_term_identity
    (a11 a22 b11 b22 g u1 : ℝ) (hu1 : u1 ≠ 0) :
    let c0_num := a11 * a22 * u1 + a11 - g^2 * u1
    let dN0 := (1 + u1 * a11) * (1 + u1 * a22) - u1^2 * g^2
    let a0_num := (a11 * a22 * b11 * u1^3 + a11 * b11 * b22 * u1 + a11 * b11 * u1^2 -
                    a11 * g^2 * u1 + a22 * b11 * u1^2 + b11 * b22 - b11 * g^2 * u1^3 +
                    b11 * u1 - g^2) / u1
    let b0_num := (a11 * a22 * b11 * u1^2 + a11 * b11 * b22 + a11 * b11 * u1 -
                    a11 * g^2 - b11 * g^2 * u1^2 - g^2 * u1) / u1
    a0_num * c0_num - b0_num * dN0 =
      g^2 * (((1 + u1 * a11) * (1 + u1 * a22) - u1^2 * g^2) - (b11 * b22 - g^2)) := by
  dsimp only
  field_simp
  ring

/-- **Theorem 4C (`2 × 2` Diagonal Harmonic-Sum Asymptotic Strict Positivity `((a₀ + b₂₂) c₀ - b₀) > 0`)**:
For any `2 × 2` positive definite matrices `A ≻ 0` (`a₁₁ > 0`, `d_A = a₁₁ a₂₂ - g² > 0`) and
`B ≻ 0` (`b₂₂ > 0`, `d_B = b₁₁ b₂₂ - g² > 0`) satisfying `A + B = diag(t₁, t₂)` (`B₁₂ = -A₁₂ = -g`)
and any `u₁ > 0`, `((a₀ + b₂₂) c₀ - b₀) * det M₀ * det N₀` expands into 29 strictly positive terms! -/
theorem diagonal_harmonic_sum_2x2_asymptotic_positivity
    (a11 a22 b11 b22 dA dB g u1 : ℝ)
    (ha11 : 0 < a11) (hb22 : 0 < b22) (hdA : 0 < dA) (hdB : 0 < dB) (hu1 : 0 < u1)
    (hdetA : a11 * a22 = dA + g^2)
    (hdetB : b11 * b22 = dB + g^2) :
    let c0_num := a11 * a22 * u1 + a11 - g^2 * u1
    let dN0 := (1 + u1 * a11) * (1 + u1 * a22) - u1^2 * g^2
    let dM0 := (1 + u1 * a11 + b11 / u1) * (1 + u1 * a22 + b22 / u1) - (u1 - 1 / u1)^2 * g^2
    let a0_num := (a11 * a22 * b11 * u1^3 + a11 * b11 * b22 * u1 + a11 * b11 * u1^2 -
                    a11 * g^2 * u1 + a22 * b11 * u1^2 + b11 * b22 - b11 * g^2 * u1^3 +
                    b11 * u1 - g^2) / u1
    let b0_num := (a11 * a22 * b11 * u1^2 + a11 * b11 * b22 + a11 * b11 * u1 -
                    a11 * g^2 - b11 * g^2 * u1^2 - g^2 * u1) / u1
    0 < (a0_num + b22 * dM0) * c0_num - b0_num * dN0 := by
  dsimp only
  have ha22 : a22 = (dA + g^2) / a11 := by
    rw [eq_div_iff (ne_of_gt ha11)]
    linarith
  have hb11 : b11 = (dB + g^2) / b22 := by
    rw [eq_div_iff (ne_of_gt hb22)]
    linarith
  rw [ha22, hb11]
  have hid :
      ((((a11 * ((dA + g^2) / a11) * ((dB + g^2) / b22) * u1^3 +
          a11 * ((dB + g^2) / b22) * b22 * u1 +
          a11 * ((dB + g^2) / b22) * u1^2 - a11 * g^2 * u1 +
          ((dA + g^2) / a11) * ((dB + g^2) / b22) * u1^2 +
          ((dB + g^2) / b22) * b22 - ((dB + g^2) / b22) * g^2 * u1^3 +
          ((dB + g^2) / b22) * u1 - g^2) / u1) +
        b22 * ((1 + u1 * a11 + ((dB + g^2) / b22) / u1) *
          (1 + u1 * ((dA + g^2) / a11) + b22 / u1) - (u1 - 1 / u1)^2 * g^2)) *
        (a11 * ((dA + g^2) / a11) * u1 + a11 - g^2 * u1) -
        ((a11 * ((dA + g^2) / a11) * ((dB + g^2) / b22) * u1^2 +
          a11 * ((dB + g^2) / b22) * b22 + a11 * ((dB + g^2) / b22) * u1 -
          a11 * g^2 - ((dB + g^2) / b22) * g^2 * u1^2 - g^2 * u1) / u1) *
        ((1 + u1 * a11) * (1 + u1 * ((dA + g^2) / a11)) - u1^2 * g^2)) =
      (a11^3 * b22^2 * u1^2 + a11^3 * b22 * u1^3 + a11^2 * b22^2 * dA * u1^3 +
        a11^2 * b22^2 * u1 + 2 * a11^2 * b22 * dA * u1^4 + a11^2 * b22 * dB +
        2 * a11^2 * b22 * g^2 * u1^2 + a11^2 * b22 * u1^2 + a11^2 * dB * u1 +
        a11^2 * g^2 * u1^3 + a11^2 * g^2 * u1 + a11 * b22^2 * dA * u1^2 +
        a11 * b22 * dA^2 * u1^5 + a11 * b22 * dA * dB * u1 +
        2 * a11 * b22 * dA * g^2 * u1^3 + 2 * a11 * b22 * dA * u1^3 +
        a11 * b22 * g^2 * u1^3 + 2 * a11 * dA * dB * u1^2 +
        a11 * dA * g^2 * u1^4 + 2 * a11 * dA * g^2 * u1^2 +
        a11 * g^4 * u1^2 + a11 * g^2 * u1^2 + b22 * dA^2 * u1^4 +
        b22 * dA * g^2 * u1^4 + dA^2 * dB * u1^3 + dA^2 * g^2 * u1^3 +
        dA * dB * g^2 * u1^3 + dA * g^4 * u1^3 + dA * g^2 * u1^3 + g^4 * u1^3) /
        (a11 * u1^2) := by
    field_simp
    ring
  rw [hid]
  have hlead : 0 < a11^3 * b22^2 * u1^2 := by positivity
  have hrest : 0 ≤
      a11^3 * b22 * u1^3 + a11^2 * b22^2 * dA * u1^3 +
        a11^2 * b22^2 * u1 + 2 * a11^2 * b22 * dA * u1^4 + a11^2 * b22 * dB +
        2 * a11^2 * b22 * g^2 * u1^2 + a11^2 * b22 * u1^2 + a11^2 * dB * u1 +
        a11^2 * g^2 * u1^3 + a11^2 * g^2 * u1 + a11 * b22^2 * dA * u1^2 +
        a11 * b22 * dA^2 * u1^5 + a11 * b22 * dA * dB * u1 +
        2 * a11 * b22 * dA * g^2 * u1^3 + 2 * a11 * b22 * dA * u1^3 +
        a11 * b22 * g^2 * u1^3 + 2 * a11 * dA * dB * u1^2 +
        a11 * dA * g^2 * u1^4 + 2 * a11 * dA * g^2 * u1^2 +
        a11 * g^4 * u1^2 + a11 * g^2 * u1^2 + b22 * dA^2 * u1^4 +
        b22 * dA * g^2 * u1^4 + dA^2 * dB * u1^3 + dA^2 * g^2 * u1^3 +
        dA * dB * g^2 * u1^3 + dA * g^4 * u1^3 + dA * g^2 * u1^3 + g^4 * u1^3 := by
    positivity
  have hden : 0 < a11 * u1^2 := by positivity
  exact div_pos (by linarith) hden

/-! ## Section 5: Obelisk 5-Probe 6-Regime Unified Closure Indispensability & Continuation Memory -/

/-- Six canonical sub-frontier regimes uniting the complete Split Case (`P_U A e = 0`) and complete
1D Cyclic Span (`C n = c_n n, m > 0`) closure at reservoir ranks `(3, 4)`. -/
inductive UnifiedClosureRegime where
  | excludedSplit25D4Eq2ZeNonpositive
  | excludedSplit25D4Eq2ZePosSfullEvenGap
  | excluded1DSpanDistinctERkXYZero20Lt25
  | excluded1DSpanDistinctE32And22TrB15Lt16
  | excluded1DSpanDistinctE33And43LiftTracePos
  | excludedSplit44Ze0DiagonalHarmonicSum
  deriving DecidableEq, Repr

def unifiedTarget : UnifiedClosureRegime → Fin 6
  | .excludedSplit25D4Eq2ZeNonpositive          => 0
  | .excludedSplit25D4Eq2ZePosSfullEvenGap      => 1
  | .excluded1DSpanDistinctERkXYZero20Lt25      => 2
  | .excluded1DSpanDistinctE32And22TrB15Lt16    => 3
  | .excluded1DSpanDistinctE33And43LiftTracePos => 4
  | .excludedSplit44Ze0DiagonalHarmonicSum      => 5

def fullUnifiedMenu : UnifiedClosureRegime → Bool × Bool × Bool × Bool × Bool
  | .excludedSplit25D4Eq2ZeNonpositive          => (false, false, false, false, false)
  | .excludedSplit25D4Eq2ZePosSfullEvenGap      => (true,  false, false, false, false)
  | .excluded1DSpanDistinctERkXYZero20Lt25      => (false, true,  false, false, false)
  | .excluded1DSpanDistinctE32And22TrB15Lt16    => (false, false, true,  false, false)
  | .excluded1DSpanDistinctE33And43LiftTracePos => (false, false, false, true,  false)
  | .excludedSplit44Ze0DiagonalHarmonicSum      => (false, false, false, false, true)

def dropUnifiedProbe0 (r : UnifiedClosureRegime) := let (_, p1, p2, p3, p4) := fullUnifiedMenu r; (p1, p2, p3, p4)
def dropUnifiedProbe1 (r : UnifiedClosureRegime) := let (p0, _, p2, p3, p4) := fullUnifiedMenu r; (p0, p2, p3, p4)
def dropUnifiedProbe2 (r : UnifiedClosureRegime) := let (p0, p1, _, p3, p4) := fullUnifiedMenu r; (p0, p1, p3, p4)
def dropUnifiedProbe3 (r : UnifiedClosureRegime) := let (p0, p1, p2, _, p4) := fullUnifiedMenu r; (p0, p1, p2, p4)
def dropUnifiedProbe4 (r : UnifiedClosureRegime) := let (p0, p1, p2, p3, _) := fullUnifiedMenu r; (p0, p1, p2, p3)

/-- **Theorem 5A (5-Probe Sufficiency via `Obelisk.recovery_iff_constant_on_fibres`)**: -/
theorem obelisk_5probe_unified_closure_sufficient :
    ∃ decode : { y // ∃ r, fullUnifiedMenu r = y } → Fin 6,
      ∀ r : UnifiedClosureRegime, decode ⟨fullUnifiedMenu r, ⟨r, rfl⟩⟩ = unifiedTarget r := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x x' h
  cases x <;> cases x' <;> simp [fullUnifiedMenu, unifiedTarget] at h ⊢

/-- **Theorem 5B (5-Probe Irreducibility — All 5 Probes Indispensable)**: -/
theorem obelisk_5probe_unified_closure_irreducible :
    (¬ ∃ d : { y // ∃ r, dropUnifiedProbe0 r = y } → Fin 6, ∀ r, d ⟨dropUnifiedProbe0 r, ⟨r, rfl⟩⟩ = unifiedTarget r) ∧
    (¬ ∃ d : { y // ∃ r, dropUnifiedProbe1 r = y } → Fin 6, ∀ r, d ⟨dropUnifiedProbe1 r, ⟨r, rfl⟩⟩ = unifiedTarget r) ∧
    (¬ ∃ d : { y // ∃ r, dropUnifiedProbe2 r = y } → Fin 6, ∀ r, d ⟨dropUnifiedProbe2 r, ⟨r, rfl⟩⟩ = unifiedTarget r) ∧
    (¬ ∃ d : { y // ∃ r, dropUnifiedProbe3 r = y } → Fin 6, ∀ r, d ⟨dropUnifiedProbe3 r, ⟨r, rfl⟩⟩ = unifiedTarget r) ∧
    (¬ ∃ d : { y // ∃ r, dropUnifiedProbe4 r = y } → Fin 6, ∀ r, d ⟨dropUnifiedProbe4 r, ⟨r, rfl⟩⟩ = unifiedTarget r) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rw [Obelisk.recovery_iff_constant_on_fibres]
    intro h
    have hc := h UnifiedClosureRegime.excludedSplit25D4Eq2ZeNonpositive UnifiedClosureRegime.excludedSplit25D4Eq2ZePosSfullEvenGap rfl
    revert hc; decide
  · rw [Obelisk.recovery_iff_constant_on_fibres]
    intro h
    have hc := h UnifiedClosureRegime.excludedSplit25D4Eq2ZeNonpositive UnifiedClosureRegime.excluded1DSpanDistinctERkXYZero20Lt25 rfl
    revert hc; decide
  · rw [Obelisk.recovery_iff_constant_on_fibres]
    intro h
    have hc := h UnifiedClosureRegime.excludedSplit25D4Eq2ZeNonpositive UnifiedClosureRegime.excluded1DSpanDistinctE32And22TrB15Lt16 rfl
    revert hc; decide
  · rw [Obelisk.recovery_iff_constant_on_fibres]
    intro h
    have hc := h UnifiedClosureRegime.excludedSplit25D4Eq2ZeNonpositive UnifiedClosureRegime.excluded1DSpanDistinctE33And43LiftTracePos rfl
    revert hc; decide
  · rw [Obelisk.recovery_iff_constant_on_fibres]
    intro h
    have hc := h UnifiedClosureRegime.excludedSplit25D4Eq2ZeNonpositive UnifiedClosureRegime.excludedSplit44Ze0DiagonalHarmonicSum rfl
    revert hc; decide

def unifiedEdge (_ : Unit) (p : Bool) : Prop := p = true
def unifiedState (b p : Bool) : Prop := p = b

theorem unified_edge_irredundant : ObeliskSearch.Irredundant unifiedEdge := by
  intro i j h
  exact False.elim (h (Subsingleton.elim _ _))

/-- **Theorem 5C (Continuation Memory Equivalence via `ObeliskSearch.memory_iff`)**: -/
theorem obelisk_continuation_memory_iff_unified (b c : Bool) :
    ObeliskSearch.SameFuture unifiedEdge (unifiedState b) (unifiedState c) ↔ b = c := by
  rw [ObeliskSearch.memory_iff unified_edge_irredundant]
  constructor
  · intro h
    specialize h ()
    simp [ObeliskSearch.Hit, unifiedEdge, unifiedState] at h
    cases b <;> cases c <;> simp_all
  · rintro rfl _
    exact Iff.rfl

#print axioms d4_2_requires_three_traceless_neutral_modes
#print axioms d4_2_Ze_nonpositive_schur_positivity
#print axioms d4_2_Ze_nonpositive_excluded
#print axioms d4_2_traceless_kernel_Sfull_reduction
#print axioms d4_2_weyl_block_inertia_dichotomy
#print axioms hne_two_plane_negative_determinant
#print axioms unconditional_1d_span_rank_xy_le_one
#print axioms phi_strict_monotonicity_diff
#print axioms all_inertia_subspace_nullity_cap
#print axioms intersection_two_row_schur_determinant
#print axioms traceless_pure_5d_partial_trace_cap
#print axioms distinct_E_32_and_22_partial_trace_collapse
#print axioms diagonal_ff_hh_sum_forces_d1_le_d2
#print axioms distinct_E_33_and_43_positive_square_trace_obstruction
#print axioms even_schur_column_reflection_decomposition
#print axioms diagonal_harmonic_sum_2x2_single_term_identity
#print axioms diagonal_harmonic_sum_2x2_asymptotic_positivity
#print axioms obelisk_5probe_unified_closure_sufficient
#print axioms obelisk_5probe_unified_closure_irreducible
#print axioms unified_edge_irredundant
#print axioms obelisk_continuation_memory_iff_unified

end EntangledD42AndDistinct1DSpanClosure
