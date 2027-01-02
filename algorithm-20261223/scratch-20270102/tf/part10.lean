
/-! ## 53. Bilinearity is forced by compositionality. If the comparison of a fused profile s ⊕ t with u is some fixed
    function f of the two parts' comparisons, and the empty profile is silent, then f is XOR wherever it is used: the
    comparison is additive in each argument. -/
namespace BilinearForced
theorem bilinear_forced {P : Type} (add : P → P → P) (zero : P) (add_comm : ∀ s t, add s t = add t s)
    (add_zero : ∀ s, add s zero = s) (add_self : ∀ s, add s s = zero) (B : P → P → Bool)
    (B_zero : ∀ u, B zero u = false) (f : Bool → Bool → Bool) (hf : ∀ s t u, B (add s t) u = f (B s u) (B t u)) :
    ∀ s t u, B (add s t) u = xor (B s u) (B t u) := by
  intro s t u
  rw [hf]
  have r0 : ∀ v, f (B v u) false = B v u := fun v => by rw [← B_zero u, ← hf, add_zero]
  cases hs : B s u <;> cases ht : B t u
  · have := r0 s; rw [hs] at this; exact this
  · have := hf zero t u; rw [add_comm, add_zero, B_zero, ht] at this; exact this.symm
  · have := r0 s; rw [hs] at this; exact this
  · have := hf s s u; rw [add_self, B_zero, hs] at this; exact this.symm
/-- The premise is used. On two bits with componentwise XOR, the reading "s is not zero" is silent on 0 but is not
    additive: 1 ⊕ 2 reads 1 while 1 and 2 each read 1. It is not compositional either, since 1 ⊕ 1 reads 0. -/
theorem compositional_needed : ¬ ∀ s t : Fin 4, decide (Nat.xor s.val t.val ≠ 0) = xor (decide (s.val ≠ 0)) (decide (t.val ≠ 0)) := by
  intro h; have := h 1 2; revert this; decide
end BilinearForced
