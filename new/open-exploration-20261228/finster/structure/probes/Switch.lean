import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Basic.Real.Basic

namespace Demicube

theorem exchange (k : ℝ) :
    (5/2 + 46*k) - (16/5 + (144/5)*k) = (172*k - 7)/10 := by ring

theorem below (k : ℝ) (h : k < 7/172) :
    5/2 + 46*k < 16/5 + (144/5)*k := by linarith

theorem clipped (a b l : ℝ) (hl : 0 ≤ l) (hu : l ≤ 1)
    (h : a ≤ l*b) : a ≤ max b 0 := by
  rcases le_total b 0 with hb | hb
  · exact le_trans (le_trans h (mul_nonpos_of_nonneg_of_nonpos hl hb)) (le_max_right b 0)
  · apply le_trans h
    exact le_trans (mul_le_of_le_one_left hb hu) (le_max_left b 0)

theorem rotation (x y z w : ℝ) :
    4*(x^2+y^2) + (5/8)*(z^2+w^2) +
      2*((82/100)*(x*z+y*w)+(135/100)*(x*w-y*z)) =
    4*((x+((82/100)*z+(135/100)*w)/4)^2 +
      (y+((82/100)*w-(135/100)*z)/4)^2) +
    (51/40000)*(z^2+w^2) := by ring

theorem radial (x y a b : ℝ) :
    (47/50)*x^2*y^2 - (7/50)*(a-x^2)*(b-y^2) =
    (4/5)*x^2*y^2 + (7/50)*(a*y^2+b*x^2-a*b) := by ring

theorem bernstein_split (a b c d x : ℝ) :
    8*(a*(1-x/2)^3 + 3*b*(x/2)*(1-x/2)^2 + 3*c*(x/2)^2*(1-x/2) + d*(x/2)^3)
    = 8*a*(1-x)^3 + 3*(4*(a+b))*x*(1-x)^2 +
      3*(2*(a+2*b+c))*x^2*(1-x)+(a+3*b+3*c+d)*x^3 := by ring

theorem upper (u G : ℝ) (hu : 0 ≤ u)
    (hs : 47/50 ≤ G+(7/50)*u^2) (hm : 6/5+(2/5)*u-(4/5)*u^2 ≤ G) :
    6/5 ≤ G+(2/5)*u^2 := by
  rcases le_total u 1 with h | h
  · nlinarith
  · nlinarith

theorem tie (u G : ℝ) (hu : 0 ≤ u)
    (hs : 47/50 ≤ G+(7/50)*u^2) (hm : 6/5+(2/5)*u-(4/5)*u^2 ≤ G)
    (he : G+(2/5)*u^2 = 6/5) : u = 0 ∨ u = 1 := by
  have hp : 0 ≤ u*(u-1) := by nlinarith
  have hq : u^2 ≤ 1 := by linarith
  rcases eq_or_lt_of_le hu with h | h
  · exact Or.inl h.symm
  · right
    have hr : 0 ≤ u-1 := nonneg_of_mul_nonneg_right hp h
    nlinarith

#print axioms exchange
#print axioms below
#print axioms clipped
#print axioms rotation
#print axioms radial
#print axioms bernstein_split
#print axioms upper
#print axioms tie
end Demicube
