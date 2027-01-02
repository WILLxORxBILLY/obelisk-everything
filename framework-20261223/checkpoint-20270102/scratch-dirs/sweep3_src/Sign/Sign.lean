import Mathlib.Tactic.LinearCombination
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
open Complex
namespace Sign
noncomputable def cross (x y : ℂ) := x * star y
theorem opposite (a b c d p q : ℂ)
    (h : a * star b + c * star d = 0) :
    cross (p*a) (q*b) = - cross (p*c) (q*d) := by
  unfold cross
  rw [star_mul,star_mul]
  linear_combination p * star q * h

theorem sameRecord (a b c d : ℂ) (h : a * star b + c * star d = 0) :
    cross (a*d) (b*c) = -((c*d)*star (c*d)) := by
  unfold cross
  simp only [star_mul]
  linear_combination d * star c * h

theorem loops (a b c d z : ℂ) (h : a * star b + c * star d = 0) :
    cross (z*a*c*d) (z*c*b*c) = -((z*c*c*d)*star (z*c*c*d)) := by
  unfold cross
  simp only [star_mul]
  linear_combination z * star z * c * star c * d * star c * h

theorem single (a b : ℂ) (ha : a ≠ 0) (hb : b ≠ 0) : a * star b ≠ 0 :=
  mul_ne_zero ha (by simpa)
theorem negative (z : ℂ) (h : z ≠ 0) :
    (-(z * star z)).re < 0 := by
  have hp : 0 < z.re*z.re + z.im*z.im := by
    by_cases hr : z.re = 0
    · have hi : z.im ≠ 0 := fun e => h (Complex.ext hr e)
      nlinarith [sq_pos_of_ne_zero hi]
    · nlinarith [sq_pos_of_ne_zero hr, sq_nonneg z.im]
  simp [Complex.mul_re]
  linarith

theorem forced (a b c d z : ℂ) (h : a * star b + c * star d = 0)
    (hz : z ≠ 0) (hc : c ≠ 0) (hd : d ≠ 0) :
    (cross (z*a*c*d) (z*c*b*c)).re < 0 ∧ (cross (z*a*c*d) (z*c*b*c)).im = 0 := by
  rw [loops a b c d z h]
  constructor
  · exact negative _ (mul_ne_zero (mul_ne_zero (mul_ne_zero hz hc) hc) hd)
  · generalize z * c * c * d = w
    simp [Complex.mul_im, mul_comm]

#print axioms forced
#print axioms opposite
#print axioms sameRecord
#print axioms loops
#print axioms single
end Sign
