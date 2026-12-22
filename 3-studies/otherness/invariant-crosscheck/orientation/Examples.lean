import Orientation
open SelfBearing Orientation
namespace Models

def five (two : Bool) (i j : Fin 5) :=
  decide (i ≠ j ∧ ((i < 4 ∧ j < 4) ∨ i = 0 ∨ j = 0 ∨
    (two = true ∧ (i = 1 ∨ j = 1))))

theorem linked {I : Type} {B : I → I → Bool} (z : I)
    (h : ∀ i, i ≠ z → B i z = true) : Connected B := by
  intro f g x y
  have e (t : I) : f t = f z := by
    by_cases m : t = z
    · rw [m]
    · exact g t z (h t m)
  exact (e x).trans (e y).symm

theorem leaf : ¬ Rec (dataOf (five false)) (goalOf (five false)) := by
  rw [obstruction _ (linked 0 (by decide))]
  intro h
  exact h ⟨0,1,2,3,rfl,rfl,by unfold OddFour; decide⟩

theorem triangle : Rec (dataOf (five true)) (goalOf (five true)) := by
  exact single _ (linked 0 (by decide)) (by decide) (u := 0) (v := 1) (w := 4)
    (by unfold Bearer.Bears; decide)

def six (x y : Fin 6) := decide (x ≠ y)
set_option maxHeartbeats 3000000
set_option maxRecDepth 8000
theorem sixGood : Rec (dataOf six) (goalOf six) := by
  rw [obstruction _ (linked 0 (by decide))]
  unfold OddFour
  decide

theorem noTriangle : ∀ x y z, ¬ Bearer.Bears six x y z := by
  unfold Bearer.Bears
  decide
end Models
#print axioms Models.leaf
#print axioms Models.triangle
#print axioms Models.sixGood
#print axioms Models.noTriangle
