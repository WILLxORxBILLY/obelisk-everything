import Mathlib

namespace FourteenKernel

theorem rootBracket (r : ℝ) (hr : 0 ≤ r) (h : r^2 = 2) :
    (481231938336009023090067544955250113854:ℝ) / 340282366920938463463374607431768211456 < r ∧
    r < 481231938336009023090067544955250113855 / 340282366920938463463374607431768211456 := by
  constructor
  · by_contra! h'
    have k := pow_le_pow_left₀ hr h' 2
    rw [h] at k
    norm_num at k
  · by_contra! h'
    have k := pow_le_pow_left₀ (by norm_num) h' 2
    rw [h] at k
    norm_num at k

theorem lowSame (r : ℝ) (hr : 0 ≤ r) (h : r^2 = 2) :
    let v := (8726737367959985208025847:ℝ)/3689348814741910323200 -
      246829406820741957172439/147573952589676412928*r
    1267 < 10^20*v ∧ 10^20*v < 1268 := by
  obtain ⟨a,b⟩ := rootBracket r hr h
  dsimp
  constructor <;> linarith

theorem highMean (r : ℝ) (hr : 0 ≤ r) (h : r^2 = 2) :
    let v := (401812574835643460227337:ℝ)/1844674407370955161600 -
      227299517145848473877149/1475739525896764129280*r;
    -971 < 10^20*v ∧ 10^20*v < -970 := by
  obtain ⟨a,b⟩ := rootBracket r hr h
  dsimp
  constructor <;> linarith

theorem cap (a v : ℝ) (hv : 0 < v) :
    0 ≤ v-a*v^2 ↔ a ≤ 1/v := by
  rw [le_div_iff₀ hv]
  constructor
  · intro h
    apply le_of_mul_le_mul_right _ hv
    linarith
  · intro h
    linarith [mul_le_mul_of_nonneg_right h hv.le]

#print axioms rootBracket
#print axioms lowSame
#print axioms highMean
#print axioms cap
end FourteenKernel
