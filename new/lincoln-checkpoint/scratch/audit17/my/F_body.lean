/-! ## 7. No mark, no hand, no mind: if every two others that are present act at once -/
/-- one round: what was there stays, and every two others there have acted -/
def allAt : Nat → Item → Prop | 0, w => w = Finite.X ∨ w = Finite.Y | n+1, w => allAt n w ∨ ∃ u v, allAt n u ∧ allAt n v ∧ B2 (mean2 u) (mean2 v) = true ∧ w = .made u v
theorem all_at_once : (∀ x, XY x → Allowed mean2 B2 x → ∃ n, allAt n x) ∧ ∀ n x, allAt n x → XY x ∧ Allowed mean2 B2 x := by
  have up : ∀ k n x, allAt n x → allAt (n+k) x := fun k n x h => by induction k with | zero => exact h | succ k ih => exact .inl ih
  constructor
  · intro x; induction x with
    | start i =>
      intro xy _; rcases (by have : i < 2 := xy; omega : i = 0 ∨ i = 1) with e | e <;> subst e
      · exact ⟨0, .inl rfl⟩
      · exact ⟨0, .inr rfl⟩
    | made u v iu iv =>
      intro xy a; obtain ⟨n, hu⟩ := iu xy.1 a.1; obtain ⟨m, hv⟩ := iv xy.2 a.2.1
      exact ⟨n+m+1, .inr ⟨u, v, up m n u hu, by rw [Nat.add_comm]; exact up n m v hv, a.2.2, rfl⟩⟩
  · intro n; induction n with
    | zero => intro x h; rcases h with e | e <;> subst e; exact ⟨(by decide : 0 < 2), trivial⟩; exact ⟨(by decide : 1 < 2), trivial⟩
    | succ n ih => intro x h; rcases h with h | ⟨u, v, hu, hv, o, e⟩; exact ih x h; subst e; exact ⟨⟨(ih u hu).1, (ih v hv).1⟩, (ih u hu).2, (ih v hv).2, o⟩
