import Mathlib
namespace Cap
theorem gram (u v : ℝ) :
    43/50*(u-v)/4-18/25*(u+v)/16 = 17/100*u-13/50*v := by ring

theorem separation (a b c d t z : ℝ) (ha : 0 < a) (hb : 0 < b) :
    a*b*((c*z-d*(1-z)-t/a)*(c*(1-z)-d*z+t/b)-(c+d)^2*z*(1-z)) =
    -t^2+((a+b)*(c+d)*z-a*d-b*c)*t-a*b*c*d := by
  field_simp
  ring

theorem graph (x y p : ℝ) :
    let f := fun u v : ℝ => (1+u*v)^2-43/50*(u^2-1)*(v^2-1)-p
    50*((f x y)^2-f x x*f y y) =
      (x-y)^2*(p*(7*(x+y)^2+100)+36*(x^2+y^2)+244*x*y-14*((x*y)^2+1)) := by
  dsimp
  ring

theorem narrow (Q P u r : ℝ) (ha : Q^2-P^2 ≥ 4*u*r^2)
    (hb : Q+P ≤ 12*u) (hp : 0 ≤ Q-P) (hu : 0 < u) :
    r^2 ≤ 3*(Q-P) := by
  apply le_of_mul_le_mul_left _ hu
  linear_combination ha/4 + mul_le_mul_of_nonneg_right hb hp/4
#print axioms gram
#print axioms separation
#print axioms graph
#print axioms narrow
end Cap
