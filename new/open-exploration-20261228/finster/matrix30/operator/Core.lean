import Mathlib

namespace OperatorPayment
theorem amgm4 (a b c d : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d) :
    a*b*c*d ≤ ((a+b+c+d)/4)^4 := by
  have h (x y : ℝ) : x*y ≤ ((x+y)/2)^2 := by nlinarith [sq_nonneg (x-y)]
  calc
    _ = a*b*(c*d) := by ring
    _ ≤ ((a+b)/2)^2 * ((c+d)/2)^2 :=
      mul_le_mul (h a b) (h c d) (mul_nonneg hc hd) (sq_nonneg _)
    _ = ((a+b)/2 * ((c+d)/2))^2 := by ring
    _ ≤ ((((a+b)/2+(c+d)/2)/2)^2)^2 :=
      pow_le_pow_left₀ (by positivity) (h ((a+b)/2) ((c+d)/2)) _
    _ = _ := by ring

theorem payment (Q M H h r : ℝ) (h₁ : 2*M^2-Q ≤ H) (h₂ : h^2+r ≤ Q) :
    (h^2+r)/2 - 9/25*H ≤ 43/50*Q-18/25*M^2 := by linarith

theorem triangle (x y z : ℝ) : 2*x = (x+y)+(x+z)-(y+z) := by ring

theorem sharp (S E : ℝ) (h : 2*S ≤ (2+Real.sqrt 3)*E) :
    8/(5*(2+Real.sqrt 3))*(S/5) ≤ 4/25*E := by
  rw [div_mul_eq_mul_div,div_le_iff₀ (by positivity)]
  linarith

theorem edge (a b c : ℝ) : (|a|+|b|+|c|)^2 ≤ 3*(a^2+b^2+c^2) := by
  nlinarith [sq_nonneg (|a|-|b|), sq_nonneg (|a|-|c|), sq_nonneg (|b|-|c|),
    sq_abs a, sq_abs b, sq_abs c]

theorem fake (l : ℝ) (hl : 0 < l) (hu : l ≤ 1/10000) :
   ((814+1116*l+14*l^2)+(814-84*l+14*l^2)+18*14*(1-6*l+l^2))/2000 < 47/50 := by
  nlinarith [mul_le_mul_of_nonneg_left hu hl.le]
#print axioms amgm4
#print axioms payment
#print axioms triangle
#print axioms sharp
#print axioms edge
#print axioms fake
end OperatorPayment
