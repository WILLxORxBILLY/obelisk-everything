import Mathlib
namespace Threshold

theorem spectralSplit (r p q l v g d : ℝ)
 (hv : v = 4*r^2+(2*r^2+6*r+2)*p^2+(2*r^2-6*r+2)*q^2+(p^2-q^2)^2/4)
 (hl : l = 1+r^2+(p^2+q^2)/2)
 (hg : g^2 = ((r+1)^2-p^2)*((r-1)^2-q^2))
 (hd : d = 86/100*v+14/100*l^2) :
 d = l^2-86/100*g^2+688/100*r*(p^2-q^2) := by
 rw [hd,hv,hl,hg]
 ring

theorem row (a c g y : ℝ) (h : a^2 ≤ 625/10*(c-14/100*g)+25*y)
 (k : y ≤ g) :
 a^2 ≤ 625/10*(c+26/100*g) := by linarith

theorem tilted (v : ℝ) (h : v^2 ≤ 625/10*v) :
 v ≤ 625/10 := by nlinarith

theorem miss (d c n e : ℝ) (hd : d < 168)
 (hc : c ≤ 47/50-e) (hn : 1 ≤ n) (he : 168 ≤ (n-1)*e) :
 d+(n-1)*c < n*(47/50) := by
 nlinarith [mul_le_mul_of_nonneg_left hc (sub_nonneg.mpr hn)]

theorem cut (a b x delta : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b)
 (h : a+b+2*x = -delta) : x ≤ -delta/2 := by linarith

theorem radius (d a n l : ℝ) (hp : 0 ≤ a)
 (h : d+2*a < (2*n-1)*(47/50)) (hd : 14/100*l^2 ≤ d) :
 l^2 < (2*n-1)*(47/7) := by linarith

#print axioms spectralSplit
#print axioms row
#print axioms tilted
#print axioms miss
#print axioms cut
#print axioms radius
end Threshold
