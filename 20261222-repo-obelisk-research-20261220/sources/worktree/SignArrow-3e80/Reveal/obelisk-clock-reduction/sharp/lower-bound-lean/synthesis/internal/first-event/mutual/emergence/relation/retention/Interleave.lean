section
namespace Interleave
open Incidence Interval Partition
def evenCells (i : ℤ) := i % 2 = 0
theorem rival :
    evenCells 0 ∧ ¬Separation.connected evenCells ∧
    (∀ z, divide evenCells z) ∧ (∀ z, disjoint evenCells evenCells z) ∧
    Return.solve (whole evenCells evenCells) id := by
  have d (z : ℤ) : divide evenCells z := by
    intro i;unfold evenCells;omega
  refine ⟨by unfold evenCells;omega,?_,d,fun z => privateSides (d z),?_⟩
  · intro c
    have k := c 0 1 2 (by unfold evenCells;omega) (by omega) (by omega) (by unfold evenCells;omega)
    unfold evenCells at k;omega
  · rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
    intro z w h
    change z=w
    exact Incidence.pin (z:=z) (w:=w) (P:=evenCells) (Q:=evenCells) h ⟨0,-2*z,by unfold evenCells;omega,by unfold evenCells;omega,by omega,by omega⟩
#print axioms rival
end Interleave
end
