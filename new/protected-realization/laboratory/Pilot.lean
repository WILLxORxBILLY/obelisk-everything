import Std
namespace Pilot
-- Z on B reverses X_B and Z_A Y_B. Two applications cancel.
theorem evenZ (b : Bool) : ((b ^^ true) ^^ true) = b := by cases b <;> rfl
theorem parity (a b : Bool) : (a ^^ (b ^^ true)) = !(a ^^ b) := by
  cases a <;> cases b <;> rfl
theorem bitLoss : ∃ b c a : Bool, (a ^^ b) ≠ (c ^^ b) :=
  ⟨false, false, true, by decide⟩
-- Parity computed after reordering from physical A,B to logical B,A.
theorem reorder (a b : Bool) : (a ^^ b) = (b ^^ a) := by cases a <;> cases b <;> rfl
-- Conservative rational debits in millionths.
theorem magic (f : Nat) :
  (1080000+137334)*512 + f*1000000 < 2000000*512 ↔ f ≤ 400 := by omega
theorem entangled (g : Nat) :
  (1080000+155807)*512 + g*1000000 < 2000000*512 ↔ g ≤ 391 := by omega
theorem archive (s : Int) : 1080000 + 137060 < s*1000 ↔ 1218 ≤ s := by omega
end Pilot
#print axioms Pilot.evenZ
#print axioms Pilot.parity
#print axioms Pilot.bitLoss
#print axioms Pilot.reorder
#print axioms Pilot.magic
#print axioms Pilot.entangled
#print axioms Pilot.archive
