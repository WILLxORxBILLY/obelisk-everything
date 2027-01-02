import Mathlib
namespace Conference
theorem pair_psd (x y : ℝ) :
   0 ≤ 4*x^2 + 2*(20/9)*x*y + 4*y^2 := by
  nlinarith [sq_nonneg (9*x+5*y),sq_nonneg y]
theorem path_psd (x y z : ℝ) :
   0 ≤ 4*x^2 + 2*(20/9)*(x*y+y*z) + 4*y^2 + 4*z^2 := by
  nlinarith [sq_nonneg (9*x+5*y),sq_nonneg (9*z+5*y),sq_nonneg y]
theorem contact (m : ℝ) (h : m = 2/3) :
   ((1+2*m)^2-1)/2=20/9 := by rw [h]; norm_num
theorem oneDefect (a : ℝ) (h : 2 ≤ a) :
   47/50 + 16/45 ≤ 47/50 + a*8/45 := by linarith
end Conference
