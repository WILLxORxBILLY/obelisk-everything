namespace TurnGraph
/-- The directed turn i → j on a comparison graph: the recipient j's row and column become G(j,k) ⊕ G(i,k). -/
def turn (G : Nat → Nat → Bool) (i j : Nat) (a b : Nat) : Bool :=
  if a = j ∧ b ≠ j then G a b ^^ G i b else if b = j ∧ a ≠ j then G a b ^^ G a i else G a b
/-- **The direction criterion** (Blueprint transcript G01166; `conversation/main.md`): on a symmetric graph with no
    loops, the two directions of a contact give the same graph exactly when neither end has another positive
    neighbour. -/
theorem turn_comm (G : Nat → Nat → Bool) (n i j : Nat) (hi : i < n) (hj : j < n) (hij : i ≠ j)
    (symm : ∀ a b, G a b = G b a) (irr : ∀ a, G a a = false) :
    (∀ a b, a < n → b < n → turn G i j a b = turn G j i a b) ↔
    (∀ k, k < n → k ≠ i → k ≠ j → G i k = false ∧ G j k = false) := by
  constructor
  · intro h k hk hki hkj
    have h1 := h j k hj hk
    have h2 := h i k hi hk
    simp only [turn, hki, hkj, Ne.symm hij, hij, ne_eq, not_false_eq_true, and_true, true_and, and_self, if_true,
      if_false, false_and] at h1 h2
    constructor
    · revert h1; cases G j k <;> cases G i k <;> simp
    · revert h2; cases G i k <;> cases G j k <;> simp
  · intro h a b ha hb
    unfold turn
    by_cases a1 : a = j <;> by_cases a2 : a = i <;> by_cases b1 : b = j <;> by_cases b2 : b = i <;>
      simp only [a1, a2, b1, b2, ne_eq, not_true_eq_false, not_false_eq_true, and_true, true_and, and_false,
        false_and, if_true, if_false] <;> subst_vars <;> simp_all
    all_goals first
      | (have := h b hb (by omega) (by omega); simp_all)
      | (have := h a ha (by omega) (by omega); simp_all)
      | skip
end TurnGraph
#print axioms TurnGraph.turn_comm
