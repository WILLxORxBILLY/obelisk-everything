import Continuation
namespace Availability
open ObeliskV6.Bridges.ExchangeSelectors
open Return Joint Privilege LegalParity Continuation
set_option maxHeartbeats 5000000
set_option synthInstance.maxSize 4096

def reads (w : Short 0) := Joint.actual Control.machine (0,0) w.val
def allowed (w : Short 0) (i : Key) := decide (lastResult w.val ≠ some i)
def u : Short 0 := ⟨[2,0], by decide, by decide⟩
def v : Short 0 := ⟨[0,1,0], by decide, by decide⟩
theorem witness : reads u = reads v ∧ allowed u 2 = false ∧ allowed v 2 = true := by decide +kernel

theorem unavailable : ¬ Reads reads (fun w => allowed w 2) := by
  intro h
  have e := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h u v witness.1
  rw [witness.2.1,witness.2.2] at e
  contradiction

theorem repair : Reads (fun w => (reads w, allowed w 2)) (fun w => allowed w 2) ∧
    ∀ (T : Type) (tag : Short 0 → T),
      Reads (fun w => (reads w,tag w)) (fun w => allowed w 2) → tag u ≠ tag v := by
  constructor
  · exact (Obelisk.recovery_iff_constant_on_fibres _ _).mpr (fun _ _ e => congrArg Prod.snd e)
  · intro T tag h e
    have q := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h u v (Prod.ext witness.1 e)
    rw [witness.2.1,witness.2.2] at q
    contradiction

-- Every current result leaves two legal next results.
theorem continuation : ∀ k : Key, ∃ i j : Key, i ≠ j ∧ i ≠ k ∧ j ≠ k := by decide

-- A history-wide decoder for all available letters implies regularity.
theorem forces {m : Machine} {x : X} (r : Reuse m x) (start : Key)
    (h : Reads (fun w : Short start => Joint.actual m x w.val) (fun w => lastResult w.val)) :
    m.Regular := sufficient r start h
end Availability
#print axioms Availability.witness
#print axioms Availability.unavailable
#print axioms Availability.repair
#print axioms Availability.continuation
#print axioms Availability.forces
