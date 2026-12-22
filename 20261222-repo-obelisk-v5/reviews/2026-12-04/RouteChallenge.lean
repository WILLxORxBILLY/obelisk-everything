import Obelisk.Counterexamples

/-! Independent checks of what the ordered endpoint table alone can compute.
The cubic reading is the exterior-minus-interior revolved triangle volume
in units of π/3. The geometry and its integral are derived in README.md. -/
namespace Obelisk.Review
open Lean.Grind

theorem switched_cubic (a b c d : Rat) :
    ((d-a)^3 + (c-b)^3) - ((c-a)^3 + (d-b)^3) =
      3*(b-a)*(d-c)*(c+d-a-b) := by grind

theorem additive_switch (u v : Rat → Rat) (a b c d : Rat) :
    ((u a + v d) + (u b + v c)) = ((u a + v c) + (u b + v d)) := by grind

example :
    pairedReading (fun x y => (y-x)^3) (fourBinPreparation true) -
    pairedReading (fun x y => (y-x)^3) (fourBinPreparation false) = 3/32 := by
  simp only [fourBinPreparation, Bool.false_eq_true, ite_false, ite_true, pairedReading,
    siteReading, List.foldr, PairSpace.depthX, PairSpace.depthY]
  grind

end Obelisk.Review
