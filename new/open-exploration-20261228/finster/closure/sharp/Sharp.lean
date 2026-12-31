import Mathlib

namespace Sharp

theorem massSquare (b d : ℝ) :
    67/100*(2/3)*d^2 + 625/1000*b^2 + 92/100*b*d =
      2027/18750*d^2 + 5/8*(b+92/125*d)^2 := by ring

theorem signed (t : ℝ) :
    15/8*max t 0 - (67/100)*(5/4)*t ≥ 67/80*|t| := by
  rcases le_total 0 t with h | h
  · rw [max_eq_left h, abs_of_nonneg h]
    linarith
  · rw [max_eq_right h, abs_of_nonpos h]
    linarith

theorem variance (z : ℝ) :
    2/3*(25/8*z)^2-125/32*z^2 = 5/4*(25/12*z^2) := by ring

theorem moving (x : ℝ) :
    (48*(5/16)+32*(155/96))/80*(5/2)*(15/8)*x^2
      -5/8*((92/125-2/5)*(25/8)*x)^2 = 2059/640*x^2 := by ring

theorem normalized (x : ℝ) :
    2027/18750*(25/8*x)^2 = 2027/1920*x^2 := by ring

theorem contactReserve (r d b τ : ℝ) (hr : |r| ≤ 1/10000) (hd : 0 ≤ d)
    (hh : d ≤ 1/10000) (ht : 1000000 ≤ τ) :
    10*(r^2+b^2) + 2/10000*(|r|+d) + 1/1000*τ*(b-d)^2 ≤
    14/10000*(|r|+d)+2*(59/1000)^2*τ*(b-d)^2 := by
  have a := mul_le_mul_of_nonneg_left hr (abs_nonneg r)
  rw [← sq, sq_abs] at a
  have c : b^2 ≤ 11/10*d^2 + 11*(b-d)^2 := by
    nlinarith [sq_nonneg (10*b-11*d)]
  have u := mul_le_mul_of_nonneg_right ht (sq_nonneg (b-d))
  nlinarith [abs_nonneg r, sq_nonneg (b-d)]

#print axioms massSquare
#print axioms signed
#print axioms variance
#print axioms moving
#print axioms normalized
#print axioms contactReserve
end Sharp
