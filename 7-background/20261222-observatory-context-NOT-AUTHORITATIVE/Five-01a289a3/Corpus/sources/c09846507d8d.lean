import Obelisk.Recovery
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
namespace Bounds
-- x,y are diagonal distributions for the dark input and filtered bright input.
theorem tail (e₂ e₁ x₁ x₂ t b q p r : ℝ)
    (ord : e₂ ≤ e₁) (x : 0 ≤ x₁) (w : 0 ≤ x₁+x₂)
    (pbound : e₁*x₁+e₂*x₂ ≤ p) (tb : t ≤ x₁+x₂)
    (effect : 0 ≤ e₂) (bright : q/6 ≤ e₂*b) (sub : b ≤ 1)
    (pos : 0 < q) (ratio : p ≤ r*q) : t ≤ 6*r := by
  have h : q/6 ≤ e₂ := by nlinarith
  apply le_of_mul_le_mul_right _ pos
  nlinarith [mul_le_mul_of_nonneg_right ord x, mul_le_mul_of_nonneg_right h w,
    mul_le_mul_of_nonneg_left tb pos.le]
theorem cancellation (p q : ℝ) (small : p < q) :
    (1023/1025:ℝ)*(99/101)*(q-p) > 0 := by linarith
theorem perturb (p L b : ℝ) (pos : 0 < p) (large : 1 ≤ L)
    (tiny : b*L ≤ p/8) : b/2 < p/(4*L) := by
  have lp : 0 < 4*L := by linarith
  rw [lt_div_iff₀ lp]
  linarith
-- A nonzero edge defect destroys the adjacent cross minor.
theorem cross {K : Type} [Field K] (a b c d t : K)
    (good : a*b = c*d) (hb : b ≠ 0) (ht : t ≠ 0) :
    (a+t)*b ≠ c*d := by
  rw [add_mul, good]
  exact ne_of_apply_ne (fun x => x - c*d) (by simpa using mul_ne_zero ht hb)
end Bounds
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Bounds.tail
#print axioms Bounds.cancellation
#print axioms Bounds.perturb
#print axioms Bounds.cross
namespace Bounds
theorem cap (a b c d z : ℝ)
    (complete : a + b+c+d = 4)
    (b0 : 994/1000 ≤ b) (c0 : 994/1000 ≤ c) (d0 : 994/1000 ≤ d)
    (z0 : 345/1000 * (498/1000) ≤ z * (501/1000)) :
    a-z < 68/100 := by linarith
theorem last (p q e t r : ℝ)
    (p0 : p ≤ r*q) (pos : 0 < q) (p1 : e*t ≤ p)
    (left : 3/10*q ≤ e) (nt : 0 ≤ t) : t ≤ 10/3*r := by
  apply le_of_mul_le_mul_right _ pos
  nlinarith [mul_le_mul_of_nonneg_right left nt]
end Bounds
#print axioms Bounds.cap
#print axioms Bounds.last
