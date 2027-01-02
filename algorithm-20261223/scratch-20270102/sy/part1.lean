
/-! ## 41. Symmetry is recovery (replay 30), on any domain: a target Q can be read from a record R exactly when every
    permutation of the cases that keeps R also keeps Q. -/
section SymmetryRecovery
theorem symmetry_is_recovery {X Y Z : Type} [DecidableEq X] (R : X → Y) (Q : X → Z) :
    (∀ x y, R x = R y → Q x = Q y) ↔
    (∀ σ : X → X, (∀ x, ∃ y, σ y = x) → (∀ x y, σ x = σ y → x = y) → (∀ x, R (σ x) = R x) → ∀ x, Q (σ x) = Q x) := by
  constructor
  · intro h σ _ _ hR x; exact h _ _ (hR x)
  · intro h x y e
    let σ := fun z : X => if z = x then y else if z = y then x else z
    have onto : ∀ z, ∃ w, σ w = z := fun z => by
      by_cases hx : z = x
      · exact ⟨y, by simp only [σ]; by_cases hyx : y = x <;> simp [hyx, hx]⟩
      · by_cases hy : z = y
        · exact ⟨x, by simp [σ, hy]⟩
        · exact ⟨z, by simp [σ, hx, hy]⟩
    have inj : ∀ a b, σ a = σ b → a = b := fun a b hab => by
      simp only [σ] at hab
      by_cases h1 : a = x <;> by_cases h2 : a = y <;> by_cases h3 : b = x <;> by_cases h4 : b = y <;> simp_all
    have keep : ∀ z, R (σ z) = R z := fun z => by
      simp only [σ]
      by_cases h1 : z = x
      · subst h1; simp [e]
      · by_cases h2 : z = y
        · subst h2; simp [h1, e]
        · simp [h1, h2]
    have := h σ onto inj keep x
    simp only [σ, if_pos rfl] at this
    exact this.symm
end SymmetryRecovery
