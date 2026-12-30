import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Cycle
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_z : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z) = [false, false] := by decide

def alg_c : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_c_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_c) = [true, true] := by decide

def alg_z1 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_z))
theorem alg_z1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z1) = [false, false] := by decide

def alg_b1 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))))
theorem alg_b1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1) = [true, true] := by decide

def alg_a1 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))))
theorem alg_a1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a1) = [true, false] := by decide

def alg_c1 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_c))
theorem alg_c1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_c1) = [false, true] := by decide

def alg_z2 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_z1))
theorem alg_z2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z2) = [false, false] := by decide

def alg_b2 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_b1))
theorem alg_b2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b2) = [false, true] := by decide

def alg_a2 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_a1))
theorem alg_a2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a2) = [true, true] := by decide

def alg_c2 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_c1))
theorem alg_c2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_c2) = [true, false] := by decide

def alg_z3 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_z2))
theorem alg_z3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z3) = [false, false] := by decide

def alg_b3 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_b2))
theorem alg_b3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b3) = [true, false] := by decide

def alg_a3 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_a2))
theorem alg_a3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a3) = [false, true] := by decide

def alg_c3 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_c2))
theorem alg_c3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_c3) = [true, true] := by decide

def case_memory : List (Fin 2 → Bool) := [alg_z, alg_z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_c, alg_c]

def case_target : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_c, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_c, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_c, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_c]

def case_first : List (Fin 2 → Bool) := [alg_z1, alg_z1, alg_b1, alg_b1, alg_a1, alg_a1, alg_c1, alg_c1]

def case_second : List (Fin 2 → Bool) := [alg_z2, alg_z2, alg_b2, alg_b2, alg_a2, alg_a2, alg_c2, alg_c2]

def case_third : List (Fin 2 → Bool) := [alg_z3, alg_z3, alg_b3, alg_b3, alg_a3, alg_a3, alg_c3, alg_c3]

def read_U : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_memory)

def read_V : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_memory)

def read_K : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_target)

def read_unit : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_target)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_unit read_unit)

def read_readV : List Nat := (ObeliskDictionary.otherNatLists read_zero (ObeliskDictionary.changeNatLists read_V read_K))

def read_restored : List Nat := (ObeliskDictionary.otherNatLists read_readV (ObeliskDictionary.changeNatLists read_V read_K))

def read_readU : List Nat := (ObeliskDictionary.otherNatLists read_restored (ObeliskDictionary.changeNatLists read_U read_K))

def read_cleared : List Nat := (ObeliskDictionary.otherNatLists read_readU (ObeliskDictionary.changeNatLists read_U read_K))

def read_U1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_first)

def read_V1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_first)

def read_U2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_second)

def read_V2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_second)

def read_U3 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_third)

def read_V3 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_third)

def read_Y1 : List Nat := (ObeliskDictionary.otherNatLists read_cleared (ObeliskDictionary.changeNatLists read_V1 read_K))

def read_Y2 : List Nat := (ObeliskDictionary.changeNatLists read_V2 read_K)

def read_Y3 : List Nat := (ObeliskDictionary.changeNatLists read_V3 read_K)

def read_parity : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_U read_V) read_K)

def read_evenOne : List Nat := (ObeliskDictionary.changeNatLists (ObeliskDictionary.otherNatLists read_unit read_parity) read_K)

def read_oddOne : List Nat := (ObeliskDictionary.changeNatLists read_parity read_K)

def read_pulseOne : List Nat := (ObeliskDictionary.otherNatLists read_K read_U)

def read_pulseTwo : List Nat := (ObeliskDictionary.otherNatLists read_pulseOne read_U1)

def fw_0_list : List Nat := read_unit
def fw_0 (i : Fin 8) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_restored
def fq_0 (i : Fin 8) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := read_unit
def fw_1 (i : Fin 8) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := read_cleared
def fq_1 (i : Fin 8) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := read_unit
def fw_2 (i : Fin 8) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_U1 read_V)
def fq_2 (i : Fin 8) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := read_unit
def fw_3 (i : Fin 8) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_V1 (ObeliskDictionary.otherNatLists read_U read_V))
def fq_3 (i : Fin 8) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := read_unit
def fw_4 (i : Fin 8) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_U3 read_U)
def fq_4 (i : Fin 8) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := read_unit
def fw_5 (i : Fin 8) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_V3 read_V)
def fq_5 (i : Fin 8) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_6_list : List Nat := (ObeliskDictionary.packJointReadings [read_U1, read_V1, read_K] 8)
def r_6 (i : Fin 8) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := (ObeliskDictionary.packJointReadings [read_U, read_V, read_K] 8)
def q_6 (i : Fin 8) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_proved : ObeliskUnified.Covers r_6 q_6 := (fibre_iff r_6 q_6).mp (checkFibre_sound rfl)

def r_7_list : List Nat := (ObeliskDictionary.packJointReadings [read_V, read_K] 8)
def r_7 (i : Fin 8) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := read_V1
def q_7 (i : Fin 8) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_refuted : ¬ ObeliskUnified.Covers r_7 q_7 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨4, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_7 q_7).mpr h)

