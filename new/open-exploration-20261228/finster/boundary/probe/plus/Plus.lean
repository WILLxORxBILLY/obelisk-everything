import Mathlib

/- Scalar controls for the strengthened Report 34. -/
namespace DemicubeProbePlus

theorem eliminate (A g b c v t : ℝ) (gg : 0 ≤ g)
    (gap : 2*v ≤ A-g) (hb : t ≤ b) (hc : t ≤ b+c) :
    t*A + 2*(b-t)*v ≤ b*A+c*g := by
  nlinarith [mul_nonneg (sub_nonneg.mpr hb) (sub_nonneg.mpr gap),
             mul_nonneg (sub_nonneg.mpr hc) gg]

theorem angular (x p n : ℝ) (hx : 0 ≤ x)
    (hp : (1+x)^2-3/2 ≤ p) (hn : (1-x)^2-3/2 ≤ n)
    (h1 : 0 ≤ p) (h2 : 0 ≤ n) :
    (9/5)*x^2-1/10 ≤ p+n := by
  by_cases lo : x ≤ 9/40
  · nlinarith
  by_cases hi : x ≤ 9/4
  · nlinarith [mul_nonneg (sub_nonneg.mpr (le_of_not_ge lo)) (sub_nonneg.mpr hi)]
  nlinarith

theorem cost (m F : ℝ) (hm : 1 ≤ m) (hf : (9/5)*m-1/10 ≤ F) :
    53/50 ≤ 21/100+F/2 := by linarith

theorem bounds :
    (94:ℝ)/115*(115/100) = 47/50 ∧ (47:ℝ)/51*(102/100) = 47/50 ∧
    (47:ℝ)/50 < 94/115*(53/50)+(1-94/115)*(47/51)*(47/50) := by norm_num

end DemicubeProbePlus

#print axioms DemicubeProbePlus.eliminate
#print axioms DemicubeProbePlus.angular
#print axioms DemicubeProbePlus.cost
#print axioms DemicubeProbePlus.bounds

namespace DemicubeProbePlus
theorem sharp (x p n r : ℝ) (hr : 1 ≤ r) (hx : 0 ≤ x)
    (hp : (1+x)^2-r^2 ≤ p) (hn : (1-x)^2-r^2 ≤ n)
    (h1 : 0 ≤ p) (h2 : 0 ≤ n) :
    (r+1)*(x^2-(r-1)^2) ≤ r*(p+n) := by
  by_cases lo : x ≤ r-1
  · have a : x^2 ≤ (r-1)^2 := by nlinarith
    exact le_trans (mul_nonpos_of_nonneg_of_nonpos (by linarith) (sub_nonpos.mpr a))
      (mul_nonneg (by linarith) (by linarith))
  by_cases hi : x ≤ r+1
  · nlinarith [mul_le_mul_of_nonneg_left hp (show 0 ≤ r by linarith),
              mul_nonneg (sub_nonneg.mpr (le_of_not_ge lo)) (sub_nonneg.mpr hi),
              mul_nonneg (show 0 ≤ r by linarith) h2]
  have a : (r+1)^2 ≤ x^2 := by nlinarith
  nlinarith [mul_le_mul_of_nonneg_left (add_le_add hp hn) (show 0 ≤ r by linarith),
            mul_nonneg (sub_nonneg.mpr hr) (sub_nonneg.mpr a)]

theorem ray (r : ℝ) :
    r*(7*r^2/50 - 47/50) + (r+1)/2*(2*(1+r^2)/5-(r-1)^2) =
    (r-1)*(-8*r^2+27*r+15)/50 := by ring
end DemicubeProbePlus

#print axioms DemicubeProbePlus.sharp
#print axioms DemicubeProbePlus.ray

namespace DemicubeProbePlus
theorem slope (r : ℝ) (hr : 1 ≤ r) (ht : r ≤ 3) :
    8*r ≤ -8*r^2+27*r+15 := by
  nlinarith [mul_nonneg (sub_nonneg.mpr ht) (show 0 ≤ 8*r+5 by linarith)]

theorem outer (r : ℝ) (hr : 3 ≤ r) :
    47/50 + 4/25*(r-1) ≤ 7*r^2/50 := by nlinarith

theorem inner (r : ℝ) (hr : 0 ≤ r) (ht : r ≤ 1) :
    47/50 + 4/25*(1-r) ≤ 7*r^2/50 + 2*(1+r^2)/5 + 1-r^2 := by nlinarith

theorem shell (r : ℝ) (hr : 0 ≤ r) (ht : r^2 = 3/2) :
    107/100 < 23/50+r/2 ∧
    47/50 < 17/20*(23/50+r/2)+(1-17/20)*(21/100) := by
  have h : 61/50 < r := by nlinarith
  constructor <;> linarith
end DemicubeProbePlus
#print axioms DemicubeProbePlus.slope
#print axioms DemicubeProbePlus.outer
#print axioms DemicubeProbePlus.inner
#print axioms DemicubeProbePlus.shell
