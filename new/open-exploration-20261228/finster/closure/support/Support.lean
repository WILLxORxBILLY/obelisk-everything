import Mathlib

namespace Collapse

def p (a b c d : ℝ) := a+b+c+d
def pair (a b c d : ℝ) := a*b+c*d+(a+b)*(c+d)
def triple (a b c d : ℝ) := a*b*(c+d)+c*d*(a+b)
noncomputable def price (B D a b c d : ℝ) :=
  (17/100-B-D*p a b c d)*(p a b c d)^2 -
  (43/100-B-2*D*p a b c d)*pair a b c d - D*triple a b c d

theorem collapse (B D a b c d : ℝ) :
    price B D (a+b) 0 c d - price B D a b c d =
    a*b*(43/100-B-D*(2*(a+b)+c+d)) := by
  unfold price p pair triple
  ring

theorem smaller (u v g : ℝ) (h : u ≤ v) (h₀ : 0 ≤ u)
    (hg : 0 ≤ g) (he : u*v=g^2) : u ≤ g := by
  nlinarith [mul_le_mul_of_nonneg_left h h₀]

theorem loss (B D a b c d g : ℝ)
    (hb : 33/5000 ≤ B) (hd : 0 ≤ D) (hab : 0 ≤ a*b)
    (hp : 0 ≤ 2*(a+b)+c+d) (hg : a*b ≤ g) :
    price B D (a+b) 0 c d - price B D a b c d ≤ 2117/5000*g := by
  rw [collapse]
  have k : 43/100-B-D*(2*(a+b)+c+d) ≤ 2117/5000 := by
    linarith [mul_nonneg hd hp]
  nlinarith [mul_le_mul_of_nonneg_left k hab]

theorem pairBound (h p q : ℝ) :
    4*h+2*h^2+p^2+q^2-(2+h+p)*(h+q) =
      (h+2-p)*(h-q)+(p-q)^2 := by ring

theorem complete (a d s h t : ℝ) :
    (a*s+d*h^2)^2 - 4*a*(a*t*(s-t)+d*t*h^2) =
      (a*s+d*h^2-2*a*t)^2 := by ring

theorem middle (a d s h t : ℝ) :
    a*(2*h*s-3*h^2)+(s-2*h)*d*h^2-(a*(h^2+t*(s-t))+d*t*h^2) =
      (s-2*h-t)*(a*(2*h-t)+d*h^2) := by ring

theorem floor (G m L : ℝ) (h : 9401/10000+9/10000*m - 2117/5000*G^2 ≤ L)
    (hu : L ≤ 47/50) : 1+9*m ≤ 4234*G^2 := by linarith

theorem stationary (G g : ℝ) (ha : 0 ≤ G) (hb : 1 ≤ 4234*G^2)
    (hc : 7/50*g*G ≤ 47/50) : g < 437 := by
  have hz : 47/3059 < G := by nlinarith
  by_contra! h
  nlinarith [mul_le_mul_of_nonneg_right h ha]

end Collapse
#print axioms Collapse.collapse
#print axioms Collapse.smaller
#print axioms Collapse.loss
#print axioms Collapse.pairBound
#print axioms Collapse.complete
#print axioms Collapse.middle
#print axioms Collapse.floor
#print axioms Collapse.stationary

theorem Collapse.compact (m G e : ℝ) (h : G ≤ 9/100)
    (hg : 0 ≤ G) (_hm : 0 ≤ m) (he : e^2+1/10000 ≤ 2117/5000*G^2)
    (hc : (123/1000)*(8+m/2) ≤ 87/10+e*m) : m < 2200 := by
  have hx : e < 29/500 := by nlinarith
  nlinarith [mul_le_mul_of_nonneg_right hx.le _hm]
#print axioms Collapse.compact
