import Mathlib
namespace CommonDraw
theorem empirical (n a d : ℝ) (hn : n ≠ 0) :
    (n*(n-1)*a+n*d)/n^2 = a+(d-a)/n := by field_simp; ring
theorem overlaps (n : ℝ) :
    2 + 4*(n-2) + (n-2)*(n-3) = n*(n-1) := by ring
theorem fourth (x b : ℝ) : (x-b)^2=x*x-2*b*x+b*b := by ring
theorem concentration (a b c : ℝ) :
    (1-c)*(a-((1-c)*a+c*b))^2+c*(b-((1-c)*a+c*b))^2 =
    (1-c)*c*(a-b)^2 := by ring
theorem counterfeit :
    ((1-(9:ℚ)/25)*(1/2)^2+9/25-((1+9/25)/2)^2)=36/625 := by norm_num
theorem balanced (n : ℝ) :
    ((n-10)/10*(4/5)+9*n/10*(-4/45))/(n-1) = -(4/5)/(n-1) := by
  congr 1; ring
#print axioms empirical
#print axioms overlaps
#print axioms fourth
#print axioms concentration
#print axioms counterfeit
#print axioms balanced
end CommonDraw
