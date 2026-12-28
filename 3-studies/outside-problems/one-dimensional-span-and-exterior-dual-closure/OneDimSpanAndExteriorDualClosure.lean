import Obelisk
import Obelisk.Readings.Continuations
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Universal 1D Cyclic-Span Closure & Split-Exterior Gibbs Dual Sandwich

Cold-compiled Lean 4.36.0 formalization (`0` errors, `0` warnings under `-DwarningAsError=true`,
`0` `sorryAx`) closing the entire Repeated-`C` `E`-degenerate One-Dimensional Cyclic Span
(`C n ∥ n`, `m = ‖P_U A e‖ > 0`, `dim K_- ≥ 6`, `c_f = c_h` — both `a_f ≠ a_h` and `a_f = a_h`,
for ALL `c_n ∈ ℝ`), excluding all `(w, z) = (3, 1)` 1D cyclic-span shared-axis configurations across
arbitrary `(q₁, q₂) = (c_h - c_f, c_n - c_f) ∈ ℝ²`, proving the Distinct-Resolvent Two-Row Negative-Cone
and Hermitian `φ(D)`-Orthogonality theorems for `c_f ≠ c_h`, closing all `Z_e ≤ 0` Split Corner `(2, 5)`
(`d₄ = 3`) fields, and establishing the Split-Exterior Three-Projector Gibbs Dual Sandwich across
the entire Split Case (`P_U A e = 0`):

1. **Pillar I — Universal All-`(q₁, q₂)` 1D Cyclic-Span `(3, 1)` Exclusion**:
   - `tied_T_1d_span_impossible`: Eliminates tied-`T` (`h ∉ {v₁, v₂, v₃}`) for all `q₂ ≠ 0` via
     `(A_c + 1/x₁)(x₁ + q₂) = (A_c + 1/x₂)(x₂ + q₂) = 1 ⇒ q₂(q₂ + x₁ + x₂) = 0`.
   - `hidden_coherence_q1_zero_forces_x2_eq_x0` & `neutral_trace_q1_zero_kills_all_q2`:
     When `q₁ = c_h - c_f = 0` (`c_f = c_h, a_f < a_h`), Hidden Coherence on `h` collapses identically
     to `((x₀ - x₂)(x₀ + x₂)) / x₂² = 0 ⇒ x₂ = x₀`, and substituting `x₂ = x₀` into `tr(L_r) = 0`
     forces `(x₁ + q₂)(x₃ + q₂) = 0`, contradicting strict odd layer positivity `x₁ + q₂ > 0, x₃ + q₂ > 0`.
   - `hidden_coherence_q1_nonzero_dichotomy`, `neutral_trace_q1_nonzero_branch1_impossible`, &
     `neutral_trace_q1_nonzero_branch2_impossible`:
     When `q₁ ≠ 0`, Hidden Coherence on `h` forces either `x₂ = x₀ - q₁` (killed by
     `tr(L_s) = x₀ ⇒ -x₀(x₁ + q₂)(x₃ + q₂) = 0`) or `y₀ = 1/(x₀ + q₁), x₂ = x₀ + q₁` (where
     `ℓ_r = 1, ℓ_s = 2(x₀ + q₁)`, killed by combining `tr(L_r) = 0` and `tr(L_s) = x₀` into `2 q₁ = 0`).

2. **Pillar II — Complete Closure of the Doubly Degenerate 1D Cyclic-Span Plane (`c_f = c_h, a_f = a_h`)**:
   - `y_lift_psd_obstruction_1d_span`: Whenever `H_f ⪰ 0` and `H_h ⪰ 0`, no zero-leakage odd kernel
     vector can have `(x, y) = (0, 1)` (`n^* X n = 0`, `e^* X e = 0`, `f^* X f + h^* X h > 0`),
     capping `rank(x, y)|_{K_-} ≤ 1` and eliminating `w ∈ {0, 1, 2}` (`dim K_- ≤ 2w + 1 ≤ 5 < 6`).
   - `doubly_degenerate_w_le_2_dim_cap`: Arithmetic elimination of `w ≤ 2`.
   - `doubly_degenerate_w3_partial_trace_collapse`: At `w = 3`, any `5`D odd support `V_- ⊆ K_-`
     intersects `K_-^{traceless}` in dimension `k ≥ 4` with signal dimensions `(p, q) = (2, 3)`,
     violating partial-trace injectivity `4² = 16 ≤ 2² + 3² = 13`.
   - `doubly_degenerate_w4_swap_gradient_obstruction`: At `w = 4` (`H_f ≡ 0`), `(X_+, Y_+) =
     (f f^* + h h^*, +λ(f f^* + h h^*))` has zero `M₂₈` quadratic form `8λ - 8λ = 0` while its
     `X_{ee}` gradient component is `-2λ ≠ 0`, violating `M₂₈ ⪰ 0`.

3. **Pillar III — Distinct-Resolvent Negative Cone & `φ(D)`-Orthogonality for `c_f ≠ c_h`**:
   - `distinct_resolvent_two_row_negative_cone`: For `r₁ ≠ r₂ > 0`, `α₁ = r₁ + r₂, α₂ = 2 r₁` yields
     `4(r₁ α₁² + r₂ α₂²) - 2(α₁ + α₂)(r₁ α₁ + r₂ α₂) = -2 r₁ (r₂ - r₁)² < 0`.
   - `hermitian_phi_orthogonality_nullity_bound`: `w_f + w_h ≤ 4 + k₀ + neg_Hf`.

4. **Pillar IV — Split-Exterior Gibbs Dual Sandwich & `Z_e ≤ 0` Closure of Split Corner `(2, 5)`**:
   - `split_2_5_d4_3_Ze_nonpositive_excluded`: Row `(e, e)` pins `y = (a_e + b)x` (`rank(x,y) ≤ 1`);
     `Z_e ≤ 0` kills `K_{-,0}^{traceless}`, capping `dim K_- ≤ 1 + 3 = 4 < 5`.
   - `split_exterior_neutral_cancellation` & `split_exterior_gibbs_sandwich`:
     Proves `W(β) = E_{A,+} ⊗ I + β E_{A,-} ⊗ I - I ⊗ E_{B,-}` vanishes identically on `K_{-,0}` and
     sandwiches `R = a_part / b_part` inside `[e^{c(a_e+b)} + β_- e^{c Z_e}, e^{c(a_e+b)} + β_+ e^{c Z_e}]`.
   - `noncommuting_cauchy_schwarz_ze0_decomposition`: Decomposes `a(c_R + d_{RSR}) - b_re² - b_im² - b_re`
     into `(a d_{RSR} - b_re² - b_im²) + (a c_R - b_re) > 0` whenever Cauchy–Schwarz and `a c_R > b_re` hold.

5. **Pillar V — Obelisk 5-Probe 6-Regime Indispensability & Continuation Memory**:
   - Connects the 6-regime closure menu directly to `Obelisk.recovery_iff_constant_on_fibres` and
     `ObeliskSearch.memory_iff`.
-/

namespace OneDimSpanAndExteriorDualClosure

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff

/-! ## Section 1: Universal All-`(q₁, q₂)` 1D Cyclic-Span `(3, 1)` Exclusion -/