def r_8_list : List Nat := (ObeliskDictionary.packJointReadings [read_V, read_K, read_V1] 8)
def r_8 (i : Fin 8) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := (ObeliskDictionary.packJointReadings [read_U, read_V, read_K] 8)
def q_8 (i : Fin 8) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_proved : ObeliskUnified.Covers r_8 q_8 := (fibre_iff r_8 q_8).mp (checkFibre_sound rfl)

def r_9_list : List Nat := (ObeliskDictionary.packJointReadings [read_readV, read_Y1, read_Y2] 8)
def r_9 (i : Fin 8) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := (ObeliskDictionary.packJointReadings [read_Y1, read_Y2, read_Y3] 8)
def q_9 (i : Fin 8) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_proved : ObeliskUnified.Covers r_9 q_9 := (fibre_iff r_9 q_9).mp (checkFibre_sound rfl)

def r_10_list : List Nat := (ObeliskDictionary.packJointReadings [read_readV, read_Y1, read_Y2] 8)
def r_10 (i : Fin 8) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := read_K
def q_10 (i : Fin 8) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_refuted : ¬ ObeliskUnified.Covers r_10 q_10 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨1, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_10 q_10).mpr h)

def r_11_list : List Nat := (ObeliskDictionary.packJointReadings [read_readV, read_readU] 8)
def r_11 (i : Fin 8) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := read_Y1
def q_11 (i : Fin 8) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_proved : ObeliskUnified.Covers r_11 q_11 := (fibre_iff r_11 q_11).mp (checkFibre_sound rfl)

def r_12_list : List Nat := (ObeliskDictionary.packJointReadings [read_U, read_K] 8)
def r_12 (i : Fin 8) : Nat := r_12_list.getD i.1 0
def q_12_list : List Nat := read_Y1
def q_12 (i : Fin 8) : Nat := q_12_list.getD i.1 0
theorem j_12_covers_refuted : ¬ ObeliskUnified.Covers r_12 q_12 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 8)) (y := (⟨3, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_12 q_12).mpr h)

def r_13_list : List Nat := (ObeliskDictionary.packJointReadings [read_V, read_K] 8)
def r_13 (i : Fin 8) : Nat := r_13_list.getD i.1 0
def q_13_list : List Nat := read_Y1
def q_13 (i : Fin 8) : Nat := q_13_list.getD i.1 0
theorem j_13_covers_refuted : ¬ ObeliskUnified.Covers r_13 q_13 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 8)) (y := (⟨5, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_13 q_13).mpr h)

def fw_14_list : List Nat := read_evenOne
def fw_14 (i : Fin 8) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := read_Y1
def fq_14 (i : Fin 8) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 1 fq_14 = (ObeliskDictionary.ForceVal.forcedTrue 3) := by decide

def fw_15_list : List Nat := read_oddOne
def fw_15 (i : Fin 8) : Nat := fw_15_list.getD i.1 0
def fq_15_nat_list : List Nat := read_Y1
def fq_15 (i : Fin 8) : Bool := (fq_15_nat_list.getD i.1 0) != 0
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 1 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def r_16_list : List Nat := (ObeliskDictionary.packJointReadings [read_K, read_pulseOne] 8)
def r_16 (i : Fin 8) : Nat := r_16_list.getD i.1 0
def q_16_list : List Nat := (ObeliskDictionary.packJointReadings [read_U, read_V, read_K] 8)
def q_16 (i : Fin 8) : Nat := q_16_list.getD i.1 0
theorem j_16_covers_refuted : ¬ ObeliskUnified.Covers r_16 q_16 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨2, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_16 q_16).mpr h)

def r_17_list : List Nat := (ObeliskDictionary.packJointReadings [read_K, read_pulseOne, read_pulseTwo] 8)
def r_17 (i : Fin 8) : Nat := r_17_list.getD i.1 0
def q_17_list : List Nat := (ObeliskDictionary.packJointReadings [read_U, read_V, read_K] 8)
def q_17 (i : Fin 8) : Nat := q_17_list.getD i.1 0
theorem j_17_covers_proved : ObeliskUnified.Covers r_17 q_17 := (fibre_iff r_17 q_17).mp (checkFibre_sound rfl)

#print axioms modelD_valid
#print axioms alg_z_verified
#print axioms alg_c_verified
#print axioms alg_z1_verified
#print axioms alg_b1_verified
#print axioms alg_a1_verified
#print axioms alg_c1_verified
#print axioms alg_z2_verified
#print axioms alg_b2_verified
#print axioms alg_a2_verified
#print axioms alg_c2_verified
#print axioms alg_z3_verified
#print axioms alg_b3_verified
#print axioms alg_a3_verified
#print axioms alg_c3_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_covers_proved
#print axioms j_7_covers_refuted
#print axioms j_8_covers_proved
#print axioms j_9_covers_proved
#print axioms j_10_covers_refuted
#print axioms j_11_covers_proved
#print axioms j_12_covers_refuted
#print axioms j_13_covers_refuted
#print axioms j_14_force_checked
#print axioms j_15_force_checked
#print axioms j_16_covers_refuted
#print axioms j_17_covers_proved
end Cert_Cycle
