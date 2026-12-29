import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_ChainAccess
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, true, false, false, false, true, false], [true, false, false, false, false, false, false, false], [true, false, false, true, false, false, false, false], [false, false, true, false, true, false, false, false], [false, false, false, true, false, true, false, false], [false, false, false, false, true, false, false, false], [true, false, false, false, false, false, false, true], [false, false, false, false, false, false, true, false]]
def modelD (i j : Fin 8) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_p : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true, true, false, false, false, true, false] := by decide

def alg_dg : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)))
theorem alg_dg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dg) = [false, false, true, true, true, true, false, false] := by decide

def alg_cd : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))
theorem alg_cd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_cd) = [true, false, true, true, true, false, false, false] := by decide

def alg_z : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))))
theorem alg_z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z) = [true, false, true, false, true, true, false, false] := by decide

def alg_left : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_cd (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)))
theorem alg_left_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_left) = [true, false, true, false, true, true, false, false] := by decide

def alg_right : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) alg_dg)
theorem alg_right_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_right) = [true, false, true, false, true, true, false, false] := by decide

def alg_pc : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_pc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pc) = [false, true, true, true, false, false, true, false] := by decide

def alg_pcd : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_pc (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))
theorem alg_pcd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pcd) = [false, true, false, true, true, false, true, false] := by decide

def alg_pcdg : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_pcd (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)))
theorem alg_pcdg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pcdg) = [false, true, false, false, true, true, true, false] := by decide

def case_roots : List (Fin 8 → Bool) := [alg_z, alg_left, alg_right]

def case_all : List (Fin 8 → Bool) := [alg_pcdg, (ObeliskDictionary.produceProfile modelD alg_p alg_left), (ObeliskDictionary.produceProfile modelD alg_p alg_right)]

def case_test : List (Fin 8 → Bool) := [alg_p, (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8))]

def case_one : List (Fin 8 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_z alg_p), (ObeliskDictionary.turnProfile modelD alg_z (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))), (ObeliskDictionary.turnProfile modelD alg_z (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8))), (ObeliskDictionary.turnProfile modelD alg_z (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))), (ObeliskDictionary.turnProfile modelD alg_z (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))), (ObeliskDictionary.turnProfile modelD alg_z (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)))]

def case_several : List (Fin 8 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) alg_p))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8))))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)))))))]

def read_root : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) case_roots), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) case_roots), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) case_roots), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) case_roots), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) case_roots), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) case_roots), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) case_roots), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) case_roots)] 3)

def read_finish : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) case_all), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) case_all), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) case_all), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) case_all), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) case_all), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) case_all), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) case_all), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) case_all)] 3)

def read_startHit : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_roots)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_startHit read_startHit)

def read_zbit : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) case_test) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) case_test))

def r_0_list : List Nat := read_zero
def r_0 (i : Fin 3) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := read_root
def q_0 (i : Fin 3) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_proved : ObeliskUnified.Covers r_0 q_0 := (fibre_iff r_0 q_0).mp (checkFibre_sound rfl)

def r_1_list : List Nat := read_zero
def r_1 (i : Fin 3) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := read_finish
def q_1 (i : Fin 3) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def fw_2_list : List Nat := read_zero
def fw_2 (i : Fin 3) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := read_startHit
def fq_2 (i : Fin 3) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_3_list : List Nat := read_zero
def fw_3 (i : Fin 3) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) case_roots)
def fq_3 (i : Fin 3) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_4_list : List Nat := read_zero
def fw_4 (i : Fin 3) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) case_all)
def fq_4 (i : Fin 3) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_5_list : List Nat := read_zbit
def fw_5 (i : Fin 6) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) case_one) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) case_several))
def fq_5 (i : Fin 6) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := read_zbit
def fw_6 (i : Fin 6) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) case_one) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) case_several))
def fq_6 (i : Fin 6) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := read_zbit
def fw_7 (i : Fin 6) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) case_one) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) case_several))
def fq_7 (i : Fin 6) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := read_zbit
def fw_8 (i : Fin 6) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) case_one) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) case_several))
def fq_8 (i : Fin 6) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_9_list : List Nat := read_zbit
def fw_9 (i : Fin 6) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) case_one) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) case_several))
def fq_9 (i : Fin 6) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_10_list : List Nat := read_zbit
def fw_10 (i : Fin 6) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) case_one) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) case_several))
def fq_10 (i : Fin 6) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := read_zbit
def fw_11 (i : Fin 6) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) case_one) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) case_several))
def fq_11 (i : Fin 6) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := read_zbit
def fw_12 (i : Fin 6) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) case_one) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) case_several))
def fq_12 (i : Fin 6) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms modelD_valid
#print axioms alg_p_verified
#print axioms alg_dg_verified
#print axioms alg_cd_verified
#print axioms alg_z_verified
#print axioms alg_left_verified
#print axioms alg_right_verified
#print axioms alg_pc_verified
#print axioms alg_pcd_verified
#print axioms alg_pcdg_verified
#print axioms j_0_covers_proved
#print axioms j_1_covers_proved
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
end Cert_ChainAccess
