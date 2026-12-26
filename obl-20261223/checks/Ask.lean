/- Agent-written, 2026-12-26. What a question shows of the rule, for any number of outputs.
A rule gives an answer at each place. The asker has seen some places. A question is free for it when another rule that
agrees on all it has seen gives another answer. To ask says "this is free for me" (a question is a step only when it is
not forced). So a question shows nothing of the rule, whatever was seen, when being free never hangs on the rule. -/
import Init
set_option autoImplicit false
namespace Ask
variable {n : Nat}
abbrev Rule (n : Nat) := Fin n → Bool
def Agree (seen : Fin n → Bool) (r s : Rule n) : Prop := ∀ i, seen i = true → r i = s i
def Free (seen : Fin n → Bool) (q : Rule n → Bool) (r : Rule n) : Prop := ∃ s, Agree seen r s ∧ q s ≠ q r
/-- Being free hangs only on what was seen, not on what it was -/
def Blind (q : Rule n → Bool) : Prop := ∀ seen r s, Free seen q r ↔ Free seen q s
def turn (r : Rule n) (i : Fin n) : Rule n := fun j => if j = i then !(r j) else r j
/-- Each place either always turns the answer or never does. This is what `other` alone can make -/
def OtherOnly (q : Rule n → Bool) : Prop := ∀ i, (∀ r, q (turn r i) = !(q r)) ∨ (∀ r, q (turn r i) = q r)

theorem turn_turn (r : Rule n) (i : Fin n) : turn (turn r i) i = r := by
  funext j; by_cases h : j = i <;> simp [turn, h]

/-- All but one place seen: free exactly when turning that place turns the answer -/
theorem free_one (q : Rule n → Bool) (i : Fin n) (r : Rule n) :
    Free (fun j => decide (j ≠ i)) q r ↔ q (turn r i) ≠ q r := by
  constructor
  · rintro ⟨s, a, d⟩
    have e : s = r ∨ s = turn r i := by
      by_cases h : s i = r i
      · left; funext j; by_cases k : j = i
        · rw [k]; exact h
        · exact (a j (by simp [k])).symm
      · right; funext j; by_cases k : j = i
        · subst k; simp only [turn, ite_true]; revert h; cases s j <;> cases r j <;> simp
        · simp only [turn, ite_eq_right k]; exact (a j (by simp [k])).symm
    rcases e with e | e
    · exact absurd (by rw [e]) d
    · rw [← e]; exact d
  · intro d
    exact ⟨turn r i, fun j h => by have : j ≠ i := by simpa using h
                                   simp [turn, this], d⟩

theorem blind_other (q : Rule n → Bool) (h : Blind q) : OtherOnly q := by
  intro i
  by_cases e : ∃ r, q (turn r i) ≠ q r
  · obtain ⟨r, d⟩ := e
    left; intro s
    have := (free_one q i s).mp ((h _ r s).mp ((free_one q i r).mpr d))
    revert this; cases q (turn s i) <;> cases q s <;> simp
  · right; intro s
    exact Classical.byContradiction fun d => e ⟨s, d⟩

def turns (r : Rule n) : List (Fin n) → Rule n
  | [] => r
  | i :: l => turn (turns r l) i
/-- Under `OtherOnly`, a set of turns acts on the answer in the same way at every rule -/
theorem same_turns (q : Rule n → Bool) (h : OtherOnly q) (l : List (Fin n)) (r s : Rule n) :
    (q (turns r l) = q r ↔ q (turns s l) = q s) := by
  induction l with
  | nil => simp [turns]
  | cons i l ih =>
    rcases h i with f | f
    · simp only [turns, f]
      revert ih
      cases q (turns r l) <;> cases q r <;> cases q (turns s l) <;> cases q s <;> simp
    · simp only [turns, f]; exact ih
theorem turns_at (r : Rule n) (l : List (Fin n)) (nd : l.Nodup) (j : Fin n) :
    turns r l j = if j ∈ l then !(r j) else r j := by
  induction l with
  | nil => simp [turns]
  | cons i l ih =>
    have ih := ih (List.nodup_cons.mp nd).2
    have ni := (List.nodup_cons.mp nd).1
    by_cases k : j = i
    · subst k; simp [turns, turn, ih, ni]
    · simp [turns, turn, k, ih]
/-- From one rule to any other is a set of turns, at the places where they differ -/
theorem reach (r s : Rule n) : turns r ((List.finRange n).filter fun i => r i != s i) = s := by
  funext j
  rw [turns_at _ _ ((List.nodup_finRange n).filter _)]
  by_cases h : r j = s j
  · simp [h]
  · have : (r j != s j) = true := by simp [h]
    simp only [List.mem_filter, List.mem_finRange, this, and_self, ite_true]
    revert h; cases r j <;> cases s j <;> simp

theorem other_blind (q : Rule n → Bool) (h : OtherOnly q) : Blind q := by
  have go : ∀ seen r s, Free seen q r → Free seen q s := by
    rintro seen r s ⟨t, a, d⟩
    let l := (List.finRange n).filter fun i => r i != t i
    have hl : turns r l = t := reach r t
    refine ⟨turns s l, ?_, ?_⟩
    · intro i hi
      rw [turns_at _ _ ((List.nodup_finRange n).filter _)]
      simp [a i hi]
    · intro e
      exact d (by rw [← hl]; exact (same_turns q h l r s).mpr e)
  exact fun seen r s => ⟨go seen r s, go seen s r⟩

/-- A question shows nothing of the rule, whatever the asker has seen, exactly when `other` alone can make it -/
theorem blind_iff (q : Rule n → Bool) : Blind q ↔ OtherOnly q := ⟨blind_other q, other_blind q⟩

/-- Nothing free is ever asked by one who has seen it all, and any question that is free for someone is not free for
that one. So no question that is a step is silent about the asker -/
theorem always_shows (q : Rule n → Bool) (r : Rule n) : ¬ Free (fun _ => true) q r := by
  rintro ⟨s, a, d⟩
  exact d (by rw [show s = r from funext fun i => (a i rfl).symm])
end Ask
#print axioms Ask.free_one
#print axioms Ask.blind_other
#print axioms Ask.other_blind
#print axioms Ask.blind_iff
#print axioms Ask.always_shows
