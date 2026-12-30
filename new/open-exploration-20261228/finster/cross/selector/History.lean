import Mathlib
namespace History

theorem prices (t : ℝ) (ht : 0 < t) (hu : t ≤ 1/40) :
    0 < (3/32:ℝ)*(t/2)-t^2/16 := by
  nlinarith

theorem self (a b : ℝ) :
    (1+a*b-((1-a^2)+(1-b^2))/2) =
    2-(1-a^2)-(1-b^2)-(a-b)^2/2 := by ring

theorem ordering :
    (27/49000:ℝ) < 1/1300 ∧ (1/1300:ℝ) < 364617/200704000 ∧
    (364617/200704000:ℝ) < 99/28000 ∧ (99/28000:ℝ) < 242/6125 ∧
    (242/6125:ℝ) < 36/875 := by norm_num

theorem cap_edge (t r : ℝ) (h : 4/5 ≤ r) :
    t/2 ≤ 1/25 + r/5 - (2/5-t)/2 := by linarith

end History
#print axioms History.prices
#print axioms History.self
#print axioms History.ordering
#print axioms History.cap_edge
