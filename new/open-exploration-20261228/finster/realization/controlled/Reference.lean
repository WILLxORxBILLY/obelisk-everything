import Mathlib
namespace Reference
theorem scale (d : ℝ) (h : 0 ≤ d) :
    ((215:ℝ)/1000*32+45/1000*128)*7*d ≤ 89*d := by linarith
theorem fourier (k : ℝ) (h : k ≥ 5) :
    1/(2*k)-1/(4*(k-2))-1/(4*(k+2)) = -2/(k*(k^2-4)) := by
  have a : 0 < k-2 := by linarith
  have b : 0 < k+2 := by linarith
  have c : 0 < k := by linarith
  have d : 0 < k^2-4 := by nlinarith
  field_simp
  ring
theorem balance : (-1:ℝ)/(5*(5^2-4))+3/(7*(7^2-4)) = 0 := by norm_num
theorem perturbed : (4:ℝ)/(22/7)-12/200 > 1 := by norm_num
theorem cross (p c r : ℝ) (hp : 0 < p) (hu : p ≤ 1)
    (hc : 47/50 ≤ c) (hr : 47/50 < r) :
    47/50 < (1-p)^2*(47/50)+2*p*(1-p)*c+p^2*r := by
  nlinarith [mul_nonneg (show 0 ≤ 2*p*(1-p) by exact mul_nonneg (by positivity) (by linarith))
      (sub_nonneg.mpr hc), mul_pos (pow_pos hp 2) (sub_pos.mpr hr)]
#print axioms scale
#print axioms fourier
#print axioms balance
#print axioms perturbed
#print axioms cross
end Reference
