import Mathlib

namespace Flat32

theorem clip (u v h t : ℝ) (w : v = min u t) (r : h = t-v) :
   0 ≤ h ∧ 0 ≤ u-v ∧ h*(u-v)=0 := by
  rcases le_total u t with H | H
  · rw [min_eq_left H] at w
    subst v
    simp [r,H]
  · rw [min_eq_right H] at w
    subst v
    simp [r,H]

theorem completion (L n a d c q : ℝ) (hz : n ≠ 0)
    (hc : c = a+d/n) :
    L-c + d*(1/n-q) = L-a-d*q := by
  rw [hc]
  field_simp
  ring

end Flat32
#print axioms Flat32.clip
#print axioms Flat32.completion
