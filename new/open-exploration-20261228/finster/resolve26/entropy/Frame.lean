import Mathlib
namespace FrameLaw

theorem upper {C D : ℝ} (h : D ≤ 18*(1-C)) (hc : 68/135 < C) :
    D < 134/15 := by linarith

theorem lower {C D t ell : ℝ} (h : t ≤ D + ell*C) (hl : 0 < ell)
    (hc : C < (t-134/15)/ell) : 134/15 < D := by
  have h' := (lt_div_iff₀ hl).mp hc
  linarith

theorem opposite {u : ℝ} (h : 135*u^2 = 1) :
    ((1+u)/2)^2+((1-u)/2)^2 = 68/135 ∧
    36*((1+u)/2)*((1-u)/2) = 134/15 := by
  constructor <;> nlinarith

theorem derivative (D : ℝ) :
    -(1/40:ℝ) + (12/67)*D/64 = (3/1072)*(D-134/15) := by ring

theorem radial {s C m : ℝ} (hs : 0 ≤ s) (hu : s ≤ 1) (hm : C ≤ m) (hc : C ≤ 1) :
    C ≤ (1-s)^2*C + 2*s*(1-s)*m + s^2 := by
  have a : 0 ≤ 2*s*(1-s)*(m-C) :=
    mul_nonneg (mul_nonneg (mul_nonneg (by norm_num) hs) (by linarith)) (by linarith)
  have b : 0 ≤ s^2*(1-C) := mul_nonneg (sq_nonneg _) (by linarith)
  linarith

theorem towards {s E m : ℝ} (hs : 0 < s) (hu : s ≤ 1) (hm : m ≤ E) (he : 0 < E) :
    (1-s)^2*E + 2*s*(1-s)*m < E := by
  have a : 0 ≤ 2*s*(1-s)*(E-m) :=
    mul_nonneg (mul_nonneg (mul_nonneg (by norm_num) hs.le) (by linarith)) (by linarith)
  have b : 0 < s^2*E := by positivity
  linarith

theorem split {u v a b : ℝ} (hv : 0 < v)
    (h : b*u ≤ a*v) :
    0 ≤ (a-b*u/v) ∧
    (a-b*u/v) + (b/v)*u = a ∧ (b/v)*v = b := by
  constructor
  · rw [sub_nonneg, div_le_iff₀ hv]
    exact h
  constructor
  · field_simp;ring
  · field_simp

theorem dual {Wxx Wxy Wyy xr rr : ℝ}
    (h : 0 ≤ Wxx-2*Wxy+Wyy) (hd : 0 ≤ Wxy-2*xr)
    (hc : 0 ≤ 2*rr-Wyy) :
    0 ≤ Wxx-4*xr+2*rr := by linarith

theorem plateau {r a : ℝ} (ha : a < 1) :
    0 ≤ 2*(1-a)*r^2 ∧ (2*(1-a)*r^2=0 ↔ r=0) := by
  have ht : 0 < 1-a := by linarith
  constructor
  · positivity
  · rw [mul_eq_zero]
    simp [show 2*(1-a) ≠ 0 from ne_of_gt (by positivity)]

#print axioms upper
#print axioms lower
#print axioms opposite
#print axioms derivative
#print axioms radial
#print axioms towards
#print axioms split
#print axioms dual
#print axioms plateau
end FrameLaw
