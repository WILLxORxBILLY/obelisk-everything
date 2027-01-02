import Mathlib

/- Report 211. Algebraic components only. -/
namespace Adverse

theorem diagonal (R x y A g : ℝ) (hR : 1 ≤ R) (hx : 0 ≤ x)
    (hy : 0 ≤ y) (hg : g ≤ A) (ha : A = R^2-1+(x+y)/2)
    (h : R*y ≤ (R-1)*(A-g)) :
    4 + 4*A - 648/625*(A-g) + 7/50*g^2 ≤
      4*R^2+7/50*g^2+(2*R^2+122/25*R+2)*x+(2*R^2-122/25*R+2)*y+(x-y)^2/4 := by
  have hp : 0 ≤ (2*R^2+122/25*R)*x := mul_nonneg (by nlinarith) hx
  by_cases hr : 1 < R
  · have aux : 0 ≤ ((2*R^2-122/25*R)*y+648/625*(A-g))*(R-1) := by
      nlinarith only [mul_nonneg (sub_nonneg.mpr h) (show (0:ℝ) ≤ 648/625 by norm_num),
        mul_nonneg (mul_nonneg (show 0 ≤ R by linarith) hy) (sq_nonneg (R-43/25))]
    have : 0 ≤ (2*R^2-122/25*R)*y+648/625*(A-g) :=
      nonneg_of_mul_nonneg_left aux (by linarith : 0 < R-1)
    nlinarith only [ha,hp,this,sq_nonneg (x-y)]
  · have hr' : R = 1 := by linarith
    subst R
    have : y=0 := by linarith
    subst y
    nlinarith only [ha,hp,hg,sq_nonneg x]

theorem shift (b z D : ℝ) :
    D - 63/200 - 10*(z+2*b*(1-16*b)+16*b^2) =
      10*((D-63/200)/10-2*b+16*b^2-z) := by ring

theorem cell (δ t k : ℝ) (hd : 0 < δ)
    (hc : 29132/100000*t+2*k-1077/1000 > δ*((336/1000-k)^2+k^2)) :
    (1+(336/1000-k)*δ)^2+(δ*k)^2 + 5/1000*(1+t)*δ <
    1-2/5*δ+29632/100000*t*δ+21056/1000000*δ^2 := by
  nlinarith only [mul_pos hd (sub_pos.mpr hc),sq_nonneg δ]

theorem row (w p v u : ℝ) :
    10*w^2 + 20*p*w*u + 10*p^2*v^2 =
    10*(w+p*v)^2 + 20*p*w*(u-v) := by ring

theorem reproject (v u a l : ℝ) (ha : a ≤ u) (hv : v = min u l) :
    (a-v)^2 + v^2 + 2*l*(a-v) ≤ a^2 := by
  rcases le_total u l with h|h
  · rw [min_eq_left h] at hv
    subst v
    nlinarith only [mul_nonneg (sub_nonneg.mpr h) (sub_nonneg.mpr ha)]
  · rw [min_eq_right h] at hv
    subst v
    exact le_of_eq (by ring)

#print axioms diagonal
#print axioms shift
#print axioms cell
#print axioms row
#print axioms reproject
noncomputable def common (r s : ℝ) := (r+s)^2 + 7/50*(r^2-1)*(s^2-1)-63/200

theorem continuum (r s : ℝ) :
    10000*(common r s ^ 2-common r r*common s s) =
      (r-s)^2*(7641*(r^2+s^2)+49682*r*s+3500-2800*r^2*s^2) := by
  unfold common
  ring

#print axioms continuum
end Adverse
