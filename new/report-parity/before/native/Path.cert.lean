import ForceDictionary
set_option autoImplicit false
namespace Cert_Path
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, true, false], [false, true, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_I : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_I_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_I) = [false, false, false, false] := by decide

def alg_R : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_R_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R) = [false, false, false, true] := by decide

def alg_blocked : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_blocked_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_blocked) = [false, false, false, false] := by decide

def alg_AB : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_AB_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_AB) = [true, true, true, false] := by decide

def alg_BC : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_BC_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_BC) = [true, true, true, true] := by decide

def alg_CD : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_CD_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_CD) = [false, true, true, true] := by decide

def alg_ABC : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_BC)
theorem alg_ABC_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ABC) = [true, false, true, true] := by decide

def alg_BCD : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_CD)
theorem alg_BCD_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_BCD) = [true, true, false, true] := by decide

def alg_ABCD : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_AB alg_CD)
theorem alg_ABCD_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ABCD) = [true, false, false, true] := by decide

def alg_AD : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_AD_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_AD) = [false, true, true, false] := by decide

def alg_BD : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_BD_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_BD) = [true, false, false, false] := by decide

def alg_ABD : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_AB (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_ABD_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ABD) = [true, true, false, false] := by decide

def alg_ACD : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_CD)
theorem alg_ACD_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ACD) = [false, false, true, true] := by decide

def case_bank : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_ABC, alg_AB, alg_BC]

def case_checkR : List (Fin 4 → Bool) := [alg_I, alg_R, alg_blocked]

def case_reached : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), alg_AB, alg_BC, alg_CD, alg_ABC, alg_BCD, alg_ABCD]

def case_cube : List (Fin 4 → Bool) := [alg_I, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_AB, (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), alg_R, alg_BC, alg_ABC, (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), alg_AD, alg_BD, alg_ABD, alg_CD, alg_ACD, alg_BCD, alg_ABCD]

def read_a : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_bank)

def read_b : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_bank)

def read_c : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_bank)

def read_d : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_bank)

def read_seen : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_checkR)

def read_qa : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_cube)

def read_qb : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_cube)

def read_qc : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_cube)

def read_qd : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_cube)

def read_xA : List Nat := (ObeliskDictionary.otherNatLists read_qb read_qd)

def read_xB : List Nat := read_qa

def read_xC : List Nat := read_qd

def read_xD : List Nat := (ObeliskDictionary.otherNatLists read_qa read_qc)

def read_sites : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_xA read_xB) (ObeliskDictionary.otherNatLists read_xC read_xD))

def read_edges : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_xA read_xB) (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_xB read_xC) (ObeliskDictionary.changeNatLists read_xC read_xD)))

def read_charge : List Nat := (ObeliskDictionary.otherNatLists read_sites read_edges)

def fw_0_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_0 (i : Fin 6) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [true, true, true, true, true, true]
def fq_0 (i : Fin 6) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def r_1_list : List Nat := (ObeliskDictionary.packJointReadings [read_a, read_b, read_c] 6)
def r_1 (i : Fin 6) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := read_d
def q_1 (i : Fin 6) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 6)) (y := (⟨1, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

def pr_2_list : List Nat := (ObeliskDictionary.packJointReadings [read_a, read_b, read_c, read_d] 6)
def pr_2 (i : Fin 6) : Nat := pr_2_list.getD i.1 0
def pid_2 (i : Fin 6) : Nat := i.1
theorem j_2_perp_checked : ObeliskUnified.Covers pr_2 pid_2 := (fibre_iff pr_2 pid_2).mp (checkFibre_sound rfl)

def fw_3_list : List Nat := [0, 1, 0]
def fw_3 (i : Fin 3) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := read_seen
def fq_3 (i : Fin 3) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_4_list : List Nat := [0, 1, 0]
def fw_4 (i : Fin 3) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := read_seen
def fq_4 (i : Fin 3) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := [0, 0, 0]
def fw_5 (i : Fin 3) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_checkR)
def fq_5 (i : Fin 3) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := [0, 0, 0]
def fw_6 (i : Fin 3) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_checkR)
def fq_6 (i : Fin 3) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := [0, 0, 0]
def fw_7 (i : Fin 3) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_checkR)
def fq_7 (i : Fin 3) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := [0]
def fw_8 (i : Fin 1) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [false]
def fq_8 (i : Fin 1) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def pr_9_list : List Nat := (ObeliskDictionary.packJointReadings [read_qa, read_qb, read_qc, read_qd] 16)
def pr_9 (i : Fin 16) : Nat := pr_9_list.getD i.1 0
def pid_9 (i : Fin 16) : Nat := i.1
theorem j_9_perp_checked : ObeliskUnified.Covers pr_9 pid_9 := (fibre_iff pr_9 pid_9).mp (checkFibre_sound rfl)

def r_10_list : List Nat := (ObeliskDictionary.packJointReadings [read_qa, read_qb, read_qc] 16)
def r_10 (i : Fin 16) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := read_qd
def q_10 (i : Fin 16) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_refuted : ¬ ObeliskUnified.Covers r_10 q_10 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨5, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_10 q_10).mpr h)

def fw_11_list : List Nat := [0, 1, 1, 1, 1, 0, 1, 1, 1, 0, 0, 0, 1, 0, 1, 1]
def fw_11 (i : Fin 16) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := read_charge
def fq_11 (i : Fin 16) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := [0, 1, 1, 1, 1, 0, 1, 1, 1, 0, 0, 0, 1, 0, 1, 1]
def fw_12 (i : Fin 16) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := read_charge
def fq_12 (i : Fin 16) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 1 fq_12 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

#print axioms modelD_valid
#print axioms alg_I_verified
#print axioms alg_R_verified
#print axioms alg_blocked_verified
#print axioms alg_AB_verified
#print axioms alg_BC_verified
#print axioms alg_CD_verified
#print axioms alg_ABC_verified
#print axioms alg_BCD_verified
#print axioms alg_ABCD_verified
#print axioms alg_AD_verified
#print axioms alg_BD_verified
#print axioms alg_ABD_verified
#print axioms alg_ACD_verified
#print axioms j_0_force_checked
#print axioms j_1_covers_refuted
#print axioms j_2_perp_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_perp_checked
#print axioms j_10_covers_refuted
#print axioms j_11_force_checked
#print axioms j_12_force_checked
end Cert_Path
