import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Module

/-!
# Positive square-zero responses on Lorentz cones

In the Pauli identification of two-by-two Hermitian matrices, a pair (t,x)
represents t I + x · σ. The positive cone is ‖x‖ ≤ t. The argument works
in any real inner-product space. In three spatial dimensions the conclusion
is β tr(P₋ H) P₊ with β = 2 (D I).1.
-/

set_option autoImplicit false
noncomputable section
namespace GravitySelection
open scoped RealInnerProductSpace

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
abbrev V (E : Type*) := ℝ × E
def Cone (a : V E) : Prop := ‖a.2‖ ≤ a.1
def axis : V E := (1,0)
def Positive (D : V E →ₗ[ℝ] V E) : Prop := ∀ a, Cone a → Cone (D a)

omit [InnerProductSpace ℝ E] in
theorem pointed (a : V E) (ha : Cone a) (hb : Cone (-a)) : a = 0 := by
  simp only [Cone, Prod.snd_neg, Prod.fst_neg, norm_neg] at ha hb
  exact Prod.ext (show a.1 = 0 by linarith [norm_nonneg a.2])
    (norm_eq_zero.mp (by linarith [norm_nonneg a.2]))

theorem axis_detects {D : V E →ₗ[ℝ] V E} (hd : Positive D) (h : D axis = 0) :
    D = 0 := by
  apply LinearMap.ext
  rintro ⟨t,x⟩
  have c : ∀ s : ℝ, D (s,x) = D (t,x) := by
    intro s
    have e : ((s,x) : V E) = (t,x) + (s-t) • axis := by
      ext <;> simp [axis]
    rw [e, map_add, map_smul, h, smul_zero, add_zero]
  have h₁ := hd (‖x‖,x) (by exact le_rfl)
  rw [c] at h₁
  have h₂ := hd (-((-‖x‖,x) : V E)) (by simp [Cone])
  rw [map_neg, c] at h₂
  exact pointed _ h₁ h₂

theorem affine_ray (a b : V E) (h : ∀ t : ℝ, Cone (a + t • b)) : b = 0 := by
  simp only [Cone, Prod.snd_add, Prod.smul_snd, Prod.fst_add, Prod.smul_fst, smul_eq_mul] at h
  have h₀ : b.1 = 0 := by
    by_contra hn
    have p := (norm_nonneg _).trans (h ((-1-a.1)/b.1))
    rw [div_mul_cancel₀ _ hn] at p
    linarith
  have h₁ : b.2 = 0 := by
    by_contra hn
    let t := (a.1 + ‖a.2‖ + 1) / ‖b.2‖
    have ht := h t
    rw [h₀, mul_zero, add_zero] at ht
    have hu := norm_add_le (a.2 + t • b.2) (-a.2)
    rw [add_right_comm, add_neg_cancel, zero_add, norm_smul, Real.norm_eq_abs, norm_neg] at hu
    have hlo := mul_le_mul_of_nonneg_right (le_abs_self t) (norm_nonneg b.2)
    have he : t * ‖b.2‖ = a.1 + ‖a.2‖ + 1 := div_mul_cancel₀ _ (norm_ne_zero_iff.mpr hn)
    linarith
  exact Prod.ext h₀ h₁

/-- The exact two-write law for Id + D forces the square of D to vanish. -/
theorem twice (D : V E →ₗ[ℝ] V E)
    (h : ∀ a, (a + D a) + D (a + D a) = a + (2 : ℝ) • D a) :
    ∀ a, D (D a) = 0 := by
  intro a
  have he := h a
  rw [map_add, ← add_assoc, two_smul, ← add_assoc] at he
  exact add_left_cancel (he.trans (add_zero _).symm)

