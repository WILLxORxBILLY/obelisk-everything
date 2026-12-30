import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
set_option autoImplicit false
namespace ReturnLaw
open Finset
variable {I : Type*} [Fintype I]
def moment (p x : I → ℝ) (n : ℕ) : ℝ := ∑ i, p i * x i ^ n
def defect (p x : I → ℝ) (n : ℕ) : ℝ := ∑ i, p i * (1 - x i ^ 2) * x i ^ n

theorem recurrence (p x : I → ℝ) (n : ℕ) :
    defect p x n = moment p x n - moment p x (n+2) := by
  unfold defect moment
  rw [← sum_sub_distrib]
  apply sum_congr rfl
  intro i _
  rw [pow_add]
  ring

theorem quadratic (p x f : I → ℝ) (h : ∀ i, 0 ≤ p i)
    (b : ∀ i, x i ^ 2 ≤ 1) :
    0 ≤ ∑ i, p i * (1 - x i ^ 2) * f i ^ 2 := by
  exact sum_nonneg fun i _ => mul_nonneg (mul_nonneg (h i)
    (sub_nonneg.mpr (b i))) (sq_nonneg _)

theorem squareReturn (p x : I → ℝ) (one : ∑ i, p i = 1) :
    8 * defect p x 2 = 1 - ∑ i, p i * (2*(2*x i^2-1)^2-1) := by
  unfold defect
  calc
    _ = (∑ i, p i) - ∑ i, p i * (2*(2*x i^2-1)^2-1) := by
      rw [← sum_sub_distrib, mul_sum]
      apply sum_congr rfl
      intro i _
      ring
    _ = _ := by rw [one]

theorem star (a b : ℝ) :
    (a+b)^2*(a-b)^2-(a-b)^4=4*a*b*(a-b)^2 := by ring
theorem calibrated (m y z yz : ℝ) (hy : y=(1-m^2)/2)
    (hz : z=(1-m^2)/2) :
    2*z-4*yz = m^2*(1-m^2)-4*(yz-y*z) := by rw [hy,hz]; ring
theorem frozen (t f both : ℝ) (hold : f ≤ 1 - 2*t + both)
    (excess : (1-t)^2 < f) : t^2 < both := by nlinarith
theorem kernel (s t : ℝ)
    (one : 3*s/16+(2*(1/2:ℝ)-4*(1/2:ℝ)^3)*(t-s/2)=0)
    (two : 3*s/16+(2*(-1/2:ℝ)-4*(-1/2:ℝ)^3)*(t+s/2)=0) :
    s=0 ∧ t=0 := by constructor <;> linarith
theorem signFlip (x u : ℝ) :
    (u+x)^4-(u-x)^4=8*u*x^3+8*u^3*x := by ring

#print axioms recurrence
#print axioms quadratic
#print axioms squareReturn
#print axioms star
#print axioms calibrated
#print axioms frozen
#print axioms kernel
#print axioms signFlip
end ReturnLaw
