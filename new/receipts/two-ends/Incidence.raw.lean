import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Incidence
open ObeliskFundamental

def case_lhs : List ObeliskDictionary.LineVal := [⟨0, 1, by decide⟩, ⟨0, 1, by decide⟩, ⟨0, 2, by decide⟩, ⟨0, 2, by decide⟩, ⟨0, 3, by decide⟩, ⟨0, 3, by decide⟩, ⟨1, 0, by decide⟩, ⟨1, 0, by decide⟩, ⟨1, 2, by decide⟩, ⟨1, 2, by decide⟩, ⟨1, 3, by decide⟩, ⟨1, 3, by decide⟩, ⟨2, 0, by decide⟩, ⟨2, 0, by decide⟩, ⟨2, 1, by decide⟩, ⟨2, 1, by decide⟩, ⟨2, 3, by decide⟩, ⟨2, 3, by decide⟩, ⟨3, 0, by decide⟩, ⟨3, 0, by decide⟩, ⟨3, 1, by decide⟩, ⟨3, 1, by decide⟩, ⟨3, 2, by decide⟩, ⟨3, 2, by decide⟩]

def case_rhs : List ObeliskDictionary.LineVal := [⟨1, 2, by decide⟩, ⟨1, 3, by decide⟩, ⟨2, 1, by decide⟩, ⟨2, 3, by decide⟩, ⟨3, 1, by decide⟩, ⟨3, 2, by decide⟩, ⟨0, 2, by decide⟩, ⟨0, 3, by decide⟩, ⟨2, 0, by decide⟩, ⟨2, 3, by decide⟩, ⟨3, 0, by decide⟩, ⟨3, 2, by decide⟩, ⟨0, 1, by decide⟩, ⟨0, 3, by decide⟩, ⟨1, 0, by decide⟩, ⟨1, 3, by decide⟩, ⟨3, 0, by decide⟩, ⟨3, 1, by decide⟩, ⟨0, 1, by decide⟩, ⟨0, 2, by decide⟩, ⟨1, 0, by decide⟩, ⟨1, 2, by decide⟩, ⟨2, 0, by decide⟩, ⟨2, 1, by decide⟩]

def case_composite : List ObeliskDictionary.LineVal := [⟨0, 2, by decide⟩, ⟨0, 3, by decide⟩, ⟨0, 1, by decide⟩, ⟨0, 3, by decide⟩, ⟨0, 1, by decide⟩, ⟨0, 2, by decide⟩, ⟨1, 2, by decide⟩, ⟨1, 3, by decide⟩, ⟨1, 0, by decide⟩, ⟨1, 3, by decide⟩, ⟨1, 0, by decide⟩, ⟨1, 2, by decide⟩, ⟨2, 1, by decide⟩, ⟨2, 3, by decide⟩, ⟨2, 0, by decide⟩, ⟨2, 3, by decide⟩, ⟨2, 0, by decide⟩, ⟨2, 1, by decide⟩, ⟨3, 1, by decide⟩, ⟨3, 2, by decide⟩, ⟨3, 0, by decide⟩, ⟨3, 2, by decide⟩, ⟨3, 0, by decide⟩, ⟨3, 1, by decide⟩]

def read_lA : List Nat := (ObeliskDictionary.compareLinePortCases 0 case_lhs)

def read_rA : List Nat := (ObeliskDictionary.compareLinePortCases 0 case_rhs)

def read_oA : List Nat := (ObeliskDictionary.compareLinePortCases 0 case_composite)

def read_mA : List Nat := (ObeliskDictionary.changeNatLists read_lA read_rA)

def read_lB : List Nat := (ObeliskDictionary.compareLinePortCases 1 case_lhs)

def read_rB : List Nat := (ObeliskDictionary.compareLinePortCases 1 case_rhs)

def read_oB : List Nat := (ObeliskDictionary.compareLinePortCases 1 case_composite)

