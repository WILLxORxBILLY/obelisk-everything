import Obelisk
import ObeliskV6.Analysis.Substrate.OperationalAnomalyDetection
open ObeliskV6.Bridges
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms Obelisk.BinarySign.compiled_action
#check FormOverlap.minimum_overlap
#check ObeliskSearch.memory_iff
#check SwapGappedBoundaries.subgroups_complete
#check QuaternionFourClass.lift_half
#check QuaternionFourClass.abelian_blind
#check CosetLoops.coordinates
#check CosetSquare.square_trivial
#check Obelisk.Substrate.OperationalAnomalyDetection.trivialCocycle3_fluxCompleteIndex_eq_one
#check QuaternionClass.c3_cocycle
#check QuaternionResolution.cocycleQZ_half
#check QuaternionClass.half
#check QuaternionBoundaries.emb
#check QuaternionClass.one
#check QuaternionClass.δ2
#check GluingRecovery.graphs
#check ComparisonTheorem.only_blind
#check ObeliskV6.Analysis.Games.MixedFluxMultiplicity.elemAb2_add_self

-- A probe is available if the corresponding loop has been measured.
-- Allow arbitrary future additions to the menu. There is one conflicting
-- pair of bulks and all four quaternion labels detect that pair.
open ObeliskSearch
theorem loopMenu (s t : Fin 4 → Prop) :
    SameFuture (fun _ : Unit => fun _ : Fin 4 => True) s t ↔
      ((∃ i, s i) ↔ ∃ i, t i) := by
  have h : Irredundant (fun _ : Unit => fun _ : Fin 4 => True) := by
    intro i j ne
    exact (ne (Subsingleton.elim i j)).elim
  rw [memory_iff h]
  simp [Hit]
#print axioms loopMenu
#check Obelisk.recovery_iff_constant_on_fibres
