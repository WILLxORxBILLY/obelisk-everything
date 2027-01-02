import Std

/-!
  Integer part of the charged-probe theorem in CIRCUIT.md.
  Each Bool marks one nonzero error grade. Silent zero errors have been
  omitted from the list, since they multiply both counts by 120.
-/
namespace SlotCircuit

def chargedCounts : List Bool → Nat × Nat
  | [] => (1,0)
  | tag :: history =>
    let (e,o) := chargedCounts history
    if tag then (64*e+56*o,56*e+64*o)
           else (56*e+64*o,64*e+56*o)

theorem sharpLower : chargedCounts [true] = (64,56) := rfl
theorem sharpUpper : chargedCounts [false] = (56,64) := rfl

theorem visibility (tag : Bool) (history : List Bool) :
    let (e,o) := chargedCounts (tag :: history)
    7*(e+o) ≤ 15*o ∧ 15*o ≤ 8*(e+o) := by
  rw [chargedCounts]
  cases chargedCounts history
  cases tag <;> simp <;> omega

theorem total (history : List Bool) :
    (chargedCounts history).1 + (chargedCounts history).2 =
      120 ^ history.length := by
  induction history with
  | nil => rfl
  | cons tag xs ih =>
    simp only [List.length_cons, Nat.pow_succ, ← ih, chargedCounts]
    cases chargedCounts xs
    cases tag <;> simp <;> omega

-- Pairing a baseline with a translate that flips just the cross term.
def signed (b : Bool) (n : Int) : Int := if b then -n else n
theorem twirl (u v du dv : Bool) (n : Int) (h : du ≠ dv) :
    signed (u ^^ v) n + signed ((u ^^ du) ^^ (v ^^ dv)) n = 0 := by
  cases u <;> cases v <;> cases du <;> cases dv <;> simp_all [signed] <;> omega

#print axioms sharpLower
#print axioms sharpUpper
#print axioms visibility
#print axioms total
#print axioms twirl
end SlotCircuit
