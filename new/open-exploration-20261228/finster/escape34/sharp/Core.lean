import Mathlib
namespace Sharp34

theorem phase (A d x y b s : ℝ) (ha : 0 < A) :
    A*x^2 - d*(y-b) - (d*(s+b)-d^2/(4*A)) =
    A*(x-d/(2*A))^2 + d*(x-y-s) := by field_simp; ring

theorem e3 (m q p : ℝ) (h : q^2 ≤ m*p) :
    4*(4*m^2-q)*(2*m^2-q) ≤
    m*(32*m^3 - 24*m*q + 4*p) := by nlinarith

theorem tilt (t u : ℝ) :
    (1-t*u)^2 - (1-t^2)*(1-u^2)=(t-u)^2 := by ring

theorem cap (x y b : ℝ) (h : 0 ≤ b) :
    (x^2-b)*(y^2-b) ≤ (x*y-b)^2 := by nlinarith [mul_nonneg h (sq_nonneg (x-y))]

theorem change (m s : ℝ) (hs : s < 1) :
    1 + m^2 * (s + s^2/(1-s)) - (1+m)^2*s =
    (1-(1+m)*s)^2/(1-s) := by
  have h : 1-s ≠ 0 := by linarith
  field_simp
  ring

theorem swap (e r t a : ℝ) (h : 1-e = r^2*t) (z : a^2=t) :
    (1-e)-2*r*(r*t)+(r*a)^2=0 := by rw [h,mul_pow,z]; ring

theorem isolate (z c m a : ℝ) (h : 0 < m) (ha : c < a)
    (hc : c ≤ z) : c < m*a+(1-m)*z ∨ 1 < m := by
  by_cases hm : 1 < m
  · exact Or.inr hm
  left
  nlinarith [mul_pos h (sub_pos.mpr ha), mul_nonneg (sub_nonneg.mpr (le_of_not_gt hm))
     (sub_nonneg.mpr hc)]
end Sharp34
#print axioms Sharp34.phase
#print axioms Sharp34.e3
#print axioms Sharp34.tilt
#print axioms Sharp34.cap
#print axioms Sharp34.change
#print axioms Sharp34.swap
#print axioms Sharp34.isolate
