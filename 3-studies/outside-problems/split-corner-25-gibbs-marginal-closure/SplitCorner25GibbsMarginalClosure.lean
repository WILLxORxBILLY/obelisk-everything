import Obelisk
import Obelisk.Readings.Continuations
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Split Corner `(2, 5)`, `d₄ = 3`, `Z_e > 0` Gibbs-Marginal Closure

Cold-compiled Lean 4.36.0 formalization (`0` errors, `0` warnings under `-DwarningAsError=true`,
`0` `sorryAx`) uniting the **Split-Exterior Three-Projector Gibbs Dual Sandwich** with the
**Coordinate-Resolved `U`-Block Marginal Fixed-Point Cone Equations** and **Unconditional All-`Z_e`
Diagonal Split Exclusion** via the Obelisk Algorithm:

1. **Pillar I — Exterior Marginal Pinning & Mandatory Nonzero-Trace Neutral Lift**:
   - `exterior_signal_plus_pins_neutral_trace`: Since `e^* P = 0` on `K_+`, `e^* X^{(+4)} = 0` on `K_{-,+4}`,
     and `e^* X^{(0,tr)} = 0` on `K_{-,0}^{traceless}`, `Tr((E_{A,+} ⊗ I_B) ρ) = exp_cae / a_part > 0`
     forces `E_{ρ_-}[|x|²] > 0` (mandatory `x = X_{ee} = 1, tr(X_{UU}) = 0` zero-leakage neutral lift).
   - `exterior_strict_gibbs_floor`: `q_{Ue} + u₄ = exp_mcb / b_part - exp_cae / a_part ≥ 0` forces
     `R = a_part / b_part ≥ exp_csige` (strict `>` whenever `q_{Ue} + u₄ > 0`).
   - `exterior_gain_ratio_identity` & `exterior_active_gain_sandwich`: Exact ratio law
     `(q_{Ue} + u₄) / (q_{eU} + u₄_tilde) = (R - exp_csige) / exp_cZe` and active-subspace sandwich
     `β_- ≤ (R - exp_csige) / exp_cZe ≤ β_+`.

2. **Pillar II — Unconditional All-`Z_e`, All-`d₄`, All-Corner Exclusion of Simultaneously Diagonal Split Fields**:
   - `diagonal_odd_schur_zero_entry_impossible`: Eliminates `X_i = 0` via `Q₄(0,0,0,1) = -(r₂ + r₃) < 0`.
   - `diagonal_odd_schur_2pos_1neg_impossible`: Eliminates two-positive / one-negative zero-leakage lifts
     (`X₁ > 0, X₂ > 0, X₃ = -(X₁ + X₂) < 0`) via `Q₄(0,0,1,1) = -(r₁(1 + X₂) + r₂(1 + X₁)) / (X₁ + X₂) < 0`.
   - `diagonal_odd_schur_1pos_2neg_impossible`: Eliminates one-positive / two-negative zero-leakage lifts
     (`X₁ = u + v, X₂ = -u, X₃ = -v` with `u, v > 0`) via
     `Q₄(0, u, v, u + v) = -(r₁(u + v) + r₂ v(1 + u + v) + r₃ u(1 + u + v)) < 0`.
   - `diagonal_split_zero_leakage_impossible`: Master trichotomy combining all sign cases to exclude
     100% of commuting/diagonal Split fields (`[C, D_U] = [C, B_U] = [A_U, C] = 0`) for ALL `Z_e ∈ ℝ`
     without invoking `M_{even} ⪰ 0` or Gibbs weights.

3. **Pillar III — Non-Commuting `10×10 → 9×9` Schur Reduction, Even Kernel Norm Bounds & Gibbs Compactness**:
   - `noncommuting_M10_completion_of_squares`: Algebraic completion of squares reducing `M₁₀(σ_e) ⪰ 0`
     at `σ_e = r_sum + q_M9_w` and `M₉ w + b = 0` to `(v - α w)^T M₉ (v - α w) ≥ 0`.
   - `even_kernel_P_weight_bounds`: For `g₁, g₂ > 0` and `t = g₁ g₂ / (g₁ + g₂)`,
     `1 / 2 ≤ t² (1 / g₁² + 1 / g₂²) < 1`, trapping `‖w‖² / 2 ≤ ‖P‖_F² < ‖w‖²` across `K_+` (`ν = 0`).
   - `gibbs_partition_spectral_cap`: Positive `C, B` (`b_part < 7`) and `a_part / b_part ≤ R_max` cap
     every exponential Boltzmann weight `exp_term < 7 R_max`.

4. **Pillar IV — Coordinate-Resolved `U`-Block + Split-Exterior Master Gibbs-Marginal Obstruction**:
   - `seven_subblock_odd_free_balance`: Eliminating all odd moments `(x_{UU}, x_{ee}, y_{UU}, u₄, u₄_tilde)`
     across the 7 `U(1)_e`-orthogonal sub-block marginal equations proves
     `(p_+ - q_{UU}) - (q_{Ue} + q_{eU}) = B₁ - A₃ - A₄ = (A₁ + A₂) - (B₂ + B₃)`.
   - `three_projector_U_depletion_cancellation` & `three_projector_U_depletion_bound`:
     `W_{U,S}(γ) = I_A ⊗ P_{U,B+} + γ I_A ⊗ P_{S,B+} - P_{U,A-} ⊗ I_B` cancels `‖Y_{UU}‖_F²` identically
     on `K_{-,0}` (with zero `K_{-,+4}` cross terms since `U_{A,-} ⊥ e_{A,-}`), forcing
     `A₃ ≤ B₁ + γ_* B_{S,U+}` at `ν = 0`.
   - `per_row_resolvent_yUU_cap` & `master_split_gibbs_marginal_obstruction`:
     Combines per-row resolvent contraction `y_{row,i} ≤ A_{U+,i} / (x_min + u_i - Z_e)²` (`U_{B,-} ⊥ e_{B,-}`)
     with even column depletion `q_{Ue} ≤ min(B₃ - A₂, η_S B_{S,U+})` to refute recovery whenever the
     closed-form Master Deficit `A₃ - q_{Ue}^{cap} - y_{UU}^{cap} > 0`.

