import Mathlib
namespace CubicMoment

theorem contraction (a b c d : ℝ) :
    let t := (3/14 : ℝ) * (a + b + (c+d)/2)
    a^2 + 3*b^2/8 + (c^2+d^2)/2 -
    (3/14*(a+b+c - (c-d)/2)^2 + (c-d)^2/4) =
    (a-t)^2 + 3/8*(b-8*t/3)^2 + ((c+d)/2-t)^2 := by
  dsimp only
  ring

theorem sphere_gain (m d : ℝ) :
    3/14*(m-d/2)^2 + d^2/4 =
      3/17*m^2 + 17/56*(d-6*m/17)^2 := by
  ring

theorem axial_gap (s p : ℝ) :
    p^3 - (3*p-1)/4 = (p+1)*(p-1/2)^2 ∧
    p^3 - (s^3+3*s^2*(p-s)) = (p+2*s)*(p-s)^2 := by
  constructor <;> ring

theorem projected_bound (s z u : ℝ) :
    2*u*z-u^2+(3/14)*(s-u)^2 =
    (3/14)*s^2+(14/11)*(z-3*s/14)^2-(11/14)*(u-(14*z-3*s)/11)^2 := by
  ring

theorem tangent_gap (s u l h j : ℝ) :
    let y := s^2
    (2*u*y^2-u^2*y+(3/14)*((1-u)*s-h)^2) -
      (2*u*(2*j*y-j^2)-u^2*y+(3/14)*(2*l*(1-u)*y-l^2*y-2*l*h*s)) =
      2*u*(y-j)^2+(3/14)*((1-u-l)*s-h)^2 := by
  dsimp only
  ring

#print axioms contraction
#print axioms sphere_gain
#print axioms axial_gap
#print axioms projected_bound
#print axioms tangent_gap
end CubicMoment
