import Self
import Rook
open SelfBearing Rook
set_option maxRecDepth 12000
set_option maxHeartbeats 6000000
theorem gridOverlap : ∀ x y a b : Point, R x y = true → R a b = true →
    ∃ t, mark R x y t = true ∧ mark R a b t = true := by decide

theorem gridRecovery : Rec (dataOf R) (goalOf R) ∧
    ∀ x y, R x y = true → ∀ z, ¬ Bearer.Bears R x y z := by
  refine ⟨(criterion R grid.2.1 grid.1).mpr ?_,fun x y p => (grid.2.2.2.1 x y p).2.2⟩
  intro i j _
  exact gridOverlap _ _ _ _ i.property j.property
#print axioms gridRecovery
