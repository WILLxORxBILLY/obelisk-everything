import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

set_option autoImplicit false
namespace Grid
open Finset

theorem no_wrap (a b c e : ℝ) (ha : |a| ≤ e) (hb : |b| ≤ e)
    (hc : |c| ≤ e) (small : 3*e < 1) (lattice : a+b=c ∨ 1 ≤ |a+b-c|) :
    a+b=c := by
  rcases lattice with h|h
  · exact h
  · rw [abs_le] at ha hb hc
    have w : |a+b-c| < 1 := by rw [abs_lt]; constructor <;> linarith
    exact (not_lt.mpr h w).elim

theorem square_pay {I : Type*} [Fintype I] (w z : I → ℝ) (s e : ℝ)
    (pos : ∀ i, 0 ≤ w i) (close : ∀ i, |z i-s| ≤ e)
    (total : ∑ i, w i = 1)
    (q : ∑ i, w i*(z i)^2 = s^2) :
    2*s*(s-∑ i, w i*z i) ≤ e^2 := by
  have h : (∑ i, w i*((z i)^2-2*s*z i+s^2)) ≤ ∑ i, w i*e^2 := by
    apply sum_le_sum
    intro i _
    apply mul_le_mul_of_nonneg_left _ (pos i)
    obtain ⟨l,r⟩ := abs_le.mp (close i)
    nlinarith [mul_nonneg (sub_nonneg.mpr r) (sub_nonneg.mpr l)]
  simp_rw [mul_add, mul_sub, mul_left_comm (w _) (2*s), sum_add_distrib,
    sum_sub_distrib, ← sum_mul, ← mul_sum, total, q] at h
  linarith

theorem pell (J K s e : ℝ) (jp : 0 < J)
    (sp : 0 < s) (sq : 4*s^2=3)
    (integer : 1 ≤ 3*J^2-4*K^2)
    (pay : 2*s*(s*J-K) ≤ J*e^2) : 1 ≤ 4*J^2*e^2 := by
  have h : 3*J^2-4*K^2 = 4*(J*s-K)*(J*s+K) := by
    linear_combination -J^2*sq
  have m : K ≤ J*s := by
    nlinarith [mul_pos jp sp]
  have b := mul_le_mul_of_nonneg_left pay (show 0 ≤ 4*J by linarith)
  nlinarith [sq_nonneg (J*s-K)]

theorem fill (d U z w a b c : ℚ) (h : a-c = z*d*U) :
    let extra := z*U-w+b
    let p := (z-w-extra+z*d-a)/2
    let n := z-w-extra-p
    w+extra+p+n=z ∧ a+p-n=z*d ∧ b+p+n=z*(1-U) ∧ c+p-n=z*d*(1-U) := by
  dsimp
  refine ⟨by ring,by ring,by ring,?_⟩
  linear_combination -h

#print axioms no_wrap
#print axioms square_pay
#print axioms pell
#print axioms fill
end Grid
