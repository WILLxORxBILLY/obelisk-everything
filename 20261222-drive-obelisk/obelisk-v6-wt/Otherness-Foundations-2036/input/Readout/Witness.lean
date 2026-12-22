import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Tactic.Linarith

/-!
A lossless delayed two-outcome measurement of an isometric observable
forces intertwining. We work directly with component functions so that
the Kraus index and the classical output register can both be exposed.
-/
open scoped InnerProductSpace
noncomputable section
namespace DelayedProbe
variable {V K : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V]
    [NormedAddCommGroup K] [InnerProductSpace ℂ K]

/-- A contractive reader whose compression is an isometry is exact on the
encoded subspace. No surjectivity or adjoint is required. -/
theorem lossless (E : V →ₗᵢ[ℂ] K) (P : V →ₗᵢ[ℂ] V) (H : K → K)
    (hH : ∀ x, ‖H x‖ ≤ ‖x‖)
    (read : ∀ x y, ⟪E x, H (E y)⟫_ℂ = ⟪x, P y⟫_ℂ) (y : V) :
    H (E y) = E (P y) := by
  have le := (sq_le_sq₀ (norm_nonneg _) (norm_nonneg _)).2 (hH (E y))
  rw [E.norm_map] at le
  symm
  apply sub_eq_zero.mp
  apply norm_eq_zero.mp
  apply sq_eq_zero_iff.mp
  apply le_antisymm _ (sq_nonneg _)
  rw [norm_sub_sq (𝕜 := ℂ), read, inner_self_eq_norm_sq, E.norm_map, P.norm_map]
  linarith

variable {I : Type*} [Fintype I]

omit [InnerProductSpace ℂ V] in
/-- The squared residuals of *individual* components are controlled by the
deficit of the combined compressed reading. The exact case follows below. -/
theorem residuals (E : I → V → K) (P : V → V) (H : I → K → K)
    (mass : ∀ x, ∑ i, ‖E i x‖ ^ 2 = ‖x‖ ^ 2)
    (hH : ∀ i x, ‖H i x‖ ≤ ‖x‖) (hP : ∀ x, ‖P x‖ = ‖x‖) (y : V) :
    ∑ i, ‖E i (P y) - H i (E i y)‖ ^ 2 ≤
      2 * (‖y‖ ^ 2 - RCLike.re (∑ i, ⟪E i (P y), H i (E i y)⟫_ℂ)) := by
  have le : ∑ i, ‖H i (E i y)‖ ^ 2 ≤ ‖y‖ ^ 2 := by
    refine le_trans ?_ (mass y).le
    exact Finset.sum_le_sum fun i _ =>
      (sq_le_sq₀ (norm_nonneg _) (norm_nonneg _)).2 (hH i (E i y))
  simp_rw [norm_sub_sq (𝕜 := ℂ)]
  rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, mass, hP,
      ← Finset.mul_sum, ← map_sum]
  linarith

theorem each_component (E : I → V → K) (P : V → V) (H : I → K → K)
    (mass : ∀ x, ∑ i, ‖E i x‖ ^ 2 = ‖x‖ ^ 2)
    (hH : ∀ i x, ‖H i x‖ ≤ ‖x‖) (hP : ∀ x, ‖P x‖ = ‖x‖)
    (read : ∀ x y, ∑ i, ⟪E i x, H i (E i y)⟫_ℂ = ⟪x, P y⟫_ℂ) (i : I) (y : V) :
    H i (E i y) = E i (P y) := by
  have h := residuals E P H mass hH hP y
  rw [read, inner_self_eq_norm_sq, hP, sub_self, mul_zero] at h
  have le : ‖E i (P y) - H i (E i y)‖ ^ 2 ≤ 0 :=
    le_trans (Finset.single_le_sum (fun j _ => sq_nonneg ‖E j (P y) - H j (E j y)‖)
      (Finset.mem_univ i)) h
  exact (sub_eq_zero.mp (norm_eq_zero.mp
    (sq_eq_zero_iff.mp (le_antisymm le (sq_nonneg _))))).symm

variable [CompleteSpace V] [CompleteSpace K]
open scoped InnerProduct

/-- Two branches sharing a self-adjoint reader have an adjoint product
in the commutant of the measured self-adjoint operator. -/
theorem cross_commutes (A B : V →L[ℂ] K) (H : K →L[ℂ] K) (P : V →L[ℂ] V)
    (sH : IsSelfAdjoint H) (sP : IsSelfAdjoint P)
    (hA : ∀ x, H (A x) = A (P x)) (hB : ∀ x, H (B x) = B (P x)) :
    Commute (A†.comp B) P := by
  have Hsym : ∀ x y, ⟪H x, y⟫_ℂ = ⟪x, H y⟫_ℂ :=
    ContinuousLinearMap.isSelfAdjoint_iff_isSymmetric.mp sH
  have Psym : ∀ x y, ⟪P x, y⟫_ℂ = ⟪x, P y⟫_ℂ :=
    ContinuousLinearMap.isSelfAdjoint_iff_isSymmetric.mp sP
  apply ContinuousLinearMap.ext
  intro y
  apply ext_inner_left ℂ
  intro x
  change ⟪x, (A†) (B (P y))⟫_ℂ = ⟪x, P ((A†) (B y))⟫_ℂ
  rw [← Psym, A.adjoint_inner_right, A.adjoint_inner_right, ← hA, ← hB, Hsym]


