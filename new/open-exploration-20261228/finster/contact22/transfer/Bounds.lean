import Mathlib
namespace FinsterTangent
theorem cubic (r : ℝ) (hr : r ≤ 1) :
    (1-r)^2*(2+7*r)/32 ≤ 27/392 := by
  nlinarith [mul_nonneg (sq_nonneg (1-7*r)) (show 0 ≤ 10-7*r by linarith)]

theorem quad (w d : ℝ) : (w^2+d^2)/2 + 2*w*d ≤ 9/8*(w^2+2*d^2) := by
  nlinarith [sq_nonneg (5*w-8*d), sq_nonneg d]

theorem power (t : ℝ) (ht : -1 ≤ t) : t^2-t^3/3 ≤ 4/3 := by
  nlinarith [mul_nonneg (sq_nonneg (t-2)) (show 0 ≤ t+1 by linarith)]

theorem square (j t : ℝ) :
    t*(1-j)^2/6-t^2 ≤ (1-j)^4/144 := by
  nlinarith [sq_nonneg (12*t-(1-j)^2)]

theorem transfer (x y m : ℝ) (hm : 0 ≤ m) (h : m ≤ x)
    (hl : -(249/100) ≤ y) (hr : y ≤ 399/100) :
    m/400 ≤ x-m/4*y ∧ m/400 ≤ x+(2*m/5)*y := by
  constructor
  · nlinarith
  · nlinarith
#print axioms cubic
#print axioms quad
#print axioms power
#print axioms square
#print axioms transfer
end FinsterTangent
