import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Sync
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_z : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z) = [false, false] := by decide

def alg_c : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_c_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_c) = [true, true] := by decide

def alg_w00 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_z (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_w00_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w00) = [true, false] := by decide

def alg_w01 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_z alg_c)
theorem alg_w01_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w01) = [true, true] := by decide

def alg_w10 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_w10_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w10) = [true, true] := by decide

def alg_w11 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_c)
theorem alg_w11_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w11) = [true, false] := by decide

def case_leftPort : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]

def case_rightPort : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_c, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_c, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_c, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_c, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_c, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_c, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_c, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_c]

def case_leftAsk : List (Fin 2 → Bool) := [alg_z, alg_z, alg_z, alg_z, alg_z, alg_z, alg_z, alg_z, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))]

def case_rightAsk : List (Fin 2 → Bool) := [alg_z, alg_z, alg_z, alg_z, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_z, alg_z, alg_z, alg_z, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))]

def case_held : List (Fin 2 → Bool) := [alg_z, alg_z, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_z, alg_z, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_z, alg_z, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_z, alg_z, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))]

def case_first : List (Fin 2 → Bool) := [alg_w00, alg_w00, alg_w00, alg_w00, alg_w00, alg_w00, alg_w00, alg_w00, alg_w00, alg_w00, alg_w10, alg_w10, alg_w00, alg_w00, alg_w10, alg_w10]

def case_second : List (Fin 2 → Bool) := [alg_w00, alg_w01, alg_w00, alg_w01, alg_w00, alg_w01, alg_w00, alg_w01, alg_w00, alg_w01, alg_w00, alg_w01, alg_w00, alg_w01, alg_w10, alg_w11]

def case_backLeft : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_z alg_w00), (ObeliskDictionary.turnProfile modelD alg_z alg_w00), (ObeliskDictionary.turnProfile modelD alg_z alg_w00), (ObeliskDictionary.turnProfile modelD alg_z alg_w00), (ObeliskDictionary.turnProfile modelD alg_z alg_w00), (ObeliskDictionary.turnProfile modelD alg_z alg_w00), (ObeliskDictionary.turnProfile modelD alg_z alg_w00), (ObeliskDictionary.turnProfile modelD alg_z alg_w00), (ObeliskDictionary.turnProfile modelD alg_z alg_w00), (ObeliskDictionary.turnProfile modelD alg_z alg_w00), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_w10), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_w10), (ObeliskDictionary.turnProfile modelD alg_z alg_w00), (ObeliskDictionary.turnProfile modelD alg_z alg_w00), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_w10), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_w10)]

def case_backRight : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_z alg_w00), (ObeliskDictionary.turnProfile modelD alg_z alg_w01), (ObeliskDictionary.turnProfile modelD alg_z alg_w00), (ObeliskDictionary.turnProfile modelD alg_z alg_w01), (ObeliskDictionary.turnProfile modelD alg_z alg_w00), (ObeliskDictionary.turnProfile modelD alg_z alg_w01), (ObeliskDictionary.turnProfile modelD alg_z alg_w00), (ObeliskDictionary.turnProfile modelD alg_z alg_w01), (ObeliskDictionary.turnProfile modelD alg_z alg_w00), (ObeliskDictionary.turnProfile modelD alg_z alg_w01), (ObeliskDictionary.turnProfile modelD alg_z alg_w00), (ObeliskDictionary.turnProfile modelD alg_z alg_w01), (ObeliskDictionary.turnProfile modelD alg_z alg_w00), (ObeliskDictionary.turnProfile modelD alg_z alg_w01), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_w10), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_w11)]

def case_again : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_z (ObeliskDictionary.turnProfile modelD alg_z alg_w00)), (ObeliskDictionary.turnProfile modelD alg_z (ObeliskDictionary.turnProfile modelD alg_z alg_w00)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_z alg_w00)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_z alg_w00)), (ObeliskDictionary.turnProfile modelD alg_z (ObeliskDictionary.turnProfile modelD alg_z alg_w00)), (ObeliskDictionary.turnProfile modelD alg_z (ObeliskDictionary.turnProfile modelD alg_z alg_w00)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_z alg_w00)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_z alg_w00)), (ObeliskDictionary.turnProfile modelD alg_z (ObeliskDictionary.turnProfile modelD alg_z alg_w00)), (ObeliskDictionary.turnProfile modelD alg_z (ObeliskDictionary.turnProfile modelD alg_z alg_w00)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_w10)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_w10)), (ObeliskDictionary.turnProfile modelD alg_z (ObeliskDictionary.turnProfile modelD alg_z alg_w00)), (ObeliskDictionary.turnProfile modelD alg_z (ObeliskDictionary.turnProfile modelD alg_z alg_w00)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_w10)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_w10))]

def read_P : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_leftAsk)

def read_Q : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_rightAsk)

def read_U : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_held)

def read_E : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_rightPort)

def read_unit : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_leftPort)

def read_bad : List Nat := (ObeliskDictionary.changeNatLists (ObeliskDictionary.otherNatLists read_unit read_P) read_Q)

def read_legal : List Nat := (ObeliskDictionary.otherNatLists read_unit read_bad)

def read_together : List Nat := (ObeliskDictionary.changeNatLists read_P read_Q)

def read_L : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_first)

def read_R : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_second)

def read_L0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_backLeft)

def read_R0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_backRight)

def read_future : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_again)

def read_movedL : List Nat := (ObeliskDictionary.changeNatLists read_P read_U)

def read_movedR : List Nat := (ObeliskDictionary.changeNatLists read_together read_U)