omit [CompleteSpace V] in
/-- Homogeneity and complex polarization promote unit-vector expectation
tests to all matrix coefficients. -/
theorem polarize (T P : V →L[ℂ] V)
    (pure : ∀ x : V, ‖x‖ = 1 → ⟪x, T x⟫_ℂ = ⟪x, P x⟫_ℂ) (x y : V) :
    ⟪x, T y⟫_ℂ = ⟪x, P y⟫_ℂ := by
  have same : T.toLinearMap = P.toLinearMap := by
    apply (ext_inner_map _ _).mp
    intro v
    change ⟪T v, v⟫_ℂ = ⟪P v, v⟫_ℂ
    by_cases hv : v = 0
    · simp [hv]
    have hm : ‖(‖v‖ : ℂ)⁻¹ • v‖ = 1 := norm_smul_inv_norm (𝕜 := ℂ) hv
    have h := pure _ hm
    have hn : (‖v‖ : ℂ)⁻¹ ≠ 0 :=
      inv_ne_zero (Complex.ofReal_ne_zero.mpr (norm_ne_zero_iff.mpr hv))
    rw [map_smul, map_smul, inner_smul_left, inner_smul_left, inner_smul_right, inner_smul_right] at h
    have hi := mul_left_cancel₀ hn (mul_left_cancel₀ ((map_ne_zero (starRingEnd ℂ)).mpr hn) h)
    rw [← inner_conj_symm, ← inner_conj_symm (P v), hi]
  change ⟪x, T.toLinearMap y⟫_ℂ = ⟪x, P.toLinearMap y⟫_ℂ
  rw [same]

/-- All pure inputs suffice for the joint Kraus conclusion. Every branch
with the same recorded flag has the same reader. -/
theorem delayed_readout {J A : Type*} [Fintype J] [Fintype A]
    (E : J → A → V →L[ℂ] K) (H : J → K →L[ℂ] K) (P : V →L[ℂ] V)
    (sH : ∀ j, IsSelfAdjoint (H j)) (sP : IsSelfAdjoint P)
    (mass : ∀ x, ∑ j, ∑ a, ‖E j a x‖ ^ 2 = ‖x‖ ^ 2)
    (hH : ∀ j x, ‖H j x‖ ≤ ‖x‖) (hP : ∀ x, ‖P x‖ = ‖x‖)
    (pure : ∀ x : V, ‖x‖ = 1 →
      ∑ j, ∑ a, ⟪E j a x, H j (E j a x)⟫_ℂ = ⟪x, P x⟫_ℂ) :
    (∀ j a x, H j (E j a x) = E j a (P x)) ∧
    ∀ j a b, Commute (((E j a)†).comp (E j b)) P := by
  let T : V →L[ℂ] V := ∑ j, ∑ a, ((E j a)†).comp ((H j).comp (E j a))
  have eqT (x y : V) :
      ⟪x, T y⟫_ℂ = ∑ j, ∑ a, ⟪E j a x, H j (E j a y)⟫_ℂ := by
    simp only [T, sum_apply, ContinuousLinearMap.comp_apply,
      inner_sum, ContinuousLinearMap.adjoint_inner_right]
  have test (x : V) (hx : ‖x‖ = 1) : ⟪x, T x⟫_ℂ = ⟪x, P x⟫_ℂ := by
    rw [eqT, pure x hx]
  have read (x y : V) :
      ∑ i : J × A, ⟪E i.1 i.2 x, H i.1 (E i.1 i.2 y)⟫_ℂ = ⟪x, P y⟫_ℂ := by
    rw [Fintype.sum_prod_type, ← eqT, polarize T P test]
  have total (x : V) : ∑ i : J × A, ‖E i.1 i.2 x‖ ^ 2 = ‖x‖ ^ 2 := by
    rw [Fintype.sum_prod_type, mass]
  have step : ∀ j a x, H j (E j a x) = E j a (P x) := by
    intro j a x
    exact each_component (fun i : J × A => E i.1 i.2) P (fun i => H i.1)
      total (fun i => hH i.1) hP read (j,a) x
  exact ⟨step, fun j a b =>
    cross_commutes _ _ _ _ (sH j) sP (step j a) (step j b)⟩

end DelayedProbe

#print axioms DelayedProbe.lossless
#print axioms DelayedProbe.residuals
#print axioms DelayedProbe.each_component
#print axioms DelayedProbe.cross_commutes
#print axioms DelayedProbe.polarize
#print axioms DelayedProbe.delayed_readout
