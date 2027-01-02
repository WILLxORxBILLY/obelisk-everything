import Mathlib.Tactic.Abel
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Finite identities in the clock comparison and the sign budget.
No functional calculus or spacetime interpretation is inferred in this file. -/
set_option autoImplicit false
namespace Meter

/-- An orthogonal exchange K with K²=I. No commutation between exchanges. -/
theorem odd_square {A : Type} [Ring A] (k p : A)
    (h : k*k=1) (hp : p+p=1-k)
    (two : ∀ x y : A, x+x=y+y → x=y) : p*p=p := by
  have e : (p+p)*(p+p) = (p+p)+(p+p) := by
    rw [hp, sub_mul, one_mul, mul_sub, mul_one, h]
    abel
  rw [add_mul, mul_add] at e
  exact two _ _ (two _ _ e)

/-- For one density functional, average of two sign-opposed glides. -/
theorem centered_pair (a b p q v m : ℝ) :
    (a+2*p*m+b*v)*b - (p+b*m)^2 - q^2 - (a*b-p^2-q^2) = b^2*(v-m^2) := by
  ring

/-- The quadratic bias of a mean cannot be affine on the segment from a
common zero state to another state unless the mean there vanishes. -/
theorem bias (a b c : ℝ) (h₁ : a-b^2=c)
    (h₂ : a/2-(b/2)^2=c/2) : b=0 := by
  nlinarith [sq_nonneg b]

/-- Conditional on the Bessel estimate for the six orthonormal columns:
two atoms are needed to carry each pair-bin weight of 1/4. -/
theorem bin_requires_two (p : ℝ) (h : 36*p ≤ 6) : p < 1/4 := by linarith

/-- At unit speed with one tick per length, the coupling cannot approach a
fixed positive value as the spacing goes to zero. Finite threshold form. -/
theorem cutoff (d hbar pi G : ℝ) (hb : 0<hbar) (hp : 0<pi)
    (h : d*d < 2*pi*hbar*G) : d*d/(2*pi*hbar) < G := by
  have hpos : 0 < 2*pi*hbar := mul_pos (mul_pos (by linarith) hp) hb
  rw [div_lt_iff₀ hpos]
  linarith

#print axioms odd_square
#print axioms centered_pair
#print axioms bias
#print axioms bin_requires_two
#print axioms cutoff
end Meter
