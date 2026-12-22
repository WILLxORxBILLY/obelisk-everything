import Obelisk
#print axioms Obelisk.recovery_iff_constant_on_fibres
open ObeliskSearch
theorem singletonFuture {P : Type} (s t : P → Prop) :
    SameFuture (fun i p : P => p = i) s t ↔ ∀ i, s i ↔ t i := by
  have h : Irredundant (fun i p : P => p = i) := by
    intro i j ne
    exact ⟨j, rfl, Ne.symm ne⟩
  simpa [Hit] using memory_iff h s t

theorem uniqueSide {X R T S : Type} (r : X → R) (t : X → T) (s : X → S)
    (d : R → S → T) (ok : ∀ x, d (r x) (s x) = t x)
    (x y : X) (same : r x = r y) (diff : t x ≠ t y) : s x ≠ s y := by
  intro eq
  apply diff
  rw [← ok x, ← ok y, same, eq]

theorem splitCounts (a b : Nat) : (a, a + b - a) = (a,b) := by simp
#print axioms singletonFuture
#print axioms uniqueSide
#print axioms splitCounts

-- A repair must inject each witnessed list of distinct answers into its alphabet.
theorem fibreInjection {X R T S I : Type} (r : X → R) (t : X → T) (s : X → S)
    (d : R → S → T) (ok : ∀ x, d (r x) (s x) = t x)
    (w : I → X) (same : ∀ i j, r (w i) = r (w j))
    (distinct : ∀ i j, t (w i) = t (w j) → i = j) :
    ∀ i j, s (w i) = s (w j) → i = j := by
  intro i j eq
  apply distinct
  rw [← ok (w i), ← ok (w j), same i j, eq]
#print axioms fibreInjection
