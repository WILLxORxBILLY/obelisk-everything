import Obelisk
#print axioms Obelisk.recovery_iff_constant_on_fibres
#check ObeliskSearch.memory_iff
namespace ParticipationProbe
-- A policy can always select destruction, even when identity is defined by separation.
def next (action : Bool) (p : Bool × Bool) := if action then p else (false,false)
def live (p : Bool × Bool) := p.1 ≠ p.2
theorem destructive : live (false,true) ∧ ¬ live (next false (false,true)) := by simp [live,next]
theorem preserving : live (next true (false,true)) := by simp [live,next]
-- A complete policy that deterministically destroys the identifying relation.
theorem no_forced_preference : ∃ policy : (Bool × Bool) → Bool,
    live (false,true) ∧ ¬ live (next (policy (false,true)) (false,true)) :=
  ⟨fun _ => false, by simp [live,next]⟩
#print axioms destructive
#print axioms preserving
#print axioms no_forced_preference
end ParticipationProbe
