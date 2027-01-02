import Std

namespace Outside

-- i, j pure slots. a,b pay for both orientations of a 5+1 split.
-- c,d pay for both orientations of 4+2 and e for 3+3.
private theorem four (i a b c d e x : Nat)
    (limit : i+a+b+c+d+e ≤ 4)
    (_x1 : x ≤ 9+30*i) (x2 : x ≤ 15+28*i)
    (left : 135 ≤ x+23*a+b+15*c+3*d+7*e) : False := by
  by_cases h : i ≤ 3 <;> omega

theorem nineInsufficient (i j a b c d e x y : Nat)
    (limit : i+j+a+b+c+d+e ≤ 9)
    (x1 : x ≤ 9+30*i) (y1 : y ≤ 9+30*j)
    (x2 : x ≤ 15+28*i) (y2 : y ≤ 15+28*j)
    (left : 135 ≤ x+23*a+b+15*c+3*d+7*e)
    (right : 135 ≤ y+23*b+a+15*d+3*c+7*e) : False := by
  have hi : i ≤ 4 := by
    apply Classical.byContradiction
    intro h
    exact four j b a d c e y (by omega) y1 y2 right
  have hj : j ≤ 4 := by
    apply Classical.byContradiction
    intro h
    exact four i a b c d e x (by omega) x1 x2 left
  have s : 6 ≤ i+j := by omega
  by_cases u : i ≤ 3
  · by_cases v : j ≤ 3
    · have : 2 ≤ a ∧ 2 ≤ b := by omega
      omega
    · have : 2 ≤ a := by omega
      by_cases w : i = 3 <;> omega
  · by_cases v : j ≤ 3
    · have : 2 ≤ b := by omega
      by_cases w : j = 3 <;> omega
    · by_cases h : a+c = 0 <;> omega

-- A binary classifier of the full paired bank with rank at most eight
-- must use one slot per class. Smaller two-slot panels cover at most 72.
theorem binarySlot (x y : Nat) (total : 270 ≤ x+y)
    (left : x ≤ 135) (right : y ≤ 135) : x=135 ∧ y=135 := by omega

-- From the square-root decoder, normalized to a common integral scale.
theorem badClass (n lost errors : Nat) (poor : n ≤ 2*lost)
    (coordinate : lost ≤ 4*errors) : n ≤ 8*errors := by omega

#print axioms nineInsufficient
#print axioms binarySlot
#print axioms badClass
end Outside
