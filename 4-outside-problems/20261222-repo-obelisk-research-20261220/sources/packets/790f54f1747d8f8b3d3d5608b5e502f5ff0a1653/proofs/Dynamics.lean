import Core
import Cone

namespace ThreeLayer

/-- Explicit auxiliary discrete constitutive law. The source does not choose it.
    Time step and clearance units are normalized here; V is a signed scalar
    readout, not by identity the derivative of volume or a physical energy. -/
noncomputable def stepGap (q : ℝ) (a : L2) (d : L3) : ℝ := q * (1 - V a d / 2)

theorem stepGap_positive (q : ℝ) (a : L2) (d : L3) (hq : 0 < q) :
    0 < stepGap q a d := by
  have hv := product_bounds a d
  have hf : 0 < 1 - V a d / 2 := by linarith
  exact mul_pos hq hf

theorem stepGap_direction (q : ℝ) (a : L2) (d : L3) (hq : 0 < q) :
    (stepGap q a d < q ↔ 0 < V a d) ∧
    (q < stepGap q a d ↔ V a d < 0) ∧
    (stepGap q a d = q ↔ V a d = 0) := by
  have hprod : q * V a d = 0 ↔ V a d = 0 :=
    (mul_eq_zero).trans (or_iff_right (ne_of_gt hq))
  dsimp [stepGap]
  constructor
  · constructor
    · intro h
      by_contra hn
      have hp := mul_nonpos_of_nonneg_of_nonpos hq.le (le_of_not_gt hn)
      nlinarith
    · intro h
      have hp := mul_pos hq h
      nlinarith
  constructor
  · constructor
    · intro h
      by_contra hn
      have hp := mul_nonneg hq.le (le_of_not_gt hn)
      nlinarith
    · intro h
      have hp := mul_neg_of_pos_of_neg hq h
      nlinarith
  · constructor
    · intro h
      apply hprod.mp
      nlinarith
    · intro h
      rw [h]
      ring

noncomputable def runGap : List (L2 × L3) → ℝ → ℝ
  | [], q => q
  | (a,d) :: xs, q => runGap xs (stepGap q a d)

theorem all_finite_gaps_positive (xs : List (L2 × L3)) (q : ℝ) (hq : 0 < q) :
    0 < runGap xs q := by
  induction xs generalizing q with
  | nil => exact hq
  | cons x xs ih =>
    exact ih _ (stepGap_positive q x.1 x.2 hq)

noncomputable def normalizedRate (r0 r : ℝ) : ℝ := r / (r0 + |r|)

theorem normalized_rate_abs_lt_one (r0 r : ℝ) (h0 : 0 < r0) :
    |normalizedRate r0 r| < 1 := by
  have hden : 0 < r0 + |r| := by positivity
  rw [normalizedRate, abs_div, abs_of_pos hden, div_lt_one hden]
  linarith

/-- Scaling physical time changes a raw derivative; normalized rate uses a
    positive reference rate of the same units. This lemma concerns bounds only. -/
theorem normalized_rate_has_signed_bound (r0 r : ℝ) (h0 : 0 < r0) :
    -1 ≤ normalizedRate r0 r ∧ normalizedRate r0 r ≤ 1 :=
  abs_le.mp (normalized_rate_abs_lt_one r0 r h0).le

open ObeliskGeometry MeasureTheory

noncomputable def coneGap (q : ℝ) : ℝ :=
  volume.real (residual unitConeCenter (1+q) unitCone3)

theorem coupled_cone_positive (q : ℝ) (a : L2) (d : L3) (hq : 0 < q) :
    0 < coneGap q ∧ 0 < coneGap (stepGap q a d) := by
  have hn := stepGap_positive q a d hq
  exact ⟨unitCone3_residual_volume_pos (by linarith),
    unitCone3_residual_volume_pos (by linarith)⟩

theorem coupled_cone_growth (q : ℝ) (a : L2) (d : L3)
    (hq : 0 < q) (hv : 0 < V a d) :
    coneGap (stepGap q a d) < coneGap q := by
  have hstep := (stepGap_direction q a d hq).1.mpr hv
  have hp := stepGap_positive q a d hq
  exact unitCone3_residual_volume_strictMono (by linarith) (by linarith)

theorem coupled_cone_decay (q : ℝ) (a : L2) (d : L3)
    (hq : 0 < q) (hv : V a d < 0) :
    coneGap q < coneGap (stepGap q a d) := by
  have hstep := (stepGap_direction q a d hq).2.1.mpr hv
  exact unitCone3_residual_volume_strictMono (by linarith) (by linarith)

theorem every_finite_scaffold_separated (xs : List (L2 × L3)) (q : ℝ)
    (hq : 0 < q) :
    Disjoint unitCone3
      (outerBoundary unitConeCenter (1 + runGap xs q) unitCone3) := by
  have hp := all_finite_gaps_positive xs q hq
  exact unitCone3_disjoint_outerBoundary (by linarith)

