import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Basic.Real.Basic

namespace SupportLift

theorem blend (x y d u v : ℝ) (hu : 0 ≤ u) (hv : 0 ≤ v) (h : u + v = 1) :
    max ((u*x+v*y)^2-d) 0 ≤ u * max (x^2-d) 0 + v * max (y^2-d) 0 := by
  have hc : u*(x^2-d)+v*(y^2-d)-((u*x+v*y)^2-d) = u*v*(x-y)^2 := by
    have hv' : v = 1-u := by linarith
    rw [hv']
    ring
  apply max_le
  · calc
      _ ≤ u*(x^2-d)+v*(y^2-d) := sub_nonneg.mp (by rw [hc]; positivity)
      _ ≤ _ := add_le_add (mul_le_mul_of_nonneg_left (le_max_left _ _) hu)
        (mul_le_mul_of_nonneg_left (le_max_left _ _) hv)
  · exact add_nonneg (mul_nonneg hu (le_max_right _ _)) (mul_nonneg hv (le_max_right _ _))

theorem clip (h l : ℝ) (hp : 0 ≤ l) (hq : l ≤ 1) :
    l*h ≤ max h 0 := by
  rcases le_total h 0 with hn|hn
  · exact (mul_nonpos_of_nonneg_of_nonpos hp hn).trans (le_max_right _ _)
  · exact (mul_le_of_le_one_left hn hq).trans (le_max_left _ _)

theorem blocks (p r s q : ℝ) :
    (1-q)*(2*((r^2+s^2)/2)-p-((r+s)/2)^2)+q*((r+s)/2)^2 =
    q*p+((r^2-p)+(s^2-p))/2+(1-2*q)*((r-s)/2)^2 := by ring

theorem radial (x y c : ℝ) :
    (x*y+c)^2-(1-x^2)*(1-y^2) = x^2+y^2-1+2*x*y*c+c^2 := by ring

theorem qcross : (4*(7/172 : ℝ))/(1+4*(7/172)) = 7/50 := by norm_num
theorem crossing : (5/8 : ℝ)+9/4*(7/50) = 4/5+7/50 := by norm_num

theorem mixed_trace (J E t : ℝ) :
    t^2*J-E-2*(t-1)*E = t^2*(J-E)+(t-1)^2*E := by ring

theorem upper_contact (x : ℝ) :
    (1-5*x)^2+3/2-15*x^2 = 10*(x-1/2)^2 := by ring

theorem lower_contact (z : ℝ) (hz : z^2 = 6) :
    let w := (1+z)/2
    (1+w)^2+3/2-3*w^2 = 0 ∧
     3*((z-1)/12)*w^2 = 5/8+15*((z-1)/12)/4 := by
  dsimp
  constructor
  · nlinarith
  · have h : z^3 = 6*z := by rw [pow_succ, hz]
    nlinarith

theorem exposure (R D : ℝ) (hR : 0 < R)
    (h : 1+R^2/400-12*R*D ≤ 47/50) : 3/50+R^2/400 ≤ 12*R*D ∧ 0 < D := by
  constructor
  · linarith
  · by_contra! hD
    nlinarith [mul_nonpos_of_nonneg_of_nonpos hR.le hD]

#print axioms blend
#print axioms clip
#print axioms blocks
#print axioms radial
#print axioms qcross
#print axioms crossing
#print axioms mixed_trace
#print axioms upper_contact
#print axioms lower_contact
#print axioms exposure
end SupportLift