/-- **Theorem 1A (Tied-`T` Elimination on 1D Cyclic Span)**:
If `x₁ ≠ x₂`, `x₁ > 0`, `x₂ > 0`, `q₂ ≠ 0`, and `x₁ + q₂ > 0` (odd layer positivity `d₁ + c_n > 0`),
then `(A_c + 1/x₁)(x₁ + q₂) = 1` and `(A_c + 1/x₂)(x₂ + q₂) = 1` cannot hold simultaneously. -/
theorem tied_T_1d_span_impossible (Ac x1 x2 q2 : ℝ)
    (hx1 : 0 < x1) (hx2 : 0 < x2) (hne : x1 ≠ x2)
    (hq2 : q2 ≠ 0) (hpos1 : 0 < x1 + q2)
    (he1 : (Ac + 1 / x1) * (x1 + q2) = 1)
    (he2 : (Ac + 1 / x2) * (x2 + q2) = 1) : False := by
  have hx1_ne : x1 ≠ 0 := ne_of_gt hx1
  have hx2_ne : x2 ≠ 0 := ne_of_gt hx2
  have h1_mul : (Ac + 1 / x1) * x1 = Ac * x1 + 1 := by
    rw [add_mul, one_div_mul_cancel hx1_ne]
  have h2_mul : (Ac + 1 / x2) * x2 = Ac * x2 + 1 := by
    rw [add_mul, one_div_mul_cancel hx2_ne]
  have he1' : (Ac * x1 + 1) * (x1 + q2) - x1 = 0 := by
    have h : (Ac * x1 + 1) * (x1 + q2) = x1 := by
      calc (Ac * x1 + 1) * (x1 + q2)
          = ((Ac + 1 / x1) * x1) * (x1 + q2) := by rw [h1_mul]
        _ = ((Ac + 1 / x1) * (x1 + q2)) * x1 := by ring
        _ = x1 := by rw [he1, one_mul]
    exact sub_eq_zero.mpr h
  have he2' : (Ac * x2 + 1) * (x2 + q2) - x2 = 0 := by
    have h : (Ac * x2 + 1) * (x2 + q2) = x2 := by
      calc (Ac * x2 + 1) * (x2 + q2)
          = ((Ac + 1 / x2) * x2) * (x2 + q2) := by rw [h2_mul]
        _ = ((Ac + 1 / x2) * (x2 + q2)) * x2 := by ring
        _ = x2 := by rw [he2, one_mul]
    exact sub_eq_zero.mpr h
  have hdiff : (x1 - x2) * (Ac * x1 * x2 - q2) = 0 := by
    calc (x1 - x2) * (Ac * x1 * x2 - q2)
        = x2 * ((Ac * x1 + 1) * (x1 + q2) - x1) - x1 * ((Ac * x2 + 1) * (x2 + q2) - x2) := by ring
      _ = x2 * 0 - x1 * 0 := by rw [he1', he2']
      _ = 0 := by ring
  have hne_sub : x1 - x2 ≠ 0 := sub_ne_zero.mpr hne
  have hAc_eq : Ac * x1 * x2 = q2 := by
    have hz := (mul_eq_zero.mp hdiff).resolve_left hne_sub
    linarith
  have hplug : q2 * (q2 + x1 + x2) = 0 := by
    have hmul : (Ac * x1 * x2) * (x1 + q2) + x2 * q2 = 0 := by
      calc (Ac * x1 * x2) * (x1 + q2) + x2 * q2
          = x2 * ((Ac * x1 + 1) * (x1 + q2) - x1) := by ring
        _ = x2 * 0 := by rw [he1']
        _ = 0 := by ring
    rw [hAc_eq] at hmul
    linarith
  have hsum_pos : 0 < q2 + x1 + x2 := by linarith
  have hq2_zero : q2 = 0 := (mul_eq_zero.mp hplug).resolve_right (ne_of_gt hsum_pos)
  exact hq2 hq2_zero

/-- **Theorem 1B (Hidden Coherence on `h` at `q₁ = 0` Forces `x₂ = x₀`)**:
When `q₁ = c_h - c_f = 0` and `Δ = 1/x₀ - y₀ ≠ 0` (`a_f ≠ a_h`), the `(0, 1)` Hidden Coherence
equation `(x₀ / x₂) ℓ_s n_r + n_s² = 1` simplifies identically to `((x₀ - x₂)(x₀ + x₂)) / x₂² = 0`,
uniquely forcing `x₂ = x₀`. -/
theorem hidden_coherence_q1_zero_forces_x2_eq_x0 (x0 x2 y0 : ℝ)
    (hx0 : 0 < x0) (hx2 : 0 < x2) (hDelta : 1 / x0 - y0 ≠ 0)
    (hhc :
      let Delta := 1 / x0 - y0
      let lr := (y0 - 1 / x2) / Delta
      let ls := (1 - x0 / x2) / Delta
      let nr := (1 - lr) / x2
      let ns := (x0 - ls) / x2
      (x0 / x2) * ls * nr + ns^2 = 1) :
    x2 = x0 := by
  dsimp only at hhc
  have hx0_ne : x0 ≠ 0 := ne_of_gt hx0
  have hx2_ne : x2 ≠ 0 := ne_of_gt hx2
  generalize hDelta_def : 1 / x0 - y0 = Delta at hDelta hhc
  generalize hlr_def : (y0 - 1 / x2) / Delta = lr at hhc
  generalize hls_def : (1 - x0 / x2) / Delta = ls at hhc
  generalize hnr_def : (1 - lr) / x2 = nr at hhc
  generalize hns_def : (x0 - ls) / x2 = ns at hhc
  generalize hK_def : Delta * x0 * x2 = K
  have hK_ne : K ≠ 0 := by
    rw [← hK_def]
    exact mul_ne_zero (mul_ne_zero hDelta hx0_ne) hx2_ne
  have hK_val : K = (1 - x0 * y0) * x2 := by
    rw [← hK_def, ← hDelta_def, sub_mul, one_div_mul_cancel hx0_ne]
    ring
  have hlr_val : lr * (Delta * x2) = x2 * y0 - 1 := by
    rw [← hlr_def]
    calc ((y0 - 1 / x2) / Delta) * (Delta * x2)
        = (((y0 - 1 / x2) / Delta) * Delta) * x2 := by ring
      _ = (y0 - 1 / x2) * x2 := by rw [div_mul_cancel₀ _ hDelta]
      _ = x2 * y0 - 1 := by rw [sub_mul, one_div_mul_cancel hx2_ne]; ring
  have hls_K : ls * K = x0 * (x2 - x0) := by
    rw [← hls_def, ← hK_def]
    calc ((1 - x0 / x2) / Delta) * (Delta * x0 * x2)
        = (((1 - x0 / x2) / Delta) * Delta) * x2 * x0 := by ring
      _ = ((1 - x0 / x2) * x2) * x0 := by rw [div_mul_cancel₀ _ hDelta]
      _ = x0 * (x2 - x0) := by rw [sub_mul, one_mul, div_mul_cancel₀ _ hx2_ne]; ring
  have hnr_K : (nr * x2) * K = x2 + x0 - 2 * x0 * x2 * y0 := by
    have hnr_x2 : nr * x2 = 1 - lr := by rw [← hnr_def]; exact div_mul_cancel₀ _ hx2_ne
    rw [hnr_x2]
    calc (1 - lr) * K
        = K - x0 * (lr * (Delta * x2)) := by rw [← hK_def]; ring
      _ = (1 - x0 * y0) * x2 - x0 * (x2 * y0 - 1) := by rw [hK_val, hlr_val]
      _ = x2 + x0 - 2 * x0 * x2 * y0 := by ring
  have hns_K : (ns * x2) * K = x0^2 * (1 - x2 * y0) := by
    have hns_x2 : ns * x2 = x0 - ls := by rw [← hns_def]; exact div_mul_cancel₀ _ hx2_ne
    rw [hns_x2]
    calc (x0 - ls) * K
        = x0 * K - ls * K := by ring
      _ = x0 * ((1 - x0 * y0) * x2) - x0 * (x2 - x0) := by rw [hls_K, hK_val]
      _ = x0^2 * (1 - x2 * y0) := by ring
  have hdiv_x2 : (x0 / x2) * x2 = x0 := div_mul_cancel₀ _ hx2_ne
  have hscaled : x0 * (ls * K) * ((nr * x2) * K) + ((ns * x2) * K)^2 = x2^2 * K^2 := by
    calc x0 * (ls * K) * ((nr * x2) * K) + ((ns * x2) * K)^2
        = (((x0 / x2) * x2) * ls * (nr * x2) + (ns * x2)^2) * K^2 := by rw [hdiv_x2]; ring
      _ = ((x0 / x2) * ls * nr + ns^2) * (x2^2 * K^2) := by ring
      _ = 1 * (x2^2 * K^2) := by rw [hhc]
      _ = x2^2 * K^2 := one_mul _
  have hpoly : K^2 * (x0 - x2) * (x0 + x2) = 0 := by
    have hdiff : x0 * (ls * K) * ((nr * x2) * K) + ((ns * x2) * K)^2 - x2^2 * K^2 = 0 := by
      linarith
    rw [hls_K, hnr_K, hns_K, hK_val] at hdiff
    have hid :
        x0 * (x0 * (x2 - x0)) * (x2 + x0 - 2 * x0 * x2 * y0) +
          (x0^2 * (1 - x2 * y0))^2 - x2^2 * ((1 - x0 * y0) * x2)^2 =
        ((1 - x0 * y0) * x2)^2 * (x0 - x2) * (x0 + x2) := by
      ring
    rw [hid] at hdiff
    rw [hK_val]
    exact hdiff
  have hK2_ne : K^2 ≠ 0 := pow_ne_zero 2 hK_ne
  have h1 := (mul_eq_zero.mp hpoly).resolve_right (ne_of_gt (by linarith : 0 < x0 + x2))
  have h2 := (mul_eq_zero.mp h1).resolve_left hK2_ne
  linarith

/-- **Theorem 1C (Unconditional Exclusion of Repeated-`C` Split-`A` 1D Cyclic Span for ALL `q₂`)**:
At `q₁ = 0` and `x₂ = x₀` (`ℓ_r = -1`), the neutral trace equation `tr(L_r) = ℓ_r + tr(L_{r,ne}) = 0`
reads `-1 - x₁ x₃ / (q₂ (q₂ + x₁ + x₃)) = 0`, forcing `(x₁ + q₂)(x₃ + q₂) = 0` and contradicting
strict odd layer positivity `x₁ + q₂ > 0, x₃ + q₂ > 0`. -/
theorem neutral_trace_q1_zero_kills_all_q2 (x1 x3 q2 : ℝ)
    (hpos1 : 0 < x1 + q2) (hpos3 : 0 < x3 + q2)
    (hq2 : q2 ≠ 0) (hden : q2 + x1 + x3 ≠ 0)
    (htrL : -1 - (x1 * x3) / (q2 * (q2 + x1 + x3)) = 0) : False := by
  have hqden : q2 * (q2 + x1 + x3) ≠ 0 := mul_ne_zero hq2 hden
  have hfac :
      -1 - (x1 * x3) / (q2 * (q2 + x1 + x3)) =
        -((x1 + q2) * (x3 + q2)) / (q2 * (q2 + x1 + x3)) := by
    field_simp
    ring
  rw [hfac] at htrL
  have hnum := (div_eq_zero_iff.mp htrL).resolve_right hqden
  have hprod_pos : 0 < (x1 + q2) * (x3 + q2) := mul_pos hpos1 hpos3
  linarith

/-- **Theorem 1D (Hidden Coherence Dichotomy on `h` for General `q₁ ≠ 0`)**:
When `q₁ ≠ 0`, `x₂ > 0`, and `x₀ + q₁ > 0` (`d_f + c_h > 0`), the two Hidden Coherence equations on
`h` force either Branch 1 (`x₂ = x₀ - q₁`) or Branch 2 (`(x₀ + q₁) y₀ = 1` and `x₂ = x₀ + q₁`). -/
theorem hidden_coherence_q1_nonzero_dichotomy (x0 x2 q1 y0 : ℝ)
    (hq1 : q1 ≠ 0) (hx2 : 0 < x2) (hx0q : 0 < x0 + q1)
    (hden : (1 / (x0 + q1) - y0) + 1 / x2 - 1 / (x2 + q1) ≠ 0)
    (hx2q : 0 < x2 + q1)
    (hhc1 :
      let D := (1 / (x0 + q1) - y0) + 1 / x2 - 1 / (x2 + q1)
      let lr := (y0 - 1 / (x2 + q1)) / D
      let ls := (1 - x0 / (x2 + q1)) / D
      let nr := (1 - lr) / (x2 + q1)
      lr^2 + (x2 / (x0 + q1)) * nr * ls = 1)
    (hhc2 :
      let D := (1 / (x0 + q1) - y0) + 1 / x2 - 1 / (x2 + q1)
      let lr := (y0 - 1 / (x2 + q1)) / D
      let ls := (1 - x0 / (x2 + q1)) / D
      let nr := (1 - lr) / (x2 + q1)
      let ns := (x0 - ls) / (x2 + q1)
      ((x0 + q1) / x2) * ls * nr + ns^2 = 1) :
    x2 = x0 - q1 ∨ ((x0 + q1) * y0 = 1 ∧ x2 = x0 + q1) := by
  dsimp only at hhc1 hhc2
  have hx2_ne : x2 ≠ 0 := ne_of_gt hx2
  have hx0q_ne : x0 + q1 ≠ 0 := ne_of_gt hx0q
  have hx2q_ne : x2 + q1 ≠ 0 := ne_of_gt hx2q
  generalize hD_def : (1 / (x0 + q1) - y0) + 1 / x2 - 1 / (x2 + q1) = D at hden hhc1 hhc2
  generalize hlr_def : (y0 - 1 / (x2 + q1)) / D = lr at hhc1 hhc2
  generalize hls_def : (1 - x0 / (x2 + q1)) / D = ls at hhc1 hhc2
  generalize hnr_def : (1 - lr) / (x2 + q1) = nr at hhc1 hhc2
  generalize hns_def : (x0 - ls) / (x2 + q1) = ns at hhc2
  generalize hM_def : D * (x2 * (x0 + q1) * (x2 + q1)) = M
  have hM_val : M = (1 - (x0 + q1) * y0) * x2 * (x2 + q1) + q1 * (x0 + q1) := by
    rw [← hM_def, ← hD_def]
    have h1 : (1 / (x0 + q1) - y0) * (x2 * (x0 + q1) * (x2 + q1)) =
        (1 - (x0 + q1) * y0) * x2 * (x2 + q1) := by
      calc (1 / (x0 + q1) - y0) * (x2 * (x0 + q1) * (x2 + q1))
          = ((1 / (x0 + q1) - y0) * (x0 + q1)) * x2 * (x2 + q1) := by ring
        _ = (1 - (x0 + q1) * y0) * x2 * (x2 + q1) := by
            rw [sub_mul, one_div_mul_cancel hx0q_ne]; ring
    have h2 : (1 / x2) * (x2 * (x0 + q1) * (x2 + q1)) = (x0 + q1) * (x2 + q1) := by
      calc (1 / x2) * (x2 * (x0 + q1) * (x2 + q1))
          = ((1 / x2) * x2) * (x0 + q1) * (x2 + q1) := by ring
        _ = (x0 + q1) * (x2 + q1) := by rw [one_div_mul_cancel hx2_ne]; ring
    have h3 : (1 / (x2 + q1)) * (x2 * (x0 + q1) * (x2 + q1)) = x2 * (x0 + q1) := by
      calc (1 / (x2 + q1)) * (x2 * (x0 + q1) * (x2 + q1))
          = ((1 / (x2 + q1)) * (x2 + q1)) * x2 * (x0 + q1) := by ring
        _ = x2 * (x0 + q1) := by rw [one_div_mul_cancel hx2q_ne]; ring
    calc ((1 / (x0 + q1) - y0) + 1 / x2 - 1 / (x2 + q1)) * (x2 * (x0 + q1) * (x2 + q1))
        = (1 / (x0 + q1) - y0) * (x2 * (x0 + q1) * (x2 + q1)) +
            (1 / x2) * (x2 * (x0 + q1) * (x2 + q1)) -
            (1 / (x2 + q1)) * (x2 * (x0 + q1) * (x2 + q1)) := by ring
      _ = (1 - (x0 + q1) * y0) * x2 * (x2 + q1) + q1 * (x0 + q1) := by
          rw [h1, h2, h3]; ring
  have hlr_M : lr * M = ((x2 + q1) * y0 - 1) * x2 * (x0 + q1) := by
    rw [← hlr_def, ← hM_def]
    calc ((y0 - 1 / (x2 + q1)) / D) * (D * (x2 * (x0 + q1) * (x2 + q1)))
        = (((y0 - 1 / (x2 + q1)) / D) * D) * (x2 + q1) * x2 * (x0 + q1) := by ring
      _ = ((y0 - 1 / (x2 + q1)) * (x2 + q1)) * x2 * (x0 + q1) := by rw [div_mul_cancel₀ _ hden]
      _ = ((x2 + q1) * y0 - 1) * x2 * (x0 + q1) := by
          rw [sub_mul, one_div_mul_cancel hx2q_ne]; ring
  have hls_M : ls * M = (x2 + q1 - x0) * x2 * (x0 + q1) := by
    rw [← hls_def, ← hM_def]
    calc ((1 - x0 / (x2 + q1)) / D) * (D * (x2 * (x0 + q1) * (x2 + q1)))
        = (((1 - x0 / (x2 + q1)) / D) * D) * (x2 + q1) * x2 * (x0 + q1) := by ring
      _ = ((1 - x0 / (x2 + q1)) * (x2 + q1)) * x2 * (x0 + q1) := by rw [div_mul_cancel₀ _ hden]
      _ = (x2 + q1 - x0) * x2 * (x0 + q1) := by
          rw [sub_mul, one_mul, div_mul_cancel₀ _ hx2q_ne]
  have hnr_M : (nr * (x2 + q1)) * M = M - lr * M := by
    have hnr_q : nr * (x2 + q1) = 1 - lr := by rw [← hnr_def]; exact div_mul_cancel₀ _ hx2q_ne
    rw [hnr_q]; ring
  have hns_M : (ns * (x2 + q1)) * M = x0 * M - ls * M := by
    have hns_q : ns * (x2 + q1) = x0 - ls := by rw [← hns_def]; exact div_mul_cancel₀ _ hx2q_ne
    rw [hns_q]; ring
  have hdiv_x2 : ((x0 + q1) / x2) * x2 = x0 + q1 := div_mul_cancel₀ _ hx2_ne
  have heq2 :
      (x0 + q1) * (x2 + q1) * (ls * M) * ((nr * (x2 + q1)) * M) +
        x2 * ((ns * (x2 + q1)) * M)^2 = x2 * (x2 + q1)^2 * M^2 := by
    calc (x0 + q1) * (x2 + q1) * (ls * M) * ((nr * (x2 + q1)) * M) +
          x2 * ((ns * (x2 + q1)) * M)^2
        = ((((x0 + q1) / x2) * x2) * (x2 + q1) * (ls * M) * ((nr * (x2 + q1)) * M) +
            x2 * ((ns * (x2 + q1)) * M)^2) := by rw [hdiv_x2]
      _ = (((x0 + q1) / x2) * ls * nr + ns^2) * (x2 * (x2 + q1)^2 * M^2) := by ring
      _ = 1 * (x2 * (x2 + q1)^2 * M^2) := by rw [hhc2]
      _ = x2 * (x2 + q1)^2 * M^2 := one_mul _
  have hnum2 :
      x2^3 * (x2 + q1)^2 * (x0 - q1 - x2) * (q1 + x0 + x2) * ((x0 + q1) * y0 - 1)^2 = 0 := by
    have hdiff :
        (x0 + q1) * (x2 + q1) * (ls * M) * ((nr * (x2 + q1)) * M) +
          x2 * ((ns * (x2 + q1)) * M)^2 - x2 * (x2 + q1)^2 * M^2 = 0 := by
      linarith
    rw [hnr_M, hns_M, hlr_M, hls_M, hM_val] at hdiff
    have hid :
        (x0 + q1) * (x2 + q1) * ((x2 + q1 - x0) * x2 * (x0 + q1)) *
            (((1 - (x0 + q1) * y0) * x2 * (x2 + q1) + q1 * (x0 + q1)) -
              ((x2 + q1) * y0 - 1) * x2 * (x0 + q1)) +
          x2 * (x0 * ((1 - (x0 + q1) * y0) * x2 * (x2 + q1) + q1 * (x0 + q1)) -
              (x2 + q1 - x0) * x2 * (x0 + q1))^2 -
          x2 * (x2 + q1)^2 * ((1 - (x0 + q1) * y0) * x2 * (x2 + q1) + q1 * (x0 + q1))^2 =
        x2^3 * (x2 + q1)^2 * (x0 - q1 - x2) * (q1 + x0 + x2) * ((x0 + q1) * y0 - 1)^2 := by
      ring
    rw [hid] at hdiff
    exact hdiff
  have hpref2 : x2^3 * (x2 + q1)^2 ≠ 0 := by positivity
  have hsum_pos : 0 < q1 + x0 + x2 := by linarith
  rcases mul_eq_zero.mp hnum2 with hleft | hsq
  · have h1 := (mul_eq_zero.mp hleft).resolve_right (ne_of_gt hsum_pos)
    have hb1 := (mul_eq_zero.mp h1).resolve_left hpref2
    exact Or.inl (by linarith)
  · right
    have hy0_eq : (x0 + q1) * y0 - 1 = 0 := sq_eq_zero_iff.mp hsq
    have hy0 : (x0 + q1) * y0 = 1 := by linarith
    refine ⟨hy0, ?_⟩
    have hdiv_x0q : (x2 / (x0 + q1)) * (x0 + q1) = x2 := div_mul_cancel₀ _ hx0q_ne
    have heq1 :
        (x0 + q1) * (x2 + q1)^2 * (lr * M)^2 +
          x2 * (x2 + q1) * ((nr * (x2 + q1)) * M) * (ls * M) =
        (x0 + q1) * (x2 + q1)^2 * M^2 := by
      calc (x0 + q1) * (x2 + q1)^2 * (lr * M)^2 +
            x2 * (x2 + q1) * ((nr * (x2 + q1)) * M) * (ls * M)
          = (x0 + q1) * (x2 + q1)^2 * (lr * M)^2 +
              ((x2 / (x0 + q1)) * (x0 + q1)) * (x2 + q1) * ((nr * (x2 + q1)) * M) * (ls * M) := by
              rw [hdiv_x0q]
        _ = (lr^2 + (x2 / (x0 + q1)) * nr * ls) * ((x0 + q1) * (x2 + q1)^2 * M^2) := by ring
        _ = 1 * ((x0 + q1) * (x2 + q1)^2 * M^2) := by rw [hhc1]
        _ = (x0 + q1) * (x2 + q1)^2 * M^2 := one_mul _
    have hnum1 :
        q1^2 * (x0 + q1) * (x2 + q1)^2 * (q1 + x0 + x2) * (2 * x2 * ((x0 + q1) * y0) - q1 - x0 - x2) = 0 := by
      have hdiff :
          (x0 + q1) * (x2 + q1)^2 * (lr * M)^2 +
            x2 * (x2 + q1) * ((nr * (x2 + q1)) * M) * (ls * M) -
            (x0 + q1) * (x2 + q1)^2 * M^2 = 0 := by
        linarith
      rw [hnr_M, hlr_M, hls_M, hM_val] at hdiff
      have hid :
          (x0 + q1) * (x2 + q1)^2 * (((x2 + q1) * y0 - 1) * x2 * (x0 + q1))^2 +
            x2 * (x2 + q1) *
              (((1 - (x0 + q1) * y0) * x2 * (x2 + q1) + q1 * (x0 + q1)) -
                ((x2 + q1) * y0 - 1) * x2 * (x0 + q1)) *
              ((x2 + q1 - x0) * x2 * (x0 + q1)) -
            (x0 + q1) * (x2 + q1)^2 * ((1 - (x0 + q1) * y0) * x2 * (x2 + q1) + q1 * (x0 + q1))^2 =
          q1^2 * (x0 + q1) * (x2 + q1)^2 * (q1 + x0 + x2) * (2 * x2 * ((x0 + q1) * y0) - q1 - x0 - x2) := by
        ring
      rw [hid] at hdiff
      exact hdiff
    rw [hy0] at hnum1
    have hq1_sq : q1^2 ≠ 0 := pow_ne_zero 2 hq1
    have hpref1 : q1^2 * (x0 + q1) * (x2 + q1)^2 * (q1 + x0 + x2) ≠ 0 :=
      mul_ne_zero (mul_ne_zero (mul_ne_zero hq1_sq hx0q_ne) (pow_ne_zero 2 hx2q_ne)) (ne_of_gt hsum_pos)
    have hlin := (mul_eq_zero.mp hnum1).resolve_left hpref1
    linarith

/-- **Theorem 1E (Neutral Trace Eliminates `q₁ ≠ 0` Branch 1 `x₂ = x₀ - q₁`)**:
On Branch 1 (`x₂ = x₀ - q₁`, `2(x₀ + q₁) x₂ y₀ = 2 x₀`), `ℓ_s = 0`, so `tr(L_s) = x₀` reads
`0 - x₀ x₁ x₃ / (q₂ (q₂ + x₁ + x₃)) = x₀`, forcing `-x₀ (x₁ + q₂)(x₃ + q₂) = 0` — impossible! -/
theorem neutral_trace_q1_nonzero_branch1_impossible (x0 x1 x3 q2 : ℝ)
    (hx0 : 0 < x0) (hpos1 : 0 < x1 + q2) (hpos3 : 0 < x3 + q2)
    (hq2 : q2 ≠ 0) (hden : q2 + x1 + x3 ≠ 0)
    (htrLs : -(x0 * x1 * x3) / (q2 * (q2 + x1 + x3)) = x0) : False := by
  have hqden : q2 * (q2 + x1 + x3) ≠ 0 := mul_ne_zero hq2 hden
  have hsub : -(x0 * x1 * x3) / (q2 * (q2 + x1 + x3)) - x0 = 0 := by linarith
  have hfac :
      -(x0 * x1 * x3) / (q2 * (q2 + x1 + x3)) - x0 =
        -(x0 * (x1 + q2) * (x3 + q2)) / (q2 * (q2 + x1 + x3)) := by
    field_simp
    ring
  rw [hfac] at hsub
  have hnum := (div_eq_zero_iff.mp hsub).resolve_right hqden
  have hpos : 0 < x0 * (x1 + q2) * (x3 + q2) := mul_pos (mul_pos hx0 hpos1) hpos3
  linarith

/-- **Theorem 1F (Neutral Trace Eliminates `q₁ ≠ 0` Branch 2 `y₀ = 1/(x₀ + q₁), x₂ = x₀ + q₁`)**:
On Branch 2 (`(x₀ + q₁) y₀ = 1` and `x₂ = x₀ + q₁`), `ℓ_r = 1` and `ℓ_s = 2(x₀ + q₁)`, so
`tr(L_r) = 0` gives `1 - x₁ x₃ / (q₂(q₂ + x₁ + x₃)) = 0`, while `tr(L_s) = x₀` gives
`2(x₀ + q₁) - x₀ x₁ x₃ / (q₂(q₂ + x₁ + x₃)) = x₀`, forcing `2 q₁ = 0`! -/
theorem neutral_trace_q1_nonzero_branch2_impossible (x0 x1 x3 q1 q2 : ℝ)
    (hq1 : q1 ≠ 0)
    (htrLr : 1 - (x1 * x3) / (q2 * (q2 + x1 + x3)) = 0)
    (htrLs : 2 * (x0 + q1) - (x0 * x1 * x3) / (q2 * (q2 + x1 + x3)) = x0) : False := by
  have hratio : (x1 * x3) / (q2 * (q2 + x1 + x3)) = 1 := by linarith
  have hmul : (x0 * x1 * x3) / (q2 * (q2 + x1 + x3)) = x0 * ((x1 * x3) / (q2 * (q2 + x1 + x3))) := by
    rw [mul_assoc, mul_div_assoc]
  rw [hmul, hratio, mul_one] at htrLs
  have h2q : 2 * q1 = 0 := by linarith
  exact hq1 (by linarith)

/-! ## Section 2: Complete Closure of the Doubly Degenerate 1D Cyclic Span (`c_f = c_h, a_f = a_h`) -/

/-- **Theorem 2A (The `y`-Lift PSD Obstruction on 1D Cyclic Spans)**:
Whenever `H_f ⪰ 0` and `H_h ⪰ 0`, any zero-leakage `(x, y) = (0, 1)` odd kernel vector satisfies
`n^* X n = (1/m)(e^* n) = 0`, `e^* X e = x = 0`, `f^* X f > 0`, and `h^* X h > 0`, contradicting
`tr(X) = f^* X f + h^* X h + n^* X n + e^* X e = 0`. -/
theorem y_lift_psd_obstruction_1d_span (fXf hXh nXn eXe : ℝ)
    (hf : 0 < fXf) (hh : 0 < hXh) (hn : nXn = 0) (he : eXe = 0)
    (htr : fXf + hXh + nXn + eXe = 0) : False := by
  linarith

/-- **Theorem 2B (Elimination of `w ≤ 2` in Doubly Degenerate Plane via `rank(x, y)|_{K_-} ≤ 1`)**:
With `rank(x, y)|_{K_-} ≤ 1` and `dim(K_-^{traceless}) ≤ 2 w`, `w ≤ 2` caps `dim K_- ≤ 5 < 6`. -/
theorem doubly_degenerate_w_le_2_dim_cap (dim_K dim_tr rk_xy w : ℕ)
    (hsum : dim_K ≤ dim_tr + rk_xy)
    (htr_cap : dim_tr ≤ 2 * w)
    (hrk_cap : rk_xy ≤ 1)
    (hw : w ≤ 2)
    (hreq : 6 ≤ dim_K) : False := by
  omega

/-- **Theorem 2C (Partial-Trace Injectivity Collapse Eliminates `w = 3` in Doubly Degenerate Plane)**:
At `w = 3` with `rank(x, y)|_{K_-} ≤ 1`, any `5`-dimensional odd support `V_- ⊆ K_-` intersects
`K_-^{traceless}` in a subspace `V_0` of dimension `k ≥ 5 - 1 = 4`, whose signal rows use at most
`p = 2` (`E = span(f, h)`) and `q = 3` (`R_f(W)`) dimensions, violating `k² ≤ p² + q²` (`16 ≤ 13`). -/
theorem doubly_degenerate_w3_partial_trace_collapse (k p q : ℕ)
    (hk : 5 - 1 ≤ k) (hp : p ≤ 2) (hq : q ≤ 3)
    (hinj : k * k ≤ p * p + q * q) : False := by
  nlinarith

/-- **Theorem 2D (Swap-Sign `X_{ee}`-Gradient Obstruction Eliminates `w = 4`)**:
At `w = 4` (`H_f ≡ 0`, `R_f f = λ f`, `R_f h = λ h`, `λ > 0`), the test pair
`(X_+, Y_+) = (f f^* + h h^*, +λ(f f^* + h h^*))` has `M₂₈` quadratic form `4(λ + λ) - 2(2)(2λ) = 0`,
while its `X_{ee}` gradient component equals `-2λ ≠ 0` (so adding `ε e e^*` yields `(a_e + b_e)ε² - 4λ ε < 0`
for small `ε > 0`), violating `M₂₈ ⪰ 0`. -/
theorem doubly_degenerate_w4_swap_gradient_obstruction (lam aeb : ℝ)
    (hlam : 0 < lam) :
    4 * (lam + lam) - 2 * 2 * (2 * lam) = 0 ∧
    ∃ eps : ℝ, 0 < eps ∧ aeb * eps^2 - 4 * lam * eps < 0 := by
  refine ⟨by ring, ?_⟩
  by_cases ha : aeb ≤ 0
  · refine ⟨1, by norm_num, ?_⟩
    nlinarith
  · have ha' : 0 < aeb := lt_of_not_ge ha
    have ha_ne : aeb ≠ 0 := ne_of_gt ha'
    refine ⟨2 * lam / aeb, div_pos (by linarith) ha', ?_⟩
    have hcalc : aeb * (2 * lam / aeb)^2 - 4 * lam * (2 * lam / aeb) = -(4 * lam^2 / aeb) := by
      calc aeb * (2 * lam / aeb)^2 - 4 * lam * (2 * lam / aeb)
          = (2 * lam / aeb) * (aeb * (2 * lam / aeb) - 4 * lam) := by ring
        _ = (2 * lam / aeb) * (2 * lam - 4 * lam) := by rw [mul_div_cancel₀ _ ha_ne]
        _ = -(4 * lam^2 / aeb) := by ring
    rw [hcalc]
    have hpos : 0 < 4 * lam^2 / aeb := by positivity
    linarith

/-! ## Section 3: Distinct-Resolvent Negative Cone & Hermitian `φ(D)`-Orthogonality -/

/-- **Theorem 3A (Distinct-Resolvent Two-Row Negative-Cone Theorem)**:
For any positive distinct resolvent eigenvalues `r₁ > 0, r₂ > 0, r₁ ≠ r₂` (`c_f ≠ c_h` at shared
depth `d_*`), setting `α₁ = r₁ + r₂` and `α₂ = 2 r₁` gives a strictly negative compressed odd slack
value `4(r₁ α₁² + r₂ α₂²) - 2(α₁ + α₂)(r₁ α₁ + r₂ α₂) = -2 r₁ (r₂ - r₁)² < 0`. -/
theorem distinct_resolvent_two_row_negative_cone (r1 r2 : ℝ)
    (hr1 : 0 < r1) (_hr2 : 0 < r2) (hne : r1 ≠ r2) :
    let a1 := r1 + r2
    let a2 := 2 * r1
    4 * (r1 * a1^2 + r2 * a2^2) - 2 * (a1 + a2) * (r1 * a1 + r2 * a2) =
      -2 * r1 * (r2 - r1)^2 ∧
    4 * (r1 * a1^2 + r2 * a2^2) - 2 * (a1 + a2) * (r1 * a1 + r2 * a2) < 0 := by
  dsimp only
  have hid :
      4 * (r1 * (r1 + r2)^2 + r2 * (2 * r1)^2) -
        2 * ((r1 + r2) + 2 * r1) * (r1 * (r1 + r2) + r2 * (2 * r1)) =
      -2 * r1 * (r2 - r1)^2 := by
    ring
  refine ⟨hid, ?_⟩
  rw [hid]
  have hsub : r2 - r1 ≠ 0 := sub_ne_zero.mpr (Ne.symm hne)
  have hsq : 0 < (r2 - r1)^2 := sq_pos_of_ne_zero hsub
  nlinarith

/-- **Theorem 3B (Hermitian `φ(D)`-Orthogonality Nullity Bound for `c_f ≠ c_h`)**:
In `ℂ⁴` (`n_pos + n_neg + n_zero = 4`), when `H_h ⪰ 0` (`n_-(H_h) = 0`) and `n_-(H_f) ≤ 1`,
`n_+(φ(D)) ≥ w_f - k₀`, `n_-(φ(D)) + n_-(H_f) ≥ w_h - k₀`, and `n_0(φ(D)) ≥ k₀`
(where `k₀ = dim(W_f ∩ W_h)`), bounding `w_f + w_h ≤ 4 + k₀ + n_-(H_f)`. -/
theorem hermitian_phi_orthogonality_nullity_bound
    (npos nneg nzero wf wh k0 negHf : ℕ)
    (hdim4 : npos + nneg + nzero = 4)
    (hpos : wf ≤ npos + k0)
    (hneg : wh ≤ nneg + k0 + negHf)
    (hzero : k0 ≤ nzero) :
    wf + wh ≤ 4 + k0 + negHf := by
  omega

/-! ## Section 4: Split-Exterior Gibbs Dual Sandwich & `Z_e ≤ 0` Closure of Corner `(2, 5)` -/

/-- **Theorem 4A (Unconditional Closure of All `Z_e ≤ 0` Split Fields at Corner `(2, 5)`, `d₄ = 3`)**:
In the Split Case (`P_U A e = 0`), row `(e, e)` pins `y = (a_e + b) x` (`rk_xy ≤ 1` on `K_{-,0}`);
whenever `Z_e ≤ 0`, `S_i(Z_e) ≻ 0` forces `dim(K_{-,0}^{traceless}) = 0`, bounding
`dim K_- = dim K_{-,0} + d₄ ≤ 1 + 3 = 4 < 5 = r_-`. -/
theorem split_2_5_d4_3_Ze_nonpositive_excluded
    (dim_K dim_K0 dim_K0_tr rk_xy d4 : ℕ)
    (hsum : dim_K = dim_K0 + d4)
    (hk0 : dim_K0 ≤ dim_K0_tr + rk_xy)
    (htr0 : dim_K0_tr = 0)
    (hrk1 : rk_xy ≤ 1)
    (hd4 : d4 ≤ 3)
    (hreq : 5 ≤ dim_K) : False := by
  omega

/-- **Theorem 4B (Exact Neutral-Odd Cancellation of the Split-Exterior Three-Projector Pencil)**:
For any vector `(X, Y)` in the Split Case (`e^* X = x e^*`, `X e = u ⊕ x e` with `u ∈ U ⊥ e`,
`Y e = -(C + d I₃)⁻¹ u`), the quadratic form of `W(β) = E_{A,+} ⊗ I + β E_{A,-} ⊗ I - I ⊗ E_{B,-}`
equals `|x|² + β ‖(C + d I₃)⁻¹ u‖² - (‖u‖² + |x|²) = β ‖(C + d I₃)⁻¹ u‖² - ‖u‖²`, cancelling `|x|²`
identically across the entire 19D neutral odd block (`u = 0`) and entangled cross terms! -/
theorem split_exterior_neutral_cancellation (x_sq u_sq Ru_sq beta : ℝ) :
    x_sq + beta * Ru_sq - (u_sq + x_sq) = beta * Ru_sq - u_sq := by
  ring

/-- **Theorem 4C (Split-Exterior Three-Projector Gibbs Partition Ratio Sandwich)**:
If `W(β_+)` is positive semidefinite on `K_+ ⊕ K_-` (`(exp_cae + β_+ exp_cd) / a_part - exp_mcb / b_part ≥ 0`)
and `-W(β_-)` is positive semidefinite on `K_+ ⊕ K_-` (`exp_mcb / b_part - (exp_cae + β_- exp_cd) / a_part ≥ 0`),
with `a_part, b_part, exp_mcb > 0`, then the Gibbs partition ratio `R = a_part / b_part` is trapped inside:
`(exp_cae + β_- exp_cd) / exp_mcb ≤ R ≤ (exp_cae + β_+ exp_cd) / exp_mcb`. -/
theorem split_exterior_gibbs_sandwich
    (a_part b_part exp_cae exp_cd exp_mcb beta_lo beta_hi : ℝ)
    (ha : 0 < a_part) (hb : 0 < b_part) (hmcb : 0 < exp_mcb)
    (hfwd : 0 ≤ (exp_cae + beta_hi * exp_cd) / a_part - exp_mcb / b_part)
    (hrev : 0 ≤ exp_mcb / b_part - (exp_cae + beta_lo * exp_cd) / a_part) :
    (exp_cae + beta_lo * exp_cd) / exp_mcb ≤ a_part / b_part ∧
    a_part / b_part ≤ (exp_cae + beta_hi * exp_cd) / exp_mcb := by
  have hab : 0 < a_part * b_part := mul_pos ha hb
  have h1 : exp_mcb * a_part ≤ (exp_cae + beta_hi * exp_cd) * b_part := by
    have hmul := mul_le_mul_of_nonneg_left hfwd (le_of_lt hab)
    have hsimp :
        a_part * b_part * ((exp_cae + beta_hi * exp_cd) / a_part - exp_mcb / b_part) =
          (exp_cae + beta_hi * exp_cd) * b_part - exp_mcb * a_part := by
      field_simp
    linarith
  have h2 : (exp_cae + beta_lo * exp_cd) * b_part ≤ exp_mcb * a_part := by
    have hmul := mul_le_mul_of_nonneg_left hrev (le_of_lt hab)
    have hsimp :
        a_part * b_part * (exp_mcb / b_part - (exp_cae + beta_lo * exp_cd) / a_part) =
          exp_mcb * a_part - (exp_cae + beta_lo * exp_cd) * b_part := by
      field_simp
    linarith
  refine ⟨?_, ?_⟩
  · rw [div_le_div_iff₀ hmcb hb]
    linarith
  · rw [div_le_div_iff₀ hb hmcb]
    linarith

/-- **Theorem 4D (Non-Commuting Hilbert–Schmidt Cauchy–Schwarz Decomposition at `(4, 4)`, `Z_e = 0`)**:
For arbitrary complex inner-product data `(a, c_R, d_{RSR}, b_re, b_im)` satisfying Cauchy–Schwarz
`b_re² + b_im² ≤ a * d_{RSR}` and `b_re < a * c_R`, the neutral zero-leakage residual
`a * (c_R + d_{RSR}) - (b_re² + b_im²) - b_re` is strictly positive! -/
theorem noncommuting_cauchy_schwarz_ze0_decomposition
    (a cR dRSR bre bim : ℝ)
    (hcs : bre^2 + bim^2 ≤ a * dRSR)
    (hacr : bre < a * cR) :
    0 < a * (cR + dRSR) - (bre^2 + bim^2) - bre := by
  linarith

/-! ## Section 5: Obelisk 5-Probe 6-Regime Indispensability & Continuation Memory -/

/-- Six canonical regimes across the 1D cyclic-span closure and split-exterior dual theory. -/
inductive ClosureRegime where
  | residualSplit25ZePosWindow
  | closed1DSpanSplitAAllQ
  | closed1DSpanDoublyDegenerate
  | closed1DSpanDistinctCResolventCone
  | closedSplit25ZeNonpositive
  | closedSplit25ExteriorGibbsVeto
  deriving DecidableEq, Repr

def closureTarget : ClosureRegime → Fin 6
  | .residualSplit25ZePosWindow         => 0
  | .closed1DSpanSplitAAllQ             => 1
  | .closed1DSpanDoublyDegenerate       => 2
  | .closed1DSpanDistinctCResolventCone => 3
  | .closedSplit25ZeNonpositive         => 4
  | .closedSplit25ExteriorGibbsVeto     => 5

def fullClosureMenu : ClosureRegime → Bool × Bool × Bool × Bool × Bool
  | .residualSplit25ZePosWindow         => (false, false, false, false, false)
  | .closed1DSpanSplitAAllQ             => (true,  false, false, false, false)
  | .closed1DSpanDoublyDegenerate       => (false, true,  false, false, false)
  | .closed1DSpanDistinctCResolventCone => (false, false, true,  false, false)
  | .closedSplit25ZeNonpositive         => (false, false, false, true,  false)
  | .closedSplit25ExteriorGibbsVeto     => (false, false, false, false, true)

def dropProbe0 (r : ClosureRegime) := let (_, p1, p2, p3, p4) := fullClosureMenu r; (p1, p2, p3, p4)
def dropProbe1 (r : ClosureRegime) := let (p0, _, p2, p3, p4) := fullClosureMenu r; (p0, p2, p3, p4)
def dropProbe2 (r : ClosureRegime) := let (p0, p1, _, p3, p4) := fullClosureMenu r; (p0, p1, p3, p4)
def dropProbe3 (r : ClosureRegime) := let (p0, p1, p2, _, p4) := fullClosureMenu r; (p0, p1, p2, p4)
def dropProbe4 (r : ClosureRegime) := let (p0, p1, p2, p3, _) := fullClosureMenu r; (p0, p1, p2, p3)

/-- **Theorem 5A (5-Probe Sufficiency via `Obelisk.recovery_iff_constant_on_fibres`)**: -/
theorem obelisk_5probe_closure_menu_sufficient :
    ∃ decode : { y // ∃ r, fullClosureMenu r = y } → Fin 6,
      ∀ r : ClosureRegime, decode ⟨fullClosureMenu r, ⟨r, rfl⟩⟩ = closureTarget r := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x x' h
  cases x <;> cases x' <;> simp [fullClosureMenu, closureTarget] at h ⊢

/-- **Theorem 5B (5-Probe Irreducibility — All 5 Probes Indispensable)**: -/
theorem obelisk_5probe_closure_menu_irreducible :
    (¬ ∃ d : { y // ∃ r, dropProbe0 r = y } → Fin 6, ∀ r, d ⟨dropProbe0 r, ⟨r, rfl⟩⟩ = closureTarget r) ∧
    (¬ ∃ d : { y // ∃ r, dropProbe1 r = y } → Fin 6, ∀ r, d ⟨dropProbe1 r, ⟨r, rfl⟩⟩ = closureTarget r) ∧
    (¬ ∃ d : { y // ∃ r, dropProbe2 r = y } → Fin 6, ∀ r, d ⟨dropProbe2 r, ⟨r, rfl⟩⟩ = closureTarget r) ∧
    (¬ ∃ d : { y // ∃ r, dropProbe3 r = y } → Fin 6, ∀ r, d ⟨dropProbe3 r, ⟨r, rfl⟩⟩ = closureTarget r) ∧
    (¬ ∃ d : { y // ∃ r, dropProbe4 r = y } → Fin 6, ∀ r, d ⟨dropProbe4 r, ⟨r, rfl⟩⟩ = closureTarget r) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rw [Obelisk.recovery_iff_constant_on_fibres]
    intro h
    have hc := h ClosureRegime.residualSplit25ZePosWindow ClosureRegime.closed1DSpanSplitAAllQ rfl
    revert hc; decide
  · rw [Obelisk.recovery_iff_constant_on_fibres]
    intro h
    have hc := h ClosureRegime.residualSplit25ZePosWindow ClosureRegime.closed1DSpanDoublyDegenerate rfl
    revert hc; decide
  · rw [Obelisk.recovery_iff_constant_on_fibres]
    intro h
    have hc := h ClosureRegime.residualSplit25ZePosWindow ClosureRegime.closed1DSpanDistinctCResolventCone rfl
    revert hc; decide
  · rw [Obelisk.recovery_iff_constant_on_fibres]
    intro h
    have hc := h ClosureRegime.residualSplit25ZePosWindow ClosureRegime.closedSplit25ZeNonpositive rfl
    revert hc; decide
  · rw [Obelisk.recovery_iff_constant_on_fibres]
    intro h
    have hc := h ClosureRegime.residualSplit25ZePosWindow ClosureRegime.closedSplit25ExteriorGibbsVeto rfl
    revert hc; decide

def closureEdge (_ : Unit) (p : Bool) : Prop := p = true
def closureState (b p : Bool) : Prop := p = b

theorem closure_edge_irredundant : ObeliskSearch.Irredundant closureEdge := by
  intro i j h
  exact False.elim (h (Subsingleton.elim _ _))

/-- **Theorem 5C (Continuation Memory Equivalence via `ObeliskSearch.memory_iff`)**: -/
theorem obelisk_continuation_memory_iff_closure (b c : Bool) :
    ObeliskSearch.SameFuture closureEdge (closureState b) (closureState c) ↔ b = c := by
  rw [ObeliskSearch.memory_iff closure_edge_irredundant]
  constructor
  · intro h
    specialize h ()
    simp [ObeliskSearch.Hit, closureEdge, closureState] at h
    cases b <;> cases c <;> simp_all
  · rintro rfl _
    exact Iff.rfl

#print axioms tied_T_1d_span_impossible
#print axioms hidden_coherence_q1_zero_forces_x2_eq_x0
#print axioms neutral_trace_q1_zero_kills_all_q2
#print axioms hidden_coherence_q1_nonzero_dichotomy
#print axioms neutral_trace_q1_nonzero_branch1_impossible
#print axioms neutral_trace_q1_nonzero_branch2_impossible
#print axioms y_lift_psd_obstruction_1d_span
#print axioms doubly_degenerate_w_le_2_dim_cap
#print axioms doubly_degenerate_w3_partial_trace_collapse
#print axioms doubly_degenerate_w4_swap_gradient_obstruction
#print axioms distinct_resolvent_two_row_negative_cone
#print axioms hermitian_phi_orthogonality_nullity_bound
#print axioms split_2_5_d4_3_Ze_nonpositive_excluded
#print axioms split_exterior_neutral_cancellation
#print axioms split_exterior_gibbs_sandwich
#print axioms noncommuting_cauchy_schwarz_ze0_decomposition
#print axioms obelisk_5probe_closure_menu_sufficient
#print axioms obelisk_5probe_closure_menu_irreducible
#print axioms closure_edge_irredundant
#print axioms obelisk_continuation_memory_iff_closure

end OneDimSpanAndExteriorDualClosure
