import ObeliskV6.Bridges.EmergentTriality
import ObeliskV6.Bridges.LadderThree
import ObeliskV6.Sums
import ObeliskV6.Cocycles.Hexagon
import ObeliskV6.Bridges.DualityResponse
import ObeliskV6.Bridges.NullEnergy

/-!
# Proof dependencies and deletions of external hypotheses

These tests keep the published definitions, argument types and conclusions fixed.
Deletion means omitting the indicated binder and universally quantifying the rest.
The examples distinguish a proof replacement, a refuted deletion and a weaker
sufficient premise. They do not assert a physical law.
-/

namespace AxiomBackend.External

/-- The exact signature of Hexagon.fin_add_comm' has a proof with no Lean axioms. -/
theorem fin_replacement {n : Nat} (a b : Fin n) : a + b = b + a :=
  ObeliskV6.Sums.fadd_comm a b

-- This typechecks only when the proofs inhabit definitionally equal propositions.
example : @fin_replacement = @ObeliskV6.Cocycles.Hexagon.fin_add_comm' := rfl

#print axioms ObeliskV6.Cocycles.Hexagon.fin_add_comm'
#print axioms ObeliskV6.Sums.fadd_comm
#print axioms fin_replacement

section Metric
open ObeliskV6.Bridges.DualityResponse
open ObeliskV6.Cited.PremetricLightCone

abbrev Operator := Nat → Nat → Int

/-- Delete h from light_cone_from_interior. The interpretation is a free predicate. -/
theorem metric_drop_h : ¬ ∀ C : Operator → Prop, C jMinus :=
  fun h => h (fun _ => False)

def globalRule (C : Operator → Prop) : Prop :=
  ClosureSymmetryGivesMetric (fun M => squaresToB M (-1) = true)
    (fun M => selfAdjoint M = true) C

def localRule (C : Operator → Prop) : Prop :=
  squaresToB jMinus (-1) = true → selfAdjoint jMinus = true → C jMinus

theorem metric_restrict (C : Operator → Prop) (h : globalRule C) : localRule C :=
  h jMinus

/-- Local closure and symmetry are already checked in the model. -/
theorem metric_local_iff (C : Operator → Prop) : localRule C ↔ C jMinus :=
  ⟨fun h => h minkowski_star.1 minkowski_star.2, fun h _ _ => h⟩

/-- The opposite sign passes both tests too. The free predicate can separate the signs. -/
theorem metric_strict : ∃ C : Operator → Prop, localRule C ∧ ¬ globalRule C := by
  let other : Operator := fun i j => -jMinus i j
  have tests : squaresToB other (-1) = true ∧ selfAdjoint other = true := by decide
  refine ⟨fun M => M 0 3 = 1, fun _ _ => by decide, fun h => ?_⟩
  exact (by decide : other 0 3 ≠ 1) (h other tests.1 tests.2)

#print axioms metric_drop_h
#print axioms metric_restrict
#print axioms metric_local_iff
#print axioms metric_strict
end Metric

section Energy
open ObeliskV6.Bridges.EnergyOrientation
open ObeliskV6.Bridges.NullEnergy
open ObeliskV6.Cited.EnergySign

abbrev Physical := (F6 → F6) → Prop

/-- Drop only the sign rule from orientation_from_energy. Accept all responses. -/
theorem orientation_drop_hcite :
    ¬ ∀ (physical : Physical) (α l : Rat), physical (resp α l) → 0 < l :=
  fun h => root_selected.2 ((positive_iff 0 (-1)).mpr (h (fun _ => True) 0 (-1) trivial))

/-- Drop only membership. Even the nonempty class PositiveOn cannot select an
arbitrary response's sign. The positive root witnesses that the class is inhabited. -/
theorem orientation_drop_hphys :
    ¬ ∀ (physical : Physical), PositiveEnergy physical PositiveOn →
      ∀ (_α l : Rat), 0 < l :=
  fun h => root_selected.2 ((positive_iff 0 (-1)).mpr (h PositiveOn (fun _ p => p) 0 (-1)))

/-- Inside this response family, one specific energy reading determines the sign. -/
theorem probe_iff (α l : Rat) : 0 < energy (resp α l) e01 ↔ 0 < l := by
  rw [energy_resp, sumSq_e01, Rat.mul_one]

/-- This is the entire conclusion of NullEnergy.one_datum. -/
def nullData (l : Rat) : Prop :=
  0 < l ∧ (∀ F, 0 ≤ l * Pplus F) ∧ (∀ F, 0 ≤ l * Pminus F) ∧
    ∀ a a', a * a' = 1 → ∀ F, Pplus (boostF a a' F) = a * a * Pplus F ∧
      Pminus (boostF a a' F) = a' * a' * Pminus F

/-- The whole conclusion is equivalent to a single positive reading in this family. -/
theorem null_iff_probe (α l : Rat) : nullData l ↔ 0 < energy (resp α l) e01 := by
  rw [probe_iff]
  exact ⟨fun h => h.1, fun hl =>
    one_datum PositiveOn (fun _ p => p) α l ((positive_iff α l).mpr hl)⟩

theorem null_drop_hcite :
    ¬ ∀ (physical : Physical) (α l : Rat), physical (resp α l) → nullData l :=
  fun h => orientation_drop_hcite fun P α l hp => (h P α l hp).1

theorem null_drop_hphys :
    ¬ ∀ (physical : Physical), PositiveEnergy physical PositiveOn →
      ∀ (_α l : Rat), nullData l :=
  fun h => orientation_drop_hphys fun P hc α l => (h P hc α l).1

/-- Across all operators the single reading is strictly weaker than PositiveOn.
The constant response has positive energy on e01 and negative energy on its negative. -/
theorem probe_strict :
    (∀ κ, PositiveOn κ → 0 < energy κ e01) ∧
    ¬ PositiveEnergy (fun κ => 0 < energy κ e01) PositiveOn := by
  refine ⟨fun _ h => h e01 e01_ne, fun h => ?_⟩
  let κ : F6 → F6 := fun _ => jm e01
  let G : F6 := fun i => -e01 i
  have nonzero : ∃ k, k < 6 ∧ G k ≠ 0 := ⟨0, by decide, by decide⟩
  exact (by decide +kernel : ¬ 0 < energy κ G) (h κ (by decide +kernel) G nonzero)

#print axioms orientation_drop_hcite
#print axioms orientation_drop_hphys
#print axioms probe_iff
#print axioms null_iff_probe
#print axioms null_drop_hcite
#print axioms null_drop_hphys
#print axioms probe_strict
end Energy
end AxiomBackend.External

-- The other alpha-equivalent statement with strictly smaller recorded dependencies.
namespace AxiomBackend.External
open ObeliskV6.Cocycles.Z2xZ2
theorem assoc_replacement (x y w : G) : add (add x y) w = add x (add y w) :=
  ObeliskV6.Bridges.EmergentTriality.add_assoc_G x y w
example : assoc_replacement = ObeliskV6.Bridges.LadderThree.add_assoc' := rfl
#print axioms ObeliskV6.Bridges.LadderThree.add_assoc'
#print axioms assoc_replacement
end AxiomBackend.External
