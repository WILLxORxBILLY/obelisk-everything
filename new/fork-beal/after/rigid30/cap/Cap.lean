import Std

namespace Cap30

-- The two residual signs agree with their respective quadratic values.
theorem residual {X Y : Type} (p f : X → Bool) (q g : Y → Bool)
    (x₀ x₁ : X) (y₀ y₁ : Y) (p₀ : p x₀ = false) (q₀ : q y₀ = false)
    (f₀ : f x₀ = false) (g₀ : g y₀ = false)
    (f₁ : f x₁ = true) (g₁ : g y₁ = true)
    (collision : ∀ x y, p x = q y → f x = g y) :
    (∀ x, f x = p x) ∧ (∀ y, g y = q y) := by
  have pp : p x₁ = true := by
    cases e : p x₁
    · have z := collision x₁ y₀ (e.trans q₀.symm)
      simp [f₁,g₀] at z
    · rfl
  have qq : q y₁ = true := by
    cases e : q y₁
    · have z := collision x₀ y₁ (p₀.trans e.symm)
      simp [f₀,g₁] at z
    · rfl
  constructor
  · intro x
    cases e : p x
    · exact (collision x y₀ (e.trans q₀.symm)).trans g₀
    · exact (collision x y₁ (e.trans qq.symm)).trans g₁
  · intro y
    cases e : q y
    · exact (collision x₀ y (p₀.trans e.symm)).symm.trans f₀
    · exact (collision x₁ y (pp.trans e.symm)).symm.trans f₁

-- Translate the score by two choices at one site when the free factor changes.
theorem toggle (b p q h : Bool) :
    ((b && !(h ^^ p)) ^^ ((!b) && !(h ^^ q))) =
    (true ^^ h ^^ q ^^ (b && (p ^^ q))) := by
  cases b <;> cases p <;> cases q <;> cases h <;> rfl

-- The three-site pivot obstruction, assuming the stated orthogonal planes.
theorem triple (a b c : Bool) (hc : c = (a ^^ b ^^ true)) :
    (a ^^ b ^^ true ^^ c) = false ∧ (a ^^ b ^^ c) = true := by
  subst c
  cases a <;> cases b <;> decide

-- A coset fully covered by coefficients equal to one refutes a toggling factor.
theorem noPair (a b p q : Bool)
    (x : (a && p) = true) (y : (b && q) = true)
    (t : a ≠ b) : False := by
  simp at x y
  exact t (x.1.trans y.1.symm)
end Cap30

#print axioms Cap30.residual
#print axioms Cap30.toggle
#print axioms Cap30.triple
#print axioms Cap30.noPair
