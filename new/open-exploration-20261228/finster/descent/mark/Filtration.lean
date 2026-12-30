import Mathlib

/- Independent controls for Report 29. -/
namespace Filtration29

theorem lower (n : ℕ) :
    33/32*(3/8:ℝ)^n - 1/32*(-1/8:ℝ)^n ≤ (25/64:ℝ)^n := by
  by_cases h : n < 2
  · interval_cases n <;> norm_num
  have p : |(-1/8:ℝ)| ^ n ≤ (3/8:ℝ)^n :=
    pow_le_pow_left₀ (abs_nonneg _) (by norm_num) _
  rw [← abs_pow] at p
  have q : (25/24:ℝ)^2 ≤ (25/24:ℝ)^n :=
    pow_le_pow_right₀ (by norm_num) (by omega)
  have r := mul_le_mul_of_nonneg_right q (show (0:ℝ) ≤ (3/8:ℝ)^n by positivity)
  rw [← mul_pow] at r
  norm_num at r
  linarith [neg_le_abs ((-1/8:ℝ)^n), show (0:ℝ) ≤ (3/8:ℝ)^n by positivity]

theorem upper (n : ℕ) :
    (25/64:ℝ)^n ≤ 11/3840 + 10989/10240*(3/8:ℝ)^n - 467/6144*(-1/8:ℝ)^n := by
  by_cases h : n < 7
  · interval_cases n <;> norm_num
  have hx : (25/64:ℝ)^n ≤ (25/64:ℝ)^7 :=
    pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
  have hy : |(-1/8:ℝ)^n| ≤ (1/8:ℝ)^7 := by
    rw [abs_pow, show |(-1/8:ℝ)| = 1/8 by norm_num]
    exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
  linarith [le_abs_self ((-1/8:ℝ)^n), show (0:ℝ) ≤ (3/8:ℝ)^n by positivity]

theorem separation (p q : ℝ) (hp : 0 ≤ p) (h : p ≤ 4/13)
    (hq : 7/64 < q) : 159/10816 < q-p^2 := by
  nlinarith [mul_nonneg (show 0 ≤ 4/13-p by linarith) (show 0 ≤ 4/13+p by linarith)]

theorem ends :
    (33/32*(3/28:ℝ) - 1/32*(1/28:ℝ) = 7/64) ∧
    (11/3840 + 10989/10240*(3/28:ℝ) - 467/6144*(1/28:ℝ) = 3301/28672) := by
  norm_num

theorem star_mismatch (p : ℝ) :
    1 - (((1+5*p)/6)^2+5*((1-p)/6)^2) = 5/6*(1-p^2) := by ring

theorem five_color (i : ZMod 5) : 2*(3*i) = i := by
  rw [← mul_assoc, show (2:ZMod 5)*3 = 1 by decide, one_mul]

theorem shared_mean (x y t : ℝ) :
    t^2-((t-y)*x^2+(x-t)*y^2)/(x-y) = (t-x)*(t-y) ∨ x=y := by
  by_cases h : x=y
  · exact Or.inr h
  left
  field_simp [sub_ne_zero.mpr h]
  ring

#print axioms lower
#print axioms upper
#print axioms separation
#print axioms ends
#print axioms star_mismatch
#print axioms five_color
#print axioms shared_mean
end Filtration29
