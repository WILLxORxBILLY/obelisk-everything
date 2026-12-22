import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
The Reciprocal Sampling Theorem and the Opposing Laws Theorem.

Rows are questions, columns are differences. Both have a distinguished
zero. The assumptions are explicit, including both orthogonality laws.
The attenuation is positive on nonzero questions after sign correction.
No upper bound is needed for these algebraic identities.
-/

set_option autoImplicit false
namespace Balanced
open Finset

variable {X : Type*} [Fintype X] [DecidableEq X] [Zero X]

structure Design (X : Type*) [Fintype X] [DecidableEq X] [Zero X] where
  χ : X → X → ℝ
  γ : X → ℝ
  signs : ∀ t z, |χ t z| = 1
  row0 : ∀ z, χ 0 z = 1
  col0 : ∀ t, χ t 0 = 1
  rows : ∀ t u, ∑ z, χ t z * χ u z = if t = u then (Fintype.card X : ℝ) else 0
  cols : ∀ z y, ∑ t, χ t z * χ t y = if z = y then (Fintype.card X : ℝ) else 0
  pos : ∀ t, t ≠ 0 → 0 < γ t

namespace Design
variable (d : Design X)

noncomputable def w (t : X) : ℝ := if t = 0 then 0 else (d.γ t)⁻¹
noncomputable def H : ℝ := ∑ t, d.w t
noncomputable def q (t : X) : ℝ := d.w t / d.H
noncomputable def bias (z : X) : ℝ := ∑ t, d.q t * d.χ t z
noncomputable def law (e : ℝ) (z : X) : ℝ := (1 + e * d.bias z) / Fintype.card X

def IsLaw (f : X → ℝ) : Prop := (∀ z, 0 ≤ f z) ∧ ∑ z, f z = 1

theorem q_zero : d.q 0 = 0 := by simp [q, w]

theorem weight_nonneg (t : X) : 0 ≤ d.w t := by
  by_cases h : t = 0
  · simp [w,h]
  · simp [w,h,(d.pos t h).le]

theorem sum_row (t : X) : ∑ z, d.χ t z =
    if t = 0 then (Fintype.card X : ℝ) else 0 := by
  simpa only [d.row0, mul_one] using d.rows t 0

theorem sum_col (z : X) : ∑ t, d.χ t z =
    if z = 0 then (Fintype.card X : ℝ) else 0 := by
  simpa only [d.col0, mul_one] using d.cols z 0

omit [DecidableEq X] in
theorem D_pos : 0 < (Fintype.card X : ℝ) := by
  exact Nat.cast_pos.mpr Fintype.card_pos

variable [Nontrivial X]

theorem H_pos : 0 < d.H := by
  obtain ⟨t,h⟩ := exists_ne (0 : X)
  exact sum_pos' (fun i _ => d.weight_nonneg i)
    ⟨t,mem_univ t,by simpa [w,h] using d.pos t h⟩

theorem q_law : IsLaw d.q := by
  refine ⟨fun t => div_nonneg (d.weight_nonneg t) d.H_pos.le, ?_⟩
  unfold q
  rw [← sum_div]
  exact div_self d.H_pos.ne'

