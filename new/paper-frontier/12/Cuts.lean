import Std
namespace Joint
-- Rows of the noisy string, columns of the issued verdict, in order 00,01,10,11.
-- A plane supports g with entries 1,1/9,1/9,1 on the four worlds.
theorem paired (a b c d e f g h i j k l m n o p : Rat)
    (x : a+b+c+d = 1) (y : e+f+g+h = 1)
    (z : i+j+k+l = 1) (w : m+n+o+p = 1)
    (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (hg : 0 ≤ g) (hj : 0 ≤ j) (hm : 0 ≤ m) (hn : 0 ≤ n) (ho : 0 ≤ o) :
    9*(81*a+9*e+9*i+m) + (9*b+81*f+j+9*n) +
      (9*c+g+81*k+9*o) + 9*(d+9*h+9*l+81*p) ≤ 1620 := by grind
-- Construction from three facets in units of 100 times the probability.
-- First give each singleton its requested diagonal share t/81.
-- A and B are the leftover improvements asked above 81.
theorem routing (A B L : Rat) (l : 0 ≤ L)
    (a : A+B ≤ L) (b : 81*A+B ≤ 81*L) (c : A+81*B ≤ 81*L)
    (lo : -81 ≤ A) (hi : -81 ≤ B) :
    ∃ u r s : Rat, 0 ≤ u ∧ u ≤ L ∧ 0 ≤ r ∧ 0 ≤ s ∧ r+s ≤ 1 ∧
      A ≤ u-81*r+s ∧ B ≤ L-u+r-81*s := by
  by_cases ha : L < A
  · exact ⟨L,0,A-L,by grind⟩
  by_cases hb : L < B
  · exact ⟨0,B-L,0,by grind⟩
  by_cases h : 0 ≤ A
  · exact ⟨A,0,0,by grind⟩
  exact ⟨0,0,0,by grind⟩

-- A first-order common support certifies the exact product (positive interior).
theorem support (G C g c : Rat)
    (u : 0 ≤ g) (a : 0 < G) (b : 0 < C)
    (bound : C*g+G*c ≤ 2*G*C) : g*c ≤ G*C := by
  by_cases h : g ≤ G
  · have t := Rat.mul_le_mul_of_nonneg_left bound u
    have s : 0 ≤ (G-g)*(G-g) := Rat.mul_nonneg (by grind) (by grind)
    have y := Rat.mul_nonneg (show 0 ≤ C by grind) s
    apply Classical.byContradiction
    intro k
    have z := Rat.mul_pos a (show 0 < g*c-G*C by grind)
    grind
  · have t := Rat.mul_le_mul_of_nonneg_left bound u
    have s : 0 ≤ (g-G)*(g-G) := Rat.mul_nonneg (by grind) (by grind)
    have y := Rat.mul_nonneg (show 0 ≤ C by grind) s
    apply Classical.byContradiction
    intro k
    have z := Rat.mul_pos a (show 0 < g*c-G*C by grind)
    grind
#print axioms paired
#print axioms routing
#print axioms support
end Joint
