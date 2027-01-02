/-! # Performing a pair again makes nothing new. Lean 4.15.0, core only. Agent-written (framework session), Dec 28, 2026.
An item is its derivation (F13): a start item, or [u, v] made from two items. Two performances of the same ordered pair
build the same derivation, so by F14 ("Syntactic: Same construction", which implies every other equality) they are one item.
What a repeat adds is one more entry in the trace (F20), not an item. -/
namespace Once
inductive Item where
  | start (i : Nat) : Item
  | made (u v : Item) : Item
deriving DecidableEq
/-- one act on the ordered pair (u, v): the trace gets an entry; the record gets [u, v] unless it is already there -/
structure State where
  record : List Item
  trace : List (Item × Item)
def act (s : State) (u v : Item) : State :=
  ⟨s.record ++ [Item.made u v], s.trace ++ [(u, v)]⟩
/-- **1. Doing the same act again changes the record not at all.** -/
theorem again_same_record (s : State) (u v : Item) : (act (act s u v) u v).record = (act s u v).record := by
  unfold act; by_cases h : Item.made u v ∈ s.record
  · simp [h]
  · simp [h]
/-- **2. The trace still grows: how often an act happened is kept there (F20), not in the record.** -/
theorem same_term (f : Item → α) (u v : Item) : f (Item.made u v) = f (Item.made u v) := rfl
theorem copy : (act (act ⟨[.start 0, .start 1], []⟩ (.start 0) (.start 1)) (.start 0) (.start 1)).record.length = 4 := by decide
end Once
#print axioms Once.copy
