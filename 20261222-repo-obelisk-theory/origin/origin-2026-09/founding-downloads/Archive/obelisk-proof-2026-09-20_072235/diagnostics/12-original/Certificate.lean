import Mathlib

/-!
Kernel-checked continuous real-analysis certificates for the Obelisk model.
These are mathematical consequences of explicitly stated candidate definitions;
they do not certify empirical calibration, semantic metrics, or a general nonlinear ODE.
-/

open Filter MeasureTheory Set
open scoped Topology

namespace ObeliskContinuous

/-- Candidate exponential residual gap. -/
noncomputable def gap (q0 k t : ℝ) : ℝ := q0 * Real.exp (-k * t)

/-- A positive initial gap remains strictly positive at every finite real time. -/
theorem gap_pos {q0 k : ℝ} (hq0 : 0 < q0) (t : ℝ) : 0 < gap q0 k t := by
  exact mul_pos hq0 (Real.exp_pos _)

/-- The exponential residual gap has derivative `-k` times its current value. -/
theorem gap_hasDerivAt (q0 k t : ℝ) :
    HasDerivAt (gap q0 k) (-k * gap q0 k t) t := by
  unfold gap
  convert ((hasDerivAt_id t).const_mul (-k) |>.exp |>.const_mul q0) using 1 <;>
    simp [id_eq] <;> ring

/-- Under a positive decay rate, the residual gap converges to zero as time tends to infinity. -/
theorem gap_tendsto_zero {q0 k : ℝ} (hk : 0 < k) :
    Tendsto (gap q0 k) atTop (𝓝 0) := by
  unfold gap
  simpa using (Real.tendsto_exp_atBot.comp
    (tendsto_id.const_mul_atTop_of_neg (neg_lt_zero.mpr hk))).const_mul q0

/-- Candidate marginal required cost density: coefficient divided by residual gap. -/
noncomputable def requiredCost (c q : ℝ) : ℝ := c / q

/-- Along an exponential gap, inverse-gap required cost grows exponentially. -/
theorem requiredCost_gap_identity (c q0 k t : ℝ) (hq0 : q0 ≠ 0) :
    requiredCost c (gap q0 k t) = (c / q0) * Real.exp (k * t) := by
  simp [requiredCost, gap, Real.exp_neg, hq0, div_eq_mul_inv]
  ring

/-- The time derivative (work-power rate) of inverse-gap cost is `k` times current cost. -/
theorem requiredCost_gap_hasDerivAt (c q0 k t : ℝ) (hq0 : q0 ≠ 0) :
    HasDerivAt (fun s => requiredCost c (gap q0 k s))
      (k * requiredCost c (gap q0 k t)) t := by
  rw [show (fun s => requiredCost c (gap q0 k s)) =
      (fun s => (c / q0) * Real.exp (k * s)) by
    funext s
    exact requiredCost_gap_identity c q0 k s hq0]
  rw [requiredCost_gap_identity c q0 k t hq0]
  convert ((hasDerivAt_id t).const_mul k |>.exp |>.const_mul (c / q0)) using 1 <;>
    simp [id_eq] <;> ring

/-- Exponentially decaying residual density has finite total integral on every right tail. -/
theorem gap_integrableOn_Ioi (q0 a : ℝ) {k : ℝ} (hk : 0 < k) :
    IntegrableOn (gap q0 k) (Ioi a) := by
  unfold gap
  change Integrable (fun t : ℝ => q0 * Real.exp (-k * t)) (volume.restrict (Ioi a))
  exact (exp_neg_integrableOn_Ioi a hk).const_mul q0

/-- A positive-rate inverse-gap exponential is not integrable over the infinite last mile. -/
theorem exp_growth_not_integrableOn_Ioi {k : ℝ} (hk : 0 < k) :
    ¬ IntegrableOn (fun t : ℝ => Real.exp (k * t)) (Ioi 0) := by
  intro hexp
  have hone : IntegrableOn (fun _ : ℝ => (1 : ℝ)) (Ioi 0) := by
    change Integrable (fun _ : ℝ => (1 : ℝ)) (volume.restrict (Ioi 0))
    change Integrable (fun t : ℝ => Real.exp (k * t)) (volume.restrict (Ioi 0)) at hexp
    apply Integrable.mono hexp
    · fun_prop
    · filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
      simpa [Real.norm_eq_abs, abs_of_pos (Real.exp_pos _)] using
        Real.one_le_exp (mul_nonneg hk.le hx.le)
  rw [integrableOn_const_iff] at hone
  simpa using hone

