import EighthCorrection

namespace Orbit

/-- A partial one-to-one correspondence between equipotent finite sets extends
to a bijection. No labels are required for the two complements. -/
theorem enlarge {V W : Type} [Fintype V] [Fintype W] (size : Fintype.card V = Fintype.card W)
    (R : V → W → Prop) (left : ∀ x y z, R x z → R y z → x = y)
    (right : ∀ x y z, R x y → R x z → y = z) :
    ∃ F : V ≃ W, ∀ x y, R x y → F x = y := by
  classical
  let P (x : V) := ∃ y, R x y
  let Q (y : W) := ∃ x, R x y
  choose f hf using (show ∀ x : {x // P x}, ∃ y, R x.val y from fun x => x.property)
  choose g hg using (show ∀ y : {y // Q y}, ∃ x, R x y.val from fun y => y.property)
  let e : {x // P x} ≃ {y // Q y} :=
    { toFun := fun x => ⟨f x, x.val, hf x⟩
      invFun := fun y => ⟨g y, y.val, hg y⟩
      left_inv := fun x => Subtype.ext (left _ _ _ (hg ⟨f x,x.val,hf x⟩) (hf x))
      right_inv := fun y => Subtype.ext (right _ _ _ (hf ⟨g y,y.val,hg y⟩) (hg y)) }
  have h : Fintype.card {x // ¬P x} = Fintype.card {y // ¬Q y} := by
    rw [Fintype.card_subtype_compl, Fintype.card_subtype_compl, size, Fintype.card_congr e]
  let d := Equiv.sumCongr e (Fintype.equivOfCardEq h)
  refine ⟨(Equiv.sumCompl P).symm.trans (d.trans (Equiv.sumCompl Q)), ?_⟩
  intro x y xy
  let a : {x // P x} := ⟨x,y,xy⟩
  change (Equiv.sumCompl Q) (d ((Equiv.sumCompl P).symm ((Equiv.sumCompl P) (Sum.inl a)))) = y
  rw [Equiv.symm_apply_apply]
  exact right _ _ _ (hf a) xy

end Orbit
#print axioms Orbit.enlarge