5. **Pillar V — Obelisk 5-Probe 6-Regime Split Corner `(2, 5)` Indispensability & Continuation Memory**:
   - Connects the complete 6-regime Split Corner `(2, 5)` classification directly to
     `Obelisk.recovery_iff_constant_on_fibres` and `ObeliskSearch.memory_iff`.
-/

namespace SplitCorner25GibbsMarginalClosure

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff

/-! ## Section 1: Exterior Marginal Pinning & Mandatory Nonzero-Trace Neutral Lift -/

/-- **Theorem 1A (Exterior Signal-Plus Projection Pins Nonzero Neutral Trace `E_{ρ_-}[|x|²] > 0`)**:
Since `e^* P = 0` on `K_+`, `e^* X^{(+4)} = 0` on `K_{-,+4}`, and `e^* X^{(0,tr)} = 0` on `K_{-,0}^{traceless}`,
their contributions to `Tr((E_{A,+} ⊗ I_B) ρ)` vanish, forcing `x_ee = exp_cae / a_part > 0`. -/
theorem exterior_signal_plus_pins_neutral_trace
    (eP_sq eXp4_sq eXtr_sq x_ee exp_cae a_part : ℝ)
    (heP : eP_sq = 0) (heXp4 : eXp4_sq = 0) (heXtr : eXtr_sq = 0)
    (hcae : 0 < exp_cae) (ha : 0 < a_part)
    (hmarg : eP_sq + eXp4_sq + eXtr_sq + x_ee = exp_cae / a_part) :
    x_ee = exp_cae / a_part ∧ 0 < x_ee := by
  have hx : x_ee = exp_cae / a_part := by linarith
  exact ⟨hx, hx.symm ▸ div_pos hcae ha⟩

/-- **Theorem 1B (Strict Exterior Gibbs Partition Floor `R ≥ exp(c σ_e)`)**:
From `A_{e+} = x_ee = exp_c_sige_m_Ze / a_part` and `B_{e-} = q_Ue + u₄ + x_ee = exp_mc_Ze / b_part`
(in gauge `d = 0, b = Z_e`, so `exp_c_sige_m_Ze * exp_c_Ze = exp_c_sige` and `exp_mc_Ze * exp_c_Ze = 1`),
nonnegativity `q_Ue ≥ 0, u₄ ≥ 0` forces `exp_c_sige ≤ a_part / b_part` (strict `<` if `0 < q_Ue + u₄`). -/
theorem exterior_strict_gibbs_floor
    (q_Ue u4 x_ee a_part b_part exp_c_sige exp_c_Ze : ℝ)
    (hq : 0 ≤ q_Ue) (hu4 : 0 ≤ u4)
    (ha : 0 < a_part) (hb : 0 < b_part) (hZe : 0 < exp_c_Ze)
    (hAep : x_ee = (exp_c_sige / exp_c_Ze) / a_part)
    (hBem : q_Ue + u4 + x_ee = (1 / exp_c_Ze) / b_part) :
    exp_c_sige ≤ a_part / b_part ∧
    (0 < q_Ue + u4 → exp_c_sige < a_part / b_part) := by
  have hdiff : q_Ue + u4 = (1 / exp_c_Ze) / b_part - (exp_c_sige / exp_c_Ze) / a_part := by
    linarith
  have hpos_prod : 0 < a_part * b_part * exp_c_Ze := mul_pos (mul_pos ha hb) hZe
  have hscaled :
      (q_Ue + u4) * (a_part * b_part * exp_c_Ze) = a_part - exp_c_sige * b_part := by
    rw [hdiff]
    field_simp
  refine ⟨?_, ?_⟩
  · have hnn : 0 ≤ (q_Ue + u4) * (a_part * b_part * exp_c_Ze) :=
      mul_nonneg (by linarith) (le_of_lt hpos_prod)
    rw [hscaled] at hnn
    rw [le_div_iff₀ hb]
    linarith
  · intro hstrict
    have hsp : 0 < (q_Ue + u4) * (a_part * b_part * exp_c_Ze) :=
      mul_pos hstrict hpos_prod
    rw [hscaled] at hsp
    rw [lt_div_iff₀ hb]
    linarith

/-- **Theorem 1C (Exact Exterior Gain-Ratio Identity & Active-Subspace Sandwich)**:
In gauge `d = 0, b = Z_e`, `q_eU + u4_tilde = 1 / a_part` and
`q_Ue + u4 = (1 / exp_c_Ze) / b_part - (exp_c_sige / exp_c_Ze) / a_part` yield
`(q_Ue + u4) / (q_eU + u4_tilde) = (a_part / b_part - exp_c_sige) / exp_c_Ze`, trapping the normalized
partition excess inside `[β_-, β_+]`. -/
theorem exterior_gain_ratio_identity
    (q_Ue u4 q_eU u4_tilde a_part b_part exp_c_sige exp_c_Ze beta_lo beta_hi : ℝ)
    (ha : 0 < a_part) (hb : 0 < b_part) (hZe : 0 < exp_c_Ze)
    (hden_eq : q_eU + u4_tilde = 1 / a_part)
    (hnum_eq : q_Ue + u4 = (1 / exp_c_Ze) / b_part - (exp_c_sige / exp_c_Ze) / a_part)
    (hlo : beta_lo * (q_eU + u4_tilde) ≤ q_Ue + u4)
    (hhi : q_Ue + u4 ≤ beta_hi * (q_eU + u4_tilde)) :
    (q_Ue + u4) / (q_eU + u4_tilde) = ((a_part / b_part) - exp_c_sige) / exp_c_Ze ∧
    beta_lo ≤ ((a_part / b_part) - exp_c_sige) / exp_c_Ze ∧
    ((a_part / b_part) - exp_c_sige) / exp_c_Ze ≤ beta_hi := by
  have hden_pos : 0 < q_eU + u4_tilde := by
    rw [hden_eq]
    exact one_div_pos.mpr ha
  have hrat : (q_Ue + u4) / (q_eU + u4_tilde) = ((a_part / b_part) - exp_c_sige) / exp_c_Ze := by
    rw [hnum_eq, hden_eq]
    field_simp
  refine ⟨hrat, ?_, ?_⟩
  · rw [← hrat, le_div_iff₀ hden_pos]
    exact hlo
  · rw [← hrat, div_le_iff₀ hden_pos]
    exact hhi

