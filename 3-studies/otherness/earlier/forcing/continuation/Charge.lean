import Transport

namespace Obelisk.Continuation
open Obelisk.Grouping.CountFromContrast
noncomputable section

/-- Even twists preserve the entire four-bit record, hence any function of it. -/
theorem parity (j : ℤ) (x : Bag) (i : Fin 4) : chart (2*j) x i % 2 = x i % 2 := by
  change turn (2*j) x i % 2 = _
  unfold turn
  split
  · fin_cases i <;> simp [sh,mul_assoc]
  · rfl

theorem continuation_parity (j : ℤ) (x y : Bag) (i : Fin 4) :
    next (2*j) x y i % 2 = (x+y) i % 2 := by
  rw [← parity j (next _ _ _),plus_chart,Pi.add_apply,Pi.add_apply,
    Int.add_emod,parity,parity,← Int.add_emod]

/-- Same bit formula as forcing/copy/NamedCharge.lean. -/
def charge (x : Bag) : Bool × Bool :=
  (decide ((x 0 + x 2) % 2 = 1), decide ((x 1 + x 2) % 2 = 1))

theorem fixed_charge (j : ℤ) (x y : Bag) :
    charge (next (2*j) x y) = charge (x+y) := by
  unfold charge
  rw [Int.add_emod,Int.add_emod (next _ _ _ 1),continuation_parity,
    continuation_parity,continuation_parity,← Int.add_emod,← Int.add_emod]

theorem split_count :
    (Nat.card (answers (-2) A (V 2)) : ℤ) = 1 ∧
    (Nat.card (answers 0 A (V 2)) : ℤ) = 9 ∧
    (Nat.card (answers 2 A (V 2)) : ℤ) = 33 := by
  rw [true_count,true_count,true_count]
  decide
end
end Obelisk.Continuation
#print axioms Obelisk.Continuation.fixed_charge
#print axioms Obelisk.Continuation.split_count
