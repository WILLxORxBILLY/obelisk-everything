import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
/-! # Step 236's bit and the ring sign with the most ways (the Pusey session's steps 478 and 490). Lean 4.15.0, Mathlib.
Agent-written, Jan 2, 2027 (Maldacena session; CHAIN step 304).
* `contact_is_parent_times_link`: a contact a g + b h (step 236) is a (g (1 + (a b) g h)): a parent times the link g h with sign a b.
  So round a ring of L contacts, step 236's holonomy, the product of − a b, is (−1)^L times the product of the link signs.
* `square_number`: on a square with link signs s1 .. s4 (taken round the ring), 1 + 4 + Pf(A)^2 = 7 − 2 s1 s2 s3 s4. With step 236's
  holonomy h = s1 s2 s3 s4 (L = 4), the number is 9 for h = −1 and 5 for h = 1 (`square_picks_twisted`).
* `triangle_number`: on a triangle det (1 + A) = 4 whatever the signs: the count leaves the bit free. -/
namespace RingTwist
theorem contact_is_parent_times_link {R : Type*} [Ring R] (g h : R) (a b : ℤ) (gg : g * g = 1) (aa : a * a = 1) :
    a • g + b • h = a • (g * (1 + (a * b) • (g * h))) := by
  rw [mul_add, mul_one, mul_smul_comm, ← mul_assoc, gg, one_mul, smul_add, smul_smul, ← mul_assoc, aa, one_mul]
/-- On a square, det (1 + A) = 1 + (sum of the squared link signs) + Pf(A)^2 with Pf(A) = s1 s3 − s2 s4 (the Pfaffian of a 4 by 4
table that turns over; checked exactly for all 16 sign choices in `checks/RingTwistScan.py`). With signs ±1 that is 7 − 2 s1 s2 s3 s4. -/
theorem square_number (s1 s2 s3 s4 : ℤ) (h1 : s1 * s1 = 1) (h2 : s2 * s2 = 1) (h3 : s3 * s3 = 1) (h4 : s4 * s4 = 1) :
    1 + s1 * s1 + s2 * s2 + s3 * s3 + s4 * s4 + (s1 * s3 - s2 * s4) ^ 2 = 7 - 2 * (s1 * s2 * s3 * s4) := by
  have : (s1 * s3 - s2 * s4) ^ 2 = (s1 * s1) * (s3 * s3) + (s2 * s2) * (s4 * s4) - 2 * (s1 * s2 * s3 * s4) := by ring
  rw [this, h1, h2, h3, h4]; ring
theorem square_picks_twisted (s1 s2 s3 s4 : ℤ) :
    (7 - 2 * (s1 * s2 * s3 * s4) = 9 ↔ s1 * s2 * s3 * s4 = -1) ∧ (7 - 2 * (s1 * s2 * s3 * s4) = 5 ↔ s1 * s2 * s3 * s4 = 1) := by
  constructor <;> constructor <;> intro h <;> linarith
def tri (s1 s2 s3 : ℤ) : Matrix (Fin 3) (Fin 3) ℤ := !![1, s1, -s3; -s1, 1, s2; s3, -s2, 1]
theorem triangle_number (s1 s2 s3 : ℤ) (h1 : s1 * s1 = 1) (h2 : s2 * s2 = 1) (h3 : s3 * s3 = 1) : (tri s1 s2 s3).det = 4 := by
  rw [Matrix.det_fin_three]; simp [tri]; nlinarith [h1, h2, h3]
end RingTwist
#print axioms RingTwist.contact_is_parent_times_link
#print axioms RingTwist.square_number
#print axioms RingTwist.square_picks_twisted
#print axioms RingTwist.triangle_number