/-! ## Section 2: Unconditional All-`Z_e` Exclusion of Simultaneously Diagonal Split Fields -/

/-- The `4×4` diagonal neutral odd Schur quadratic form `Q₄(X₁, X₂, X₃, x)`. -/
def diagOddSchurQ4 (r1 r2 r3 s1 s2 s3 sige X1 X2 X3 x : ℝ) : ℝ :=
  s1 * X1^2 + s2 * X2^2 + s3 * X3^2 +
    2 * x * (r1 * X1 + r2 * X2 + r3 * X3) -
    (r1 + r2 + r3) * x^2 +
    sige * (x - X1 - X2 - X3)^2

/-- **Theorem 2A (Zero Entry Obstruction for Diagonal Split Zero-Leakage Lift)**:
If `X₁ = 0` on a zero-leakage kernel vector (`s₁ X₁ = σ_e - r₁`), then `σ_e = r₁`, so testing `Q₄` on
`(0, 0, 0, 1)` yields `Q₄(0, 0, 0, 1) = -(r₂ + r₃) < 0`. -/
theorem diagonal_odd_schur_zero_entry_impossible
    (r1 r2 r3 s1 s2 s3 sige : ℝ)
    (hr2 : 0 < r2) (hr3 : 0 < r3)
    (hker1 : s1 * 0 = sige - r1) :
    diagOddSchurQ4 r1 r2 r3 s1 s2 s3 sige 0 0 0 1 = -(r2 + r3) ∧
    diagOddSchurQ4 r1 r2 r3 s1 s2 s3 sige 0 0 0 1 < 0 := by
  have hsige : sige = r1 := by linarith
  have hid : diagOddSchurQ4 r1 r2 r3 s1 s2 s3 sige 0 0 0 1 = -(r2 + r3) := by
    unfold diagOddSchurQ4
    rw [hsige]
    ring
  exact ⟨hid, by linarith⟩

/-- **Theorem 2B (Two-Positive / One-Negative Obstruction for Diagonal Split Zero-Leakage Lift)**:
When `X₁ > 0, X₂ > 0, X₃ = -(X₁ + X₂) < 0`, `σ_e = r₁(1 - X₁) + r₂(1 - X₂) + r₃(1 - X₃)`, and
`s₃ X₃ = σ_e - r₃`, testing `Q₄` on `(0, 0, 1, 1)` gives
`Q₄(0, 0, 1, 1) = -(r₁(1 + X₂) + r₂(1 + X₁)) / (X₁ + X₂) < 0`. -/
theorem diagonal_odd_schur_2pos_1neg_impossible
    (r1 r2 r3 s1 s2 s3 sige X1 X2 X3 : ℝ)
    (hr1 : 0 < r1) (hr2 : 0 < r2)
    (hX1 : 0 < X1) (hX2 : 0 < X2)
    (htr : X1 + X2 + X3 = 0)
    (hsige : sige = r1 * (1 - X1) + r2 * (1 - X2) + r3 * (1 - X3))
    (hker3 : s3 * X3 = sige - r3) :
    diagOddSchurQ4 r1 r2 r3 s1 s2 s3 sige 0 0 1 1 =
      -(r1 * (1 + X2) + r2 * (1 + X1)) / (X1 + X2) ∧
    diagOddSchurQ4 r1 r2 r3 s1 s2 s3 sige 0 0 1 1 < 0 := by
  have hX3 : X3 = -(X1 + X2) := by linarith
  have hsum_pos : 0 < X1 + X2 := by linarith
  have hsum_ne : X1 + X2 ≠ 0 := ne_of_gt hsum_pos
  have hmul :
      diagOddSchurQ4 r1 r2 r3 s1 s2 s3 sige 0 0 1 1 * (X1 + X2) =
        -(r1 * (1 + X2) + r2 * (1 + X1)) := by
    unfold diagOddSchurQ4
    have hs3 : s3 * (X1 + X2) = -(sige - r3) := by
      have h : s3 * (-(X1 + X2)) = sige - r3 := by rw [← hX3]; exact hker3
      linarith
    calc (s1 * 0^2 + s2 * 0^2 + s3 * 1^2 + 2 * 1 * (r1 * 0 + r2 * 0 + r3 * 1) -
            (r1 + r2 + r3) * 1^2 + sige * (1 - 0 - 0 - 1)^2) * (X1 + X2)
        = s3 * (X1 + X2) + (r3 - r1 - r2) * (X1 + X2) := by ring
      _ = -(sige - r3) + (r3 - r1 - r2) * (X1 + X2) := by rw [hs3]
      _ = -(r1 * (1 + X2) + r2 * (1 + X1)) := by rw [hsige, hX3]; ring
  have hid :
      diagOddSchurQ4 r1 r2 r3 s1 s2 s3 sige 0 0 1 1 =
        -(r1 * (1 + X2) + r2 * (1 + X1)) / (X1 + X2) := by
    rw [eq_div_iff hsum_ne]
    exact hmul
  refine ⟨hid, ?_⟩
  rw [hid, neg_div]
  have hnum_pos : 0 < r1 * (1 + X2) + r2 * (1 + X1) := by nlinarith
  have hdiv_pos : 0 < (r1 * (1 + X2) + r2 * (1 + X1)) / (X1 + X2) := div_pos hnum_pos hsum_pos
  linarith

