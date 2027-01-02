import Mathlib

namespace Rigid
-- b at initial site, l the signed sum on the three preferred axes.
noncomputable def shift (t b l : ℝ) := (4*t^2*l-2*t*b)/(1-6*t^2)
noncomputable def lift (t b l : ℝ) := ((1+6*t^2)*b-4*t*l)/(1-6*t^2)

theorem boost (t b c l k : ℝ) (h : 1-6*t^2 ≠ 0) :
    2*(l*shift t c k + k*shift t b l + 3*shift t b l*shift t c k)
      - lift t b l*lift t c k = -b*c := by
  unfold shift lift
  simp only [div_eq_mul_inv]
  have e : (1-6*t^2)*(1-6*t^2)⁻¹ = 1 := mul_inv_cancel₀ h
  linear_combination (1 + (1-6*t^2)*(1-6*t^2)⁻¹)*(-b*c)*e + (16*t^2*l*k-4*t*c*l-4*t*b*k)*(-(1-6*t^2)⁻¹)*e

theorem antipodes (t b l : ℝ) (h : 1-6*t^2 ≠ 0) :
    lift t b l * lift t b (-l) - b^2 =
    (24*b^2-16*l^2)*t^2/(1-6*t^2)^2 := by
  unfold lift
  field_simp
  ring

theorem contact (R r Z : ℝ) (hr : R ≠ 0) (hz : Z ≠ 0) :
    4*((1/R-r)/Z)*R + (4*r/Z)*(R-1) = 4*(1-r)/Z := by
  field_simp
  ring

theorem stationary (R r Z : ℝ) (hr : R ≠ 0) (hz : Z ≠ 0) :
    4*((1/R-r)/Z)^2 + 2*(4*r/Z)*((1/R-r)/Z) = 4/Z^2 * (1/R^2-r^2) := by
  field_simp
  ring

theorem completion (d y : ℝ) :
    (17/50)*d^2 + (6/5)*d*y = (17/50)*(d+(30/17)*y)^2 - (18/17)*y^2 := by ring

theorem reserve (s y : ℝ) (h : y ≤ 32*s) :
    (104/17)*s ≤ 40*s - (18/17)*y := by linarith

theorem missing (R r Z : ℝ) (hz : 0 < Z) :
    2*(4*r/Z)*(R-1) < 8*(1-r)/Z ↔ r*R < 1 := by
  field_simp
  constructor <;> intro a <;> linarith

theorem parameter (A M K r Z : ℝ) (h : A*Z = 26-K-r*M) (hz : Z = K-26*r) :
    Z*(1-r*(1+A)) = K-52*r+r^2*(26+M) := by
  linear_combination -r*h + (1-r)*hz

theorem threshold : (5149/9720:ℝ)/(201/125) = 2*(128725/781488) := by norm_num

#print axioms boost
#print axioms antipodes
#print axioms contact
#print axioms stationary
#print axioms completion
#print axioms reserve
#print axioms missing
#print axioms parameter
#print axioms threshold
end Rigid
