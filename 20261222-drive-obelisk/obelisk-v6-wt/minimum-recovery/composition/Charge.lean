import FourRules
import Contexts
import Cycles

/-! Translate the unlabelled matching theorem into the earlier signed cycles.
Only this separate corollary uses the chosen cycle presentation. -/
namespace StaticComposition
open ObeliskV6.Cocycles.Z2xZ2

theorem charge_of_square (a : Forcing.Signed) (x : Rule) :
    report x (Cycles.cycle a (Cycles.cycle a x)) = a.2 := by
  rw [Cycles.square]
  change report x (report x a.2) = a.2
  have h := erase_common x zero a.2
  have ex : report x zero = x := by
    rcases x with ⟨_|_,_|_⟩ <;> rfl
  rw [ex,origin] at h
  exact h

end StaticComposition
#print axioms StaticComposition.charge_of_square
