import Mathlib
namespace Split

theorem affineCauchy (a c x y : ℝ) :
    (a-c*x*y)^2-(a-c*x^2)*(a-c*y^2)=a*c*(x-y)^2 := by ring

theorem geometricCap (k b x y : ℝ) :
    (k*x*y-b)^2-(k*x^2-b)*(k*y^2-b)=k*b*(x-y)^2 := by ring

theorem cost (s e z : ℝ) :
    0.86*((s^2-2*e+z^2)/4)-0.72*((s+z)/4)^2 =
    0.17*s^2-0.43*e+0.17*z^2-0.09*s*z := by ring

theorem scaled (s e p d a b c u : ℝ) :
    d^2*(0.17*s^2-0.43*e+u-(a-c*d)*s-b*(s^2-e)-d*(s^3-2*s*e+p)) =
    (0.17-b-d*s)*(d*s)^2+u*d^2-(a-c*d)*(d*s)*d-
    (0.43-b-2*d*s)*(d^2*e)-d^3*p := by ring

theorem edge (a x y l : ℝ) :
    a*(2*y*l-3*l^2)+(y-2*l)*l^2-(a*(l^2+x*(y-x))+x*l^2) =
    (y-2*l-x)*(a*(2*l-x)+l^2) := by ring

theorem free (a x y l u : ℝ) :
    4*a*(u-a*(l^2+x*(y-x))-x*l^2) =
    4*a*(u-a*l^2)-(a*y+l^2)^2+(2*a*x-a*y-l^2)^2 := by ring

theorem reduction (r u q : ℝ) :
    r*q^2-u*(u-1)^2 =
    r*(q^2-(u-1)^2+2*(r^2-u^2)) +
    (r-u)*((u-1)^2-2*r*(r+u)) := by ring

theorem three_tangent (r s t x y z : ℝ) :
    r^2/4+s^2/10+t^2/20-(2*x*r+2*y*s+2*z*t-4*x^2-10*y^2-20*z^2) =
    (r-4*x)^2/4+(s-10*y)^2/10+(t-20*z)^2/20 := by ring

theorem small (y d : ℝ) (hy : 0 ≤ y) (h : y ≤ 0.0005625) :
    0 ≤ (2/75-2*0.0066/3-10*y/27)*y^2+0.01818*d^2-
      (0.03986-0.33*d)*y*d := by
  nlinarith [sq_nonneg (0.03986*y-2*0.01818*d),
    mul_nonneg (sub_nonneg.mpr h) (sq_nonneg y), mul_nonneg hy (sq_nonneg d)]

theorem margin (u : ℝ) (h : u^2 ≤ 1/2000) :
    0.94 < 0.9401-0.192*u^2 := by linarith
end Split

#print axioms Split.scaled
#print axioms Split.small
#print axioms Split.margin
