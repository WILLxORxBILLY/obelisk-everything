import Mathlib
namespace ProductPrice
noncomputable def c (m v : ℝ) := 7/50*m^2+43/50*v
theorem factor (a b v w : ℝ) :
    c (a*b) ((a^2+v)*(b^2+w)-(a*b)^2) =
    c a v*b^2+43/50*(a^2+v)*w := by unfold c; ring
theorem cross (t : ℝ) :
    68/25*t^2 ≥ 21/20 + 5/4*(t-1) := by
  nlinarith [sq_nonneg (544*t-125)]
theorem shared (t : ℝ) :
    t^2 ≥ 91/100+7/5*(t-1) := by
  nlinarith [sq_nonneg (t-7/10)]
theorem join (a b : ℝ) :
    21/20*a^2+2*(91/100)*a*b+7/5*b^2 ≥ 917/900*(a+b)^2 := by
  nlinarith [sq_nonneg (2*a-7*b)]
theorem directSum (a b v w : ℝ) :
    c ((a+b)/2) ((v+a^2+w+b^2)/2-((a+b)/2)^2) =
    (c a v+c b w)/2+9/50*(a-b)^2 := by unfold c; ring
theorem scalar (a b : ℝ) :
    (a^2+b^2)/4-9/25*a*b=301/2500*a^2+(b-18/25*a)^2/4 := by ring
theorem crossPayment (p u z : ℝ) :
    (5*p+8*u)*(5/8*p^2*z^2 + p*u*(1-z)^2)-5*p^2*u
      = p/8*((5*p+8*u)*z-8*u)^2 := by ring
#print axioms factor
#print axioms cross
#print axioms shared
#print axioms join
#print axioms directSum
#print axioms scalar
#print axioms crossPayment
end ProductPrice