def read_mB : List Nat := (ObeliskDictionary.changeNatLists read_lB read_rB)

def read_lC : List Nat := (ObeliskDictionary.compareLinePortCases 2 case_lhs)

def read_rC : List Nat := (ObeliskDictionary.compareLinePortCases 2 case_rhs)

def read_oC : List Nat := (ObeliskDictionary.compareLinePortCases 2 case_composite)

def read_mC : List Nat := (ObeliskDictionary.changeNatLists read_lC read_rC)

def read_lD : List Nat := (ObeliskDictionary.compareLinePortCases 3 case_lhs)

def read_rD : List Nat := (ObeliskDictionary.compareLinePortCases 3 case_rhs)

def read_oD : List Nat := (ObeliskDictionary.compareLinePortCases 3 case_composite)

def read_mD : List Nat := (ObeliskDictionary.changeNatLists read_lD read_rD)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_lA read_lA)

def fw_0_list : List Nat := read_zero
def fw_0 (i : Fin 24) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_lA read_rA) read_oA)
def fq_0 (i : Fin 24) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := read_zero
def fw_1 (i : Fin 24) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_oA read_rA) read_lA)
def fq_1 (i : Fin 24) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := read_zero
def fw_2 (i : Fin 24) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_oA read_lA) read_rA)
def fq_2 (i : Fin 24) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := read_oA
def fw_3 (i : Fin 24) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := read_mA
def fq_3 (i : Fin 24) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := read_oA
def fw_4 (i : Fin 24) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := read_mA
def fq_4 (i : Fin 24) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.free 9 6) := by decide

def fw_5_list : List Nat := read_zero
def fw_5 (i : Fin 24) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_lB read_rB) read_oB)
def fq_5 (i : Fin 24) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := read_zero
def fw_6 (i : Fin 24) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_oB read_rB) read_lB)
def fq_6 (i : Fin 24) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := read_zero
def fw_7 (i : Fin 24) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_oB read_lB) read_rB)
def fq_7 (i : Fin 24) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := read_oB
def fw_8 (i : Fin 24) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := read_mB
def fq_8 (i : Fin 24) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 1 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 2) := by decide

def fw_9_list : List Nat := read_oB
def fw_9 (i : Fin 24) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := read_mB
def fq_9 (i : Fin 24) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.free 3 0) := by decide

def fw_10_list : List Nat := read_zero
def fw_10 (i : Fin 24) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_lC read_rC) read_oC)
def fq_10 (i : Fin 24) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := read_zero
def fw_11 (i : Fin 24) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_oC read_rC) read_lC)
def fq_11 (i : Fin 24) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := read_zero
def fw_12 (i : Fin 24) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_oC read_lC) read_rC)
def fq_12 (i : Fin 24) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_13_list : List Nat := read_oC
def fw_13 (i : Fin 24) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := read_mC
def fq_13 (i : Fin 24) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 1 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_14_list : List Nat := read_oC
def fw_14 (i : Fin 24) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := read_mC
def fq_14 (i : Fin 24) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.free 1 2) := by decide

def fw_15_list : List Nat := read_zero
def fw_15 (i : Fin 24) : Nat := fw_15_list.getD i.1 0
def fq_15_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_lD read_rD) read_oD)
def fq_15 (i : Fin 24) : Bool := (fq_15_nat_list.getD i.1 0) != 0
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_16_list : List Nat := read_zero
def fw_16 (i : Fin 24) : Nat := fw_16_list.getD i.1 0
def fq_16_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_oD read_rD) read_lD)
def fq_16 (i : Fin 24) : Bool := (fq_16_nat_list.getD i.1 0) != 0
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_17_list : List Nat := read_zero
def fw_17 (i : Fin 24) : Nat := fw_17_list.getD i.1 0
def fq_17_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_oD read_lD) read_rD)
def fq_17 (i : Fin 24) : Bool := (fq_17_nat_list.getD i.1 0) != 0
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 0 fq_17 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_18_list : List Nat := read_oD
def fw_18 (i : Fin 24) : Nat := fw_18_list.getD i.1 0
def fq_18_nat_list : List Nat := read_mD
def fq_18 (i : Fin 24) : Bool := (fq_18_nat_list.getD i.1 0) != 0
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 1 fq_18 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_19_list : List Nat := read_oD
def fw_19 (i : Fin 24) : Nat := fw_19_list.getD i.1 0
def fq_19_nat_list : List Nat := read_mD
def fq_19 (i : Fin 24) : Bool := (fq_19_nat_list.getD i.1 0) != 0
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 0 fq_19 = (ObeliskDictionary.ForceVal.free 0 4) := by decide

