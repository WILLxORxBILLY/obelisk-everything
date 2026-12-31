-- Finite-valuation contradiction after the ideal checks and interpolation.
-- Allow upper truncation of excess valuations at any common ceiling >= 4.
namespace Five
theorem impossible (a b c d e : Nat)
    (least : a = 0 ∨ b = 0 ∨ c = 0 ∨ d = 0)
    (row1 : 3 ≤ a)
    (row2 : min 2 (e+1) ≤ b)
    (row3 : min 2 e ≤ c+1)
    (row4 : 2 ≤ d)
    (refinement : min (min a b) (min (c+2) d) ≤ e ∨ min (min a b) d ≤ c) :
    False := by omega

theorem loss (a b c d : Int) (h : a%2=c%2) (k : b%2=d%2) :
    (3*a - 5*b - c + 3*d)%2 = 0 := by omega
#print axioms impossible
#print axioms loss
end Five
