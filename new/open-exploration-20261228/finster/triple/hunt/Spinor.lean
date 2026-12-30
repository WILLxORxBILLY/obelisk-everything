import Mathlib

namespace Spinor

-- Discount in the positive clip. Each linear error has norm ≤ sqrt(40) * d * e.
theorem discount (a b d : ℝ) :
    (a+b)*d ≤ d^2/10 + 5*(a^2+b^2) := by
  linear_combination (1/20) * sq_nonneg (d-10*a) + (1/20) * sq_nonneg (d-10*b)

theorem productRemainder (a b : ℝ) :
    2*(a^2+b^2+4*a*b) ≤ 6*(a^2+b^2) := by
  linear_combination 4 * sq_nonneg (a-b)

theorem splitTotal (r : ℝ) (hr : 0 ≤ r) :
    (11 + (36/100)*(11/2) + 200)*r ≤ 213*r := by
  linarith

theorem wedgeCap (r : ℝ) (hr : 0 ≤ r) (hu : r ≤ 1) :
    (1+r)^2 + 9/10*(1-r)^2 ≤ 4 := by
  nlinarith [mul_nonneg hr (sub_nonneg.mpr hu)]

theorem transfer (C W P H E : ℝ) (hE : 0 ≤ E) (hP : P ≤ W)
    (h₀ : P ≤ C) (h₁ : W + H - E ≤ C) :
    P + max H 0 - E ≤ C := by
  rcases le_total H 0 with h | h
  · rw [max_eq_right h]
    linarith
  · rw [max_eq_left h]
    linarith

theorem projection (r s a b : ℝ) (hr : r ≤ 1) (hs : s ≤ 1)
    (h₁ : r^2 + a^2 = 1)
    (h₂ : s^2 + b^2 = 1) (hr' : 0 ≤ r) (hs' : 0 ≤ s) :
    1-r*s+a*b ≤ 3/2 * (a^2+b^2) := by
  nlinarith [sq_nonneg (a-b), mul_nonneg (sub_nonneg.mpr hr) (sub_nonneg.mpr hs),
    mul_nonneg hr' (sub_nonneg.mpr hr), mul_nonneg hs' (sub_nonneg.mpr hs)]

theorem lipschitz :
    3*((8/3)*(3.59*(1/2)^2+3.964*(4/27)^2)
        + 5*(14.446*(4/27)^2+1.23*(1/4)^2) + 8*0.121*(3/4)^2 : ℝ) ≤ 16 := by
  norm_num

theorem clipAverage (x y m z : ℝ) :
    ((x*y+m)^2-(1-x^2)*(1-y^2)+9/10*z)
     = x^2+y^2-1+2*x*y*m+m^2+9/10*z := by ring

#print axioms discount
#print axioms productRemainder
#print axioms splitTotal
#print axioms wedgeCap
#print axioms transfer
#print axioms projection
#print axioms lipschitz
#print axioms clipAverage

end Spinor

namespace Spinor

theorem shortBand (b c : ℝ) (h₁ : 1 ≤ b) (h₂ : b ≤ 2) (hc : c ≤ 1/8) :
    47/50 < (1+2*b-c*b^2)/2 - 18/25*(b-1)^2 := by
  nlinarith [mul_le_mul_of_nonneg_right hc (sq_nonneg b),
    mul_nonneg (sub_nonneg.mpr h₁) (sub_nonneg.mpr h₂)]

theorem concaveChord (b e f k l t : ℝ) :
    (1-t)*(l+k*b-e*b^2)+t*(l+k*f-e*f^2)+e*t*(1-t)*(f-b)^2 =
    l+k*((1-t)*b+t*f)-e*((1-t)*b+t*f)^2 := by ring

theorem variance (q g v : ℝ) (h : q ≤ g+4*v) :
    8/25*q-9/50*g ≤ 7/50*q+18/25*v := by linarith

theorem rankLoss (a b c : ℝ) (ha : 2*c ≤ 3*a) (hb : 2*c ≤ b) :
    -(a+b)/2 ≤ (a-b)/4 - c := by linarith

#print axioms shortBand
#print axioms concaveChord
#print axioms variance
#print axioms rankLoss
end Spinor