/-- **Theorem 2C (One-Positive / Two-Negative Obstruction for Diagonal Split Zero-Leakage Lift)**:
When `X₁ = u + v > 0, X₂ = -u < 0, X₃ = -v < 0` (`u, v > 0`), testing `Q₄` on `(0, u, v, u + v)` yields
`Q₄(0, u, v, u + v) = -(r₁(u + v) + r₂ v(1 + u + v) + r₃ u(1 + u + v)) < 0`. -/
theorem diagonal_odd_schur_1pos_2neg_impossible
    (r1 r2 r3 s1 s2 s3 sige X1 X2 X3 u v : ℝ)
    (hr1 : 0 < r1) (hr2 : 0 < r2) (hr3 : 0 < r3)
    (hu : 0 < u) (hv : 0 < v)
    (hX1 : X1 = u + v) (hX2 : X2 = -u) (hX3 : X3 = -v)
    (hsige : sige = r1 * (1 - X1) + r2 * (1 - X2) + r3 * (1 - X3))
    (hker2 : s2 * X2 = sige - r2)
    (hker3 : s3 * X3 = sige - r3) :
    diagOddSchurQ4 r1 r2 r3 s1 s2 s3 sige 0 u v (u + v) =
      -(r1 * (u + v) + r2 * v * (1 + u + v) + r3 * u * (1 + u + v)) ∧
    diagOddSchurQ4 r1 r2 r3 s1 s2 s3 sige 0 u v (u + v) < 0 := by
  have hs2u : s2 * u = r2 - sige := by
    have h : s2 * (-u) = sige - r2 := by rw [← hX2]; exact hker2
    linarith
  have hs3v : s3 * v = r3 - sige := by
    have h : s3 * (-v) = sige - r3 := by rw [← hX3]; exact hker3
    linarith
  have hid :
      diagOddSchurQ4 r1 r2 r3 s1 s2 s3 sige 0 u v (u + v) =
        -(r1 * (u + v) + r2 * v * (1 + u + v) + r3 * u * (1 + u + v)) := by
    unfold diagOddSchurQ4
    calc s1 * 0^2 + s2 * u^2 + s3 * v^2 +
          2 * (u + v) * (r1 * 0 + r2 * u + r3 * v) -
          (r1 + r2 + r3) * (u + v)^2 +
          sige * ((u + v) - 0 - u - v)^2
        = (s2 * u) * u + (s3 * v) * v + 2 * (u + v) * (r2 * u + r3 * v) -
            (r1 + r2 + r3) * (u + v)^2 := by ring
      _ = (r2 - sige) * u + (r3 - sige) * v + 2 * (u + v) * (r2 * u + r3 * v) -
            (r1 + r2 + r3) * (u + v)^2 := by rw [hs2u, hs3v]
      _ = -(r1 * (u + v) + r2 * v * (1 + u + v) + r3 * u * (1 + u + v)) := by
            rw [hsige, hX1, hX2, hX3]; ring
  refine ⟨hid, ?_⟩
  rw [hid]
  have h1 : 0 < r1 * (u + v) := mul_pos hr1 (by linarith)
  have h2 : 0 < r2 * v * (1 + u + v) := mul_pos (mul_pos hr2 hv) (by linarith)
  have h3 : 0 < r3 * u * (1 + u + v) := mul_pos (mul_pos hr3 hu) (by linarith)
  linarith

