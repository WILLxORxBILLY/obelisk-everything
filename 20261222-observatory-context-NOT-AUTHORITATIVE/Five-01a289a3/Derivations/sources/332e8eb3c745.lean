import Third
import Bridge
namespace Bridge
theorem table : Third.Table B := ⟨geometry.2.1,geometry.1,geometry.2.2⟩
theorem edges : Third.closed B := fun x y e => ⟨third x y,completeEdges x y e⟩
theorem localActions : ∀ a, Third.active B a → Third.critical B a ∧ ∃ f, Third.live B a f :=
  (Third.actionCriterion table).mp edges
theorem localRecovery : ∀ a, Third.exposed B a ∧ Third.critical B a :=
  (Third.characterization table).mp edges
theorem noExtension (m : I → I → I) (s : ∀ x y z, m (m x y) z = m x (m y z))
    (t : ∀ x y, B x y = true → Third.sum B x y (m x y)) : False := by
  apply impossible m s
  intro x y e
  exact table.sep _ _ fun q => (t _ _ e q).trans (completeEdges x y e q).symm
end Bridge
#print axioms Bridge.localActions
#print axioms Bridge.localRecovery
#print axioms Bridge.noExtension
