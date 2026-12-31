import Mathlib

namespace PacketPrice

theorem reverse (u v P N : ℝ) :
    ((u+v)/2)^2 - ((u-v)^2/4+(u^2+v^2-P-N)/2) =
      (P+N-(u-v)^2)/2 := by ring

theorem base (a r : ℝ) :
    ((a^2+1+2*r)^2+(a^2+1-2*r)^2)/2 - 4*a^2-4*r^2 = (a^2-1)^2 := by ring

theorem detLoss (a r : ℝ) :
    (a^2+1+2*r)*(a^2+1-2*r) = (a^2-1)^2+4*(a^2-r^2) := by ring

theorem cutoff (h q v : ℝ) (hq : q ≤ h^2+v) (hv : v ≤ q/1000) :
    q ≤ 501/500*h^2 ∧ 3*v ≤ (7/125*h)^2 := by
  constructor <;> nlinarith [sq_nonneg h]

theorem gramBound (r a Q y z : ℝ)
    (h : (z-r*y)^2 ≤ (a^2-r^2)*(Q-y^2))
    (hr : 0 < a+r) (hu : 0 < a-r) :
    (r-a)*Q ≤ 2*z*y ∧ 2*z*y ≤ (r+a)*Q := by
  constructor
  · apply le_of_mul_le_mul_left _ hr
    nlinarith only [h,sq_nonneg (z+a*y)]
  · apply le_of_mul_le_mul_left _ hu
    nlinarith only [h,sq_nonneg (z-a*y)]

theorem radical (x y : ℝ) (hx : 0 ≤ x) (hy : x ≤ y) :
    (y^2-x^2)^2 + 4*y^2*(y^2-x^2) ≤ 8*y^3*(y-x) := by
  have p : 0 ≤ x+3*y := by linarith
  have w : 0 ≤ y-x := by linarith
  linear_combination mul_nonneg (pow_nonneg w 3) p

theorem transfer (g u d V : ℝ) (hg : 0 ≤ g) (hu : g ≤ u)
    (hv : 4*(1+u) ≤ V) :
    V*(V-4*(1+u))-2*(d-u^2) ≤ V*(V-4*(1+g))-2*(d-g^2) ∧
    V*(1+V-4*(1+u))-4*(d-u^2) ≤ V*(1+V-4*(1+g))-4*(d-g^2) := by
  constructor
  · nlinarith [mul_nonneg (show 0 ≤ u-g by linarith) (show 0 ≤ 2*V-g-u by linarith)]
  · nlinarith [mul_nonneg (show 0 ≤ u-g by linarith) (show 0 ≤ V-g-u by linarith)]

theorem capacity (p G s V d K : ℝ) (hK : K = V-d/2) (hp : p*V ≤ s)
    (hs : s ≤ 4/5) (hV : V ≥ 8) (hd : d ≥ 0) (hp0 : p ≥ 0)
    (h1 : V*(V-4*(1+G)) ≥ 2*d) (h2 : V*(1+V-4*(1+G)) ≥ 4*d) :
    p*(11/10+2*G/5) ≤ p^2*K+2/25 ∧ p*(8/5+4*G/5) ≤ p^2*K+4/25 := by
  have aux (A T : ℝ) (hA : 2/25 ≤ A) (hT : 4/5*V*T ≤ 16/25*K+V^2*A) :
      p*T ≤ p^2*K+A := by
    have he : 0 ≤ V*A - 4/5*p*K := by
      linarith only [mul_le_mul_of_nonneg_left (show K ≤ V by linarith) hp0,hp,hs,
        mul_le_mul_of_nonneg_right hA (show 0 ≤ V by linarith),hV]
    apply le_of_mul_le_mul_left _ (show 0 < 4/5*V by linarith)
    linear_combination p*hT + mul_nonneg (show 0 ≤ 4/5-p*V by linarith) he
  constructor
  · exact aux _ _ (by norm_num) (by linarith only [hK,h2])
  · exact aux _ _ (by norm_num) (by linarith only [hK,h1])

#print axioms reverse
#print axioms base
#print axioms detLoss
#print axioms cutoff
#print axioms gramBound
#print axioms radical
#print axioms transfer
#print axioms capacity
end PacketPrice
