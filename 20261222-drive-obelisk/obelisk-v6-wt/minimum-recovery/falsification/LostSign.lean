import Incidence
import Order

/-! Same conjugations, determinant, even and odd output intensities.
Different exact incidence. This checks a bridge, not the matrix identity. -/
namespace LostSign
open Forcing Forcing.Quantum CellGeometry Matrix
noncomputable section

def U : M := !![1,0;0,Complex.I]
def choice (b : Bool) : M := if b then -U else U

def record (b : Bool) :=
  let W := choice b
  (W.det, fun A : M => W*A*Wᴴ,
   fun A : M => (evenPart W A)ᴴ * evenPart W A,
   fun A : M => (oddPart W A)ᴴ * oddPart W A)

def target (b : Bool) := discrepancy 1 (choice b) = 0

theorem unitary (b : Bool) : (choice b)ᴴ * choice b = 1 := by
  cases b <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [choice,U,Matrix.mul_apply,Fin.sum_univ_two]

theorem records : record false = record true := by
  have he (A : M) : evenPart (-U) A = -evenPart U A := by
    unfold evenPart
    rw [neg_mul,mul_neg]
    module
  have ho (A : M) : oddPart (-U) A = -oddPart U A := by
    unfold oddPart
    rw [neg_mul,mul_neg,← neg_sub_neg,neg_neg]
    module
  simp [record,choice,he,ho,Matrix.det_neg]

theorem discrepancy_values :
    discrepancy 1 (choice false) = 0 ∧ discrepancy 1 (choice true) = 8 := by
  norm_num [choice,U,discrepancy,Matrix.det_fin_two,Complex.normSq_apply]

theorem lost : ¬ Recovers record target := by
  apply (split_iff _ _).mp
  apply split_of_witness
  refine ⟨false,true,records,?_⟩
  intro h
  have e : discrepancy 1 (choice true) = 0 := Eq.mp h discrepancy_values.1
  linarith [discrepancy_values.2]
end
end LostSign
#print axioms LostSign.unitary
#print axioms LostSign.records
#print axioms LostSign.discrepancy_values
#print axioms LostSign.lost
