import Obelisk
#print axioms Obelisk.recovery_iff_constant_on_fibres
open ObeliskSearch
theorem retainedFuture {I : Type} (s t : I → Prop) :
    SameFuture (fun i x : I => x = i) s t ↔ ∀ i, s i ↔ t i := by
  have h : Irredundant (fun i x : I => x = i) := by
    intro i j ne
    exact ⟨j,rfl,Ne.symm ne⟩
  simpa [Hit] using memory_iff h s t

theorem appendCriterion {X A B Y : Type} (old : X → A) (patch : X → B) (target : X → Y) :
    (∃ d : {w // ∃ x, (old x,patch x) = w} → Y,
      ∀ x, d ⟨(old x,patch x),x,rfl⟩ = target x) ↔
    ∀ x y, old x = old y → patch x = patch y → target x = target y := by
  rw [Obelisk.recovery_iff_constant_on_fibres (fun x => (old x,patch x)) target]
  exact ⟨fun h x y p q => h x y (Prod.ext p q),
    fun h x y e => h x y (congrArg Prod.fst e) (congrArg Prod.snd e)⟩

theorem mustSeparate {X A B Y : Type} (old : X → A) (patch : X → B)
    (d : A × B → Y) (x y : X) (p : old x = old y)
    (q : d (old x, patch x) ≠ d (old y, patch y)) : patch x ≠ patch y := by
  intro h
  exact q (congrArg d (Prod.ext p h))

theorem prefixUnchanged {A B : Type} (a : A) (b : B) : (a,b).1 = a := rfl
#print axioms retainedFuture
#print axioms appendCriterion
#print axioms mustSeparate
#print axioms prefixUnchanged
