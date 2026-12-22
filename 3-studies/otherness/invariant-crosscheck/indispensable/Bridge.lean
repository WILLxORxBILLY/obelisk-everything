import Tree
import Closure
open Return
namespace Bridge
theorem canLose {p t : Tree.Point} (e : Tree.D p t) :
    ∃ G, inhabitedTriple Tree.D G ∧ inhabitedTriple G Tree.D ∧ ¬ G t p := by
  apply Classical.byContradiction
  intro no
  apply (Tree.dispensable p).2
  exact (exactNonempty Tree.D e).mp fun G h k =>
    Classical.byContradiction fun n => no ⟨G,h,k,n⟩

-- With disagreement closure, the return must include an identical profile.
theorem profileReturns {I : Type} (B : I → I → Bool)
    (s : ∀ x y, B x y = B y x) (d : ∀ x, B x x = false) (c : Outside.Closed B)
    (G : I → I → Prop) (h : returnsRow (Closure.edge B) G)
    {x y : I} (e : B x y = true) :
    ∃ a, B x = B a ∧ ∀ t, B x t = true → G t a := by
  obtain ⟨⟨a,k⟩,q⟩ := Closure.everyMember B s d c e (h x)
  exact ⟨a,q a k,k⟩
end Bridge
#print axioms Bridge.canLose
#print axioms Bridge.profileReturns
