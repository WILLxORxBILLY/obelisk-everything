import Mathlib

namespace Rows

theorem rooted (n m u l p : ℝ) (h : p ≥ 0) (he : u-l ≤ p)
    (hn : 0 ≤ n) (hm : 0 ≤ m) :
    (n^2+m^2)*p/2 - n*m*(u-l) =
      (n-m)^2*p/2 + n*m*(p-(u-l)) ∧
    0 ≤ (n^2+m^2)*p/2 - n*m*(u-l) := by
  constructor
  · ring
  · linear_combination (mul_nonneg (sq_nonneg (n-m)) h)/2 +
      (mul_nonneg (mul_nonneg hn hm) (sub_nonneg.mpr he))

theorem expand (T U M P t u v w : ℝ) :
    (T+t)*(U+u)-v*(M+w)*P =
    T*U-v*M*P + T*u + U*t + t*u - v*w*P := by ring

theorem charge (A B b e g o w h l r z : ℝ) (hb : 0 < 1+b) :
    let d := (e+g+w-o)/(1+b)
    let c := (A+B)/(1+b)
    A*(d-w+z/3+l*h-r)+B*d =
    c*(e+g-o)+(c-A)*w+A*(z/3+l*h-r) := by
  dsimp
  field_simp
  ring

theorem slope (r u : ℝ) (hu : 0 ≤ u) (ht : u ≤ 1) :
    (79/100 - 114/100*r)*(2*r+u) ≤ 497/1000+u/2 := by
  have h0 : (79/100 - 114/100*r)*(2*r) ≤ 497/1000 := by nlinarith [sq_nonneg (228*r-79)]
  have h1 : (79/100 - 114/100*r)*(2*r+1) ≤ 997/1000 := by nlinarith [sq_nonneg (114*r-11)]
  linear_combination (1-u)*h0 + u*h1

theorem absorb (A C w : ℝ) (hc : C ≤ 19/60)
    (hw : 0 ≤ w) (ht : C-A ≤ 3/20) :
    (C-A)*w ≤ (2/3-C)*(9/20*w) := by
  nlinarith [mul_le_mul_of_nonneg_right ht hw, mul_le_mul_of_nonneg_right hc hw]

theorem witness :
    let l : ℚ := 1/10
    let p := 19/234*(1-l)
    (p-1/5)^2-l*(l+p)^2-(1/5+l^2-(1-l)*p)*p=87/33800 := by norm_num
#print axioms rooted
#print axioms expand
#print axioms charge
#print axioms slope
#print axioms absorb
#print axioms witness
end Rows
