import Mathlib
namespace FinsterInterval
/- A two-sided supporting family controls the resource deviation. -/
theorem stability {S T k d S₀ T₀ R : ℝ}
    (hm : S₀ + (k-d)*T₀ + R ≤ S + (k-d)*T)
    (hp : S₀ + (k+d)*T₀ + R ≤ S + (k+d)*T) :
    S₀ + k*T₀ + R + d*|T-T₀| ≤ S + k*T := by
  rcases le_total T₀ T with h|h
  · rw [abs_of_nonneg (sub_nonneg.mpr h)]; linarith
  · rw [abs_of_nonpos (sub_nonpos.mpr h)]; linarith

theorem normalized {S T R : ℝ}
    (hm : 1/80 + (1/8-1/10^6)*(9/80) + R ≤ S + (1/8-1/10^6)*T)
    (hp : 1/80 + (1/8+1/10^6)*(9/80) + R ≤ S + (1/8+1/10^6)*T) :
    17/640 + R + 1/10^6*|T-9/80| ≤ S + T/8 := by
  have z := stability (k:=1/8) (d:=1/10^6) hm hp
  linarith

theorem transfer {L K T H m e : ℝ} (hm : m ≤ L-K)
    (hd : |T-H| ≤ 1024) (he : 1024*|e| ≤ m) :
    K + e*H ≤ L + e*T := by
  have b := mul_le_mul_of_nonneg_left hd (abs_nonneg e)
  rw [← abs_mul] at b
  linarith [(abs_le.mp b).1]

#print axioms normalized
#print axioms transfer
end FinsterInterval
