import Mathlib
namespace TracelessRank

theorem smallBranch (M c d u : ℝ) (hd : 0 ≤ d) (hc : d ≤ c) :
    M^2-2*c^2 ≤ M^2+2*u^2-c^2-d^2 := by
  nlinarith [mul_nonneg (sub_nonneg.mpr hc) (show 0 ≤ c+d by linarith), sq_nonneg u]

theorem middleBranch (M c d u : ℝ) (hd : 0 ≤ d) (hc : d ≤ c)
    (hle : M ≤ 2*c) (hge : 3*c ≤ 2*M) (hu : d-M+c ≤ u) :
    M^2-2*c^2+2*(2*c-M)^2 ≤ M^2+2*u^2-c^2-d^2 := by
  have hcd := sub_nonneg.mpr hc
  have hy : 0 ≤ 2*c-M := by linarith
  by_cases h : 0 ≤ d-M+c
  · nlinarith [mul_nonneg h (sub_nonneg.mpr hu), sq_nonneg (u-(d-M+c)),
       mul_nonneg hcd (show 0 ≤ 4*M-6*c by linarith), sq_nonneg (c-d)]
  · nlinarith [mul_nonneg hd hcd, mul_nonneg hy (show 0 ≤ 2*M-3*c by linarith),
       mul_nonneg (show 0 ≤ c by linarith) (show 0 ≤ M-c-d by linarith), sq_nonneg u]

theorem largeBranch (M c d u : ℝ) (hd : 0 ≤ d) (hu : d-M+c ≤ u) :
    (M-c)*(3*c-M) ≤ M^2+2*u^2-c^2-d^2 := by
  have h : 0 ≤ M-c+u-d := by linarith
  nlinarith [mul_nonneg hd h, sq_nonneg (M-c+u-d), sq_nonneg (M-c-u)]

theorem dispersion (r e : ℝ) :
    (r-e)^2/3+e^2/12-10/31*r^2 = (r-31*e)^2/93-119/12*e^2 := by
  ring

theorem tube (e : ℝ) (he : 0 ≤ e) (hb : e ≤ 1/100) :
    1/120000 ≤ 1/1000 - 119/12*e^2 := by
  nlinarith [mul_nonneg (sub_nonneg.mpr hb) (show 0 ≤ 1/100+e by linarith)]

#print axioms smallBranch
#print axioms middleBranch
#print axioms largeBranch
#print axioms dispersion
#print axioms tube
end TracelessRank