omit [Nontrivial X] in
theorem unweight (t : X) (h : t ≠ 0) : d.q t * d.γ t = 1 / d.H := by
  rw [q,w,ite_eq_right h,div_mul_eq_mul_div,inv_mul_cancel₀ (d.pos t h).ne']

omit [Nontrivial X] in
/-- The Reciprocal Sampling Theorem. -/
theorem reciprocal_sampling (z : X) :
    (∑ t, d.q t * d.γ t * d.χ t z) =
    ((Fintype.card X : ℝ) * (if z = 0 then 1 else 0) - 1) / d.H := by
  calc
    _ = ∑ t, (d.χ t z - (if t = 0 then 1 else 0)) / d.H := by
      apply sum_congr rfl
      intro t _
      by_cases ht : t = 0
      · simp [ht, d.q_zero, d.row0]
      · rw [d.unweight t ht,ite_eq_right ht,sub_zero,div_mul_eq_mul_div,one_mul]
    _ = _ := by
      rw [← sum_div, sum_sub_distrib,d.sum_col]
      split <;> simp

omit [Nontrivial X] in
theorem population_mean (ρ : X → ℝ) (hρ : IsLaw ρ) :
    (∑ z, ρ z * (∑ t, d.q t * d.γ t * d.χ t z)) =
    ((Fintype.card X : ℝ) * ρ 0 - 1) / d.H := by
  simp only [d.reciprocal_sampling, ← mul_div_assoc, mul_sub, mul_one]
  rw [← sum_div, sum_sub_distrib, hρ.2]
  simp [mul_ite, mul_comm]

theorem bias_bound (z : X) : |d.bias z| ≤ 1 := by
  calc
    _ ≤ ∑ t, |d.q t * d.χ t z| := abs_sum_le_sum_abs _ _
    _ = ∑ t, d.q t := by
      apply sum_congr rfl
      intro t _
      rw [abs_mul, d.signs, mul_one, abs_of_nonneg (d.q_law.1 t)]
    _ = 1 := d.q_law.2

theorem bias_zero : d.bias 0 = 1 := by
  simpa only [bias, d.col0, mul_one] using d.q_law.2

theorem bias_moment (t : X) :
    ∑ z, d.bias z * d.χ t z = d.q t * Fintype.card X := by
  simp only [bias, sum_mul, mul_assoc]
  rw [sum_comm]
  simp only [← mul_sum, d.rows]
  rw [sum_eq_single t]
  · simp
  · intro u _ h
    simp [h]
  · simp

theorem bias_sum : ∑ z, d.bias z = 0 := by
  simpa only [d.row0,mul_one,d.q_zero,zero_mul] using d.bias_moment 0

theorem law_norm (e : ℝ) (he : |e| ≤ 1) : IsLaw (d.law e) := by
  constructor
  · intro z
    have m : |e * d.bias z| ≤ 1 := by
      rw [abs_mul]
      simpa only [one_mul] using mul_le_mul he (d.bias_bound z) (abs_nonneg _) zero_le_one
    exact div_nonneg (by linarith [(abs_le.mp m).1]) (D_pos (X := X)).le
  · unfold law
    rw [← sum_div,sum_add_distrib,← mul_sum,d.bias_sum]
    simp

theorem law_mass (e : ℝ) : d.law e 0 = (1 + e) / Fintype.card X := by
  simp [law,d.bias_zero]

theorem law_moment (e : ℝ) (t : X) (ht : t ≠ 0) :
    d.γ t * (∑ z, d.law e z * d.χ t z) = e / d.H := by
  have hm : (∑ z, d.law e z * d.χ t z) = e * d.q t := by
    simp only [law, div_mul_eq_mul_div, add_mul, one_mul, mul_assoc]
    rw [← sum_div,sum_add_distrib,← mul_sum,d.sum_row, ite_eq_right ht, zero_add,d.bias_moment]
    rw [← mul_assoc,mul_div_cancel_right₀ _ (D_pos (X := X)).ne']
  rw [hm, mul_left_comm, mul_comm (d.γ t), d.unweight t ht]
  ring

/-- The Opposing Laws Theorem. Taking e = 1 and e = -1 gives the
    two alternatives, with masses 2/D and 0 at the origin. -/
theorem opposing_laws (e : ℝ) (he : |e| = 1) :
    IsLaw (d.law e) ∧ d.law e 0 = (1 + e) / Fintype.card X ∧
    ∀ t, t ≠ 0 → d.γ t * (∑ z, d.law e z * d.χ t z) = e / d.H :=
  ⟨d.law_norm e he.le,d.law_mass e,d.law_moment e⟩

end Design
end Balanced

#print axioms Balanced.Design.H_pos
#print axioms Balanced.Design.q_law
#print axioms Balanced.Design.reciprocal_sampling
#print axioms Balanced.Design.population_mean
#print axioms Balanced.Design.opposing_laws
