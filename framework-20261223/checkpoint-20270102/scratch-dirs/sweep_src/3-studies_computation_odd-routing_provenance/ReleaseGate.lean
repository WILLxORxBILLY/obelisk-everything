import FinishGate
namespace Provenance
open Compatibility Continuing Act
open Moving (active)
open ObeliskV6.Bridges.QuaternionFourClass (G)
open ObeliskV6.Bridges.ExchangeSelectors.Return (Reads)
set_option maxHeartbeats 2000000
set_option maxRecDepth 12000

theorem release (u v : G) (h : active u v) (k r e : Bool) :
    let s := seat r u v e
    let p := cleanup k r s
    validPath k r s p = true ∧ act k r s p = initial u v := by
  intro s p
  have m := pivotResult u v h k r e
  have n := finishResult u v h k r e
  have eq : p = pivot ++ finish k r (turning k r u v e) := by
    unfold p cleanup s
    rw [m.2];rfl
  rw [eq]
  constructor
  · apply appendValid _ _ _ _ _ m.1
    rw [m.2];exact n.1
  · unfold act
    rw [List.foldl_append]
    change act k r (act k r (seat r u v e) pivot) _ = _
    rw [m.2];exact n.2