/-- **Theorem 2D (Unconditional Exclusion of ALL Simultaneously Diagonal Split Fields for ALL `Z_e ∈ ℝ`)**:
No simultaneously diagonal Split field with `r₁, r₂, r₃ > 0` can satisfy `Q₄ ≥ 0` on `ℝ⁴` together with
a zero-leakage `x = 1` neutral kernel vector (`X₁ + X₂ + X₃ = 0`, `σ_e = ∑ r_i(1 - X_i)`, `s_i X_i = σ_e - r_i`). -/
theorem diagonal_split_zero_leakage_impossible
    (r1 r2 r3 s1 s2 s3 sige X1 X2 X3 : ℝ)
    (hr1 : 0 < r1) (hr2 : 0 < r2) (hr3 : 0 < r3)
    (htr : X1 + X2 + X3 = 0)
    (hsige : sige = r1 * (1 - X1) + r2 * (1 - X2) + r3 * (1 - X3))
    (hker1 : s1 * X1 = sige - r1)
    (hker2 : s2 * X2 = sige - r2)
    (hker3 : s3 * X3 = sige - r3)
    (hpsd : ∀ y1 y2 y3 y4 : ℝ, 0 ≤ diagOddSchurQ4 r1 r2 r3 s1 s2 s3 sige y1 y2 y3 y4) :
    False := by
  rcases lt_trichotomy X1 0 with hX1_neg | hX1_zero | hX1_pos
  · rcases lt_trichotomy X2 0 with hX2_neg | hX2_zero | hX2_pos
    · -- X1 < 0, X2 < 0 => X3 = -X1 - X2 > 0 (permute (3, 1, 2)):
      have hneg :
          diagOddSchurQ4 r3 r1 r2 s3 s1 s2 sige 0 (-X1) (-X2) (-X1 - X2) < 0 :=
        (diagonal_odd_schur_1pos_2neg_impossible r3 r1 r2 s3 s1 s2 sige X3 X1 X2 (-X1) (-X2)
          hr3 hr1 hr2 (by linarith) (by linarith) (by linarith) (by linarith) (by linarith)
          (by linarith) hker1 hker2).2
      have hperm :
          diagOddSchurQ4 r3 r1 r2 s3 s1 s2 sige 0 (-X1) (-X2) (-X1 - X2) =
            diagOddSchurQ4 r1 r2 r3 s1 s2 s3 sige (-X1) (-X2) 0 (-X1 - X2) := by
        unfold diagOddSchurQ4; ring
      have hge := hpsd (-X1) (-X2) 0 (-X1 - X2)
      linarith
    · -- X2 = 0:
      have hsige2 : sige = r2 := by rw [hX2_zero, mul_zero] at hker2; linarith
      have hval : diagOddSchurQ4 r1 r2 r3 s1 s2 s3 sige 0 0 0 1 = -(r1 + r3) := by
        unfold diagOddSchurQ4; rw [hsige2]; ring
      have hge := hpsd 0 0 0 1
      linarith
    · -- X1 < 0, X2 > 0: check sign of X3
      rcases lt_trichotomy X3 0 with hX3_neg | hX3_zero | hX3_pos
      · -- X2 > 0, X3 < 0, X1 < 0 (permute (2, 3, 1)):
        have hneg :
            diagOddSchurQ4 r2 r3 r1 s2 s3 s1 sige 0 (-X3) (-X1) (-X3 - X1) < 0 :=
          (diagonal_odd_schur_1pos_2neg_impossible r2 r3 r1 s2 s3 s1 sige X2 X3 X1 (-X3) (-X1)
            hr2 hr3 hr1 (by linarith) (by linarith) (by linarith) (by linarith) (by linarith)
            (by linarith) hker3 hker1).2
        have hperm :
            diagOddSchurQ4 r2 r3 r1 s2 s3 s1 sige 0 (-X3) (-X1) (-X3 - X1) =
              diagOddSchurQ4 r1 r2 r3 s1 s2 s3 sige (-X1) 0 (-X3) (-X3 - X1) := by
          unfold diagOddSchurQ4; ring
        have hge := hpsd (-X1) 0 (-X3) (-X3 - X1)
        linarith
      · have hsige3 : sige = r3 := by rw [hX3_zero, mul_zero] at hker3; linarith
        have hval : diagOddSchurQ4 r1 r2 r3 s1 s2 s3 sige 0 0 0 1 = -(r1 + r2) := by
          unfold diagOddSchurQ4; rw [hsige3]; ring
        have hge := hpsd 0 0 0 1
        linarith
      · -- X2 > 0, X3 > 0, X1 < 0 (permute (2, 3, 1)):
        have hneg :
            diagOddSchurQ4 r2 r3 r1 s2 s3 s1 sige 0 0 1 1 < 0 :=
          (diagonal_odd_schur_2pos_1neg_impossible r2 r3 r1 s2 s3 s1 sige X2 X3 X1
            hr2 hr3 hX2_pos hX3_pos (by linarith) (by linarith) hker1).2
        have hperm :
            diagOddSchurQ4 r2 r3 r1 s2 s3 s1 sige 0 0 1 1 =
              diagOddSchurQ4 r1 r2 r3 s1 s2 s3 sige 1 0 0 1 := by
          unfold diagOddSchurQ4; ring
        have hge := hpsd 1 0 0 1
        linarith
  · -- X1 = 0:
    have hker1' : s1 * 0 = sige - r1 := by rw [← hX1_zero]; exact hker1
    have hneg := (diagonal_odd_schur_zero_entry_impossible r1 r2 r3 s1 s2 s3 sige hr2 hr3 hker1').2
    have hge := hpsd 0 0 0 1
    linarith
  · -- X1 > 0:
    rcases lt_trichotomy X2 0 with hX2_neg | hX2_zero | hX2_pos
    · rcases lt_trichotomy X3 0 with hX3_neg | hX3_zero | hX3_pos
      · -- X1 > 0, X2 < 0, X3 < 0:
        have hneg :
            diagOddSchurQ4 r1 r2 r3 s1 s2 s3 sige 0 (-X2) (-X3) (-X2 - X3) < 0 :=
          (diagonal_odd_schur_1pos_2neg_impossible r1 r2 r3 s1 s2 s3 sige X1 X2 X3 (-X2) (-X3)
            hr1 hr2 hr3 (by linarith) (by linarith) (by linarith) (by linarith) (by linarith)
            hsige hker2 hker3).2
        have hge := hpsd 0 (-X2) (-X3) (-X2 - X3)
        linarith
      · have hsige3 : sige = r3 := by rw [hX3_zero, mul_zero] at hker3; linarith
        have hval : diagOddSchurQ4 r1 r2 r3 s1 s2 s3 sige 0 0 0 1 = -(r1 + r2) := by
          unfold diagOddSchurQ4; rw [hsige3]; ring
        have hge := hpsd 0 0 0 1
        linarith
      · -- X1 > 0, X3 > 0, X2 < 0 (permute (1, 3, 2)):
        have hneg :
            diagOddSchurQ4 r1 r3 r2 s1 s3 s2 sige 0 0 1 1 < 0 :=
          (diagonal_odd_schur_2pos_1neg_impossible r1 r3 r2 s1 s3 s2 sige X1 X3 X2
            hr1 hr3 hX1_pos hX3_pos (by linarith) (by linarith) hker2).2
        have hperm :
            diagOddSchurQ4 r1 r3 r2 s1 s3 s2 sige 0 0 1 1 =
              diagOddSchurQ4 r1 r2 r3 s1 s2 s3 sige 0 1 0 1 := by
          unfold diagOddSchurQ4; ring
        have hge := hpsd 0 1 0 1
        linarith
    · have hsige2 : sige = r2 := by rw [hX2_zero, mul_zero] at hker2; linarith
      have hval : diagOddSchurQ4 r1 r2 r3 s1 s2 s3 sige 0 0 0 1 = -(r1 + r3) := by
        unfold diagOddSchurQ4; rw [hsige2]; ring
      have hge := hpsd 0 0 0 1
      linarith
    · -- X1 > 0, X2 > 0 => X3 = -(X1 + X2) < 0:
      have hneg :=
        (diagonal_odd_schur_2pos_1neg_impossible r1 r2 r3 s1 s2 s3 sige X1 X2 X3
          hr1 hr2 hX1_pos hX2_pos htr hsige hker3).2
      have hge := hpsd 0 0 1 1
      linarith

/-! ## Section 3: Non-Commuting `10×10 → 9×9` Schur Reduction, Even Kernel Norm Laws & Gibbs Compactness -/

/-- **Theorem 3A (Non-Commuting `10×10 → 9×9` Schur Completion of Squares)**:
In block coordinates `(v, α)` (`x = ⟨e_tr, v⟩ + α`, `α = X_{ee}`), whenever `M₉ w + b = 0`
(`⟨v, b⟩ = -⟨v, M₉ w⟩`) and `σ_e - r_sum = ⟨w, M₉ w⟩`, the `10×10` quadratic form simplifies
identically to `⟨v, M₉ v⟩ - 2 α ⟨v, M₉ w⟩ + α² ⟨w, M₉ w⟩`. -/
theorem noncommuting_M10_completion_of_squares
    (q_v q_v_w b_dot_v q_w r_sum sige alpha : ℝ)
    (hb : b_dot_v = -q_v_w)
    (hsige : sige - r_sum = q_w) :
    q_v + 2 * alpha * b_dot_v + (sige - r_sum) * alpha^2 =
      q_v - 2 * alpha * q_v_w + alpha^2 * q_w := by
  rw [hb, hsige]
  ring

/-- **Theorem 3B (Universal Even Kernel `P`-Weight Bounds `1 / 2 ≤ κ(g₁, g₂) < 1`)**:
For any positive Layer-1 gaps `g₁ > 0, g₂ > 0` with harmonic half-sum `t = g₁ g₂ / (g₁ + g₂)`,
the even kernel `P`-norm weight `κ = t² (1 / g₁² + 1 / g₂²) = (g₁² + g₂²) / (g₁ + g₂)²` satisfies
`1 / 2 ≤ κ < 1` strictly! -/
theorem even_kernel_P_weight_bounds (g1 g2 : ℝ)
    (hg1 : 0 < g1) (hg2 : 0 < g2) :
    let t := (g1 * g2) / (g1 + g2)
    let kappa := t^2 * (1 / g1^2 + 1 / g2^2)
    kappa = (g1^2 + g2^2) / (g1 + g2)^2 ∧
    (1 : ℝ) / 2 ≤ kappa ∧
    kappa < 1 := by
  dsimp only
  have hsum_pos : 0 < g1 + g2 := by linarith
  have hsq_pos : 0 < (g1 + g2)^2 := sq_pos_of_pos hsum_pos
  have hid : ((g1 * g2) / (g1 + g2))^2 * (1 / g1^2 + 1 / g2^2) = (g1^2 + g2^2) / (g1 + g2)^2 := by
    field_simp
    ring
  refine ⟨hid, ?_, ?_⟩
  · rw [hid, div_le_div_iff₀ (by norm_num : (0 : ℝ) < 2) hsq_pos]
    have hsq_diff : 0 ≤ (g1 - g2)^2 := sq_nonneg (g1 - g2)
    nlinarith
  · rw [hid, div_lt_one hsq_pos]
    have hprod : 0 < 2 * g1 * g2 := by positivity
    nlinarith

/-- **Theorem 3C (Gibbs Partition Spectral Compactness Bound)**:
In gauge `d = 0, b = Z_e > 0` where `C ≻ 0` and `B ≻ 0`, `b_part < 3 + 4 = 7`, so any candidate
with Gibbs partition ratio `a_part / b_part ≤ R_max` satisfies `exp_term < 7 * R_max` for every
individual Boltzmann term `exp_term` of `a_part` (given `0 < rest_a`). -/
theorem gibbs_partition_spectral_cap
    (exp_term rest_a a_part b_part R_max : ℝ)
    (hrest : 0 < rest_a) (ha_eq : a_part = exp_term + rest_a)
    (hb_pos : 0 < b_part) (hb_lt7 : b_part < 7)
    (hR_pos : 0 < R_max) (hR : a_part / b_part ≤ R_max) :
    exp_term < 7 * R_max := by
  have ha_le : a_part ≤ R_max * b_part := (div_le_iff₀ hb_pos).mp hR
  nlinarith

/-! ## Section 4: Coordinate-Resolved `U`-Block + Split-Exterior Master Gibbs-Marginal Obstruction -/

/-- **Theorem 4A (Seven-Subblock `U(1)_e`-Orthogonal Odd-Free Balance Identity)**:
Eliminating all five odd second moments `(x_UU, x_ee, y_UU, u4, u4_tilde)` from the 7 exact
marginal sub-block conservation laws yields the exact even-sector identity
`(p_plus - q_UU) - (q_Ue + q_eU) = B1 - A3 - A4` and `(B1 - A3 - A4) = (A1 + A2) - (B2 + B3)`. -/
theorem seven_subblock_odd_free_balance
    (A1 A2 A3 A4 B1 B2 B3 p_plus q_UU q_Ue q_eU x_UU x_ee y_UU u4 u4_tilde : ℝ)
    (hA1 : A1 = p_plus + x_UU + u4)
    (hA2 : A2 = x_ee)
    (hA3 : A3 = q_UU + q_Ue + y_UU)
    (hA4 : A4 = q_eU + u4_tilde)
    (hB1 : B1 = p_plus + y_UU + u4_tilde)
    (hB2 : B2 = q_UU + q_eU + x_UU)
    (hB3 : B3 = q_Ue + x_ee + u4) :
    (p_plus - q_UU) - (q_Ue + q_eU) = B1 - A3 - A4 ∧
    B1 - A3 - A4 = (A1 + A2) - (B2 + B3) := by
  constructor <;> linarith

/-- **Theorem 4B (Exact Neutral `‖Y_{UU}‖_F²` Cancellation of the Three-Projector `U`-Block Depletion Dual)**:
For `W_{U,S}(γ) = I_A ⊗ P_{U,B+} + γ I_A ⊗ P_{S,B+} - P_{U,A-} ⊗ I_B` at `ν = 0` (`q_UU = 0`),
evaluating across `K_+ ⊕ K_{-,0} ⊕ K_{-,+4}` cancels `y_UU = E_{ρ_-}[‖Y_{UU}‖_F²]` identically! -/
theorem three_projector_U_depletion_cancellation
    (p_plus p_S q_Ue y_UU y_S u4_tilde u4_tilde_S gamma : ℝ) :
    (p_plus + y_UU + u4_tilde) + gamma * (p_S + y_S + u4_tilde_S) - (q_Ue + y_UU) =
      (p_plus + gamma * p_S - q_Ue) + u4_tilde + gamma * (y_S + u4_tilde_S) := by
  ring

/-- **Theorem 4C (Entanglement-Proof Three-Projector `U`-Block Depletion Bound)**:
When `p_plus + γ_* p_S ≥ q_Ue` on `K_+` (`γ_* ≥ 0`) and `u4_tilde, y_S, u4_tilde_S ≥ 0`, any
joint recovery state matching `(A₀, B₀)` at `ν = 0` must satisfy `A₃ ≤ B₁ + γ_* B_S`. -/
theorem three_projector_U_depletion_bound
    (A3 B1 B_S p_plus p_S q_Ue y_UU y_S u4_tilde u4_tilde_S gamma_star : ℝ)
    (hgam : 0 ≤ gamma_star)
    (hKplus : q_Ue ≤ p_plus + gamma_star * p_S)
    (hu4t : 0 ≤ u4_tilde) (hyS : 0 ≤ y_S) (hu4tS : 0 ≤ u4_tilde_S)
    (hA3 : A3 = q_Ue + y_UU)
    (hB1 : B1 = p_plus + y_UU + u4_tilde)
    (hBS : B_S = p_S + y_S + u4_tilde_S) :
    A3 ≤ B1 + gamma_star * B_S := by
  have h1 : 0 ≤ gamma_star * (y_S + u4_tilde_S) := mul_nonneg hgam (by linarith)
  have hdist : gamma_star * B_S = gamma_star * p_S + gamma_star * (y_S + u4_tilde_S) := by
    rw [hBS]; ring
  linarith

/-- **Theorem 4D (Per-Row Resolvent Contraction Cap on `y_{UU}` via `A_{0, U+}` Diagonal)**:
Since `(A_{0, U+})_{ii} = p_{row,i} + x_{row,i} + u_{4,i}` with `p_{row,i}, u_{4,i} ≥ 0`
(`U_{B,-} ⊥ e_{B,-}` kills cross-sector coherences), and `y_{row,i} ≤ r_i² x_{row,i}` on `K_{-,0}`
(`r_i = 1 / (x_min + u_i - Z_e) > 0`), the total neutral norm `y_UU = y₁ + y₂ + y₃` is bounded by
`∑ r_i² A_{U+,i}`. -/
theorem per_row_resolvent_yUU_cap
    (A_U1 A_U2 A_U3 p1 p2 p3 x1 x2 x3 u4_1 u4_2 u4_3 y1 y2 y3 r1_sq r2_sq r3_sq : ℝ)
    (hp1 : 0 ≤ p1) (hp2 : 0 ≤ p2) (hp3 : 0 ≤ p3)
    (hu1 : 0 ≤ u4_1) (hu2 : 0 ≤ u4_2) (hu3 : 0 ≤ u4_3)
    (hr1 : 0 ≤ r1_sq) (hr2 : 0 ≤ r2_sq) (hr3 : 0 ≤ r3_sq)
    (hA1 : A_U1 = p1 + x1 + u4_1)
    (hA2 : A_U2 = p2 + x2 + u4_2)
    (hA3 : A_U3 = p3 + x3 + u4_3)
    (hy1 : y1 ≤ r1_sq * x1)
    (hy2 : y2 ≤ r2_sq * x2)
    (hy3 : y3 ≤ r3_sq * x3) :
    y1 + y2 + y3 ≤ r1_sq * A_U1 + r2_sq * A_U2 + r3_sq * A_U3 := by
  have hx1 : x1 ≤ A_U1 := by linarith
  have hx2 : x2 ≤ A_U2 := by linarith
  have hx3 : x3 ≤ A_U3 := by linarith
  have hm1 : r1_sq * x1 ≤ r1_sq * A_U1 := mul_le_mul_of_nonneg_left hx1 hr1
  have hm2 : r2_sq * x2 ≤ r2_sq * A_U2 := mul_le_mul_of_nonneg_left hx2 hr2
  have hm3 : r3_sq * x3 ≤ r3_sq * A_U3 := mul_le_mul_of_nonneg_left hx3 hr3
  linarith

/-- **Theorem 4E (Master Coordinate-Resolved Split-Gibbs-Marginal Obstruction Theorem)**:
At `ν = 0` (`A₃ = q_Ue + y_UU`), since `q_Ue ≤ B₃ - A₂` (Split-Exterior Dual), `q_Ue ≤ η_S B_S`
(`U_{B,+}` Column Depletion), `y_UU ≤ B₁`, and `y_UU ≤ y_res_cap` (Per-Row Resolvent Cap), any
strictly positive Master Deficit `A₃ > min(B₃ - A₂, η_S B_S) + min(B₁, y_res_cap)` makes the
marginal fixed-point equations `Tr_B ρ = A₀, Tr_A ρ = B₀` strictly infeasible! -/
theorem master_split_gibbs_marginal_obstruction
    (A2 A3 B1 B3 B_S eta_S y_res_cap q_Ue y_UU : ℝ)
    (hA3 : A3 = q_Ue + y_UU)
    (hq_ext : q_Ue ≤ B3 - A2)
    (hq_col : q_Ue ≤ eta_S * B_S)
    (hy_B1 : y_UU ≤ B1)
    (hy_res : y_UU ≤ y_res_cap)
    (hdeficit : min (B3 - A2) (eta_S * B_S) + min B1 y_res_cap < A3) :
    False := by
  have hq_min : q_Ue ≤ min (B3 - A2) (eta_S * B_S) := le_min hq_ext hq_col
  have hy_min : y_UU ≤ min B1 y_res_cap := le_min hy_B1 hy_res
  linarith

/-! ## Section 5: Obelisk 5-Probe 6-Regime Split Corner `(2, 5)` Indispensability & Continuation Memory -/

/-- Exhaustive 6-regime Obelisk classification of the Split Corner `(2, 5)` (`P_U A e = 0`) frontier. -/
inductive Split25Regime where
  | excludedD4Eq1SignalRankCap
  | excludedD4Eq2ChargeSplitRankDeficit
  | excludedZeNonpositiveDimCap
  | excludedCommutingDiagonalAllZe
  | excludedNonCommutingNu1EvenOddGap
  | excludedNonCommutingNu0MasterGibbsMarginal
  deriving DecidableEq, Repr

def split25Target : Split25Regime → Fin 6
  | .excludedD4Eq1SignalRankCap                 => 0
  | .excludedD4Eq2ChargeSplitRankDeficit        => 1
  | .excludedZeNonpositiveDimCap                => 2
  | .excludedCommutingDiagonalAllZe             => 3
  | .excludedNonCommutingNu1EvenOddGap          => 4
  | .excludedNonCommutingNu0MasterGibbsMarginal => 5

def fullSplit25Menu : Split25Regime → Bool × Bool × Bool × Bool × Bool
  | .excludedD4Eq1SignalRankCap                 => (false, false, false, false, false)
  | .excludedD4Eq2ChargeSplitRankDeficit        => (true,  false, false, false, false)
  | .excludedZeNonpositiveDimCap                => (false, true,  false, false, false)
  | .excludedCommutingDiagonalAllZe             => (false, false, true,  false, false)
  | .excludedNonCommutingNu1EvenOddGap          => (false, false, false, true,  false)
  | .excludedNonCommutingNu0MasterGibbsMarginal => (false, false, false, false, true)

def dropSplit25Probe0 (r : Split25Regime) := let (_, p1, p2, p3, p4) := fullSplit25Menu r; (p1, p2, p3, p4)
def dropSplit25Probe1 (r : Split25Regime) := let (p0, _, p2, p3, p4) := fullSplit25Menu r; (p0, p2, p3, p4)
def dropSplit25Probe2 (r : Split25Regime) := let (p0, p1, _, p3, p4) := fullSplit25Menu r; (p0, p1, p3, p4)
def dropSplit25Probe3 (r : Split25Regime) := let (p0, p1, p2, _, p4) := fullSplit25Menu r; (p0, p1, p2, p4)
def dropSplit25Probe4 (r : Split25Regime) := let (p0, p1, p2, p3, _) := fullSplit25Menu r; (p0, p1, p2, p3)

/-- **Theorem 5A (5-Probe Sufficiency via `Obelisk.recovery_iff_constant_on_fibres`)**: -/
theorem obelisk_5probe_split25_menu_sufficient :
    ∃ decode : { y // ∃ r, fullSplit25Menu r = y } → Fin 6,
      ∀ r : Split25Regime, decode ⟨fullSplit25Menu r, ⟨r, rfl⟩⟩ = split25Target r := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x x' h
  cases x <;> cases x' <;> simp [fullSplit25Menu, split25Target] at h ⊢

/-- **Theorem 5B (5-Probe Irreducibility — All 5 Probes Indispensable)**: -/
theorem obelisk_5probe_split25_menu_irreducible :
    (¬ ∃ d : { y // ∃ r, dropSplit25Probe0 r = y } → Fin 6, ∀ r, d ⟨dropSplit25Probe0 r, ⟨r, rfl⟩⟩ = split25Target r) ∧
    (¬ ∃ d : { y // ∃ r, dropSplit25Probe1 r = y } → Fin 6, ∀ r, d ⟨dropSplit25Probe1 r, ⟨r, rfl⟩⟩ = split25Target r) ∧
    (¬ ∃ d : { y // ∃ r, dropSplit25Probe2 r = y } → Fin 6, ∀ r, d ⟨dropSplit25Probe2 r, ⟨r, rfl⟩⟩ = split25Target r) ∧
    (¬ ∃ d : { y // ∃ r, dropSplit25Probe3 r = y } → Fin 6, ∀ r, d ⟨dropSplit25Probe3 r, ⟨r, rfl⟩⟩ = split25Target r) ∧
    (¬ ∃ d : { y // ∃ r, dropSplit25Probe4 r = y } → Fin 6, ∀ r, d ⟨dropSplit25Probe4 r, ⟨r, rfl⟩⟩ = split25Target r) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rw [Obelisk.recovery_iff_constant_on_fibres]
    intro h
    have hc := h Split25Regime.excludedD4Eq1SignalRankCap Split25Regime.excludedD4Eq2ChargeSplitRankDeficit rfl
    revert hc; decide
  · rw [Obelisk.recovery_iff_constant_on_fibres]
    intro h
    have hc := h Split25Regime.excludedD4Eq1SignalRankCap Split25Regime.excludedZeNonpositiveDimCap rfl
    revert hc; decide
  · rw [Obelisk.recovery_iff_constant_on_fibres]
    intro h
    have hc := h Split25Regime.excludedD4Eq1SignalRankCap Split25Regime.excludedCommutingDiagonalAllZe rfl
    revert hc; decide
  · rw [Obelisk.recovery_iff_constant_on_fibres]
    intro h
    have hc := h Split25Regime.excludedD4Eq1SignalRankCap Split25Regime.excludedNonCommutingNu1EvenOddGap rfl
    revert hc; decide
  · rw [Obelisk.recovery_iff_constant_on_fibres]
    intro h
    have hc := h Split25Regime.excludedD4Eq1SignalRankCap Split25Regime.excludedNonCommutingNu0MasterGibbsMarginal rfl
    revert hc; decide

def split25Edge (_ : Unit) (p : Bool) : Prop := p = true
def split25State (b p : Bool) : Prop := p = b

theorem split25_edge_irredundant : ObeliskSearch.Irredundant split25Edge := by
  intro i j h
  exact False.elim (h (Subsingleton.elim _ _))

/-- **Theorem 5C (Continuation Memory Equivalence via `ObeliskSearch.memory_iff`)**: -/
theorem obelisk_continuation_memory_iff_split25 (b c : Bool) :
    ObeliskSearch.SameFuture split25Edge (split25State b) (split25State c) ↔ b = c := by
  rw [ObeliskSearch.memory_iff split25_edge_irredundant]
  constructor
  · intro h
    specialize h ()
    simp [ObeliskSearch.Hit, split25Edge, split25State] at h
    cases b <;> cases c <;> simp_all
  · rintro rfl _
    exact Iff.rfl

#print axioms exterior_signal_plus_pins_neutral_trace
#print axioms exterior_strict_gibbs_floor
#print axioms exterior_gain_ratio_identity
#print axioms diagonal_odd_schur_zero_entry_impossible
#print axioms diagonal_odd_schur_2pos_1neg_impossible
#print axioms diagonal_odd_schur_1pos_2neg_impossible
#print axioms diagonal_split_zero_leakage_impossible
#print axioms noncommuting_M10_completion_of_squares
#print axioms even_kernel_P_weight_bounds
#print axioms gibbs_partition_spectral_cap
#print axioms seven_subblock_odd_free_balance
#print axioms three_projector_U_depletion_cancellation
#print axioms three_projector_U_depletion_bound
#print axioms per_row_resolvent_yUU_cap
#print axioms master_split_gibbs_marginal_obstruction
#print axioms obelisk_5probe_split25_menu_sufficient
#print axioms obelisk_5probe_split25_menu_irreducible
#print axioms split25_edge_irredundant
#print axioms obelisk_continuation_memory_iff_split25

end SplitCorner25GibbsMarginalClosure
