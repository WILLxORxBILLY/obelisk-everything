import Obelisk.Recovery
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
namespace Regen
noncomputable section

theorem determinant (x : ℝ) (h : -1/10 ≤ x) :
    0 < (1/25)*(7/50+x) - (1/25)^2*(1-(7/50)^2) := by linarith

theorem axis (x y : ℝ) (u : x^2+y^2=1) :
    400 ≤ ((99*x+20*y)^2+(99*x-20*y)^2)/2 := by nlinarith [sq_nonneg x]

theorem roundedAxis (x y : ℝ) (u : (999/1000)^2 ≤ x^2+y^2) :
    (999/50)^2 ≤ ((99*x+20*y)^2+(99*x-20*y)^2)/2 := by nlinarith [sq_nonneg x]

theorem budget (v : ℝ) (h : 999/50 ≤ v) :
    (1:ℝ)/1000 ≤ (1/25)/2*((1023/1025)*v/101-7/50) := by linarith

theorem positiveSum (a b c d : ℝ) :
    max 0 (a+b+c+d) ≤ max 0 a + max 0 b + max 0 c + max 0 d := by
  apply max_le
  · exact add_nonneg (add_nonneg (add_nonneg (le_max_left _ _) (le_max_left _ _))
      (le_max_left _ _)) (le_max_left _ _)
  · exact add_le_add (add_le_add (add_le_add (le_max_right _ _) (le_max_right _ _))
      (le_max_right _ _)) (le_max_right _ _)

theorem scaleStep (q r t : ℝ) (h : q/1000 ≤ r) (ht : 0 ≤ t) :
    q*t/1000 ≤ r*t := by nlinarith [mul_le_mul_of_nonneg_right h ht]

theorem split (q r s w : ℝ) (h : q/1000 ≤ r) (hs : r ≤ s) (hw : 0 ≤ w)
    (pos : 0 < s) : q*(w/s)/1000 ≤ w := by
  rw [← mul_div_assoc, div_right_comm, div_le_iff₀ pos]
  nlinarith [mul_le_mul_of_nonneg_right (h.trans hs) hw]

theorem allCuts (q r : ℕ → ℝ) (N : ℕ) (start : q 0 / 1000 ≤ r 0)
    (step : ∀ i, i < N → q i / 1000 ≤ r i → q (i+1) / 1000 ≤ r (i+1)) :
    ∀ k, k ≤ N → q k / 1000 ≤ r k := by
  intro k
  induction k with
  | zero => exact fun _ => start
  | succ k ih => exact fun h => step k h (ih (Nat.le_of_succ_le h))

theorem posterior (p q : ℝ) (hp : 0 < p) (hq : 0 ≤ q) (cap : q/1000 ≤ p) :
    17*q/(99999983*p+17*q) + 17/100000000 < 1/5000 := by
  have pos : 0 < 99999983*p+17*q := by linarith
  rw [← lt_sub_iff_add_lt, div_lt_iff₀ pos]
  linarith

theorem dimension (m b : ℕ) (hm : 17 ≤ m) :
    2*((m-17)*b) + 32*b + b = 2*(m*b)-b := by
  rw [Nat.sub_mul]
  have := Nat.mul_le_mul_right b hm
  omega

theorem rankAfter (m b : ℕ) (hm : 17 ≤ m) (hb : 640 ≤ b) :
    2*((m-17)*b + 17) < 2*(m*b)-b := by
  rw [Nat.sub_mul]
  have := Nat.mul_le_mul_right b hm
  omega

theorem saving (m : ℝ) (hm : 17 < m) :
    1/(2*m) ≤ - Real.log (1-1/(2*m)) := by
  have t : 1/(2*m) < 1 := by rw [div_lt_iff₀ (by linarith : 0 < 2*m)]; linarith
  linarith [Real.log_le_sub_one_of_pos (sub_pos.mpr t)]

theorem gap : (7:ℝ)/10^9 * Real.log 2 < 1/(2*100000000) := by
  have g := Real.log_le_sub_one_of_pos (by norm_num : (0:ℝ)<33/32)
  have h : (2:ℝ)^3 ≤ (33/32)^68 := by norm_num
  have j := Real.log_le_log (by norm_num : (0:ℝ)<2^3) h
  rw [Real.log_pow,Real.log_pow] at j
  norm_num at j
  linarith
end
end Regen
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Regen.determinant
#print axioms Regen.axis
#print axioms Regen.roundedAxis
#print axioms Regen.rankAfter
#print axioms Regen.budget
#print axioms Regen.positiveSum
#print axioms Regen.scaleStep
#print axioms Regen.split
#print axioms Regen.allCuts
#print axioms Regen.posterior
#print axioms Regen.dimension
#print axioms Regen.saving
#print axioms Regen.gap
