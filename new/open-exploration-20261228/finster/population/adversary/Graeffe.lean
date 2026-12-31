import Mathlib
namespace Graeffe

theorem energy (a b c d : ℝ) :
    (215:ℝ)/1000*(a^2+b^2+c^2+d^2)-45/1000*(a+b+c+d)^2 =
    35/1000*(a^2+b^2+c^2+d^2)+45/1000*((a-b)^2+(a-c)^2+(a-d)^2+(b-c)^2+(b-d)^2+(c-d)^2) := by ring

theorem step (a b c d z : ℝ) :
    (z^4+a*z^3+b*z^2+c*z+d)*(z^4-a*z^3+b*z^2-c*z+d) =
    (z^2)^4+(2*b-a^2)*(z^2)^3+(b^2+2*d-2*a*c)*(z^2)^2+(2*b*d-c^2)*z^2+d^2 := by ring

theorem derivative (x y : ℝ) :
    |17/100*x^2 - 45/1000*x*y| ≤ 14/3*((x^2+y^2)/16-9/100*x*y) := by
  rw [abs_le]
  constructor
  · nlinarith [sq_nonneg (y-279/350*x),sq_nonneg x]
  · nlinarith [sq_nonneg (y-9/14*x),sq_nonneg x]

theorem adjacent (x y : ℝ) :
    -(|x| *y+|y| *x) ≤ (max 0 (-x))^2 + (max 0 (-y))^2 := by
  rcases le_total 0 x with a|a <;> rcases le_total 0 y with b|b
  · rw [abs_of_nonneg a,abs_of_nonneg b];nlinarith [sq_nonneg (max 0 (-x)),sq_nonneg (max 0 (-y)),mul_nonneg a b]
  · rw [abs_of_nonneg a,abs_of_nonpos b];nlinarith [sq_nonneg (max 0 (-x)),sq_nonneg (max 0 (-y))]
  · rw [abs_of_nonpos a,abs_of_nonneg b];nlinarith [sq_nonneg (max 0 (-x)),sq_nonneg (max 0 (-y))]
  · rw [abs_of_nonpos a,abs_of_nonpos b,max_eq_right (by linarith : 0 ≤ -x),max_eq_right (by linarith : 0 ≤ -y)]
    nlinarith [sq_nonneg (x-y)]

theorem slope_budget : (14:ℝ)/3*(2+2+(18/10)^2) < 34 := by norm_num

theorem transfer (x y z t : ℝ) (h : (1-t)*x ≤ y) (k : (1-t)*y ≤ z) (ht : t ≤ 1) :
    (1-t)^2*x ≤ z := by
  nlinarith [mul_le_mul_of_nonneg_left h (sub_nonneg.mpr ht)]

#print axioms energy
#print axioms step
#print axioms derivative
#print axioms adjacent
#print axioms slope_budget
#print axioms transfer
end Graeffe
