import Birth
set_option autoImplicit false
namespace Presence
open Birth
variable {X : Type} {R : X → X → X → Prop} {S : X → Prop}

-- A family that requires an earlier member to produce any member.
theorem seed (h : Builds R S) (C : X → Prop)
    (trap : ∀ a b c, R a b c → C c → C a ∨ C b)
    (x : X) (cx : C x) : ∃ y, S y ∧ C y := by
  apply Classical.byContradiction
  intro no
  apply blocks h
  refine ⟨fun z => ¬ C z,fun y sy cy => no ⟨y,sy,cy⟩,?_,x,fun n => n cx⟩
  intro a b c r na nb cc
  exact (trap a b c r cc).elim na nb

-- A supported bit in the final expression had a supplied antecedent.
theorem support (h : Builds R S) (p : X → Bool)
    (add : ∀ a b c, R a b c → p c = (p a ^^ p b))
    (x : X) (onX : p x = true) : ∃ y, S y ∧ p y = true := by
  apply seed h (fun z => p z = true) _ x onX
  intro a b c r e
  rw [add _ _ _ r] at e
  cases ha : p a
  · exact Or.inr (by simpa [ha] using e)
  · exact Or.inl rfl

-- Agreement on the supplied comparisons ensures agreement on every
-- derived comparison, even for probes outside the original supply.
theorem recover (h : Builds R S) (p q : X → Bool)
    (ap : ∀ a b c, R a b c → p c = (p a ^^ p b))
    (aq : ∀ a b c, R a b c → q c = (q a ^^ q b))
    (same : ∀ x, S x → p x = q x) : ∀ x, p x=q x := by
  induction h with
  | done _ all => exact fun x => same x (all x)
  | add S a b c r ha hb _ _ ih =>
    apply ih
    rintro z (old|rfl)
    · exact same z old
    rw [ap _ _ _ r,aq _ _ _ r,same a ha,same b hb]

#print axioms support
#print axioms seed
#print axioms recover
end Presence
