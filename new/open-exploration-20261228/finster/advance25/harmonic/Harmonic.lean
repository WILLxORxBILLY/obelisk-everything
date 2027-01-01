import Mathlib
namespace Harmonic

-- Two sign comparisons for the radial change of coefficients.
theorem first (a n : ℝ) (ha : 0 < a) (hn : 2 ≤ n) :
    a < n*(n+a-1) := by
  nlinarith [mul_nonneg (sub_nonneg.mpr hn) ha.le, sq_nonneg (n-2)]

theorem second (a u n : ℝ) (hu : u < 1) (ha : 0 < a)
    (hn : 2 ≤ n) (hs : a*(1-u) < 2) :
    2*(a*(1-u)-1) < (n-1)*(n+a-2)*(1-u) := by
  have h : a ≤ (n-1)*(n+a-2) := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hn) ha.le, sq_nonneg (n-2)]
  nlinarith [mul_le_mul_of_nonneg_right h (sub_nonneg.mpr hu.le)]

-- The radial commutator coefficient cancels the adjacent series term.
theorem cancel (n k b L a c : ℝ) (h : b=L+1)
    (step : a = -c*(k+1)*(L+2*n-k-1)) :
    a + c*(k+1)*(b+2*(n-k-1)+k) = 0 := by rw [step,h]; ring

theorem secondTest (d s : ℝ) (hs : d < s) (hd : 0 < d) :
    d*s-s^2 < 0 := by nlinarith [mul_pos (sub_pos.mpr hs) (hd.trans hs)]

theorem psi (r m c h : ℝ) (eq : h=(1-r)*c) (hr : r ≤ 1)
    (hc : |c| ≤ m) :
    |h| ≤ (1-r)*m := by
  rw [eq,abs_mul,abs_of_nonneg (sub_nonneg.mpr hr)]
  exact mul_le_mul_of_nonneg_left hc (sub_nonneg.mpr hr)

theorem fourth (r m : ℝ) (hr : 0 ≤ r) (hr1 : r ≤ 1)
    (hm : m^2 ≤ 1) : |(1+r-12*m^2)/5| ≤ 11/5 := by
  rw [abs_le]
  constructor <;> nlinarith [sq_nonneg m]

theorem monotone (a b x y : ℝ) (ha : 0 ≤ a)
    (hx : |x| ≤ a) (hy : |y| ≤ b) :
    a^2 - x^2 ≤ (a+b)^2 - (x+y)^2 := by
  have h : x*y ≤ a*b := by
    refine (le_abs_self _).trans ?_
    rw [abs_mul]
    exact mul_le_mul hx hy (abs_nonneg _) ha
  rw [abs_le] at hy
  nlinarith [mul_nonneg (sub_nonneg.mpr hy.2) (show 0 ≤ b+y by linarith)]

#print axioms first
#print axioms second
#print axioms cancel
#print axioms secondTest
#print axioms psi
#print axioms fourth
#print axioms monotone
end Harmonic
