import Mathlib
namespace Door

theorem cap (n : ℕ) (h : (n:ℝ) * (1/10:ℝ)^4 ≤ 101) :
    n ≤ 1010000 := by
  have a : (n:ℝ) ≤ 1010000 := by linarith
  exact_mod_cast a

theorem margin (s t : ℝ) (hs : 0 ≤ s) (hr : s^2 ≤ 5/2)
    (ht : 2/5 ≤ t) : 1/10 < t*(5-3*s) := by
  have h : s < 19/12 := by nlinarith
  nlinarith

theorem probe (a b v w d : ℝ) (ha : v-a ≤ 2*d)
    (hb : b-w ≤ 2*d) (hx : 9/10 < v) (hy : 1/10 < v-4*w)
    (h : a ≤ 1/2 ∨ a ≤ 4*b) : 1/100 < d := by
  rcases h with h|h <;> linarith

theorem insertion (d l : ℝ) (hd : 1/100 ≤ d) (hl : 0 < l) (hu : l ≤ 7/2) :
    1/7000000 ≤ d^2 / (200*l) := by
  rw [le_div_iff₀ (by positivity)]
  nlinarith

theorem mix (x y : ℝ) (hx : x < 0) (hy : 0 < y) :
    (y/(y-x))*x+(-x/(y-x))*y = 0 ∧ (y/(y-x))+(-x/(y-x)) = 1 := by
  have h : y-x ≠ 0 := by linarith
  constructor <;> field_simp <;> ring

theorem correction (u v w : ℝ) (k : ℕ) (h : 0 < k)
    (b : u ≤ 68/25) (c : 0 ≤ v) (d : 0 ≤ w) :
    w*((u-v)/k) ≤ w*(68/25/k) := by
  apply mul_le_mul_of_nonneg_left _ d
  exact div_le_div_of_nonneg_right (by linarith) (by positivity)

#print axioms cap
#print axioms margin
#print axioms probe
#print axioms insertion
#print axioms mix
#print axioms correction
end Door
