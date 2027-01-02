import Mathlib

namespace Break34

theorem forced_gap (t d : ℝ) (ht : 0 ≤ t) (ht' : t ≤ 3 / 50)
    (lo : (22/25)^2 ≤ d) (hi : d ≤ 157*t^2) : False := by
  nlinarith

theorem graph_bound (r b : ℝ) (hr : 0 < r) (hr' : r ≤ 1)
    (hb : b ≤ 48*r/100000) :
    b * (1 + (32*r/1000)^2) ≤ 3/100 * (32*r/1000) := by
  have h : (32*r/1000)^2 ≤ 1 := by nlinarith
  calc
    _ ≤ (48*r/100000) * (1 + (32*r/1000)^2) := by gcongr
    _ ≤ (48*r/100000) * 2 := by gcongr; linarith
    _ = _ := by ring

theorem two_by_two (a b c d : ℝ)
    (gap : (c+d)^2 ≤ (a-b)^2) :
    2*(a*b+c*d) ≤ a^2+b^2-c^2-d^2 := by
  nlinarith

theorem tail_mass (m s t z : ℝ) (hs : 0 ≤ s)
    (ht : 0 ≤ t) (h : s ≤ m*z) (hp : z^2*t ≤ 1) :
    s^2*t ≤ m^2 := by
  calc
    _ ≤ (m*z)^2*t := by gcongr
    _ = m^2*(z^2*t) := by ring
    _ ≤ m^2*1 := by gcongr
    _ = _ := by ring

theorem inverse (n m e t : ℝ) (hn : 0 ≤ n) (h : n/2 ≤ m)
    (inv : m^2 ≤ e*t) : n^2 ≤ 4*e*t := by
  nlinarith

theorem rare (x y h : ℝ)
    (hy : y ≤ x^2 * (157/100)) (lh : (9/10)^2 * h ≤ y) :
    h ≤ 2 * x^2 := by
  nlinarith

end Break34
#print axioms Break34.forced_gap
#print axioms Break34.graph_bound
#print axioms Break34.two_by_two
#print axioms Break34.tail_mass
#print axioms Break34.inverse
#print axioms Break34.rare