theorem high_readout_from_retained_population :
    weightedValue halfPopulation (3/4) = highAdoption.val := by
  norm_num [weightedValue, halfPopulation, highAdoption]

theorem explicit_two_branch_step :
    stepGap 1 highAdoption positiveDynamics = 13/16 ∧
    stepGap 1 highAdoption negativeDynamics = 19/16 := by
  norm_num [stepGap, V, highAdoption, positiveDynamics, negativeDynamics]

/-- A composed kernel witness: active/inactive L1, retained two-person adoption,
    chain's signed measured report, positive 3D cone gap and genuine movement
    all use the same fixed local axiom and the displayed constitutive law. -/
theorem simultaneous_three_layer_cone_witness :
    Operative activeContext ∧ ¬ Operative inactiveContext ∧
    activeContext.axiomId = inactiveContext.axiomId ∧
    weightedValue halfPopulation (3/4) = highAdoption.val ∧
    halfPopulation.coadopts 0 0 = true ∧
    halfPopulation.coadopts 0 1 = false ∧
    (report (some activeContext) (some highAdoption) (some positiveDynamics)).numeric = some (3/8) ∧
    (report (some activeContext) (some highAdoption) (some negativeDynamics)).numeric = some (-3/8) ∧
    (report (some inactiveContext) (some highAdoption) (some negativeDynamics)).numeric = none ∧
    0 < coneGap (13/16) ∧ coneGap (13/16) < coneGap 1 ∧
    coneGap 1 < coneGap (19/16) := by
  refine ⟨active_witness, inactive_witness, rfl, high_readout_from_retained_population,
    (finite_population_witness).2.1, (finite_population_witness).2.2.1, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [operative_measured_chain activeContext active_witness]
    norm_num [highAdoption, positiveDynamics]
  · rw [operative_measured_chain activeContext active_witness]
    norm_num [highAdoption, negativeDynamics]
  · rw [inoperative_unscored inactiveContext inactive_witness]
    rfl
  · exact unitCone3_residual_volume_pos (by norm_num)
  · have h := coupled_cone_growth 1 highAdoption positiveDynamics (by norm_num)
      (by norm_num [V, highAdoption, positiveDynamics])
    simpa only [explicit_two_branch_step.1] using h
  · have h := coupled_cone_decay 1 highAdoption negativeDynamics (by norm_num)
      (by norm_num [V, highAdoption, negativeDynamics])
    simpa only [explicit_two_branch_step.2] using h

#print axioms stepGap_positive
#print axioms stepGap_direction
#print axioms all_finite_gaps_positive
#print axioms normalized_rate_abs_lt_one
#print axioms normalized_rate_has_signed_bound
#print axioms coupled_cone_positive
#print axioms coupled_cone_growth
#print axioms coupled_cone_decay
#print axioms every_finite_scaffold_separated
#print axioms high_readout_from_retained_population
#print axioms explicit_two_branch_step
#print axioms simultaneous_three_layer_cone_witness

/-- The author's comparative claim holds in this particular added transition
    family at matched positive q. Product monotonicity alone is a separate
    theorem and does not assert this gap law for arbitrary applications. -/
theorem stronger_adoption_faster_decay_in_selected_law (q : ℝ) (a b : L2) (d : L3)
    (hq : 0 < q) (hab : a.val < b.val) (hd : d.val < 0) :
    stepGap q a d < stepGap q b d := by
  have hm := stronger_adoption_more_negative a b d hab hd
  have hp := mul_pos hq (show 0 < V a d - V b d by linarith)
  dsimp [stepGap]
  nlinarith

#print axioms stronger_adoption_faster_decay_in_selected_law

/-- Dynamics sign reaches the selected geometric update only at positive
    adoption. At zero adoption, the selected law is stationary regardless of
    L3; hence L3 is not identified with normalized realized gap velocity. -/
theorem positive_adoption_dynamics_direction (q : ℝ) (a : L2) (d : L3)
    (hq : 0 < q) (ha : 0 < a.val) :
    (stepGap q a d < q ↔ 0 < d.val) ∧
    (q < stepGap q a d ↔ d.val < 0) := by
  have hs := stepGap_direction q a d hq
  have hp := positive_adoption_sign a d ha
  exact ⟨hs.1.trans hp.1, hs.2.1.trans hp.2.1⟩

theorem zero_adoption_stationary_despite_negative_dynamics (q : ℝ) :
    stepGap q zeroAdoption negativeDynamics = q ∧ negativeDynamics.val < 0 := by
  norm_num [stepGap, V, zeroAdoption, negativeDynamics]

#print axioms positive_adoption_dynamics_direction
#print axioms zero_adoption_stationary_despite_negative_dynamics
end ThreeLayer
