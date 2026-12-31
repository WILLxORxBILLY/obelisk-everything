import Mathlib
namespace Joint
theorem inverse (p d u v : ℝ) (a : 4*p = u-1) (b : 8*d=v) :
    (p+d)/2 = (2*u-2+v)/16 := by linarith
theorem price (l t p : ℝ) (h : l=63/200+10*p) (k : t=16*p-1) :
    l=47/50 + 10/16*t := by linarith
theorem sensitivity (x y a : ℝ) (h : |x| ≤ 5/8*a) (k : |y| ≤ 10/8*a) :
    |(x+y)/2| ≤ 15/16*a := by
  rw [abs_le] at *
  constructor <;> linarith
theorem spike (n : ℝ) (h : n ≤ 15^8) :
    0 < (1+(1:ℝ)/10^13)/31-n/10^13 := by linarith
theorem planar_gap : (1105:ℝ) - 19765/18 = 125/18 := by norm_num
theorem projected_payment (b f g r x y a : ℝ)
    (hr : r=b-a) (hx : x=b+y) :
    b*g-r*f = x*(g-f) + a*f-y*(g-f) := by rw [hr,hx]; ring
#print axioms inverse
#print axioms price
#print axioms sensitivity
#print axioms spike
#print axioms planar_gap
#print axioms projected_payment
end Joint
