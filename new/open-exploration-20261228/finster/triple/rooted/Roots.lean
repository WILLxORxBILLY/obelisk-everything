import Mathlib
namespace RootedCrossing

theorem exchange (a b p n : ℝ) :
  (a^2+b^2)*p/2 - a*b*(p-n) = p*(a-b)^2/2 + a*b*n := by ring

theorem product (u v a b : ℝ) :
  u*v - a*b = (u-a)*b+a*(v-b)+(u-a)*(v-b) := by ring

theorem defect (l b v m : ℝ) :
  (m+b)*(m-l)*(1+v)^2-(1+b)*(m+v)^2*(m-l) =
  (1-m)*(m-l)*((1+b)*(m+1+2*v)-(1+v)^2) := by ring

theorem below (r x k h s : ℝ) :
 k*(x-r)^2*r - (k*(2*x/3-r)+h-s*r)*r^2 =
 r*(k*x^2-(8*k*x/3+h)*r+(2*k+s)*r^2) := by ring

theorem charge (e o c w a z : ℝ) :
  e - (c*(e+w-o)+a*(z/3-w)) = (1-c)*e + c*o -(c-a)*w - a*z/3 := by ring

theorem mixed (i j l b : ℝ) (h : i+j=2*l*b) (h' : i*j=l^2+b^2-1) :
  (20+20*i*j-27*(i+j))/100 = (b^2+l^2)/5 - 27*b*l/50 := by
  rw [show 20*i*j=20*(i*j) by ring,h',h]
  ring

theorem split (M Q d h w g : ℝ) (h1 : h^2 ≤ M^2)
    (h2 : 2*M^2-Q ≤ d) (h3 : g ≤ M^2) (h4 : M^2 ≤ Q) (hw : g ≤ w) :
    0.14*w+max 0 (h^2-w) - (0.14*(w-g)+0.86*max 0 (d-w)) ≤
      0.86*Q-0.72*M^2 := by
  have h5 := le_max_right (0:ℝ) (d-w)
  have h6 := le_max_left (0:ℝ) (d-w)
  rcases le_total 0 (h^2-w) with h7|h7
  · rw [max_eq_right h7]
    linarith
  · rw [max_eq_left h7]
    linarith

theorem discr (a b r : ℝ) (ha : 0 < a) (c : ℝ) (hc : b^2 < 4*a*c) :
  0 < a*r^2-b*r+c := by
  apply pos_of_mul_pos_right _ ha.le
  nlinarith [sq_nonneg (2*a*r-b)]

#print axioms exchange
#print axioms product
#print axioms defect
#print axioms below
#print axioms charge
#print axioms mixed
#print axioms split
#print axioms discr
end RootedCrossing
