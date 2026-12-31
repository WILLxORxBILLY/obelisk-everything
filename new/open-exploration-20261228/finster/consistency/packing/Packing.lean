import Mathlib
namespace Pack
noncomputable def floorAt (a : ℝ) :=
  (10+2*a)^2/120-52/75*((65*a/64-1)^2+(a/4)^2)
theorem mixed (x : ℝ) (lo : 1 ≤ x) (hi : x ≤ 173/100) :
    981/1000 < floorAt x := by
  unfold floorAt
  nlinarith [mul_nonneg (show 0 ≤ x-1 by linarith) (show 0 ≤ 173/100-x by linarith)]
theorem greedy (x c : ℝ) (h : 173/100 < x) (p : 171/50*x ≤ 6*c) :
    981/1000 < c := by linarith
theorem contamination (p : ℝ) (h : 49/50 ≤ p) : 47/50 < 49/50*p^2 := by
  nlinarith [mul_self_le_mul_self (by norm_num : (0:ℝ) ≤ 49/50) h]
theorem angular (r : ℝ) (hr : r ≤ 54/7) :
    393/100 ≤ 4-2/250*(1+r) := by linarith
theorem balanced (a : ℝ) (lo : 1 ≤ a) (hi : a < 2) :
    47/50 < (10+2*a)^2/120-52/75*(a-1)^2 := by
  nlinarith [mul_nonneg (show 0 ≤ a-1 by linarith) (show 0 ≤ 2-a by linarith)]
theorem count (c a d : ℝ) (h : 2 ≤ a) (hc : c ≤ 47/50)
    (hg : 393/100*a ≤ 9*d) (hd : d ≤ c-7/50*(a-1)^2) : False := by
  nlinarith [sq_nonneg (a-2)]
#print axioms mixed
#print axioms greedy
#print axioms contamination
#print axioms angular
#print axioms balanced
#print axioms count
end Pack
namespace Pack
theorem quantitative (a : ℝ) (lo : 1 ≤ a) (hi : a ≤ 99/50) :
    19/20 < (10+2*a)^2/120-52/75*(a-1)^2 := by
  nlinarith [mul_nonneg (show 0 ≤ a-1 by linarith) (show 0 ≤ 99/50-a by linarith)]
theorem nine (c a : ℝ) (h : 99/50 ≤ a) (hc : c ≤ 19/20)
    (hg : 491/125*a ≤ 9*(c-7/50*(a-1)^2)) : False := by
  nlinarith [sq_nonneg (a-99/50)]
#print axioms quantitative
#print axioms nine
end Pack
