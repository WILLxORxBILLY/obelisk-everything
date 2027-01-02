import Mathlib
namespace Residual
open Finset

-- Two pointwise sum-of-squares identities prior to taking expectation.
theorem left (r c m h : ℝ) :
    (r-m-h*c)^2+h^2*(1-c^2) =
    (r-m)^2-2*h*(r*c)+2*h*m*c+h^2 := by ring

theorem right (r c m h D : ℝ) :
    ((r^2+D)*c-2*h*r)+(1-c)*(r-(m-h))^2+D*(1-c) =
    r^2-2*m*r+2*(m-h)*(r*c)+(m-h)^2*(1-c)+D := by ring

-- a is mean cosine, V variance, p mean signed radial projection.
theorem core (a V p m h D e : ℝ)
    (hm : 0 ≤ m) (hh : 0 ≤ h) (hd : 0 ≤ D) (he : 0 ≤ e) (ha : a ≤ 1)
    (px : -e ≤ p)
    (l : 0 ≤ V - h^2 + 2*h*m*a)
    (r : 0 ≤ V - h^2 + D - p - D*(1-a) - a*(m-h)^2) :
    h^2 - D - e ≤ V := by
  rcases le_total a 0 with u|u
  · nlinarith [mul_nonpos_of_nonneg_of_nonpos
      (mul_nonneg (mul_nonneg (by norm_num : (0:ℝ) ≤ 2) hh) hm) u]
  · nlinarith [mul_nonneg hd (sub_nonneg.mpr ha), mul_nonneg u (sq_nonneg (m-h))]

theorem clipped (m V h D e b : ℝ)
    (hb : 0 ≤ b) (hb' : b ≤ 1) (hh : h^2 ≤ m^2)
    (hv : h^2 - D - e ≤ V) (hv' : m^2-D ≤ 3*V) :
    b*D + (h^2-D) - (1-b)*min e (2/3*(h^2-D)) ≤ b*m^2+(1-b)*V := by
  have u : h^2-D-min e (2/3*(h^2-D)) ≤ V := by
    rcases le_total e (2/3*(h^2-D)) with i|i
    · rw [min_eq_left i]; exact hv
    · rw [min_eq_right i]; linarith
  nlinarith [mul_nonneg (sub_nonneg.mpr hb') (sub_nonneg.mpr u),
      mul_nonneg hb (sub_nonneg.mpr hh)]

theorem pencil (x : ℝ) :
    2*((2+x)/4)^2-(2+x^2)/4=x*(4-x)/8 := by ring

theorem endpoint : (2:ℚ)/3=(3/8)/((3/4)^2) := by norm_num

end Residual

namespace Residual

theorem chord (r l u t : ℝ) (a : l ≠ u) (b : r+t ≠ 0) (c : l+t ≠ 0) (d : u+t ≠ 0) :
    (u-r)/(u-l)/(l+t)+(r-l)/(u-l)/(u+t)-1/(r+t) =
    -(r-l)*(r-u)/((r+t)*(l+t)*(u+t)) := by
  have ha : u-l ≠ 0 := sub_ne_zero.mpr (Ne.symm a)
  field_simp
  ring

theorem loss (U W f x a t : ℝ) (ha : 0 ≤ a) (ha' : a ≤ 1)
    (hw : a*U ≤ W) (he : 2*W-x ≤ f) (hx : x ≤ t*f) :
    2*a*(U-W+x) ≤ (1-a+(1+a)*t)*f := by
  nlinarith [mul_nonneg (sub_nonneg.mpr ha') (sub_nonneg.mpr he),
      mul_nonneg (show 0 ≤ 1+a by linarith) (sub_nonneg.mpr hx)]

theorem squeeze (D h m : ℝ)
    (hu : m^2 ≤ 3*h^2-2*D) : h*(m-h) ≤ h^2-D := by
  nlinarith [sq_nonneg (m-h)]

#print axioms core
#print axioms clipped
#print axioms chord
#print axioms loss
end Residual
