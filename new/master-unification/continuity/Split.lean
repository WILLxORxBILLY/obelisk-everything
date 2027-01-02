import Std
namespace Sector
theorem balance (c s q : Rat) :
    1-(c^2+s^2) = (q-(c^2+s^2)) + (1-q) := by grind

-- Capped sum of squares. Adding mass b to a smaller pile a until
-- one reaches cap m increases the moment by exactly the stated amount.
theorem pack (a b m : Rat) (ha : a ≤ m) (hb : b ≤ m) :
    m^2 + (a+b-m)^2 - (a^2+b^2) = 2*(m-a)*(m-b) ∧
    a^2+b^2 ≤ m^2 + (a+b-m)^2 := by
  have u := Rat.mul_nonneg (show 0 ≤ m-a by grind) (show 0 ≤ m-b by grind)
  constructor <;> grind

theorem smallcap (L R m : Rat) (hm : 2*m=L+R) :
    2*(m^2+(L-m)^2) = L^2+R^2 := by grind

theorem fourSector (a b c d : Rat) :
    4*(a^2+b^2+c^2+d^2)-(a+b+c+d)^2 =
    (a-b)^2+(a-c)^2+(a-d)^2+(b-c)^2+(b-d)^2+(c-d)^2 := by grind

theorem matching (x : Rat) : 1-(1-x)^2 = 2*x-x^2 := by grind
#print axioms balance
#print axioms pack
#print axioms smallcap
#print axioms fourSector
#print axioms matching
end Sector
