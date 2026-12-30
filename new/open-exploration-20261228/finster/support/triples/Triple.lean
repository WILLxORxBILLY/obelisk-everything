import Mathlib

namespace ThreePlanes

theorem neighbor (u v m l q : ℝ) (hu : 0 ≤ u) (hv : 0 ≤ v)
    (hq : 0 ≤ q) (h : m-l ≤ q) :
    u*v*(m-l) ≤ (u^2+v^2)*q/2 := by
  calc
    _ ≤ u*v*q := mul_le_mul_of_nonneg_left h (mul_nonneg hu hv)
    _ ≤ _ := by linear_combination mul_nonneg (sq_nonneg (u-v)) hq/2

theorem low (x r : ℝ) (hr : 0 < r) :
    1/7*x*r < x^2+2*r^2-(8/3)*x*r := by
  linear_combination sq_nonneg (x-59/42*r) + 47/1764 * sq_pos_of_pos hr

theorem expansion (G l p e r h : ℝ) :
    let T := G-e-p+l*h-r
    let M := p+l-h
    let A := 1/5-3*G/4
    let D := A^2-G^2/16-l*(l+G/2)*(l+G)
    let J := 1/5-G-3*l^2-2*l*G
    let W := l*(-2/5+3*G+2*l)
    let b := p-G/2
    T^2+p*T-l*M*(M+p) =
      D+2*A*(r-1/5+e)+J*b+W*h-(1/4+2*l)*b^2+3*l*b*h-l*h^2+(T+p/2+A)^2 := by
  dsimp
  ring

theorem product_bound (G e w p : ℝ) (he : 0 ≤ e) (hw : 0 ≤ w)
    (hp : 0 ≤ p) (hp' : p ≤ G) (hb : 2*p-G = w-e) :
    (p-G/2)^2 ≤ G*(w+e)/4 := by
  linear_combination (p-G/2)*hb/2 + (mul_nonneg (sub_nonneg.mpr hp') hw)/2 +
      (mul_nonneg hp he)/2

theorem absorb (l b h : ℝ) (hl : 0 ≤ l) :
    -(1/4+17*l/4)*b^2-2*l*h^2 ≤ -(1/4+2*l)*b^2+3*l*b*h-l*h^2 := by
  linear_combination mul_nonneg hl (sq_nonneg (h+3*b/2))

theorem contradiction (C A l H Z W D gap price : ℝ)
    (hH : 0 ≤ H) (hZ : 0 ≤ Z) (hW : 0 ≤ W) (hC : 0 ≤ C)
    (c₁ : 2*A/3 ≤ C/14) (c₂ : 1/10 ≤ C/4) (c₃ : 2*l ≤ C*price)
    (pair : Z/14 + W/4 + price*H ≤ gap)
    (triple : D ≤ 2*A/3*Z + W/10 + 2*l*H) (strict : C*gap < D) : False := by
  have ha := mul_le_mul_of_nonneg_right c₁ hZ
  have hb := mul_le_mul_of_nonneg_right c₂ hW
  have hc := mul_le_mul_of_nonneg_right c₃ hH
  have hd := mul_le_mul_of_nonneg_left pair hC
  linarith only [ha,hb,hc,hd,triple,strict]

theorem surplus (l : ℝ) (hl : 0 < l) (hr : l < 1/5) :
    (1/2+4*l)*(3*l*(1-2*l)*(1-5*l)/(50*(1+3*l))) <
    l*(1-5*l)*(20*l^3+176*l^2+519*l+170)/5000 := by
  rw [← mul_div_assoc, div_lt_iff₀ (by positivity : 0 < 50*(1+3*l))]
  have h : 0 < 1-5*l := by linarith
  have hp : 0 < l*(1-5*l)*(60*l^4+548*l^3+4133*l^2+129*l+20) := by positivity
  linear_combination hp/100

#print axioms neighbor
#print axioms low
#print axioms expansion
#print axioms product_bound
#print axioms absorb
#print axioms contradiction
#print axioms surplus

end ThreePlanes
