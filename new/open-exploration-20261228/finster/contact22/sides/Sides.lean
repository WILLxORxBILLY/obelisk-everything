import Mathlib
/- Scalar components of the fixed-p audit, no floating point in these lemmas. -/
namespace SideAudit

theorem pairGap (P G S z t : ℝ) (h : P ≠ 0) :
    4*P*((P+G*S/2)*(2*z-t)-G^2/(4*P)*(t^2-4*z^2)) =
      (t-2*z)*(-4*P^2-2*G*P*S-G^2*(t+2*z)) := by
  field_simp
  ring

theorem substitution (p z : ℝ) (h : p ≠ 0) :
    p+z^2/p-2*z=(p-z)^2/p := by
  field_simp
  ring

theorem highSide (l p Z : ℝ) (hl : 0 < l) (hp : l ≤ p) (hz : Z ≤ l^2) :
    l+Z/l ≤ p+Z/p := by
  have pos : 0 < p := lt_of_lt_of_le hl hp
  have a : 0 ≤ (p-l)*(l*p-Z) := mul_nonneg (by linarith)
    (by nlinarith [mul_le_mul_of_nonneg_left hp hl.le])
  field_simp
  linarith

theorem lowSide (h p Z : ℝ) (hp : 0 < p) (hh : p ≤ h) (hz : h^2 ≤ Z) :
    h+Z/h ≤ p+Z/p := by
  have pos : 0 < h := lt_of_lt_of_le hp hh
  have a : 0 ≤ (h-p)*(Z-h*p) := mul_nonneg (by linarith)
    (by nlinarith [mul_le_mul_of_nonneg_left hh pos.le])
  field_simp
  linarith

theorem chord (a b l h t : ℝ) (hb : 0 ≤ b) (hl : l ≤ t) (hu : t ≤ h) :
    a*t+b*t^2 ≤ max (a*l+b*l^2) (a*h+b*h^2) := by
  rcases le_total (a+b*(t+l)) 0 with hx|hx
  · apply le_max_of_le_left
    nlinarith [mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr hl) hx]
  · apply le_max_of_le_right
    have hw : 0 ≤ a+b*(h+t) := by
      nlinarith [mul_nonneg hb (sub_nonneg.mpr (hl.trans hu))]
    nlinarith [mul_nonneg (sub_nonneg.mpr hu) hw]

theorem pairCurvature (p g z r S m : ℝ) (h : r ≠ 0) :
    p*(-6+6*z/r^4)+g*(2*S-12*r+4*z/r^3)-2*m =
     -6*p + (2*S-12*r)*g-2*m + (6*p+4*g*r)*z/r^4 := by
  field_simp
  ring

theorem conePad :
   let q := (-5:ℚ)/128
   q * (1+1/10^14) + 1/10^16 < q := by norm_num

theorem factorCone (h z d : ℝ) (unit : h^2 + z^2 + d^2 = 1)
    (hz : z^2 ≤ h^2) (zd : d^2 ≤ z^2) :
    0 ≤ (h*z)^2-d^2+2*d^4 := by
  have identity : (h*z)^2-d^2+2*d^4 = (h^2-d^2)*(z^2-d^2) := by
    linear_combination d^2*unit
  rw [identity]
  exact mul_nonneg (sub_nonneg.mpr (zd.trans hz)) (sub_nonneg.mpr zd)

theorem between (l p h Z : ℝ) (hl : 0 < l) (hp : l ≤ p) (hh : p ≤ h) :
    p + Z/p ≤ max (l+Z/l) (h+Z/h) := by
  have pos : 0 < p := lt_of_lt_of_le hl hp
  have pos' : 0 < h := lt_of_lt_of_le pos hh
  rcases le_total (p^2) Z with hz | hz
  · apply le_max_of_le_left
    exact lowSide p l Z hl hp hz
  · apply le_max_of_le_right
    exact highSide p h Z pos hh hz

theorem pad23 :
    let g : ℚ := -1412375/67108864
    g*(1+1/10^14)+1/10^16 < g := by norm_num

theorem pad3 :
    let g : ℚ := -19213/1048576
    g*(1+1/10^14)+1/10^16 < g := by norm_num

theorem missedRoot :
    let S : ℚ := 31/32
    let Z : ℚ := 7932984984338431/2305843009213693952
    let r : ℚ := 4362862144919033/18014398509481984
    S/4 < r ∧ r < S/3 ∧ 3*r^4-S*r^3+Z < 0 := by norm_num

#print axioms factorCone
#print axioms between
#print axioms pad23
#print axioms pad3
#print axioms missedRoot
#print axioms pairGap
#print axioms substitution
#print axioms highSide
#print axioms lowSide
#print axioms chord
#print axioms pairCurvature
#print axioms conePad
end SideAudit