/-- Exact Bayes posterior-odds identity for a binary observation. -/
theorem bayes_odds_identity {p sensitivity falsePositive : ℝ}
    (hp0 : 0 < p) (hp1 : p < 1)
    (hs : 0 < sensitivity) (hf : 0 < falsePositive) :
    let posterior := (p * sensitivity) /
      (p * sensitivity + (1 - p) * falsePositive)
    posterior / (1 - posterior) =
      (p / (1 - p)) * (sensitivity / falsePositive) := by
  dsimp
  have h1p : 1 - p ≠ 0 := ne_of_gt (sub_pos.mpr hp1)
  have hden : p * sensitivity + (1 - p) * falsePositive ≠ 0 := by
    positivity
  field_simp
  ring

/-- Posterior-probability threshold and odds threshold are exactly equivalent. -/
theorem odds_threshold_iff {p τ : ℝ} (hp0 : 0 ≤ p) (hp1 : p < 1) (hτ : 0 ≤ τ) :
    τ ≤ p / (1 - p) ↔ τ / (1 + τ) ≤ p := by
  have hpden : 0 < 1 - p := sub_pos.mpr hp1
  have hτden : 0 < 1 + τ := by linarith
  rw [le_div_iff₀ hpden, div_le_iff₀ hτden]
  constructor <;> intro h <;> nlinarith

/-- Modulo-null inclusion is equivalent to every localized intersection-measure inequality.
No measurability or finiteness hypotheses on the sets are required. -/
theorem ae_subset_iff_all_inter_measure_le
    {α : Type*} [MeasurableSpace α] (μ : Measure α) (s t : Set α) :
    s ≤ᵐ[μ] t ↔ ∀ u : Set α, μ (u ∩ s) ≤ μ (u ∩ t) := by
  constructor
  · intro h u
    apply measure_mono_ae
    filter_upwards [h] with x hx
    exact fun hxu => ⟨hxu.1, hx hxu.2⟩
  · intro h
    rw [ae_le_set]
    have h' := h (s \ t)
    have hleft : (s \ t) ∩ s = s \ t := by
      ext x
      constructor
      · rintro ⟨⟨hxs, hxnt⟩, _⟩
        exact ⟨hxs, hxnt⟩
      · rintro ⟨hxs, hxnt⟩
        exact ⟨⟨hxs, hxnt⟩, hxs⟩
    have hright : (s \ t) ∩ t = ∅ := by ext x; simp
    rw [hleft, hright, measure_empty] at h'
    exact nonpos_iff_eq_zero.mp h'

/-! Explicit valid instantiations: assumptions above are inhabited and active. -/

example (t : ℝ) : 0 < gap 2 3 t := gap_pos (by norm_num) t

example : Tendsto (gap 2 3) atTop (𝓝 0) := gap_tendsto_zero (by norm_num)

example (t : ℝ) :
    requiredCost 5 (gap 2 3 t) = (5 / 2 : ℝ) * Real.exp (3 * t) :=
  requiredCost_gap_identity 5 2 3 t (by norm_num)

example :
    let p : ℝ := 1 / 2
    let sensitivity : ℝ := 3 / 4
    let falsePositive : ℝ := 1 / 4
    let posterior := (p * sensitivity) /
      (p * sensitivity + (1 - p) * falsePositive)
    posterior = 3 / 4 ∧ posterior / (1 - posterior) = 3 := by
  norm_num

example :
    let μ : Measure (Fin 3) := Measure.count
    ({0} : Set (Fin 3)) ≤ᵐ[μ] ({0, 1} : Set (Fin 3)) ∧
      ∀ u : Set (Fin 3), μ (u ∩ {0}) ≤ μ (u ∩ {0, 1}) := by
  dsimp
  have hsub : ({0} : Set (Fin 3)) ⊆ ({0, 1} : Set (Fin 3)) := by simp
  have hae : ({0} : Set (Fin 3)) ≤ᵐ[Measure.count] ({0, 1} : Set (Fin 3)) :=
    hsub.eventuallySubset
  exact ⟨hae, (ae_subset_iff_all_inter_measure_le Measure.count _ _).mp hae⟩

#check @gap_pos
#check @gap_hasDerivAt
#check @gap_tendsto_zero
#check @requiredCost_gap_identity
#check @requiredCost_gap_hasDerivAt
#check @gap_integrableOn_Ioi
#check @exp_growth_not_integrableOn_Ioi
#check @bayes_odds_identity
#check @odds_threshold_iff
#check @ae_subset_iff_all_inter_measure_le

#print axioms gap_pos
#print axioms gap_hasDerivAt
#print axioms gap_tendsto_zero
#print axioms requiredCost_gap_identity
#print axioms requiredCost_gap_hasDerivAt
#print axioms gap_integrableOn_Ioi
#print axioms exp_growth_not_integrableOn_Ioi
#print axioms bayes_odds_identity
#print axioms odds_threshold_iff
#print axioms ae_subset_iff_all_inter_measure_le

end ObeliskContinuous
