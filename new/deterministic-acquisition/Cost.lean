import Std
namespace Acquisition

-- Lives of two compatible candidates and one more comparison.
theorem split_budget (p q T : Nat)
    (h : p + q < 2*T) : p+1 ≤ T ∨ q+1 ≤ T := by omega

-- Lift a weighted overlap in a child to a weighted overlap in its parent.
-- Coordinates are true atom coordinates, read as bits.
theorem lift_bit (a b p q x : Bool) (ha : a = true → p = true)
    (hb : b = true → q = true) :
    ((x && a && b) && p && q) = (x && a && b) := by
  cases a <;> cases b <;> cases p <;> cases q <;> simp_all

-- Code distance and a hard substitution budget.
theorem uniqueness {q a b T : Nat} (dist : 2*T < q)
    (tri : q ≤ a+b) (ha : a ≤ T) : T < b := by omega

-- The number of visits on a level includes all its own retries.
theorem level (children lost parent extra : Nat)
    (split : children = parent) (count : extra = children + lost) :
    extra = parent + lost := by omega

-- Charge a failed binary visit to its own local error or a returned child.
theorem charge (a b errors price : Nat) (near : b ≤ a + 1) (order : a ≤ b)
    (pos : 0 < a) (h : a*price ≤ errors) :
    (a+b)*price ≤ 3*errors := by
  have h1 : a+b ≤ 3*a := by omega
  calc
    _ ≤ 3*a*price := Nat.mul_le_mul_right _ h1
    _ = 3*(a*price) := Nat.mul_assoc ..
    _ ≤ _ := Nat.mul_le_mul_left _ h

theorem total (W base t : Nat) (drops : List Nat)
    (h : W ≤ base + drops.sum) (d : drops.sum ≤ 3*t) :
    W ≤ base + 3*t := by omega

theorem few_changes (u T h : Nat) (bound : T < 4*u)
    (majority : h*u ≤ 2*T) (_pos : 0 < u) : h ≤ 7 := by
  by_cases h' : h ≤ 7
  · exact h'
  have h8 : 8 ≤ h := by omega
  have := Nat.mul_le_mul_right u h8
  omega

-- Sphere volumes at all six claimed strict lower bounds.
theorem finite : 32 > 2^4 ∧ 32*9 > 2^8 ∧ 32*(1+11+55) > 2^11 ∧
    4608 > 2^12 ∧ 4608*17 > 2^16 ∧ 4608*(1+19+171) > 2^19 := by decide

#print axioms uniqueness
#print axioms lift_bit
#print axioms charge
#print axioms few_changes
#print axioms finite
end Acquisition
