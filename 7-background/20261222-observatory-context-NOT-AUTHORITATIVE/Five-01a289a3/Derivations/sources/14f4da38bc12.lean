import Obelisk.Recovery
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
namespace Budget
open Real
noncomputable section

-- Scaled path probabilities, with R ordinary copies and one correction.
theorem cancel (R p P Q : ℝ) :
    R * ((1-p)*P+p*Q) + (P+R*p*(P-Q)) = (R+1)*P := by ring
theorem consistency (P Q : Fin 4 → ℝ) (a b c : ℝ)
    (hp : ∑ i, P i = a) (hq : ∑ i, Q i = b) :
    ∑ i, (P i+c*(P i-Q i)) = a+c*(a-b) := by
  rw [Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_sub_distrib, hp, hq]

theorem protect (L P Q : ℝ) (l : 1 ≤ L) (p : 0 < P) (q : 0 ≤ Q)
    (h : Q ≤ L*P) :
    3/4*P ≤ P+(P-Q)/(4*L) ∧ P+(P-Q)/(4*L) ≤ 5/4*P := by
  have lp : 0 < L := by linarith
  have ll : P ≤ L*P := by nlinarith
  constructor <;> field_simp <;> linarith

theorem fee (x y : ℝ) (xp : 0 < x) (yp : 0 ≤ y) (xy : x ≤ 1+y) :
    x*log x ≤ (1+y)*y := by
  have h : log x ≤ y := by linarith [log_le_sub_one_of_pos xp]
  exact (mul_le_mul_of_nonneg_left h xp.le).trans (mul_le_mul_of_nonneg_right xy yp)

theorem gain (R L B m : ℝ) (rp : 1 ≤ R) (lp : 1 ≤ L) (bp : 1 ≤ B)
    (large : 8*L^2*B ≤ log R)
    (lo : 1 ≤ 4 * R * L^2 * m) (hi : R*m ≤ 1) :
    2*B ≤ -(R*(m*log m)) := by
  have r : 0 < R := by linarith
  have l : 0 < L := by linarith
  have mpos : 0 < m := pos_of_mul_pos_right (by linarith : 0 < 4*R*L^2*m) (by positivity)
  have h := log_le_log (mul_pos r mpos) hi
  rw [log_mul r.ne' mpos.ne', log_one] at h
  have h1 := mul_le_mul_of_nonneg_left (show 8*L^2*B ≤ -log m by linarith) (mul_pos r mpos).le
  have h2 := mul_le_mul_of_nonneg_right lo (show 0 ≤ 2*B by linarith)
  linarith
theorem big (e : ℕ) (L B : ℝ) (h : (e : ℝ) = 16*L^2*B) :
    8*L^2*B ≤ log ((2 : ℝ)^e) := by
  have t : (1 : ℝ)/2 ≤ log 2 := by
    have q := log_le_sub_one_of_pos (by norm_num : (0 : ℝ) < 2⁻¹)
    rw [log_inv] at q
    linarith
  rw [log_pow]
  linarith [mul_le_mul_of_nonneg_left t (Nat.cast_nonneg (α := ℝ) e)]

theorem surplus (B R core tail z : ℝ) (bp : 1 ≤ B) (rp : 1 ≤ R)
    (a : core ≤ 5/16) (b : 2*B ≤ -tail) (c : z ≤ 5/16) :
    B < -(core+tail+z) - (R+1)*log ((R+B)/(R+1)) := by
  have t := log_le_sub_one_of_pos (show 0 < (R+B)/(R+1) by
    apply div_pos <;> linarith)
  have w := mul_le_mul_of_nonneg_left t (show 0 ≤ R+1 by linarith)
  have e : (R+1)*((R+B)/(R+1)-1) = B-1 := by
    have hp : 0 < R+1 := by linarith
    field_simp
    ring
  linarith

end
end Budget
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Budget.cancel
#print axioms Budget.consistency
#print axioms Budget.protect
#print axioms Budget.fee
#print axioms Budget.gain
#print axioms Budget.big
#print axioms Budget.surplus
