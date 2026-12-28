import Obelisk
#print axioms Obelisk.recovery_iff_constant_on_fibres
open ObeliskSearch
theorem retainAnswers {P : Type} (a b : P → Prop) :
    SameFuture (fun i p : P => p = i) a b ↔ ∀ i, a i ↔ b i := by
  have h : Irredundant (fun i p : P => p = i) := by
    intro i j ne
    exact ⟨j,rfl,Ne.symm ne⟩
  simpa [Hit] using memory_iff h a b

theorem targetFamily {X I R : Type} (r : X → R) (p : I → X → Bool) :
    (∃ d : {y // ∃ x, r x = y} → (I → Bool), ∀ x, d ⟨r x,x,rfl⟩ = fun i => p i x) ↔
    ∀ x y, r x = r y → ∀ i, p i x = p i y := by
  rw [Obelisk.recovery_iff_constant_on_fibres r (fun x i => p i x)]
  exact ⟨fun h x y e i => congrFun (h x y e) i, fun h x y e => funext (h x y e)⟩

theorem composeNoSplit {I : Type} (a b : I → Bool) (f : (I → Bool) → Bool)
    (h : ∀ i, a i = b i) : f a = f b := congrArg f (funext h)
#print axioms retainAnswers
#print axioms targetFamily
#print axioms composeNoSplit
