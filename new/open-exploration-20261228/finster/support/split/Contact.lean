import Mathlib

/-! Scalar checks for the compression and insertion arguments of Report 17. -/
namespace Contact

theorem cubic_minorant (y q m : ℝ) (hq : 1 ≤ q) (hm : 0 ≤ m) (hy : y ≤ m) :
    (m+q+1) * (y+3/2)^2 * (y+1-q) ≤
      (m+3/2)^2 * max 0 ((1+y)^2-q^2) := by
  rcases le_total (y+1) q with h|h
  · have h0 : 0 ≤ (m+q+1) * (y+3/2)^2 := by positivity
    exact le_trans (mul_nonpos_of_nonneg_of_nonpos h0 (sub_nonpos.mpr h))
      (mul_nonneg (sq_nonneg _) (le_max_left _ _))
  · have hy0 : 0 ≤ y := by linarith
    have hz : 0 ≤ m*y + (q+1)*(m+y) + 3*q + 3/4 := by positivity
    have hh : 0 ≤ (m-y)*(m*y+(q+1)*(m+y)+3*q+3/4)*(y+1-q) :=
      mul_nonneg (mul_nonneg (sub_nonneg.mpr hy) hz) (sub_nonneg.mpr h)
    apply le_trans _ (mul_le_mul_of_nonneg_left (le_max_right 0 ((1+y)^2-q^2))
      (sq_nonneg (m+3/2)))
    linarith only [hh]

theorem combine (F b y m d : ℝ) (hm : 0 < m) (hd : 0 < d)
    (h1 : F + 2*b ≤ y*d) (h2 : F - b ≤ y*m) : 3*F / (d+2*m) ≤ y := by
  apply (div_le_iff₀ (by positivity : 0 < d+2*m)).mpr
  linarith

theorem trace_penalty (t a g : ℝ) :
    t^2*g - a - 2*(t-1)*a = t^2*(g-a)+(t-1)^2*a := by ring

theorem contact_balance (a q α e θ r : ℝ) (ha : 0 < a)
    (ht : θ*4*q*e = a*α) : 2*α*r+2*q*e*θ*(-4*r/a) = 0 := by
  field_simp
  linarith only [congrArg (fun z : ℝ => z*r) ht]

theorem W_coeff (l : ℝ) :
    (2*l+4/10)*(1+2/5) - 10*(4*l+16/10)^2/80 =
      2*(3+15*l-25*l^2)/25 := by ring

theorem D_coeff (l : ℝ) :
    (3*l+4/16)*(1+(5/2)/(5*(3/2))) - 16*(6*l+16/16)^2/80 =
      2*(1+12*l-54*l^2)/15 := by ring

theorem W_positive (l : ℝ) (hl : 0 ≤ l) (hu : l < 3/5) :
    0 < 2*(3+15*l-25*l^2)/25 ∧
    0 < 2*l*(-4/5)+(208-768*l/5)/10 ∧
    0 < 2*(2*l+4/10)/(4*1*(8/10)) ∧ 2*(2*l+4/10)/(4*1*(8/10)) < 1 := by
  have h : 0 ≤ l*(3/5-l) := mul_nonneg hl (sub_nonneg.mpr hu.le)
  refine ⟨?_,?_,?_,?_⟩ <;> norm_num <;> linarith

theorem D_positive (l s : ℝ) (hl : 0 ≤ l) (hs : s^2 = 10) (hs0 : 0 < s)
    (hu : l < (2+s)/18) :
    0 < 2*(1+12*l-54*l^2)/15 ∧
    0 < (276-192*l)/16 ∧ 0 < (5/2)*(3*l+4/16)/(4*(3/2)*(10/16)) ∧
    (5/2)*(3*l+4/16)/(4*(3/2)*(10/16)) < 1 := by
  have h1 : 3 < s := by nlinarith
  have h2 : s < 4 := by nlinarith
  have hh := mul_pos (show 0 < s+2-18*l by linarith) (show 0 < s-2+18*l by linarith)
  refine ⟨?_,?_,?_,?_⟩ <;> norm_num <;> linarith

theorem D_negative (l s : ℝ) (hs : s^2 = 10) (hs0 : 0 < s)
    (hu : (2+s)/18 < l) : 2*(1+12*l-54*l^2)/15 < 0 := by
  have hh := mul_pos (show 0 < 18*l-2-s by linarith) (show 0 < s-2+18*l by linarith)
  linarith

theorem W_inward (l t : ℝ) (hl : 3/5 ≤ l) (ht : 0 < t) (hu : t < 1) :
    4*(2-t)/10 + 8/10*(1-(1-t)^2) + l*(1-t)^2 < 4/5+l := by
  have hh := mul_nonneg (show 0 ≤ l-3/5 by linarith)
    (mul_nonneg ht.le (show 0 ≤ 2-t by linarith))
  nlinarith

#print axioms cubic_minorant
#print axioms combine
#print axioms trace_penalty
#print axioms contact_balance
#print axioms W_coeff
#print axioms D_coeff
#print axioms W_positive
#print axioms D_positive
#print axioms D_negative
#print axioms W_inward
theorem boost_isometry (a b c d r s : ℝ) (hr : r^2=1+s^2) :
    (r*a+s*c)*(r*b+s*d)-(r*c+s*a)*(r*d+s*b)=a*b-c*d := by
  linarith only [congrArg (fun z : ℝ => z*(a*b-c*d)) hr]

theorem D_quartic (s m : ℝ) (hs : s^2=10) (hp : 0 < s) (hm : 1/4 ≤ m) :
    944/375-32*s/125-(4928+1408*s)*m/1125 < 0 := by
  have h1 : 3 < s := by nlinarith
  have h2 := mul_nonneg (show 0 ≤ 4928+1408*s by linarith)
    (show 0 ≤ m-1/4 by linarith)
  linarith

#print axioms boost_isometry
#print axioms D_quartic
end Contact
