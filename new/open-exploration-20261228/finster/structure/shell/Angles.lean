import Mathlib

namespace AngularBound

theorem gram3 (m z : ℝ) :
    ((4*m)^3+3*(4*m)*(8*(m^2+z)-4)+2*(16*m^3+48*m*z-12*m))/6 =
    32*(m^3+m*z-3*m/8) := by ring

theorem minorant (m u l z : ℝ) :
    (m-u)^2*(m-l)+(m+(-2*u-l)/3)*z =
    (m^3+m*z-3*m/8)+(-2*u-l)*(m^2+z/3-1/5)+
    (u^2+2*u*l+3/8)*m+(-2*u-l)/5-u^2*l := by ring

theorem high (m u : ℝ) (hm : 0 ≤ m) (h : m ≤ 1) (hu : -1 ≤ u) (ht : u ≤ 0) :
    2*(m-u)^2 ≤ (1+m)*(1-u)^2 := by
  have h₁ : 0 ≤ 2*m+1-2*u-u^2 := by nlinarith
  linear_combination mul_nonneg (sub_nonneg.mpr h) h₁

theorem low (m u l : ℝ) (h : u < l) :
    (m+(-2*u-l)/3)*(l-m) < (m-u)^2 := by
  have hn : 0 < (l-u)^2 := by exact sq_pos_of_pos (sub_pos.mpr h)
  linear_combination 2*sq_nonneg (m-(2*u+l-(-2*u-l)/3)/4) + hn/9

theorem mixed (K b m l d : ℝ) (h₀ : 0 ≤ K) (hk : K ≤ 25/32)
    (h : 0 ≤ l) (hd : l-m ≤ d) (hm : m ≤ l)
    (hd' : d ≤ 1) (hb : 0 ≤ m+b) (hl : l+b ≤ 2/3)
    (hl' : 2*K*(l+b) ≤ 25/24) :
    2*K*(m+b)*d < (1+l)/2 + (d-(l-m)) := by
  have hp : 0 ≤ l+b := by linarith
  have ha : 2*K*(m+b)*(l-m) ≤ K*(l+b)^2/2 := by
    nlinarith only [mul_nonneg h₀ (sq_nonneg ((m+b)-(l-m)))]
  have hc : (l+b)^2 ≤ 4/9 := by nlinarith
  have he := mul_le_mul hk hc (sq_nonneg _) (by norm_num)
  have hf : 2*K*(m+b) ≤ 25/24 := by nlinarith
  have hg := mul_le_mul_of_nonneg_right hf (sub_nonneg.mpr hd)
  nlinarith

theorem obstruction (l : ℝ) (h : 0 < l) (h' : l ≤ 1/1000) :
    1/16 - 1/4 * ((1+3*l^2)/(4+15*l-3*l^2)) < l := by
  have hp : 0 < 4+15*l-3*l^2 := by nlinarith
  rw [sub_lt_comm, ← mul_div_assoc, lt_div_iff₀ hp]
  nlinarith [mul_pos h (sq_pos_of_pos h)]

#print axioms gram3
#print axioms minorant
#print axioms high
#print axioms low
#print axioms mixed
#print axioms obstruction
end AngularBound
