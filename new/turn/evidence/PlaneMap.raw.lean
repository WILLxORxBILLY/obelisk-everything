import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_PlaneMap
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_z : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z) = [false, false] := by decide

def alg_p : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true] := by decide

def case_start : List (Fin 2 → Bool) := [alg_z, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p]

def case_shift : List (Fin 2 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_z), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_p)]

def case_moved : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_z), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_p)]

def case_gated : List (Fin 2 → Bool) := [(ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_z), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_p)]

def read_x : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_start)

def read_y : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_start)

def read_none : List Nat := (ObeliskDictionary.otherNatLists read_x read_x)

def read_sx : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_shift)

def read_sy : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_shift)

def read_u : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_moved)

def read_v : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_moved)

def read_gx : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_gated)

def read_gy : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_gated)

def pr_0_list : List Nat := (ObeliskDictionary.packJointReadings [read_x, read_y] 4)
def pr_0 (i : Fin 4) : Nat := pr_0_list.getD i.1 0
def pid_0 (i : Fin 4) : Nat := i.1
theorem j_0_perp_checked : ObeliskUnified.Covers pr_0 pid_0 := (fibre_iff pr_0 pid_0).mp (checkFibre_sound rfl)

def r_1_list : List Nat := (ObeliskDictionary.packJointReadings [read_sx, read_sy] 4)
def r_1 (i : Fin 4) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := (ObeliskDictionary.packJointReadings [read_x, read_y] 4)
def q_1 (i : Fin 4) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def r_2_list : List Nat := (ObeliskDictionary.packJointReadings [read_x, read_y] 4)
def r_2 (i : Fin 4) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := (ObeliskDictionary.packJointReadings [read_sx, read_sy] 4)
def q_2 (i : Fin 4) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

def fw_3_list : List Nat := read_none
def fw_3 (i : Fin 4) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_sx read_x)
def fq_3 (i : Fin 4) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := read_none
def fw_4 (i : Fin 4) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_sy read_y)
def fq_4 (i : Fin 4) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_5_list : List Nat := read_none
def fw_5 (i : Fin 4) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_z) case_shift) (ObeliskDictionary.compareProfileCases modelD alg_z case_start))
def fq_5 (i : Fin 4) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.free 0 2) := by decide

def r_6_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_v] 4)
def r_6 (i : Fin 4) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := (ObeliskDictionary.packJointReadings [read_x, read_y] 4)
def q_6 (i : Fin 4) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_proved : ObeliskUnified.Covers r_6 q_6 := (fibre_iff r_6 q_6).mp (checkFibre_sound rfl)

def r_7_list : List Nat := (ObeliskDictionary.packJointReadings [read_x, read_y] 4)
def r_7 (i : Fin 4) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_v] 4)
def q_7 (i : Fin 4) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_proved : ObeliskUnified.Covers r_7 q_7 := (fibre_iff r_7 q_7).mp (checkFibre_sound rfl)

def fw_8_list : List Nat := read_none
def fw_8 (i : Fin 4) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_z) case_moved) (ObeliskDictionary.compareProfileCases modelD alg_z case_start))
def fq_8 (i : Fin 4) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_9_list : List Nat := read_none
def fw_9 (i : Fin 4) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))) case_moved) read_x)
def fq_9 (i : Fin 4) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_10_list : List Nat := read_none
def fw_10 (i : Fin 4) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))) case_moved) read_y)
def fq_10 (i : Fin 4) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := read_none
def fw_11 (i : Fin 4) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_p) case_moved) (ObeliskDictionary.compareProfileCases modelD alg_p case_start))
def fq_11 (i : Fin 4) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := read_x
def fw_12 (i : Fin 4) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_v read_y)
def fq_12 (i : Fin 4) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_13_list : List Nat := read_x
def fw_13 (i : Fin 4) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_v read_y)
def fq_13 (i : Fin 4) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 1 fq_13 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def fw_14_list : List Nat := read_none
def fw_14 (i : Fin 4) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_u read_x)
def fq_14 (i : Fin 4) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_15_list : List Nat := read_x
def fw_15 (i : Fin 4) : Nat := fw_15_list.getD i.1 0
def fq_15_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_u read_gx)
def fq_15 (i : Fin 4) : Bool := (fq_15_nat_list.getD i.1 0) != 0
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 1 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 2) := by decide

def fw_16_list : List Nat := read_x
def fw_16 (i : Fin 4) : Nat := fw_16_list.getD i.1 0
def fq_16_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_v read_gy)
def fq_16 (i : Fin 4) : Bool := (fq_16_nat_list.getD i.1 0) != 0
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 1 fq_16 = (ObeliskDictionary.ForceVal.forcedFalse 2) := by decide

def fw_17_list : List Nat := read_x
def fw_17 (i : Fin 4) : Nat := fw_17_list.getD i.1 0
def fq_17_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_v read_sy)
def fq_17 (i : Fin 4) : Bool := (fq_17_nat_list.getD i.1 0) != 0
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 1 fq_17 = (ObeliskDictionary.ForceVal.forcedFalse 2) := by decide

def fw_18_list : List Nat := read_x
def fw_18 (i : Fin 4) : Nat := fw_18_list.getD i.1 0
def fq_18_nat_list : List Nat := read_gx
def fq_18 (i : Fin 4) : Bool := (fq_18_nat_list.getD i.1 0) != 0
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 0 fq_18 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_19_list : List Nat := read_x
def fw_19 (i : Fin 4) : Nat := fw_19_list.getD i.1 0
def fq_19_nat_list : List Nat := read_gy
def fq_19 (i : Fin 4) : Bool := (fq_19_nat_list.getD i.1 0) != 0
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 0 fq_19 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_20_list : List Nat := (ObeliskDictionary.packJointReadings [read_gx, read_gy] 4)
def r_20 (i : Fin 4) : Nat := r_20_list.getD i.1 0
def q_20_list : List Nat := (ObeliskDictionary.packJointReadings [read_x, read_y] 4)
def q_20 (i : Fin 4) : Nat := q_20_list.getD i.1 0
theorem j_20_covers_refuted : ¬ ObeliskUnified.Covers r_20 q_20 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨1, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_20 q_20).mpr h)

def fw_21_list : List Nat := read_none
def fw_21 (i : Fin 4) : Nat := fw_21_list.getD i.1 0
def fq_21_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))) case_gated) read_x)
def fq_21 (i : Fin 4) : Bool := (fq_21_nat_list.getD i.1 0) != 0
theorem j_21_force_checked : ObeliskDictionary.evalForce fw_21 0 fq_21 = (ObeliskDictionary.ForceVal.free 0 2) := by decide

def fw_22_list : List Nat := read_x
def fw_22 (i : Fin 4) : Nat := fw_22_list.getD i.1 0
def fq_22_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_v read_gy)
def fq_22 (i : Fin 4) : Bool := (fq_22_nat_list.getD i.1 0) != 0
theorem j_22_force_checked : ObeliskDictionary.evalForce fw_22 0 fq_22 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

#print axioms modelD_valid
#print axioms alg_z_verified
#print axioms alg_p_verified
#print axioms j_0_perp_checked
#print axioms j_1_covers_proved
#print axioms j_2_covers_proved
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_covers_proved
#print axioms j_7_covers_proved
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
#print axioms j_20_covers_refuted
#print axioms j_21_force_checked
#print axioms j_22_force_checked
end Cert_PlaneMap
