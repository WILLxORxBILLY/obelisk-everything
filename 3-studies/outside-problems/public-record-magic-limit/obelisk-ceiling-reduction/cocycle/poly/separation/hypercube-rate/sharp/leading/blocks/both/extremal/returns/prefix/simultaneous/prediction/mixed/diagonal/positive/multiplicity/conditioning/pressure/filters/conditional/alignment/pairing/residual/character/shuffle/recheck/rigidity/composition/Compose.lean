import FourFaces
import Rigidity
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms FaceBound.joint
open Finset
namespace Compose
set_option maxHeartbeats 1200000

-- Exact numbers of signed walks in the three residue classes.
def ways : ℕ → ℕ × ℕ × ℕ
| 0 => (1,0,0)
| n+1 => let w := ways n
         (w.2.1+w.2.2,w.1+w.2.2,w.1+w.2.1)

theorem mass (n : ℕ) : (ways n).1 + (ways n).2.1 + (ways n).2.2 = 2^n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [ways, pow_succ]
    omega

theorem returnBand (n : ℕ) :
    2^(n+2) ≤ 4*(ways (n+2)).1 ∧ 2*(ways (n+2)).1 ≤ 2^(n+2) := by
  induction n with
  | zero => decide
  | succ n ih =>
    have e : (ways (n+2+1)).1 + (ways (n+2)).1 = 2^(n+2) := by
      rw [ways]
      have u := mass (n+2)
      dsimp only
      omega
    rw [show n+1+2 = n+2+1 by omega, pow_succ]
    omega

theorem cover (n : ℕ) : 3*2^(n+2) ≤ 12*(ways (n+2)).1 := by
  have := returnBand n
  omega

theorem sharpThird : 3*2^3 = 12*(ways 3).1 := by decide

theorem productRepair (e g p : ℝ) (he : 0 ≤ e) (h1 : p*e ≤ g) (h2 : 1-p ≤ 12*g) :
    e ≤ (1+12*e)*g := by
  nlinarith [mul_le_mul_of_nonneg_right h2 he]

theorem transfer (r e g : ℝ) (hr : 0 ≤ r) (hg : 0 ≤ g)
    (h1 : g ≤ e) (h2 : e ≤ (1+12*e)*g) (h3 : r*e^2 ≤ 1.60576^2) :
    r*(e-g) ≤ 30.9415821312 := by
  have he : 0 ≤ e := by linarith
  have le : e-g ≤ 12*e^2 := by nlinarith [mul_le_mul_of_nonneg_left h1 he]
  linarith [mul_le_mul_of_nonneg_left le hr]

