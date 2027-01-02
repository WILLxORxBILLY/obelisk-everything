import Std
namespace Packing

-- Weight on the collection of ordinary cosets where the first suffix bit is constant.
theorem middle (blocks count : Nat) (many : 2 ≤ blocks)
    (shape : count = 0 ∨ 4 ≤ count ∨ 2*blocks ≤ count)
    (available : count ≤ 2) : count = 0 := by omega

theorem first (blocks weight : Nat) (many : 3 ≤ blocks)
    (rankTwo : 2*blocks ≤ weight) (available : weight ≤ 4) : False := by omega

theorem price (single paid full seven : Nat)
    (halves : single ≤ 16)
    (extra : 230 ≤ 224 + full)
    (alias : full ≤ single + 1)
    (loss : 230 + (32 - paid) ≤ 224 + single)
    (dense : paid ≤ full + seven + 1)
    (census : 6 ≤ full → full ≤ 17 → full + seven ≤ 19) : False := by
  have h := census (by omega) (by omega)
  omega
end Packing
#print axioms Packing.middle
#print axioms Packing.first
#print axioms Packing.price
