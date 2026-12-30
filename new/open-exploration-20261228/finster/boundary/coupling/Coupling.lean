import Mathlib
namespace Mixed

theorem pair_square (Q M w : ℝ) (h : 4*M^2 ≤ 3*Q+w^2) :
    (2*Q+8*M^2-10*w^2)/25 ≤ 43/50*Q-18/25*M^2-7/50*w^2 := by linarith

theorem allocate (x y r s : ℝ) (h : x^2+r^2 ≤ 1) (k : y^2+s^2 ≤ 1) :
    x*y+r*s ≤ 1 := by nlinarith [sq_nonneg (x-y),sq_nonneg (r-s)]

theorem splitMajor (j u v : ℝ) (hv : 0 ≤ v) :
    (j+v)*(u-2*v) ≤ j*u + (max 0 (u-2*j))^2/8 := by
  rcases le_total 0 (u-2*j) with h|h
  · rw [max_eq_right h]
    nlinarith [sq_nonneg (u-2*j-4*v)]
  · rw [max_eq_left h]
    nlinarith [mul_nonpos_of_nonneg_of_nonpos hv h]

theorem tangent (l : ℝ) (hl : 0 ≤ l) :
    3*l-l^3 ≤ 2 := by nlinarith [mul_nonneg (sq_nonneg (l-1)) (show 0 ≤ l+2 by linarith)]

theorem polar (g G r R : ℝ) :
    ((g+G)/2)*((r+R)/2) = (g*r+G*R)/4+(g*R+G*r)/4 := by ring

theorem tilt (s t x y : ℝ) :
    2*x*s-x^2+2*y*t-125/2*y^2 ≤ s^2+2/125*t^2 := by
  nlinarith [sq_nonneg (s-x), sq_nonneg (125*y-2*t)]

theorem gap (m v L : ℝ) (hv : 0 ≤ v)
    (h : 19/50+2/3*m+v < L) (k : L ≤ 47/50) : m < 21/25 := by linarith

#print axioms pair_square
#print axioms allocate
#print axioms splitMajor
#print axioms tangent
#print axioms polar
#print axioms tilt
#print axioms gap
end Mixed
