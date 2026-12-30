import Mathlib.NumberTheory.NumberField.House
import Mathlib.Tactic.LinearCombination
import Repair
set_option autoImplicit false
open NumberField
namespace Rotation
variable {K : Type} [Field K] [NumberField K]

theorem vanish (x : K) (alg : IsIntegral ℤ x)
    (small : ∀ s : K →+* ℂ, ‖s x‖ < 1) : x = 0 := by
  by_contra h
  obtain ⟨s,hs⟩ := exists_conjugate_one_le_norm (K := K)
    (α := ⟨x,alg⟩) (by intro e; apply h; exact congrArg (fun a : 𝓞 K => (a : K)) e)
  change 1 ≤ ‖s x‖ at hs
  exact (not_lt.mpr hs) (small s)

theorem radius (x q : ℝ) (e : x^2 ≤ 8*q) (h : q < (131/1000)^2) :
    |2*x| < 1 := by
  rw [abs_lt]
  constructor <;> nlinarith [sq_nonneg (2*x-1), sq_nonneg (2*x+1)]

omit [NumberField K] in
theorem quarter (u v : K) (p : u*v = 1) (h : u+v = 0) : u^2 = -1 := by
  have : u^2 + u*v = 0 := by rw [sq, ← mul_add,h,mul_zero]
  rw [p] at this
  exact eq_neg_of_add_eq_zero_left this

theorem second (m a : ℝ) (h : m^2 + a^2 = 1) :
    m*m - a*a = 2*m^2 - 1 := by nlinarith

theorem positive_pair (x y z : ℝ) (hy : y*y = 1) :
    1+x*z - (x*y+y*z) = (1-x*y)*(1-y*z) := by
  linear_combination -x*z * hy

theorem bound (a u v e : ℝ)
    (triangle : 2*u ≤ 1+v) (r : a-u ≤ e) (s : v-(2*a^2-1) ≤ e) :
    2*a*(1-a)/3 ≤ e := by linarith

theorem sharp (a : ℝ) (lo : 0 ≤ a) (hi : a ≤ 1) :
    let e := 2*a*(1-a)/3
    let p := a-e
    0 ≤ p ∧ p ≤ 1 ∧ a-p = e ∧ (2*p-1)-(2*a^2-1) = e := by
  dsimp
  refine ⟨by nlinarith,by nlinarith,by ring,by ring⟩

theorem temporal_cost (a : ℝ) :
    4*a*(1-a) = 6*(2*a*(1-a)/3) := by ring

#print axioms vanish
#print axioms radius
#print axioms quarter
#print axioms second
#print axioms positive_pair
#print axioms bound
#print axioms sharp
#print axioms temporal_cost
end Rotation
