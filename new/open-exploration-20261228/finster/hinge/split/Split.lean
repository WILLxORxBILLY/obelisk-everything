import Mathlib

namespace Hinge52

/-- Two arbitrary pairs of moduli. D is the square root of their product. -/
theorem paired (m n x y D : ℝ) :
    0.86*((m^2+n^2+x^2+y^2)/2) - 0.72*((m+n)/2)^2 - 0.14*D
      - (x^2+y^2)/2 =
    0.14*((m^2-x^2+n^2-y^2)/2-D) + 0.18*(m-n)^2 := by ring

theorem gap (p q t : ℝ) : (p+q)^2 - 4*t = (p-q)^2 + 4*(p*q-t) := by ring

theorem productCharge (u v a b : ℝ)
    (ha : 0 < a) (hab : b ≤ a) (hu : a ≤ u) (hprod : a*b ≤ u*v) : a+b ≤ u+v := by
  by_contra! h
  have hm := mul_lt_mul_of_pos_left h (show 0 < u by linarith)
  nlinarith [mul_nonneg (sub_nonneg.mpr hu) (show 0 ≤ u-b by linarith)]

theorem secondRoot (h k a : ℝ) (hl : a ≤ h*k) :
    a/2 ≤ (h+k)^2/8 := by
  nlinarith [sq_nonneg (h-k)]

theorem schur (v w t : ℝ) :
    3.8*(v^2/3.8 + 2*v*w + 3.8*w^2) + t^2 = (v + 3.8*w)^2 + t^2 := by ring

theorem blend (x y r n u s c : ℝ) (hu : 0 ≤ u) (hs : 0 ≤ s)
    (hr : -(x+y) ≤ r) (hr' : x+y ≤ r)
    (ha : 0.3*r-0.3*(x+y)-0.04*(x-y)^2-2*u-6*s ≤ c)
    (hb : 0.39*(n-0.625*(x+y)-4*(x^2+y^2)-28*u-5.6*s)-0.2*u-0.61*s ≤ c) :
    0.21*r-0.268*(x+y)+0.078*n-0.4*(x^2+y^2)-4*u-8*s ≤ c := by
  nlinarith [sq_nonneg (x+y), sq_nonneg (x-y)]

theorem absorption (h d : ℝ) :
    h^2-0.37*d^2 ≤ 1.75*h^2-1.053*d*h := by
  nlinarith [sq_nonneg (h-0.702*d), sq_nonneg d]

theorem light (r d : ℝ) :
    0.5*d^2+r^2 ≤ 1.23*d^2+(7/3)*r^2-1.936*r*d := by
  nlinarith [sq_nonneg (73*d-96.8*r), sq_nonneg r]

theorem heavy (r d : ℝ) (hr : 0 ≤ r) (hd : r ≤ 0.16*d) :
    0.5*d^2+r^2 ≤ 1.23*d^2-r^2-3.072*d*r := by
  have hh : 0 ≤ d := by linarith
  nlinarith [mul_le_mul_of_nonneg_right hd hr, mul_le_mul_of_nonneg_right hd hh]

theorem fixture (r : ℝ) :
    (48/256:ℝ)*(6/5*r)=9*r/40 := by ring

end Hinge52

#print axioms Hinge52.paired
#print axioms Hinge52.gap
#print axioms Hinge52.productCharge
#print axioms Hinge52.secondRoot
#print axioms Hinge52.schur
#print axioms Hinge52.blend
#print axioms Hinge52.absorption
#print axioms Hinge52.light
#print axioms Hinge52.heavy
#print axioms Hinge52.fixture
