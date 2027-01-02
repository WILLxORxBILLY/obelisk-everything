import Mathlib

namespace JointBank

theorem split (p q r s : ℝ) (hp : p+q=0) (hs : p+2*q+r = -s) :
    q = -p ∧ r = p-s := by constructor <;> linarith

theorem t_gap (c a s m t : ℝ) (hc : 0 ≤ c) (ha : 2*a ≤ m)
    (hr : c - 0.94*t^2*a = -s) : 2*s ≤ 0.94*t^2*m := by
  nlinarith [mul_le_mul_of_nonneg_left ha (sq_nonneg t)]

theorem separation (d x s m : ℝ) (hs : 0 ≤ s)
    (hr : x^4=d) (h : s ≤ (630*m)*x) : s^4 ≤ (630*m)^4*d := by
  rw [←hr, ← mul_pow]
  exact pow_le_pow_left₀ hs h 4

theorem deficit (s b t : ℝ) (hs : 0 ≤ s) (ht : 1 ≤ b*t)
    (he : s*t^2 ≤ 1) : s ≤ b^2 := by
  have h : 1 ≤ (b*t)^2 := by nlinarith
  nlinarith [mul_le_mul_of_nonneg_left h hs, mul_le_mul_of_nonneg_left he (sq_nonneg b)]

end JointBank
#print axioms JointBank.split
#print axioms JointBank.t_gap
#print axioms JointBank.separation
#print axioms JointBank.deficit
