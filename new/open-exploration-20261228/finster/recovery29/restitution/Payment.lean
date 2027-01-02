import Mathlib

namespace Recovery

theorem insert (x y : ℝ) (hx : 0 ≤ x)
    (h : (1-1/(10:ℝ)^18)*x + (1/(10:ℝ)^18)*y ≤ 7/(10:ℝ)^32) :
    y ≤ 7/(10:ℝ)^14 := by
  linarith

theorem leaf (d t : ℝ) (ht : 35/1000 ≤ t) (hd : 0 ≤ d)
    (h : d * Real.sqrt t ≤ Real.sqrt (21/100000) + Real.sqrt (12/100000)) :
    d < 137/1000 := by
  have l : 187/1000 ≤ Real.sqrt t := by
    nlinarith [Real.sq_sqrt (show 0 ≤ t by linarith), Real.sqrt_nonneg t]
  have a : Real.sqrt (21/100000) ≤ 145/10000 := by
    nlinarith [Real.sq_sqrt (show (0:ℝ) ≤ 21/100000 by norm_num)]
  have b : Real.sqrt (12/100000) ≤ 11/1000 := by
    nlinarith [Real.sq_sqrt (show (0:ℝ) ≤ 12/100000 by norm_num)]
  nlinarith

theorem cancel (a b x y v w h k e f g : ℝ) :
    k*(a*e+b*f+h*g - (x*e+v*g)*y - (v*f+x*g)*w)
      + (k*(172/100)-456/1000)*(x*x*e+2*x*v*g+v*v*f)
    = (k*(a-y*x)+(k*(172/100)-456/1000)*x*x)*e
    + (k*(b-w*v)+(k*(172/100)-456/1000)*v*v)*f
    + (k*(h-y*v-w*x)+2*(k*(172/100)-456/1000)*x*v)*g := by ring

theorem charge (a b h s t z : ℝ) (hs : 0 ≤ s) (ht : 0 ≤ t)
    (hz : 2*|z| ≤ s+t)
    (ha : 12/1000 ≤ a-|h|/2) (hb : 12/1000 ≤ b-|h|/2) :
    (5/1000)*(s+t) ≤ a*s+b*t+h*z-(4/1000)*(s+t) := by
  have hh : -(|h| * |z|) ≤ h*z := by rw [← abs_mul]; exact neg_abs_le _
  nlinarith [mul_le_mul_of_nonneg_right ha hs, mul_le_mul_of_nonneg_right hb ht,
    mul_le_mul_of_nonneg_left hz (abs_nonneg h)]

theorem blend (a s t G : ℝ) (h : G ≤ 456/1000*t + 31/100*(2*s)*a) :
    G ≤ 31/100*(2*s*a+a^2) + 456/1000*t := by nlinarith [sq_nonneg a]

end Recovery
#print axioms Recovery.insert
#print axioms Recovery.leaf
#print axioms Recovery.cancel
#print axioms Recovery.charge
#print axioms Recovery.blend
