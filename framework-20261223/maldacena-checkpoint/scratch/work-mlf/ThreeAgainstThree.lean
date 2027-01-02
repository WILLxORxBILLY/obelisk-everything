import Mathlib.Tactic
/-- Two sides, each kind with three facts, and each kind meets each kind of the other side and none of its own: three on each side. -/
theorem three_against_three {A B : Type*} [Fintype A] [Fintype B] [DecidableEq A] [DecidableEq B] [Nonempty A] [Nonempty B]
    (adjAB : A → B → Prop) [∀ a b, Decidable (adjAB a b)] (each : ∀ a b, adjAB a b)
    (threeA : ∀ a, (Finset.univ.filter (adjAB a)).card = 3) (threeB : ∀ b, (Finset.univ.filter (fun a => adjAB a b)).card = 3) :
    Fintype.card A = 3 ∧ Fintype.card B = 3 := by
  obtain ⟨a⟩ := ‹Nonempty A›; obtain ⟨b⟩ := ‹Nonempty B›
  have hA := threeA a; have hB := threeB b
  rw [Finset.filter_true_of_mem (fun b' _ => each a b'), Finset.card_univ] at hA
  rw [Finset.filter_true_of_mem (fun a' _ => each a' b), Finset.card_univ] at hB
  exact ⟨hB, hA⟩
#print axioms three_against_three
