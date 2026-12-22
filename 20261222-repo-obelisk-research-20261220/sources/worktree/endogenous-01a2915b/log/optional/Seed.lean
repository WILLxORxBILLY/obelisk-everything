import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Seed
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, false, false, true], [false, false, false, true], [false, false, false, true], [true, true, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_o : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_o_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_o) = [false, false, false, false] := by decide

def alg_new : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_new_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_new) = [true, true, true, true] := by decide

def case_initial : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))]

def case_domain : List (Fin 4 → Bool) := [alg_o, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))]

def case_targets : List (Fin 4 → Bool) := [alg_o, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), alg_o, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))]

def case_fusions : List (Fin 4 → Bool) := [(ObeliskDictionary.otherProfile alg_o alg_o), (ObeliskDictionary.otherProfile alg_o (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_o), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))]

def case_turns : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_o alg_o), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_o), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))]

def case_products : List (Fin 4 → Bool) := [(ObeliskDictionary.produceProfile modelD alg_o alg_o), (ObeliskDictionary.produceProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_o), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))]

def case_step : List (Fin 4 → Bool) := [alg_new, alg_o, (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))]

def case_flip : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_new), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))]

def case_expected : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), alg_new]

def case_choices : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))]

def read_cross : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_initial)

def read_same : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_initial)

def read_escapes : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_domain)

def read_parity : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_domain)

def read_baseline : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_targets)

def read_escapesF : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_fusions)

def read_escapesT : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_turns)

def read_escapesP : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_products)

def read_permuted : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_targets)

def read_identity : List Nat := (ObeliskDictionary.otherNatLists read_permuted (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_turns))

def read_moved : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_step)

def read_stays : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_step)

def read_mismatch : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_flip) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_expected))

def read_aa : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_choices)

def read_dd : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_choices)

def excC_0 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(6 : Int), (10 : Int)⟩, ⟨(10 : Int), (10 : Int)⟩⟩
def excA_0 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(3 : Int), (10 : Int)⟩, ⟨(6 : Int), (10 : Int)⟩⟩
def excB_0 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(6 : Int), (10 : Int)⟩, ⟨(9 : Int), (10 : Int)⟩⟩
theorem j_0_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_0) (Obelisk.Games.comm (Obelisk.Games.el excA_0) (Obelisk.Games.el excB_0))) = 0 := by decide

def excC_1 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(6 : Int), (10 : Int)⟩, ⟨(10 : Int), (10 : Int)⟩⟩
def excA_1 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(9 : Int), (10 : Int)⟩, ⟨(6 : Int), (10 : Int)⟩⟩
def excB_1 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(6 : Int), (10 : Int)⟩, ⟨(3 : Int), (10 : Int)⟩⟩
theorem j_1_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_1) (Obelisk.Games.comm (Obelisk.Games.el excA_1) (Obelisk.Games.el excB_1))) = 0 := by decide

def excC_2 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(3 : Int), (10 : Int)⟩, ⟨(9 : Int), (10 : Int)⟩⟩
def excA_2 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(3 : Int), (10 : Int)⟩, ⟨(6 : Int), (10 : Int)⟩⟩
def excB_2 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(6 : Int), (10 : Int)⟩, ⟨(9 : Int), (10 : Int)⟩⟩
theorem j_2_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_2) (Obelisk.Games.comm (Obelisk.Games.el excA_2) (Obelisk.Games.el excB_2))) = (186624000000 : Int) ∧ (0 : Int) < (186624000000 : Int) := by decide

def excC_3 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(9 : Int), (10 : Int)⟩, ⟨(3 : Int), (10 : Int)⟩⟩
def excA_3 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(9 : Int), (10 : Int)⟩, ⟨(6 : Int), (10 : Int)⟩⟩
def excB_3 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(6 : Int), (10 : Int)⟩, ⟨(3 : Int), (10 : Int)⟩⟩
theorem j_3_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_3) (Obelisk.Games.comm (Obelisk.Games.el excA_3) (Obelisk.Games.el excB_3))) = (186624000000 : Int) ∧ (0 : Int) < (186624000000 : Int) := by decide

def fw_4_list : List Nat := read_same
def fw_4 (i : Fin 3) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := read_cross
def fq_4 (i : Fin 3) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := read_cross
def fw_5 (i : Fin 3) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := read_same
def fq_5 (i : Fin 3) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def pr_6_list : List Nat := (ObeliskDictionary.packJointReadings [read_escapes, read_parity] 4)
def pr_6 (i : Fin 4) : Nat := pr_6_list.getD i.1 0
def pid_6 (i : Fin 4) : Nat := i.1
theorem j_6_perp_checked : ObeliskUnified.Covers pr_6 pid_6 := (fibre_iff pr_6 pid_6).mp (checkFibre_sound rfl)

def fw_7_list : List Nat := read_baseline
def fw_7 (i : Fin 4) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := read_escapesF
def fq_7 (i : Fin 4) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := read_baseline
def fw_8 (i : Fin 4) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := read_escapesT
def fq_8 (i : Fin 4) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_9_list : List Nat := read_baseline
def fw_9 (i : Fin 4) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := read_escapesP
def fq_9 (i : Fin 4) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_10_list : List Nat := read_baseline
def fw_10 (i : Fin 4) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := read_identity
def fq_10 (i : Fin 4) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := [0, 0, 0]
def fw_11 (i : Fin 3) : Nat := fw_11_list.getD i.1 0
def fq_11_list : List Bool := [false, false, false]
def fq_11 (i : Fin 3) : Bool := fq_11_list.getD i.1 false
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 1 fq_11 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 3, fw_11 i ≠ 1) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_11 1 fq_11).mp (by decide)⟩

def fw_12_list : List Nat := [0, 0, 0]
def fw_12 (i : Fin 3) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [false, false, false]
def fq_12 (i : Fin 3) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 1 fq_12 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 3, fw_12 i ≠ 1) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_12 1 fq_12).mp (by decide)⟩

def fw_13_list : List Nat := read_mismatch
def fw_13 (i : Fin 2) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := read_mismatch
def fq_13 (i : Fin 2) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 1 fq_13 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 2, fw_13 i ≠ 1) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_13 1 fq_13).mp (by decide)⟩

def fw_14_list : List Nat := read_aa
def fw_14 (i : Fin 2) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := read_dd
def fq_14 (i : Fin 2) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 1 fq_14 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

#print axioms modelD_valid
#print axioms alg_o_verified
#print axioms alg_new_verified
#print axioms j_0_witness_checked
#print axioms j_1_witness_checked
#print axioms j_2_witness_checked
#print axioms j_3_witness_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_perp_checked
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_force_checked
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_force_checked
#print axioms j_13_force_checked
#print axioms j_14_force_checked
end Cert_Seed
