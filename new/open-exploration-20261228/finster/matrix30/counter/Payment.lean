import Mathlib
namespace Payment199

-- For the minus sign apply with b replaced by -b.
theorem rankOne (u b : ℝ) :
    107/200*u^2+b^2+86/25*u*b+609/1250*(u-b)^2 =
      199/160*((u+b)-93/995*(u-b))^2+21/248750*(u-b)^2 := by ring

theorem charge (x V : ℝ) :
    -43/100*x^2+(V^2+(x-V)^2/2)/2 =
      -(79/300)*x^2+3/4*(V-x/3)^2 := by ring

theorem tangentSmall (t w V n : ℝ) (h : V ≤ t) (h' : w ≤ n) :
    n*V - 3/4*(V-t/3)^2 ≤ (n-2*w/3)*t+w^2/3 := by
  nlinarith [mul_nonneg (sub_nonneg.mpr h) (sub_nonneg.mpr h'),
             sq_nonneg (2*w-3*V+t)]

theorem tangentLarge (t V n : ℝ) :
    n*V - 3/4*(V-t/3)^2 ≤ (n*t+n^2)/3 := by
  nlinarith [sq_nonneg (3*V-t-2*n)]

theorem schur (a b c s t : ℝ)
    (ha : 0 < a) (hd : c^2 < a*b) (hn : 0 < s^2+t^2) :
    0 < a*s^2+2*c*s*t+b*t^2 := by
  apply pos_of_mul_pos_right _ ha.le
  by_cases h : t = 0
  · subst t
    have hs : 0 < s^2 := by simpa using hn
    simpa using mul_pos ha (mul_pos ha hs)
  · nlinarith [sq_nonneg (a*s+c*t),
               mul_pos (sub_pos.mpr hd) (sq_pos_of_ne_zero h)]

theorem scaledContact (r y d : ℝ) (h : r = y+2) :
    (2+28/100*y+14/100*d)*d =
      (r-72/100*y+14/100*d)*d := by rw [h]; ring

#print axioms rankOne
#print axioms charge
#print axioms tangentSmall
#print axioms tangentLarge
#print axioms schur
#print axioms scaledContact
end Payment199

namespace Payment199
theorem tilt (a b u v : ℝ) :
    (a^2+2/25*u^2)*(b^2+2/25*v^2) - (a*b+2/25*u*v)^2 =
      2/25*(a*v-b*u)^2 := by ring

theorem collision (A s : ℝ) (h : A^2 ≤ 5*s) :
    0 ≤ 5/4*s-1/4*A^2 := by linarith
#print axioms tilt
#print axioms collision
end Payment199
