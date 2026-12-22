import Obelisk
#print axioms Obelisk.recovery_iff_constant_on_fibres
#check ObeliskSearch.memory_iff
#check ObeliskV6.Bridges.LiveRelay.Participation.delay
namespace SelectionProbe
-- Availability depends on the present binary relationship. The transition
-- exchanges active and inactive states, so neither is permanently selected.
def transition (x : Bool) := !x
def available (x : Bool) := x
def step2 (x : Bool) := transition (transition x)
theorem alternating : available true = true ∧ available (transition true) = false ∧
    available (step2 true) = true := by decide
-- Once access is lost it can remain lost, but this imposes no population rule.
def absorb (_ : Bool) := false
theorem lost : available (absorb true)=false ∧ absorb (absorb true)=false := by decide
-- Explicit cohort rule. The two populations are copied unchanged despite
-- one type being permanently unable to perform the designated encounter.
def cohort (p : Nat × Nat) := p
def repeatCohort : Nat → Nat × Nat → Nat × Nat
  | 0, p => p
  | n+1, p => cohort (repeatCohort n p)
theorem no_selection (n : Nat) : repeatCohort n (1,1) = (1,1) := by
  induction n with
  | zero => rfl
  | succ n ih => simp [repeatCohort, cohort, ih]
-- Under a separately supplied reproduction rule, the active count doubles.
def reproduce (p : Nat × Nat) := (2*p.1,p.2)
theorem growth : reproduce (1,1)=(2,1) ∧ reproduce (reproduce (1,1))=(4,1) := by decide
#print axioms alternating
#print axioms lost
#print axioms no_selection
#print axioms growth
end SelectionProbe
