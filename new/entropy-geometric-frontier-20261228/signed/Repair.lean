import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp

/- Exact operator-repair obstruction with the original counted packet. -/
set_option autoImplicit false
namespace Repair
open Finset
variable {I : Type*} [Fintype I]

theorem tangent (m d : ℝ) :
    (1-d)^2 * (1+m) - (1-2*d+m)*(1-m^2) = (1+m)*(m-d)^2 := by ring

theorem total (p n m u : I → ℝ) (w : ℝ)
    (hp : ∀ i, 0 < p i)
    (hm : ∀ i, 2*p i = (p i+n i)*(1+m i))
    (hu : ∀ i, u i = (p i+n i)*(1-(m i)^2))
    (h : ∑ i, u i = 8*w) (g : ∑ i, m i * u i = (6/7)*8*w) :
    28*w ≤ ∑ i, p i ∧
    ((∑ i, p i) = 28*w → 13*(∑ i, n i) = 28*w) := by
  have key (i : I) : 2*p i - (49*m i-35)*u i = 2*p i*(7*m i-6)^2 := by
    rw [hm, hu]
    ring
  have bal : ∑ i, 2*p i*(7*m i-6)^2 = 2*(∑ i, p i) - 56*w := by
    simp_rw [← key, sub_mul, mul_assoc (49:ℝ)]
    rw [sum_sub_distrib, sum_sub_distrib, ← mul_sum, ← mul_sum, ← mul_sum, h, g]
    ring
  have pos (i : I) (_ : i ∈ univ) : 0 ≤ 2*p i*(7*m i-6)^2 :=
    mul_nonneg (mul_nonneg (by norm_num) (hp i).le) (sq_nonneg _)
  have nonneg := sum_nonneg pos
  constructor
  · linarith
  intro he
  have zero := (sum_eq_zero_iff_of_nonneg pos).mp (show ∑ i, 2*p i*(7*m i-6)^2 = 0 by linarith)
  have each (i : I) : 13*n i = p i := by
    have zz := (mul_eq_zero.mp (zero i (mem_univ i))).resolve_left
      (mul_ne_zero (by norm_num) (hp i).ne')
    have mm : m i = 6/7 := by nlinarith
    have r := hm i
    rw [mm] at r
    linarith
  rw [mul_sum]
  simp_rw [each]
  exact he

theorem support (w k P : ℝ) (pos : 0 < w)
    (low : 28*w ≤ P) (avail : P ≤ (k+4)*w) : 24 ≤ k := by
  by_contra! hk
  nlinarith [mul_lt_mul_of_pos_right hk pos]

theorem divisibility (h n : ℕ) (e : 13*n = 28*512*h) : 13 ∣ h := by
  omega

theorem witness :
    (9248+578 : ℝ)*(1-(15/17)^2) = 2176 ∧
    (5600+525 : ℝ)*(1-(29/35)^2) = 1920 ∧
    (15/17:ℝ)*2176+(29/35)*1920 = (6/7)*4096 ∧
    9248 + 5600 = 29*512 ∧ 578 + 525 ≤ 4*512 ∧
    9248-578 = (15/17:ℝ)*(9248+578) ∧
    5600-525 = (29/35:ℝ)*(5600+525) := by norm_num

theorem split :
    (28+(28/13):ℝ)*(1-(6/7)^2) = 8 ∧
    (28-(28/13):ℝ) = (6/7)*(28+28/13) ∧
    (7/13:ℝ)*4 = 28/13 := by norm_num

theorem angle (d U V a z : ℝ) (ht : V*z = d*U-(U+V)*a) :
    V*(z+d) = (U+V)*(d-a) := by linarith

#print axioms tangent
#print axioms total
#print axioms support
#print axioms divisibility
#print axioms witness
#print axioms split
#print axioms angle
end Repair
