import Mathlib
namespace Selected

noncomputable def price (b z t w y : ℝ) :=
  4*(w^2+(z-w)^2/3+(t-y)^2+y^2)+2*b*y*(z-w)

theorem eliminate (b z t w y : ℝ) :
    price b z t w y = z^2+4*t^2 + (3*b*z/2-8*t)*y +
    (8-3*b^2/16)*y^2 + (16/3)*(w-z/4-3*b*y/16)^2 := by
  unfold price
  ring

theorem boundary (b z t y : ℝ) :
    price b z t z y = 4*z^2 + 2*t^2 + 8*(y-t/2)^2 := by
  unfold price
  ring

theorem outside (b z t o : ℝ) :
    4*(z^2+2*((t-3*o)/2)^2+3*o^2)+6*b*z*o =
    4*z^2+2*t^2-3*(4*t-2*b*z)^2/40+30*(o-(t-b*z/2)/5)^2 := by
  ring

theorem indefinite (b : ℝ) (hb : 4 < b) : 16-4*b < 0 := by linarith

theorem signGain (p q b : ℝ) (hp : 0 < p) (hq : 0 < q)
    (hb : 4 < b) : 0 < 2*(b-4)*p*q := by
  have h : 0 < b-4 := by linarith
  positivity

#print axioms eliminate
#print axioms boundary
#print axioms outside
#print axioms indefinite
#print axioms signGain
end Selected
