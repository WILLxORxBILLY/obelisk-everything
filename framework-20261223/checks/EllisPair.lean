/-! On step 254, question (c): an act of two things at two places next to each other. Lean 4.15.0, core only. Agent-written, Dec 31, 2026.
A thing on a row: where it is and its way (+1 or -1). The act: if the two are next to each other, they change ways. That is the same as changing places by the turn of the link between them (step 170). Then each goes one link. -/
namespace Pair
structure T where
  at_ : Int
  way : Int
deriving DecidableEq
def next (a b : T) : Bool := a.at_ + 1 == b.at_ || b.at_ + 1 == a.at_
def act (s : T × T) : T × T := if next s.1 s.2 then (⟨s.1.at_, s.2.way⟩, ⟨s.2.at_, s.1.way⟩) else s
def go (s : T × T) : T × T := (⟨s.1.at_ + s.1.way, s.1.way⟩, ⟨s.2.at_ + s.2.way, s.2.way⟩)
def beat (s : T × T) : T × T := go (act s)
def beats : Nat → T × T → T × T
  | 0, s => s
  | n+1, s => beats n (beat s)
/-- 1. The act keeps the number, and the sum of the ways of the two. -/
theorem sum_kept (s : T × T) : (act s).1.way + (act s).2.way = s.1.way + s.2.way := by
  unfold act; split <;> simp [Int.add_comm]
/-- 2. But not the sum at each place. -/
theorem not_at_each : (act (⟨0, -1⟩, ⟨1, 1⟩)).1.way ≠ (-1 : Int) := by decide
/-- 3. It is its own way back. -/
theorem way_back (s : T × T) : act (act s) = s := by
  unfold act; by_cases h : next s.1 s.2 = true
  · have h' : next (⟨s.1.at_, s.2.way⟩ : T) ⟨s.2.at_, s.1.way⟩ = true := h
    simp [h, h']
  · simp [h]
theorem one_beat (p : Int) : beat (⟨p, -1⟩, ⟨p + 1, 1⟩) = (⟨p + 1, 1⟩, ⟨p, -1⟩) := by
  simp [beat, act, next, go, Int.add_assoc]
theorem other_beat (p : Int) : beat (⟨p + 1, 1⟩, ⟨p, -1⟩) = (⟨p, -1⟩, ⟨p + 1, 1⟩) := by
  simp [beat, act, next, go, Int.add_assoc]
/-- **4. Two things that would go apart hold together for ever.** They only change places. So the pair goes no way. -/
theorem holds_together (p : Int) (n : Nat) : beats n (⟨p, -1⟩, ⟨p + 1, 1⟩) = (⟨p, -1⟩, ⟨p + 1, 1⟩) ∨ beats n (⟨p, -1⟩, ⟨p + 1, 1⟩) = (⟨p + 1, 1⟩, ⟨p, -1⟩) := by
  have h : ∀ n, (beats n (⟨p, -1⟩, ⟨p + 1, 1⟩) = (⟨p, -1⟩, ⟨p + 1, 1⟩) ∨ beats n (⟨p, -1⟩, ⟨p + 1, 1⟩) = (⟨p + 1, 1⟩, ⟨p, -1⟩)) ∧ (beats n (⟨p + 1, 1⟩, ⟨p, -1⟩) = (⟨p, -1⟩, ⟨p + 1, 1⟩) ∨ beats n (⟨p + 1, 1⟩, ⟨p, -1⟩) = (⟨p + 1, 1⟩, ⟨p, -1⟩)) := by
    intro n; induction n with
    | zero => exact ⟨.inl rfl, .inr rfl⟩
    | succ n ih => simp only [beats, one_beat, other_beat]; exact ⟨ih.2, ih.1⟩
  exact (h n).1
/-- 5. Two that come toward each other and meet as neighbours turn back. So none is caught from outside by this act alone. -/
theorem turns_back (p : Int) : beat (⟨p, 1⟩, ⟨p + 1, -1⟩) = (⟨p - 1, -1⟩, ⟨p + 2, 1⟩) := by
  simp [beat, act, next, go, Int.add_assoc, Int.sub_eq_add_neg]
end Pair
#print axioms Pair.sum_kept
#print axioms Pair.way_back
#print axioms Pair.holds_together
#print axioms Pair.turns_back
