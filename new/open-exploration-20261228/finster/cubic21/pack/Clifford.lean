import Mathlib
namespace Clifford
theorem traceTests :
    3/25+32/((25:ℝ)*17)+12/(5*2000)<1965/10000 ∧
    2/(17:ℝ)+3/2000<1965/10000 ∧
    (89/100:ℝ)^2/4>1965/10000 ∧
    (992/1000:ℝ)^2/5>1965/10000 := by norm_num
theorem rankTest :
    (22*(1-(38/1000:ℝ)^2))^2 >
      16*(22*(1+(38/1000)^2)^2+22*21*((38/1000+4*11/1000)*(1+2*38/1000)^2)^2) := by
  norm_num
theorem loss :
    (3/100000:ℝ)*1250 < 38/1000 ∧
    (3/100000:ℝ)^2*1250*100 < (11/1000)^2 ∧
    (5-102/1000:ℝ)^2 < 24 ∧
    16+80/11+102/1000+15*(175/1000:ℝ) < 26 := by norm_num
#print axioms traceTests
#print axioms rankTest
#print axioms loss
end Clifford
