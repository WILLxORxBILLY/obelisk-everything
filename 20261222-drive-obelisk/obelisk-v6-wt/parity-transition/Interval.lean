import Std

/-!
The discrete conclusion of the switching argument, conditional on the stated
parity characterization. A can take values in any type, including sets of tied
records. The analytic hypotheses giving the characterization are separate.
-/

namespace ParityTransition

variable {α : Type _} {A : Nat → α} {O : α} {N Q : Nat}

def Change (A : Nat → α) (q : Nat) : Prop := 3 ≤ q ∧ A q ≠ A (q+1)

def Pattern (A : Nat → α) (O : α) (N Q : Nat) : Prop :=
  3 ≤ Q ∧ Q % 2 ≠ N % 2 ∧
  ∀ q, 3 ≤ q → (A q ≠ O ↔ q % 2 ≠ N % 2 ∧ q ≤ Q)

theorem no_skip (h : Pattern A O N Q) (q : Nat) (lo : 3 ≤ q) :
    A q ≠ A (q+1) ↔ q ≤ Q := by
  obtain ⟨_, hp, ha⟩ := h
  have u := ha q lo
  have v := ha (q+1) (by omega)
  by_cases a : A q = O
  · have au : ¬(q % 2 ≠ N % 2 ∧ q ≤ Q) := fun t => u.mpr t a
    rw [a, ne_comm, v]
    omega
  · have au := u.mp a
    have b : A (q+1) = O := by
      apply Classical.byContradiction
      intro e
      have av := v.mp e
      omega
    rw [b]
    exact iff_of_true a au.2

/-- A duplicate-free enumeration of exactly the changing indices.
Its length is the cardinality of the entire change set. -/
theorem change_count (h : Pattern A O N Q) :
    ∃ xs : List Nat, xs.Nodup ∧ (∀ q, q ∈ xs ↔ Change A q) ∧ xs.length = Q - 2 := by
  refine ⟨List.range' 3 (Q - 2), List.nodup_range', ?_, List.length_range'⟩
  intro q
  rw [List.mem_range']
  simp only [Nat.one_mul]
  constructor
  · rintro ⟨i, hi, rfl⟩
    exact ⟨by omega, (no_skip h _ (by omega)).mpr (by omega)⟩
  · rintro ⟨lo, ch⟩
    have hi := (no_skip h q lo).mp ch
    exact ⟨q-3, by omega, by omega⟩

/-- For two same-parity sides the analytic bounds need only imply these
strict integer inequalities to force a step of zero or two. -/
theorem step_zero_or_two {Q' : Nat}
    (p : Q % 2 ≠ N % 2) (p' : Q' % 2 ≠ (N+2) % 2)
    (lo : Q < Q' + 2) (hi : Q' < Q + 4) :
    Q' = Q ∨ Q' = Q + 2 := by
  omega

#print axioms no_skip
#print axioms change_count
#print axioms step_zero_or_two

end ParityTransition