theorem incidenceCost (b r k : ℝ) (h : b*(r-1)*(r-2) = k*(r-2*k))
    (hr : 2 < r) (hk : 4*k-2 ≤ r) (hk' : r ≤ 4*k+2) :
    1/8 ≤ b := by
  by_contra! low
  have h1 := mul_lt_mul_of_pos_right low (show 0 < r-1 by linarith)
  have h2 := mul_lt_mul_of_pos_right h1 (show 0 < r-2 by linarith)
  nlinarith [mul_nonneg (sub_nonneg.mpr hk) (sub_nonneg.mpr hk')]

theorem handle (b e w : ℝ) (hb : 0 < b)
    (h : (1-e)^2/12 + b/(1+b)*e^2 ≤ w^2) :
    b ≤ (13*b+1)*w^2 := by
  have h1 := mul_le_mul_of_nonneg_left h (show 0 ≤ 12*(1+b) by positivity)
  have h2 : 12*(1+b)*(b/(1+b)*e^2) = 12*b*e^2 := by
    have : 0 < 1+b := by positivity
    field_simp
  have h3 : (1+b)*(1-e)^2 + 12*b*e^2 ≤ 12*(1+b)*w^2 := by linarith
  have h4 := mul_le_mul_of_nonneg_left h3 (show 0 ≤ 13*b+1 by positivity)
  have h5 : 0 ≤ (1+b)*((13*b+1)*w^2-b) := by
    nlinarith [sq_nonneg ((13*b+1)*e-(1+b))]
  by_contra! bad
  exact (not_lt_of_ge h5) (mul_neg_of_pos_of_neg (by positivity) (by linarith))

theorem price53 (x y z m4 m6 m8 : ℝ)
    (cap : x ≤ 2) (six : y ≤ 15*x)
    (sharp : 34*y-90*x ≤ 3*z)
    (h4 : m4 = 3-2/53-(1-1/53)*x)
    (h6 : m6 = 15-30/53+16/53^2-(1-1/53)*((1-2/53)*y+6/53*x))
    (h8 : m8 ≤ 105-420/53+588/53^2-272/53^3-(1-1/53)*(1-2/53)*(1-3/53)*z) :
    FaceBound.price m4 m6 m8 ≤ 0.6369 := by
  unfold FaceBound.price
  linarith

theorem finish53 (mu v c : ℝ) (h : v ≤ 0.6369) (hc : c^2 ≤ Real.exp 1*v)
    (clip : 1.442287*mu ≤ 1+c) : mu < 1.6057 := by
  have g := mul_le_mul_of_nonneg_left h (Real.exp_pos 1).le
  by_contra! bad
  nlinarith [Real.exp_one_lt_d9, sq_nonneg (c - (1.442287*1.6057-1))]

theorem separation (r g w b : ℝ) (hr : 53 ≤ r) (hw : 0 ≤ w)
    (hvec : b ≤ (13*b+1)*w^2) (hb : 1/8 ≤ b)
    (hbig : r*g^2 ≤ 1.60576^2)
    (hsmall : r = 53 → r*g^2 ≤ 1.6057^2)
    (h53 : r = 53 → b = 13*27/(52*51))
    (h54 : r = 54 → b = 13*28/(53*52))
    (hi : r = 53 ∨ r = 54 ∨ 55 ≤ r) : g < w := by
  by_contra! bad
  have comp := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hw bad 2)
    (show 0 ≤ r by linarith)
  rcases hi with h|h|h
  · have small := hsmall h
    rw [h53 h] at hvec
    subst r
    linarith
  · rw [h54 h] at hvec
    subst r
    linarith
  · have lo : 1 ≤ 21*w^2 := by
      by_contra! hn
      nlinarith [mul_nonneg (sub_nonneg.mpr hb) (sub_nonneg.mpr hn.le)]
    nlinarith [mul_le_mul_of_nonneg_right h (sq_nonneg w)]

theorem clipped53 {I : Type} [Fintype I] (p t : I → ℝ)
    (hp : ∀ i, 0 ≤ p i) (ht : ∀ i, 0 ≤ t i)
    (mass : ∑ i,p i = 1) (sq : ∑ i,p i*(t i)^2 = 1)
    (x y z mu c : ℝ) (cap : x ≤ 2) (six : y ≤ 15*x)
    (sharp : 34*y-90*x ≤ 3*z)
    (h4 : ∑ i,p i*(t i)^4 = 3-2/53-(1-1/53)*x)
    (h6 : ∑ i,p i*(t i)^6 = 15-30/53+16/53^2-(1-1/53)*((1-2/53)*y+6/53*x))
    (h8 : ∑ i,p i*(t i)^8 ≤ 105-420/53+588/53^2-272/53^3-(1-1/53)*(1-2/53)*(1-3/53)*z)
    (hc : c^2 ≤ Real.exp 1*(∑ i,p i*(max 0 (1.442287*t i-1))^2))
    (clip : 1.442287*mu ≤ 1+c) : mu < 1.6057 := by
  exact finish53 mu _ c ((FaceBound.integrated p t hp ht mass sq).trans
    (price53 x y z _ _ _ cap six sharp h4 h6 h8)) hc clip

theorem threshold53 (g w mu : ℝ) (hw : 0 ≤ w)
    (hvec : 9 ≤ 185*w^2) (hμ : 0 ≤ mu) (hg : 53*g^2 ≤ mu^2)
    (h : mu < 1.6057) : g < w := by
  by_contra! bad
  nlinarith [mul_self_le_mul_self hw bad, mul_self_lt_mul_self hμ h]

end Compose
#print axioms Compose.mass
#print axioms Compose.returnBand
#print axioms Compose.cover
#print axioms Compose.sharpThird
#print axioms Compose.productRepair
#print axioms Compose.transfer
#print axioms Compose.incidenceCost
#print axioms Compose.handle
#print axioms Compose.price53
#print axioms Compose.finish53
#print axioms Compose.separation
#print axioms Compose.clipped53
#print axioms Compose.threshold53
