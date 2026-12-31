import Mathlib
namespace FlagResolution
theorem cut (a b c d e f : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (_hc : 0 ≤ c) (hd : 0 ≤ d) (he : 0 ≤ e) (hf : 0 ≤ f) :
    a+2*b+3*c+d+2*e+f ≤ 3*(a+b+c+d+e+f) := by linarith
theorem depart (a b c d : ℝ) (ha : a ≤ b+3*c) (hb : b+c ≤ d)
    (hc : 0 ≤ b) : a ≤ 3*d := by linarith
theorem sharp (q e : ℝ) (_hq : 0 ≤ q) (h : q^2 ≤ 3*e^2) :
    (q+e)^2 ≤ 15/2*e^2 := by nlinarith [sq_nonneg (4*q-7*e)]
theorem loss (h j e : ℝ) (hj : j ≤ 15/2*(4*e)^2) (ha : h ≤ (8*e)^2) :
    43/200*(h/2+j) ≤ 33*e^2 := by nlinarith [sq_nonneg e]
theorem rate (r : ℝ) : 33*(30*r)^2=29700*r^2 := by ring
theorem sampling (p k m : ℝ) (hp : 0 ≤ p) (hk : 0 < k) (hm : 0 < m)
    (h : m*p ≤ k) : p^2/k ≤ p/m := by
  rw [div_le_div_iff₀ hk hm]
  nlinarith [mul_le_mul_of_nonneg_left h hp]
theorem bracket (x y u v s : ℝ) (h : u ≤ x) (g : y ≤ v) (a : v ≤ u+s) :
    y-x ≤ s := by linarith
#print axioms cut
#print axioms depart
#print axioms sharp
#print axioms loss
#print axioms rate
#print axioms sampling
#print axioms bracket
end FlagResolution
