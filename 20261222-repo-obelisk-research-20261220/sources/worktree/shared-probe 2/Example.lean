import Uniform
import Shift
import Schedule

/-! The same twelve off-diagonal histograms, from 5, 1 or 0 matches.
The third source uses only the right setting to change its last probe. -/
namespace SharedProbe.Charge
open ObeliskV6.Cocycles.Z2xZ2 ObeliskV6.Bridges.RefinementTable
set_option autoImplicit false

def selectedFive (y : G) : Table :=
  (zero, if y = zero then gX else y) :: block gX

theorem selected_zero (y : G) : matched (selectedFive y) = 0 := by
  revert y
  decide +kernel

theorem identical (x y : G) (h : x ≠ y) :
    disagrees exampleA x y = 2 ∧ disagrees exampleB x y = 2 ∧
    disagrees (selectedFive y) x y = 2 ∧
    ∀ r s, histogram exampleA x y r s = histogram exampleB x y r s ∧
      histogram exampleB x y r s = histogram (selectedFive y) x y r s := by
  revert x y
  decide +kernel

theorem silent_required (w : Weights) (c : Int)
    (flat : ∀ p q : G, p ≠ q → schedule w p q = c)
    (skip : ∀ y, w zero y = 0) :
    ∀ x y, x ≠ y → w x y = 0 := by
  intro x y h
  rw [((schedule_rigidity w c).mp flat).2 x y h,skip]

end SharedProbe.Charge
#print axioms SharedProbe.Charge.selected_zero
#print axioms SharedProbe.Charge.identical
#print axioms SharedProbe.Charge.silent_required
