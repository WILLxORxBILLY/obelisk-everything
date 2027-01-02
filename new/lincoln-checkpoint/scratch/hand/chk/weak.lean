import Tie
-- how weak the old statement is: a third start thing is enough
example (k : Nat) : ∃ x : Finite.Item, Finite.Allowed Tie.mean2 Tie.B2 x ∧ ∀ H, Finite.Reach k H → x ∉ H := by
  refine ⟨.start 2, trivial, fun H r => ?_⟩
  induction r with
  | none => simp
  | pick i _ hi _ ih => intro h; rcases List.mem_cons.mp h with e | h; cases e; omega; exact ih h
  | act H' u v _ _ _ sub _ ih => intro h; rcases List.mem_cons.mp h with e | h; cases e; exact ih (sub _ h)
  | drop H' _ sub _ ih => exact fun h => ih (sub _ h)