def pr_20_list : List Nat := (ObeliskDictionary.packJointReadings [read_oA, read_oB, read_oC, read_oD] 24)
def pr_20 (i : Fin 24) : Nat := pr_20_list.getD i.1 0
def pid_20 (i : Fin 24) : Nat := i.1
theorem j_20_perp_checked : ¬ ObeliskUnified.Covers pr_20 pid_20 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 24)) (y := (⟨5, by decide⟩ : Fin 24)) rfl (by decide) ((fibre_iff pr_20 pid_20).mpr h)

def pr_21_list : List Nat := (ObeliskDictionary.packJointReadings [read_lA, read_lB, read_lC, read_lD, read_oA, read_oB, read_oC, read_oD] 24)
def pr_21 (i : Fin 24) : Nat := pr_21_list.getD i.1 0
def pid_21 (i : Fin 24) : Nat := i.1
theorem j_21_perp_checked : ObeliskUnified.Covers pr_21 pid_21 := (fibre_iff pr_21 pid_21).mp (checkFibre_sound rfl)

def pr_22_list : List Nat := (ObeliskDictionary.packJointReadings [read_rA, read_rB, read_rC, read_rD, read_oA, read_oB, read_oC, read_oD] 24)
def pr_22 (i : Fin 24) : Nat := pr_22_list.getD i.1 0
def pid_22 (i : Fin 24) : Nat := i.1
theorem j_22_perp_checked : ObeliskUnified.Covers pr_22 pid_22 := (fibre_iff pr_22 pid_22).mp (checkFibre_sound rfl)

def pr_23_list : List Nat := (ObeliskDictionary.packJointReadings [read_oA, read_oB, read_oC, read_oD, read_mA, read_mB, read_mC, read_mD] 24)
def pr_23 (i : Fin 24) : Nat := pr_23_list.getD i.1 0
def pid_23 (i : Fin 24) : Nat := i.1
theorem j_23_perp_checked : ¬ ObeliskUnified.Covers pr_23 pid_23 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 24)) (y := (⟨14, by decide⟩ : Fin 24)) rfl (by decide) ((fibre_iff pr_23 pid_23).mpr h)

def pr_24_list : List Nat := (ObeliskDictionary.packJointReadings [read_lA, read_lB, read_lC, read_lD, read_rA, read_rB, read_rC, read_rD] 24)
def pr_24 (i : Fin 24) : Nat := pr_24_list.getD i.1 0
def pid_24 (i : Fin 24) : Nat := i.1
theorem j_24_perp_checked : ObeliskUnified.Covers pr_24 pid_24 := (fibre_iff pr_24 pid_24).mp (checkFibre_sound rfl)

#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_force_checked
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_force_checked
#print axioms j_13_force_checked
#print axioms j_14_force_checked
#print axioms j_15_force_checked
#print axioms j_16_force_checked
#print axioms j_17_force_checked
#print axioms j_18_force_checked
#print axioms j_19_force_checked
#print axioms j_20_perp_checked
#print axioms j_21_perp_checked
#print axioms j_22_perp_checked
#print axioms j_23_perp_checked
#print axioms j_24_perp_checked
end Cert_Incidence
