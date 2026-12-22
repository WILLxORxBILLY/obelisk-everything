import Obelisk
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
namespace Paired
variable {I X R : Type}
theorem kill (u v : I → ℚ)
    (skew : ∀ i j, i ≠ j → u i * v j = -(u j * v i))
    (a b c : I) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    (va : v a ≠ 0) (vb : v b ≠ 0) (vc : v c ≠ 0) :
    ∀ i, u i = 0 := by
  have z : u a * v b * v c = 0 := by
    linear_combination (v c / 2) * skew a b ab + (v b / 2) * skew a c ac - (v a / 2) * skew b c bc
  have ua := (mul_eq_zero.mp ((mul_eq_zero.mp z).resolve_right vc)).resolve_right vb
  intro i
  by_cases h : i = a
  · exact h ▸ ua
  have e := skew i a h
  rw [ua, zero_mul, neg_zero] at e
  exact (mul_eq_zero.mp e).resolve_right va

theorem decoder (read : X → R) (law : X → I → I → ℚ) (v : I → ℚ)
    (a b c : I) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    (va : v a ≠ 0) (vb : v b ≠ 0) (vc : v c ≠ 0)
    (base : ∀ x y, read x = read y → ∀ i j,
      law x i j + law x j i = law y i j + law y j i)
    (line : ∀ x y, read x = read y → ∃ u : I → ℚ,
      ∀ i j, i ≠ j → law x i j - law y i j = u i * v j) :
    ∃ d : {r // ∃ x, read x = r} → I → I → ℚ,
       ∀ x, d ⟨read x, x, rfl⟩ = law x := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y h
  obtain ⟨u,hu⟩ := line x y h
  have skew : ∀ i j, i ≠ j → u i * v j = -(u j * v i) := by
    intro i j hij
    rw [← hu i j hij, ← hu j i (Ne.symm hij)]
    linarith [base x y h i j]
  have z := kill u v skew a b c ab ac bc va vb vc
  funext i j
  by_cases e : i = j
  · subst j
    linarith [base x y h i i]
  · have w := hu i j e
    rw [z, zero_mul] at w
    exact sub_eq_zero.mp w
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms kill
#print axioms decoder
end Paired

namespace Paired
/-- Any fixed one-copy response is affine on a mixture. -/
theorem one_copy (p m b : ℚ) (avg : p + m = 2*b) :
    ¬ (b < p ∧ b < m) := by
  rintro ⟨h,k⟩
  linarith
/-- A normalized real-valued score in the finite rational setting. -/
theorem trigger (x y : ℚ) (lo : -1 ≤ x*y) (hi : x*y ≤ 1) :
    0 ≤ (1+x*y)/2 ∧ (1+x*y)/2 ≤ 1 := by
  constructor <;> linarith
theorem excess (x : ℚ) : (1+x*x)/2 > 1/2 ↔ x ≠ 0 := by
  constructor
  · intro h e
    rw [e] at h
    linarith
  · intro h
    nlinarith [sq_pos_of_ne_zero h]
#print axioms one_copy
#print axioms trigger
#print axioms excess
end Paired
