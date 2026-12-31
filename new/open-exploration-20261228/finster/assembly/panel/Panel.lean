import Mathlib

namespace ProbePanel

theorem trace_budget (u : ℝ) (h : 0 ≤ u) (hu : u^2 ≤ 19380) :
    (1+u)*3000 ≤ 423000 := by nlinarith

theorem volume (x b m r z : ℝ) (hx : 0 < x) (hb : 0 ≤ b)
    (hm : 0 < m) (hr : r < m)
    (upper : z*x ≤ m) (lower : (m-r)^2 ≤ z*(m*b)) :
    x ≤ b*(m/(m-r))^2 := by
  have hd : 0 < m-r := by linarith
  rw [div_pow, ← mul_div_assoc, le_div_iff₀ (by positivity)]
  calc
    x*(m-r)^2 ≤ x*(z*(m*b)) := mul_le_mul_of_nonneg_left lower hx.le
    _ = z*x*(m*b) := by ring
    _ ≤ m*(m*b) := mul_le_mul_of_nonneg_right upper (by positivity)
    _ = b*m^2 := by ring

theorem residual (r b E x : ℝ) (hr : 0 < r) (hb : 0 ≤ b)
    (he : 4*r*E ≤ 9*b) (hx : x^2 ≤ 4*b*E) : r*x^2 ≤ 9*b^2 := by
  nlinarith [mul_le_mul_of_nonneg_left he hb, mul_le_mul_of_nonneg_left hx hr.le]

theorem saving (r : ℝ) (h : 100 ≤ r) :
    17*951750*(7*r+2) < 6000*19380*r := by linarith

#print axioms trace_budget
#print axioms volume
#print axioms residual
#print axioms saving
end ProbePanel