def read_parity : List Nat := (ObeliskDictionary.otherNatLists read_L read_R)

def read_equalHit : List Nat := (ObeliskDictionary.changeNatLists (ObeliskDictionary.changeNatLists read_together read_L) (ObeliskDictionary.otherNatLists read_unit read_E))

def read_oppositeHit : List Nat := (ObeliskDictionary.changeNatLists (ObeliskDictionary.changeNatLists read_together read_L) read_E)

def fw_0_list : List Nat := read_unit
def fw_0 (i : Fin 16) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_movedL read_L)
def fq_0 (i : Fin 16) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := read_unit
def fw_1 (i : Fin 16) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_movedR read_E) read_R)
def fq_1 (i : Fin 16) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := read_bad
def fw_2 (i : Fin 16) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := read_L
def fq_2 (i : Fin 16) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 4) := by decide

def fw_3_list : List Nat := read_bad
def fw_3 (i : Fin 16) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_E read_R)
def fq_3 (i : Fin 16) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 4) := by decide

def fw_4_list : List Nat := read_legal
def fw_4 (i : Fin 16) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := read_L0
def fq_4 (i : Fin 16) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := read_legal
def fw_5 (i : Fin 16) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_E read_R0)
def fq_5 (i : Fin 16) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := read_legal
def fw_6 (i : Fin 16) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_U read_future)
def fq_6 (i : Fin 16) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 1 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := read_together
def fw_7 (i : Fin 16) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_E read_parity)
def fq_7 (i : Fin 16) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 12) := by decide

def fw_8_list : List Nat := read_equalHit
def fw_8 (i : Fin 16) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := read_R
def fq_8 (i : Fin 16) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 1 fq_8 = (ObeliskDictionary.ForceVal.forcedTrue 14) := by decide

def fw_9_list : List Nat := read_oppositeHit
def fw_9 (i : Fin 16) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := read_R
def fq_9 (i : Fin 16) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 1 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 15) := by decide

def r_10_list : List Nat := read_P
def r_10 (i : Fin 16) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := read_legal
def q_10 (i : Fin 16) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_refuted : ¬ ObeliskUnified.Covers r_10 q_10 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨4, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_10 q_10).mpr h)

def r_11_list : List Nat := read_Q
def r_11 (i : Fin 16) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := read_legal
def q_11 (i : Fin 16) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_refuted : ¬ ObeliskUnified.Covers r_11 q_11 := fun h =>
  collision_refutes (x := (⟨4, by decide⟩ : Fin 16)) (y := (⟨12, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_11 q_11).mpr h)

def r_12_list : List Nat := (ObeliskDictionary.packJointReadings [read_P, read_Q, read_L] 16)
def r_12 (i : Fin 16) : Nat := r_12_list.getD i.1 0
def q_12_list : List Nat := read_E
def q_12 (i : Fin 16) : Nat := q_12_list.getD i.1 0
theorem j_12_covers_refuted : ¬ ObeliskUnified.Covers r_12 q_12 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨1, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_12 q_12).mpr h)

def r_13_list : List Nat := (ObeliskDictionary.packJointReadings [read_P, read_Q, read_R] 16)
def r_13 (i : Fin 16) : Nat := r_13_list.getD i.1 0
def q_13_list : List Nat := read_E
def q_13 (i : Fin 16) : Nat := q_13_list.getD i.1 0
theorem j_13_covers_refuted : ¬ ObeliskUnified.Covers r_13 q_13 := fun h =>
  collision_refutes (x := (⟨12, by decide⟩ : Fin 16)) (y := (⟨15, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_13 q_13).mpr h)

def r_14_list : List Nat := (ObeliskDictionary.packJointReadings [read_P, read_Q, read_L, read_R] 16)
def r_14 (i : Fin 16) : Nat := r_14_list.getD i.1 0
def q_14_list : List Nat := read_E
def q_14 (i : Fin 16) : Nat := q_14_list.getD i.1 0
theorem j_14_covers_proved : ObeliskUnified.Covers r_14 q_14 := (fibre_iff r_14 q_14).mp (checkFibre_sound rfl)

def r_15_list : List Nat := (ObeliskDictionary.packJointReadings [read_P, read_Q, read_L0, read_R0] 16)
def r_15 (i : Fin 16) : Nat := r_15_list.getD i.1 0
def q_15_list : List Nat := read_future
def q_15 (i : Fin 16) : Nat := q_15_list.getD i.1 0
theorem j_15_covers_refuted : ¬ ObeliskUnified.Covers r_15 q_15 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨2, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_15 q_15).mpr h)

def r_16_list : List Nat := (ObeliskDictionary.packJointReadings [read_P, read_Q, read_L0, read_R0, read_U] 16)
def r_16 (i : Fin 16) : Nat := r_16_list.getD i.1 0
def q_16_list : List Nat := read_future
def q_16 (i : Fin 16) : Nat := q_16_list.getD i.1 0
theorem j_16_covers_proved : ObeliskUnified.Covers r_16 q_16 := (fibre_iff r_16 q_16).mp (checkFibre_sound rfl)

#print axioms modelD_valid
#print axioms alg_z_verified
#print axioms alg_c_verified
#print axioms alg_w00_verified
#print axioms alg_w01_verified
#print axioms alg_w10_verified
#print axioms alg_w11_verified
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
#print axioms j_10_covers_refuted
#print axioms j_11_covers_refuted
#print axioms j_12_covers_refuted
#print axioms j_13_covers_refuted
#print axioms j_14_covers_proved
#print axioms j_15_covers_refuted
#print axioms j_16_covers_proved
end Cert_Sync
