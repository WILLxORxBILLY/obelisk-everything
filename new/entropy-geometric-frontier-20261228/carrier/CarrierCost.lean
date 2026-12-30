import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

set_option autoImplicit false
namespace CarrierCost
open Finset
variable {I : Type*} [Fintype I]

theorem measured (m : ℝ) :
    m*(2*m^2-1) - (4*m^3-3*m) = 2*m*(1-m^2) := by ring

theorem witness (M m : I → ℝ) (d U : ℝ) :
    (∑ i, M i*(m i*(2*(m i)^2-1) - (4*(m i)^3-3*m i))) = 2*d*U ↔
    (∑ i, M i*(m i*(1-(m i)^2))) = d*U := by
  have h : (∑ i, M i*(m i*(2*(m i)^2-1) - (4*(m i)^3-3*m i))) =
      2 * ∑ i, M i*(m i*(1-(m i)^2)) := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    ring
  rw [h, mul_assoc 2 d]
  exact mul_right_inj' (by norm_num)

theorem recurrence (w a : I → ℝ) (h : ∀ i, 0 ≤ w i)
    (b : ∀ i, a i ≤ 1/2) (e : ∑ i, w i = 1) :
    5/14 ≤ 6/7 - ∑ i, w i*a i := by
  have H : (∑ i, w i*a i) ≤ ∑ i, w i*(1/2) :=
    sum_le_sum (fun i _ => mul_le_mul_of_nonneg_left (b i) (h i))
  rw [← Finset.sum_mul, e] at H
  linarith

theorem tilted (s t x y p : ℝ) (h : s*x+t*y=(s+t)*p) :
    (s+t)*(s*(x-p)^2+t*(y-p)^2) = s*t*(x-y)^2 := by
  linear_combination (s*x+t*y-(s+t)*p)*h

theorem squareTest (s t x y p v : ℝ) (z : s+t ≠ 0) (h : s*x+t*y=(s+t)*p)
    (k : s*(x-p)^2+t*(y-p)^2=(s+t)*v) :
    (s*(p-x))^2 = v*s*t := by
  have j : t*(y-p)=s*(p-x) := by linarith
  apply mul_left_cancel₀ z
  linear_combination s*t*k - s*(s*(p-x)+t*(y-p))*j

theorem five :
    let M : ℚ := 150528*17
    let x : ℚ := 1/7
    let y : ℚ := 159/161
    10976*x+2384732*y-163268=M*(6/7) ∧
    10976*(1-x^2)+2384732*(1-y^2)=M*(4/147) ∧
    10976*x*(1-x^2)+2384732*y*(1-y^2)=M*(4/147)*(6/7) := by
  norm_num

theorem floor_bound (k l b H : ℕ) (e : 3*k + 3*l + 2*b = 4096*H) :
    k ≤ 2*(4096*H/6) := by omega

#print axioms measured
#print axioms witness
#print axioms recurrence
#print axioms tilted
#print axioms squareTest
#print axioms five
#print axioms floor_bound
end CarrierCost

namespace CarrierCost
theorem sideband (x y : ℝ) : 1-y-(x*y-x)=(1-y)*(1+x) := by ring

theorem robust (d U a p c r s e f : ℝ)
    (third : d-p=4*U*a) (pair : (r+s)/2-p ≤ 1-c)
    (l : d-r ≤ e) (h : d-s ≤ e) (b : 1-2*U-c ≤ f) :
    4*U*a ≤ 2*U+e+f := by linarith

theorem obstruction (e f : ℝ)
    (h : 4*(4/147:ℝ)*(6/7) ≤ 2*(4/147:ℝ)+e+f) :
    40/1029 ≤ e+f := by linarith
#print axioms sideband
#print axioms robust
#print axioms obstruction
end CarrierCost
