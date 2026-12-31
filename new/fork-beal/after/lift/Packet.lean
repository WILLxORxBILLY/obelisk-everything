import Mathlib.Tactic.Ring

namespace PacketLift
set_option autoImplicit false

-- After the lattice reduction, two coordinates alone suffice.
theorem line (z : ℤ) (a : 0 ≤ 25*z) (b : 0 ≤ 25 - 25*z) :
    z = 0 ∨ z = 1 := by omega

theorem missing_value (z : ℤ) : 25*z ≠ 1 := by omega

theorem cellBit (z : ℤ) (a : 0 ≤ 25*z) (b : 0 ≤ 25 - 25*z) :
    (4 + 50*z) / 2 % 2 = z := by
  rcases line z a b with h | h <;> subst z <;> decide

-- The switch relation imposed by the binary clauses and the one long clause.
theorem gate {I : Type} (x : I → Bool) (g : Bool)
    (short : ∀ i, g = true → x i = true)
    (long : (∀ i, x i = true) → g = true) :
    g = true ↔ ∀ i, x i = true :=
  ⟨fun hg i => short i hg, long⟩

theorem extension (a b g : Bool) :
    (if g then b else a) =
      xor a (if xor a b then g else false) := by
  cases a <;> cases b <;> cases g <;> decide

theorem wires (x y c : Bool) :
    x.toNat + y.toNat + c.toNat =
      (xor (xor x y) c).toNat + 2 * (xor (x && y) (c && xor x y)).toNat := by
  cases x <;> cases y <;> cases c <;> decide

#print axioms line
#print axioms missing_value
#print axioms cellBit
#print axioms gate
#print axioms extension
#print axioms wires
end PacketLift
