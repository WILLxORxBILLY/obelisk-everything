module

public import Visibility

/-! Proofs of the TwoPort statements. -/

@[expose] public section
noncomputable section

open LinearMap ConfinementClock ConfinementClock.ClockDevice ConfinementClock.Hexagon
namespace TwoPort
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} (M : ClockDevice H d)

/-- Visibility at the universal cutoff. -/
theorem twoPortVisibility : ker (M.effect (2*d+1) covered) = M.total :=
  M.twoPortVisibility

/-- Persistence after the cutoff. -/
theorem visibilityAfter (n : ℕ) (h : 2*d+1 ≤ n) :
    ker (M.effect n covered) = M.total :=
  M.visibilityAfter n h

/-- The infimum is attained and is at most twice the site dimension plus one. -/
theorem twoPortHorizon (d : ℕ) : settles d (horizon d) ∧ horizon d ≤ 2*d+1 :=
  ConfinementClock.ClockDevice.twoPortHorizon d

/-- The cyclic shift on six complex coordinates realizes site dimension one. -/
theorem clock_witness : ∃ M : ClockDevice Six 1, M.U = roll ∧ M.P = pin :=
  ConfinementClock.Hexagon.clock_witness

end TwoPort
