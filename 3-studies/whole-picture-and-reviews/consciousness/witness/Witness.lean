import Four
import Obelisk.Recovery

namespace Witness
open Four Device
set_option autoImplicit false
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000
set_option synthInstance.maxSize 1000
set_option synthInstance.maxHeartbeats 2000000

/-- Operational persistence under an observation imposes exactly the
requirement that no two different past answers share the observation. -/
theorem operational {Z O : Type} (observe : Z → O) (answer : Z → Bool) :
    (∃ f : {y // ∃ z, observe z = y} → Bool,
      ∀ z, f ⟨observe z,z,rfl⟩ = answer z) ↔
    ∀ x y, observe x = observe y → answer x = answer y :=
  Obelisk.recovery_iff_constant_on_fibres observe answer

def ordinary := [A,B,C,linked]
def echo := [linked,e,linked]
def twin (x : X) := plus x d

theorem ordinary_step : ∀ q ∈ ordinary, ∀ x : X,
    turn q (twin x) = twin (turn q x) ∧ past (turn q x) = past x := by decide +kernel

theorem ordinary_forever (w : List X) (ok : ∀ q ∈ w, q ∈ ordinary) (x : X) :
    run w (twin x) = twin (run w x) ∧ past (run w x) = past x := by
  induction w generalizing x with
  | nil => exact ⟨rfl,rfl⟩
  | cons q w ih =>
    obtain ⟨l,r⟩ := ordinary_step q (ok q (by simp)) x
    obtain ⟨a,b⟩ := ih (fun t ht => ok t (List.mem_cons_of_mem q ht)) (turn q x)
    change run w (turn q (twin x)) = twin (run w (turn q x)) ∧
      past (run w (turn q x)) = past x
    rw [l,a,b,r]
    exact ⟨rfl,rfl⟩

theorem same_observer : ∀ x : X, outsideBit (twin x) = outsideBit x ∧
    past (twin x) ≠ past x := by decide +kernel

/-- No ordinary common continuation can expose the past difference. -/
theorem blind (w : List X) (ok : ∀ q ∈ w, q ∈ ordinary) (x : X) :
    outsideBit (run w (twin x)) = outsideBit (run w x) ∧
    past (run w (twin x)) ≠ past (run w x) := by
  rw [(ordinary_forever w ok x).1]
  exact same_observer _

theorem echo_change : ∀ x : X,
    (outsideBit (turn linked x) ^^ outsideBit (run echo x)) = recorded x := by
  decide +kernel
theorem echo_past : ∀ x : X,
    (outsideBit x ^^ outsideBit (turn linked x) ^^ outsideBit (run echo x)) = past x := by
  decide +kernel
theorem echo_restore : ∀ x : X, run echo (run echo x) = x := by decide +kernel

/-- A read axis and a turn about the same axis are different resources. -/
theorem reader_turn : ∀ x : X, past x = pair x old ∧
    outsideBit (turn old x) = outsideBit x ∧
    outsideBit (turn (plus old d) x) = outsideBit x := by decide +kernel

/-- Bare D and D+e provide a single visible answer in two turns. -/
theorem direct : ∀ x : X, outsideBit (run [plus D e,D] x) = past x := by decide +kernel

/-- A legitimate other history and a fault give exactly the same endpoint. -/
theorem fault : turn linked (plus A D) = twin (turn A A) ∧
    past (turn linked (plus A D)) ≠ past (turn A A) := by decide +kernel

theorem no_audit {O : Type} (observe : X → O) :
    ¬ ∃ verify : O → Bool, verify (observe (turn linked (plus A D))) = true ∧
      verify (observe (twin (turn A A))) = false := by
  rintro ⟨f,valid,flipped⟩
  rw [fault.1,flipped] at valid
  contradiction

/-- One independent binary check suffices for a single stored-bit flip. -/
theorem duplicate : ∀ a b : Bool,
    (a ^^ b) = false ↔ a = b := by decide +kernel

#print axioms operational
#print axioms blind
#print axioms echo_change
#print axioms echo_past
#print axioms echo_restore
#print axioms reader_turn
#print axioms direct
#print axioms no_audit
#print axioms duplicate
end Witness
