import Mathlib

namespace CubeControl

theorem determinant (R t s : ℝ) :
    ((1+R)^2-(t+s)^2)*((1-R)^2-(t-s)^2) =
      (R^2+t^2+s^2-1-2*t^2)^2-4*(R*s-t)^2 := by ring

theorem m_bound (u j : ℝ) :
    (u+2)^2/8 - (1+j)*(u-2*j) = (u-2-4*j)^2/8 := by ring

theorem high (q : ℝ) (l : 2 ≤ q) (u : q ≤ 4) :
    (24+29/2*(4-q))*(43/50*q-18/25-7/50*(4-q)/3) -
      (64+80*q)/6 ≥ 32/25 := by
  nlinarith [mul_nonneg (sub_nonneg.mpr l) (sub_nonneg.mpr u)]

theorem tangent (x y a b B : ℝ)
    (sx : B*x/2-x^2 = a+b/x) (sy : B*y/2-y^2 = a+b/y)
    (xn : 0 < x) (yn : 0 < y) (ne : x ≠ y) :
    B*(x+y)/2-(x^2+x*y+y^2) = a := by
  have sx' := congrArg (fun t => t*x) sx
  have sy' := congrArg (fun t => t*y) sy
  rw [add_mul, div_mul_cancel₀ _ xn.ne'] at sx'
  rw [add_mul, div_mul_cancel₀ _ yn.ne'] at sy'
  apply mul_right_cancel₀ (sub_ne_zero.mpr ne)
  linarith

theorem triple (x y z a B : ℝ)
    (xy : B*(x+y)/2-(x^2+x*y+y^2) = a)
    (xz : B*(x+z)/2-(x^2+x*z+z^2) = a)
    (ne : y ≠ z) : B/2=x+y+z := by
  apply mul_right_cancel₀ (sub_ne_zero.mpr ne)
  linarith

theorem pair_charge (f u v : ℝ) (pos : 0 ≤ f) :
    2*f*u*v ≤ f*u^2+f*v^2 := by
  nlinarith [mul_nonneg pos (sq_nonneg (u-v))]

theorem dual (d b k : ℝ) (fixpt : k=b)
    (bound : (d+b*k)^2 ≤ d+k^2) : d+b^2 ≤ 1 := by
  subst k
  by_contra! h
  nlinarith [mul_pos (show 0<d+b^2 by linarith) (show 0<d+b^2-1 by linarith)]

theorem obstruction (value pen mass : ℝ) (small : mass ≤ 1/250)
    (paid : 0 ≤ pen) (bounded : pen ≤ 7/20)
    (lower : 51/50 - 7/2*mass - pen*(1/200+2*mass) ≤ value) :
    1 < value := by
  nlinarith [mul_le_mul_of_nonneg_left small paid]

theorem deletion (m : ℝ) (small : m ≤ 1/1000) :
    47/50 < 471/500*(1-m)^2 := by
  nlinarith [sq_nonneg m]

#print axioms determinant
#print axioms m_bound
#print axioms high
#print axioms tangent
#print axioms triple
#print axioms pair_charge
#print axioms dual
#print axioms obstruction
#print axioms deletion
end CubeControl
