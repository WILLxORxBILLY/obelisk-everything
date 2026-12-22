import Probe
namespace Radius
-- The three transfers s-p2, p4-p6, p4-p4mixed enter with positive weights.
theorem weighted (J A B C s v u z err : ℝ) (j : 0 ≤ J)
    (pos : 0 ≤ J^2*A+(1+J)^2*B-2*J*(1+J)*C)
    (h : A ≤ 1+s+err) (l : B ≤ v+err)
    (c : z-u-err ≤ C) (lower : J ≤ z) :
    J^2*(1+2*J) ≤ J^2*s+(1+J)^2*v+2*J*(1+J)*u+(1+2*J)^2*err := by
  have p := mul_le_mul_of_nonneg_left h (sq_nonneg J)
  have q := mul_le_mul_of_nonneg_left l (sq_nonneg (1+J))
  have t := mul_le_mul_of_nonneg_left (show J-u-err ≤ C by linarith)
    (show 0 ≤ 2*J*(1+J) by positivity)
  linarith only [pos,p,q,t]

theorem forceMax (J s v u x err : ℝ) (j : 0 ≤ J)
    (weightedBound : J^2*(1+2*J) ≤ J^2*s+(1+J)^2*v+2*J*(1+J)*u+(1+2*J)^2*err)
    (a : s ≤ x) (b : v ≤ x) (c : u ≤ x) :
    J^2/(1+2*J) ≤ x+err := by
  have p := mul_le_mul_of_nonneg_left a (sq_nonneg J)
  have q := mul_le_mul_of_nonneg_left b (sq_nonneg (1+J))
  have t := mul_le_mul_of_nonneg_left c (show 0 ≤ 2*J*(1+J) by positivity)
  have hh : 0 < 1+2*J := by positivity
  apply (div_le_iff₀ hh).mpr
  apply le_of_mul_le_mul_right _ hh
  linarith only [weightedBound,p,q,t]

theorem monotone (a b : ℝ) (ha : 0 ≤ a) (hab : a ≤ b) :
    a^2/(1+2*a) ≤ b^2/(1+2*b) := by
  have hb := ha.trans hab
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  have h : 0 ≤ (b-a)*(a+b+2*a*b) :=
    mul_nonneg (sub_nonneg.mpr hab) (by positivity)
  linarith only [h]

theorem finite (J x err : ℝ) (j : 3678/10000 ≤ J)
    (e : J^2/(1+2*J) ≤ x+err) : 779/10000 ≤ x+err := by
  have h := monotone (3678/10000) J (by norm_num) j
  exact le_trans (by norm_num) (le_trans h e)
end Radius
#print axioms Radius.weighted
#print axioms Radius.forceMax
#print axioms Radius.monotone
#print axioms Radius.finite
namespace Radius

theorem bootstrap (A B C p D K err r : ℝ) (hr : 5 ≤ r) (hd : 0 ≤ D)
    (hK : K ≤ 1) (herr : err = 40*K+4/(r-1))
    (hA : A ≤ 1+r*D+err) (hB : B ≤ r*D+err)
    (hC : r*p-err ≤ C) (pos : 0 ≤ A+B-2*C)
    (path : K ≤ 6*D+max p (1/(r-1))) :
    err ≤ 280*D+3605/r := by
  have rp : 0 < r := by linarith
  have rs : 0 < r-1 := by linarith
  have e : 4/(r-1) ≤ 1 := (div_le_iff₀ rs).mpr (by linarith)
  have e' : 4/(r-1) ≤ 5/r := (div_le_div_iff₀ rs rp).mpr (by linarith)
  have q : p ≤ D+90/r := by
    apply le_of_mul_le_mul_left _ rp
    rw [mul_add, mul_div_cancel₀ _ rp.ne']
    linarith
  have n : 1/(r-1) ≤ 90/r := by
    rw [div_le_div_iff₀ (by positivity) rp]
    linarith
  have hh := max_le q (show 1/(r-1) ≤ D+90/r by linarith)
  have e2 : 3605/r=40*(90/r)+5/r := by ring
  linarith
end Radius
#print axioms Radius.bootstrap