/-- Positive square-zero maps have one distinguished output direction. -/
theorem selected {D : V E →ₗ[ℝ] V E} (hd : Positive D) (hne : D ≠ 0)
    (sqz : ∀ a, D (D a) = 0) :
    ∃ s : E, ‖s‖ = 1 ∧ 0 < (D axis).1 ∧ D axis = (D axis).1 • ((1,s) : V E) ∧
      ∀ a, D a = (a.1 - ⟪s, a.2⟫) • D axis := by
  let U := D axis
  have hu : Cone U := hd axis (by simp [Cone, axis])
  change ‖U.2‖ ≤ U.1 at hu
  have hp : 0 < U.1 := by
    by_contra! h
    have h₂ := norm_eq_zero.mp ((hu.trans h).antisymm (norm_nonneg _))
    exact hne (axis_detects hd (Prod.ext (h.antisymm ((norm_nonneg _).trans hu)) h₂))
  have hnull : ‖U.2‖ = U.1 := by
    let d := U.1 - ‖U.2‖
    have hw : Cone (U - d • axis) := by simp [Cone, axis, d]
    have hh := hd _ hw
    rw [map_sub, map_smul, show D U = 0 from sqz axis, zero_sub] at hh
    have hh₀ := (norm_nonneg _).trans (show ‖(-(d • U)).2‖ ≤ (-(d • U)).1 from hh)
    simp only [Prod.fst_neg, Prod.smul_fst, smul_eq_mul] at hh₀
    by_contra hn
    have pos : 0 < d := sub_pos.mpr (lt_of_le_of_ne hu hn)
    exact (not_le_of_gt (neg_neg_of_pos (mul_pos pos hp))) hh₀
  let s := U.1⁻¹ • U.2
  have hs : ‖s‖ = 1 := by
    unfold s
    rw [norm_smul, hnull, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr hp), inv_mul_cancel₀ hp.ne']
  let N : V E := (1,s)
  have hf : U = U.1 • N := by
    ext <;> simp [N,s,smul_inv_smul₀ hp.ne']
  have hz : D N = 0 := by
    have hh : D U = 0 := sqz axis
    rw [hf, map_smul] at hh
    exact (smul_eq_zero.mp hh).resolve_left hp.ne'
  refine ⟨s, hs, hp, hf, ?_⟩
  rintro ⟨t,x⟩
  let b : V E := (⟪s,x⟫,x)
  have hb : D b = 0 := by
    apply affine_ray ((‖x‖^2 / 2) • U)
    intro r
    have aux : Cone ((‖x‖^2 / 2) • (axis : V E) + r • b + r^2 • N) := by
      simp only [Cone, axis, N, b, Prod.snd_add, Prod.smul_snd, Prod.fst_add,
        Prod.smul_fst, smul_eq_mul, smul_zero, zero_add, mul_one]
      have eq : r • x + r^2 • s = r • (r • s + x) := by module
      have sq := norm_add_sq_real (r • s) x
      rw [norm_smul, mul_pow, Real.norm_eq_abs, sq_abs, hs, real_inner_smul_left] at sq
      rw [eq, norm_smul, Real.norm_eq_abs]
      nlinarith [sq_nonneg (|r| - ‖r • s + x‖), sq_abs r]
    have hq := hd _ aux
    rw [map_add, map_add, map_smul, map_smul, map_smul, hz, smul_zero, add_zero] at hq
    exact hq
  have decomp : ((t,x) : V E) = b + (t-⟪s,x⟫) • axis := by
    ext <;> simp [b,axis]
  change D (t,x) = (t-⟪s,x⟫) • D axis
  rw [decomp, map_add, hb, zero_add, map_smul]

/-- If every additive repeat preserves the cone then the increment is positive. -/
theorem increment_positive {D : V E →ₗ[ℝ] V E}
    (h : ∀ n : ℕ, ∀ a, Cone a → Cone (a + (n : ℝ) • D a)) : Positive D := by
  intro a ha
  by_contra hn
  have hp : 0 < ‖(D a).2‖ - (D a).1 := sub_pos.mpr (lt_of_not_ge hn)
  obtain ⟨n, hn'⟩ := exists_nat_gt ((a.1 + ‖a.2‖) / (‖(D a).2‖ - (D a).1))
  rw [div_lt_iff₀ hp] at hn'
  have hh := h n a ha
  simp only [Cone, Prod.snd_add, Prod.smul_snd, Prod.fst_add, Prod.smul_fst, smul_eq_mul] at hh
  have hu := norm_add_le (a.2 + (n : ℝ) • (D a).2) (-a.2)
  rw [add_right_comm, add_neg_cancel, zero_add, norm_smul, Real.norm_eq_abs, norm_neg,
    abs_of_nonneg (Nat.cast_nonneg _)] at hu
  linarith

#print axioms increment_positive
#print axioms pointed
#print axioms axis_detects
#print axioms affine_ray
#print axioms twice
#print axioms selected

end GravitySelection
