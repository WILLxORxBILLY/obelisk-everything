import Trace
set_option autoImplicit false
namespace Occurrence

/-! This is a conditional composition result. It assumes that composing trace
bits uses the same binary otherness operation as answer composition. -/

def parityTrace : Nat → Bool
  | 0 => false
  | n + 1 => xor (parityTrace n) true

def persistentTrace : Nat → Bool
  | 0 => false
  | n + 1 => persistentTrace n || true

def nonempty : Nat → Bool
  | 0 => false
  | _ + 1 => true

theorem two_othernesses_cancel : xor true true = false := by decide

theorem parity_values :
    parityTrace 0 = false ∧ parityTrace 1 = true ∧ parityTrace 2 = false := by
  decide

theorem persistent_values :
    persistentTrace 0 = false ∧ persistentTrace 1 = true ∧ persistentTrace 2 = true := by
  decide

theorem parity_loses_nonempty :
    parityTrace 0 = parityTrace 2 ∧ nonempty 0 ≠ nonempty 2 := by
  decide

theorem persistent_recovers_nonempty :
    ∀ n, persistentTrace n = nonempty n := by
  intro n
  induction n with
  | zero => rfl
  | succ n ih => simp [persistentTrace, nonempty]

/- The first line is the exact obstruction. The second line identifies the
   additional operation needed for persistence. -/
theorem otherness_trace_is_not_persistent :
    parityTrace 2 = nonempty 0 ∧ parityTrace 1 ≠ parityTrace 2 := by
  decide

#print axioms two_othernesses_cancel
#print axioms parity_loses_nonempty
#print axioms persistent_recovers_nonempty
end Occurrence
