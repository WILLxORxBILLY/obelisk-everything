import Mathlib
/-! What do turns keep, if one thing w turns all that are other to it at one beat? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 31, 2026. -/
namespace Kept
variable {V : Type*} [AddCommGroup V]
/-- **1. In whole numbers, with sides.** om x w = 1 if x is on the one side of w, -1 if on the other, 0 if silent (the side is read from the order of making). w turns all things x i at one beat: x i + om (x i) w * w. Then the sum of all goes up by om (sum) w * w. -/
theorem all_at_once {ι : Type*} (s : Finset ι) (om : V →ₗ[ℤ] V →ₗ[ℤ] ℤ) (x : ι → V) (w : V) : ∑ i ∈ s, (x i + om (x i) w • w) = ∑ i ∈ s, x i + om (∑ i ∈ s, x i) w • w := by
  rw [Finset.sum_add_distrib, map_sum, LinearMap.sum_apply, Finset.sum_smul]
/-- **2. So the sum is kept just when w has as many on the one side as on the other,** counted with om. -/
theorem kept_iff [NoZeroSMulDivisors ℤ V] {ι : Type*} (s : Finset ι) (om : V →ₗ[ℤ] V →ₗ[ℤ] ℤ) (x : ι → V) (w : V) (hw : w ≠ 0) : ∑ i ∈ s, (x i + om (x i) w • w) = ∑ i ∈ s, x i ↔ om (∑ i ∈ s, x i) w = 0 := by
  rw [all_at_once]; constructor
  · intro h; have := add_right_eq_self.1 h; exact (smul_eq_zero.1 this).resolve_right hw
  · intro h; rw [h, zero_smul, add_zero]
/-- **3. Two neighbours, one on each side:** what the one gets the other gives. -/
theorem give_and_take (om : V →ₗ[ℤ] V →ₗ[ℤ] ℤ) (x y w : V) (hx : om x w = 1) (hy : om y w = -1) : (x + om x w • w) + (y + om y w • w) = x + y := by rw [hx, hy]; simp; abel
/-- **4. One turn alone keeps no such sum,** unless it does nothing. -/
theorem one_alone [NoZeroSMulDivisors ℤ V] (om : V →ₗ[ℤ] V →ₗ[ℤ] ℤ) (x w : V) (hw : w ≠ 0) (other : om x w ≠ 0) : x + om x w • w ≠ x := by
  intro h; rcases smul_eq_zero.1 (add_right_eq_self.1 h) with h | h
  · exact other h
  · exact hw h
end Kept
#print axioms Kept.kept_iff
#print axioms Kept.give_and_take
#print axioms Kept.one_alone
