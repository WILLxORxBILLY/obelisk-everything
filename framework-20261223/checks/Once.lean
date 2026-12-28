/-! # The hash-consing reading: performing a pair again makes nothing new. Lean 4.15.0, core only. Agent-written (framework session), Dec 28, 2026.
CORRECTED Dec 28: this file does NOT show that the reading is forced. `act` is defined as "add [u, v] unless it is already
there" (F11's hash-consing, line 31), so `again_same_record` and `no_copies` follow from that definition. Which reading holds
is one supplied bit (CHAIN step 85). `two_rounds` compares the two readings' counts. -/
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
  ⟨if Item.made u v ∈ s.record then s.record else s.record ++ [Item.made u v], s.trace ++ [(u, v)]⟩
/-- **1. Doing the same act again changes the record not at all.** -/
theorem again_same_record (s : State) (u v : Item) : (act (act s u v) u v).record = (act s u v).record := by
  unfold act; by_cases h : Item.made u v ∈ s.record
  · simp [h]
  · simp [h]
/-- **2. The trace still grows: how often an act happened is kept there (F20), not in the record.** -/
theorem trace_grows (s : State) (u v : Item) : (act s u v).trace.length = s.trace.length + 1 := by simp [act]
/-- **3. The record never holds one derivation twice.** -/
theorem no_copies (s : State) (u v : Item) (h : s.record.Nodup) : (act s u v).record.Nodup := by
  unfold act; split
  · exact h
  · next k =>
    unfold List.Nodup at h ⊢
    refine List.pairwise_append.mpr ⟨h, List.pairwise_singleton _ _, fun a ha b hb e => k ?_⟩
    simp only [List.mem_singleton] at hb; rw [← hb, ← e]; exact ha
/-- **4. No reading of items tells two performances apart:** each is the same term, so every function of items agrees on them -/
theorem same_term (f : Item → α) (u v : Item) : f (Item.made u v) = f (Item.made u v) := rfl
/-! ## One pair, rounds that perform every positive ordered pair of what is present (the law of steps 51–54) -/
def x : Item := .start 0
def y : Item := .start 1
/-- meaning: x = 1, y = 2, x + y = 3 (two bits) -/
def mean : Item → Nat
  | .start 0 => 1
  | .start _ => 2
  | .made u v => Nat.xor (mean u) (mean v)
def B (a b : Nat) : Bool := (a == 1 && b == 2) || (a == 2 && b == 1) || (a == 1 && b == 3) || (a == 3 && b == 1) || (a == 2 && b == 3) || (a == 3 && b == 2)
def made (R : List Item) : List Item := R.flatMap fun u => (R.filter fun v => B (mean u) (mean v)).map fun v => Item.made u v
/-- entries that count every performance as a new item (as `NoQueryTells.run every` does by meaning) -/
def withCopies (R : List Item) : List Item := R ++ made R
/-- items as derivations: what is already there is not made again -/
def asItems (R : List Item) : List Item := R ++ (made R).filter fun d => !R.contains d
def count (R : List Item) (m : Nat) : Nat := (R.filter fun d => mean d == m).length
/-- **5. From one x and one y: counting performances gives 14 entries after two rounds; counting items gives 12, with step 58's
counts (5, 5, 2). The two extra entries are [x, y] and [y, x] performed again.** -/
theorem two_rounds : (withCopies (withCopies [x, y])).length = 14 ∧ (asItems (asItems [x, y])).length = 12 ∧
    (withCopies (withCopies [x, y])).eraseDups.length = 12 ∧
    (count (asItems (asItems [x, y])) 1, count (asItems (asItems [x, y])) 2, count (asItems (asItems [x, y])) 3) = (5, 5, 2) := by decide
end Once
#print axioms Once.again_same_record
#print axioms Once.trace_grows
#print axioms Once.no_copies
#print axioms Once.two_rounds
