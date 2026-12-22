import Rigidity

namespace Review
open Real Balance Reverse ObeliskV6.Analysis.Information
noncomputable section

theorem finite_code :
    Nat.choose 10 5 / 2 = 126 ∧ Nat.choose 10 4 = 210 ∧
    Nat.clog 2 (Nat.choose 10 5 / 2) = 7 ∧ Nat.clog 2 (Nat.choose 10 4) = 8 := by
  decide +kernel

def factor (t : ℝ) := if t < 1 then exp (-t*log 3) else -exp (-t*log 3)
def T (t : ℝ) := scale (factor t)

theorem unchanged (t : ℝ) : checks (T t) := scalar_checks _

theorem magnitude (t : ℝ) : |factor t| = exp (-t*log 3) := by
  unfold factor
  split <;> simp [abs_of_pos (exp_pos _)]

theorem bound {t : ℝ} (ht : 0 ≤ t) : |factor t| ≤ 1 := by
  rw [magnitude,exp_le_one_iff]
  exact mul_nonpos_of_nonpos_of_nonneg (by linarith) (log_nonneg (by norm_num))

theorem hides (s t : ℝ) (v w : Raw) :
    Reverse.read (T (s+t) v) w = Reverse.read (T s (T t v)) w := by
  have a : |factor (s+t)| = |factor s * factor t| := by
    rw [abs_mul,magnitude,magnitude,magnitude,← exp_add]
    ring_nf
  have b (c : ℝ) (x : Raw) : dot (scale c x) w = c * dot x w := by
    simp only [dot,scale]
    ring
  simp only [Reverse.formula,T,b,← mul_assoc]
  rcases abs_eq_abs.mp a with h|h
  · rw [h]
  · rw [h,neg_mul,neg_div,BlochBall.shannon_neg]

theorem endpoints : (T 1 ex).x = -1/3 ∧ (T (1/2) (T (1/2) ex)).x = 1/3 := by
  norm_num [T,scale,factor,ex,exp_neg,exp_log,← exp_add]
  ring_nf
  norm_num [exp_neg, exp_log]
  rw [sq, ← exp_add, show log 3 * (1/2) + log 3 * (1/2) = log 3 by ring,exp_log (by norm_num : (0:ℝ)<3)]
  norm_num

end
end Review
#print axioms Review.finite_code
#print axioms Review.hides
#print axioms Review.endpoints
