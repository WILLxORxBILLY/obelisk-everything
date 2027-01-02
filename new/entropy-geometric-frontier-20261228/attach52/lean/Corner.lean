import Mathlib.Tactic

/- Matched between the two complement sheets, equal buttons give equal actions.
The graph facts needed at h=1 are checked independently against the port masks. -/
namespace Corner52
open Function
def pair (x : ℕ) := x ^^^ 134
def chart (x : ℕ) : Prop := x = 138 ∨ x = 173
def reached (f : ℕ → ℕ) (x : ℕ) : Prop := ∃ n : ℕ, chart (f^[n] x)

theorem separate (f : ℕ → ℕ) (stable : ∀ x, chart x → f x = x)
    (blind : ∀ x, f (pair x) = pair (f x)) (x : ℕ)
    (hx : reached f x) (hy : reached f (pair x)) : False := by
  obtain ⟨i,hi⟩ := hx
  obtain ⟨j,hj⟩ := hy
  have wait : ∀ z, chart z → ∀ n : ℕ, f^[n] z = z := by
    intro z hz n
    induction n with
    | zero => rfl
    | succ k ih => rw [iterate_succ_apply', ih, stable z hz]
  have sync : ∀ n : ℕ, f^[n] (pair x) = pair (f^[n] x) := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih => rw [iterate_succ_apply', ih, blind, iterate_succ_apply']
  have bad : chart (pair (f^[i] x)) := by
    rw [← wait _ hi j, ← iterate_add_apply, ← sync, Nat.add_comm, iterate_add_apply, wait _ hj i]
    exact hj
  rcases hi with h | h <;> rw [h] at bad <;> revert bad <;> unfold chart pair <;> decide

theorem advances (f : ℕ → ℕ) (stable : ∀ x, chart x → f x = x)
    (x : ℕ) (hx : reached f x) : reached f (f x) ∧ (¬ chart x → f x ≠ x) := by
  obtain ⟨i,h⟩ := hx
  constructor
  · exact ⟨i, by rw [← iterate_succ_apply, iterate_succ_apply', stable _ h]; exact h⟩
  · intro hn eq
    have fix : ∀ n : ℕ, f^[n] x = x := by
      intro n
      induction n with
      | zero => rfl
      | succ k ih => rw [iterate_succ_apply', ih, eq]
    exact hn (fix i ▸ h)

theorem noBlind (f : ℕ → ℕ) (stable : ∀ x, chart x → f x = x)
    (blind : ∀ x, f (pair x) = pair (f x))
    (a : f 8 ∈ ([8,10,12,136] : List ℕ))
    (b : f 46 ∈ ([46,14,42] : List ℕ))
    (c : ∀ x, f x = 173 ∨ f x = 175 → x ∈ ([141,172,173,175] : List ℕ))
    (old : ∀ x, x ∈ ([8,11,46,138,140,173] : List ℕ) → reached f x)
    (goal : ∃ n : ℕ, f^[n] 8 = 173) : False := by
  have bad10 : ¬reached f 10 := fun ok => separate f stable blind 10 ok (old 140 (by decide))
  have bad12 : ¬reached f 12 := fun ok => separate f stable blind 12 ok (old 138 (by decide))
  have bad141 : ¬reached f 141 := fun ok => separate f stable blind 141 ok (old 11 (by decide))
  have need : reached f 136 := by
    obtain ⟨h,hb⟩ := advances f stable 8 (old 8 (by decide))
    simp only [List.mem_cons,List.not_mem_nil,or_false] at a
    rcases a with e|e|e|e <;> rw [e] at h
    · exact (hb (by unfold chart; decide) e).elim
    · exact (bad10 h).elim
    · exact (bad12 h).elim
    · exact h
  have need2 : reached f 172 := by
    by_contra forbid
    have stay : ∀ n : ℕ, reached f (f^[n] 8) ∧ f^[n] 8 ≠ 173 ∧ f^[n] 8 ≠ 175 := by
      intro n
      induction n with
      | zero => exact ⟨old 8 (by decide), by change 8 ≠ 173; decide, by change 8 ≠ 175; decide⟩
      | succ n ih =>
        rw [iterate_succ_apply']
        refine ⟨(advances f stable _ ih.1).1, ?_⟩
        apply not_or.mp
        intro bad
        have r := c _ bad
        simp only [List.mem_cons,List.not_mem_nil,or_false] at r
        rcases r with e|e|e|e
        · exact bad141 (e ▸ ih.1)
        · exact forbid (e ▸ ih.1)
        · exact ih.2.1 e
        · exact ih.2.2 e
    obtain ⟨n,hn⟩ := goal
    exact (stay n).2.1 hn
  obtain ⟨h,hb⟩ := advances f stable 46 (old 46 (by decide))
  simp only [List.mem_cons,List.not_mem_nil,or_false] at b
  rcases b with e|e|e <;> rw [e] at h
  · exact hb (by unfold chart; decide) e
  · exact separate f stable blind 14 h need
  · exact separate f stable blind 42 h need2

#print axioms separate
#print axioms advances
#print axioms noBlind
end Corner52
