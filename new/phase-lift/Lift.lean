import Std
namespace Lift

-- Equality tested at one prime lifts because both components are small.
theorem small_residue (a b : Int)
    (ha : -2048 ≤ a ∧ a ≤ 2048) (hb : -2048 ≤ b ∧ b ≤ 2048)
    (h : a % 65521 = b % 65521) : a = b := by omega

-- A deterministic sign equation has the same linear part on both sides.
theorem common (l r base : Bool)
    (different : xor base l ≠ xor base r) : xor l r = true := by
  cases l <;> cases r <;> cases base <;> simp_all

-- If a class is constant up to sign, a nonconstant split functional on
-- that class forces zero on the whole class.
theorem kill (a b : Int) (same : a = b ∨ a = -b)
    (x y tag : Bool) (diff : x ≠ y)
    (xa : x ≠ tag → a = 0) (yb : y ≠ tag → b = 0) : a = 0 := by
  by_cases t : x = tag
  · have h : y ≠ tag := by grind
    have hz := yb h
    omega
  · exact xa t

-- Affine signs transport equality to any translated surviving pair.
theorem shift (s : Nat → Bool) (x y u v : Nat)
    (aff : xor (s x) (s y) = xor (s u) (s v))
    (same : s x = s y) : s u = s v := by
  rw [same] at aff
  cases h : s u <;> cases k : s v <;> cases m : s y <;> simp_all

#print axioms small_residue
#print axioms common
#print axioms kill
#print axioms shift
end Lift
