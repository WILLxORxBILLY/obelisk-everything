import Std
namespace Discovery
variable {I : Type}
-- Each meaningful free-answer probe is a singleton indicator.
-- None denotes no gain. Some i denotes the new direction i.
def Reads (P : I → Prop) (s t : Option I) :=
  ∀ i, P i → (s = some i ↔ t = some i)
theorem exact_probes {Y : Type} (P : I → Prop) (target : Option I → Y) :
    (∀ s t, Reads P s t → target s = target t) ↔
    (∀ i, target (some i) ≠ target none → P i) := by
  constructor
  · intro h i ne
    apply Classical.byContradiction
    intro miss
    apply ne
    apply h
    intro j hj
    have diff : i ≠ j := fun e => miss (e.symm ▸ hj)
    simp [diff]
  · intro h s t eq
    by_cases k : s = t
    · rw [k]
    have aux : ∀ a b, a ≠ b → Reads P a b → target a = target none := by
      intro a b d r
      cases a with
      | none => rfl
      | some i =>
        apply Classical.byContradiction
        intro wrong
        exact d ((r i (h i wrong)).mp rfl).symm
    exact (aux s t k eq).trans (aux t s (Ne.symm k) (fun i hi => (eq i hi).symm)).symm
end Discovery
#print axioms Discovery.exact_probes
