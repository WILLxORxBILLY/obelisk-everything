import ForceDictionary
set_option autoImplicit false
namespace Cert_Line6
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false, false, false], [true, false, true, false, false, false], [false, true, false, true, false, false], [false, false, true, false, true, false], [false, false, false, true, false, true], [false, false, false, false, true, false]]
def modelD (i j : Fin 6) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_AB : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)))
theorem alg_AB_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_AB) = [true, true, true, false, false, false] := by decide

def alg_BC : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))
theorem alg_BC_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_BC) = [true, true, true, true, false, false] := by decide

def alg_CD : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)))
theorem alg_CD_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_CD) = [false, true, true, true, true, false] := by decide

def alg_DE : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)))
theorem alg_DE_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_DE) = [false, false, true, true, true, true] := by decide

def alg_EF : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)))
theorem alg_EF_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_EF) = [false, false, false, true, true, true] := by decide

def alg_ABC : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) alg_BC)
theorem alg_ABC_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ABC) = [true, false, true, true, false, false] := by decide

def alg_BCD : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) alg_CD)
theorem alg_BCD_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_BCD) = [true, true, false, true, true, false] := by decide

def alg_CDE : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) alg_DE)
theorem alg_CDE_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_CDE) = [false, true, true, false, true, true] := by decide

def alg_DEF : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) alg_EF)
theorem alg_DEF_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_DEF) = [false, false, true, true, false, true] := by decide

def alg_ABCD : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_AB alg_CD)
theorem alg_ABCD_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ABCD) = [true, false, false, true, true, false] := by decide

def alg_BCDE : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_BC alg_DE)
theorem alg_BCDE_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_BCDE) = [true, true, false, false, true, true] := by decide

def alg_CDEF : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_CD alg_EF)
theorem alg_CDEF_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_CDEF) = [false, true, true, false, false, true] := by decide

def alg_ABCDE : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_AB alg_CDE)
theorem alg_ABCDE_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ABCDE) = [true, false, false, false, true, true] := by decide

def alg_BCDEF : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_BC alg_DEF)
theorem alg_BCDEF_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_BCDEF) = [true, true, false, false, false, true] := by decide

def alg_ABCDEF : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_ABC alg_DEF)
theorem alg_ABCDEF_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ABCDEF) = [true, false, false, false, false, true] := by decide

def alg_ACE : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))
theorem alg_ACE_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ACE) = [false, false, false, false, false, true] := by decide

def case_reached : List (Fin 6 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)), alg_AB, alg_BC, alg_CD, alg_DE, alg_EF, alg_ABC, alg_BCD, alg_CDE, alg_DEF, alg_ABCD, alg_BCDE, alg_CDEF, alg_ABCDE, alg_BCDEF, alg_ABCDEF]

def case_bank : List (Fin 6 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)), alg_AB, alg_BC, alg_CD, alg_DE, alg_EF, alg_ABC, alg_BCD, alg_CDE, alg_DEF, alg_ABCD, alg_BCDE, alg_CDEF, alg_ABCDE, alg_BCDEF, alg_ABCDEF, alg_ACE]

def read_qa : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) case_bank)

def read_qb : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) case_bank)

def read_qc : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) case_bank)

def read_qd : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) case_bank)

def read_qe : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_bank)

def read_qf : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) case_bank)

def read_xA : List Nat := (ObeliskDictionary.otherNatLists read_qb (ObeliskDictionary.otherNatLists read_qd read_qf))

def read_xB : List Nat := read_qa

def read_xC : List Nat := (ObeliskDictionary.otherNatLists read_qd read_qf)

def read_xD : List Nat := (ObeliskDictionary.otherNatLists read_qa read_qc)

def read_xE : List Nat := read_qf

def read_xF : List Nat := (ObeliskDictionary.otherNatLists read_qa (ObeliskDictionary.otherNatLists read_qc read_qe))

def read_sites : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_xA (ObeliskDictionary.otherNatLists read_xB read_xC)) (ObeliskDictionary.otherNatLists read_xD (ObeliskDictionary.otherNatLists read_xE read_xF)))

def read_edges : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_xA read_xB) (ObeliskDictionary.changeNatLists read_xB read_xC)) (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_xC read_xD) (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_xD read_xE) (ObeliskDictionary.changeNatLists read_xE read_xF))))

def read_charge : List Nat := (ObeliskDictionary.otherNatLists read_sites read_edges)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_qa read_qa)

def read_split : List Nat := (ObeliskDictionary.changeNatLists (ObeliskDictionary.otherNatLists read_xA (ObeliskDictionary.changeNatLists read_xA read_xB)) read_xC)

def pr_0_list : List Nat := (ObeliskDictionary.packJointReadings [read_qa, read_qb, read_qc, read_qd, read_qe, read_qf] 22)
def pr_0 (i : Fin 22) : Nat := pr_0_list.getD i.1 0
def pid_0 (i : Fin 22) : Nat := i.1
theorem j_0_perp_checked : ObeliskUnified.Covers pr_0 pid_0 := (fibre_iff pr_0 pid_0).mp (checkFibre_sound rfl)

def fw_1_list : List Nat := [0, 0, 0, 0, 0, 1]
def fw_1 (i : Fin 6) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, false, false, false, false, true]
def fq_1 (i : Fin 6) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := [0, 0, 0, 0, 0, 1]
def fw_2 (i : Fin 6) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false, false, false, false, true]
def fq_2 (i : Fin 6) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 5) := by decide

def fw_3_list : List Nat := read_zero
def fw_3 (i : Fin 22) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := read_charge
def fq_3 (i : Fin 22) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_4_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1]
def fw_4 (i : Fin 22) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := read_split
def fq_4 (i : Fin 22) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1]
def fw_5 (i : Fin 22) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := read_split
def fq_5 (i : Fin 22) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.forcedTrue 21) := by decide

#print axioms modelD_valid
#print axioms alg_AB_verified
#print axioms alg_BC_verified
#print axioms alg_CD_verified
#print axioms alg_DE_verified
#print axioms alg_EF_verified
#print axioms alg_ABC_verified
#print axioms alg_BCD_verified
#print axioms alg_CDE_verified
#print axioms alg_DEF_verified
#print axioms alg_ABCD_verified
#print axioms alg_BCDE_verified
#print axioms alg_CDEF_verified
#print axioms alg_ABCDE_verified
#print axioms alg_BCDEF_verified
#print axioms alg_ABCDEF_verified
#print axioms alg_ACE_verified
#print axioms j_0_perp_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
end Cert_Line6
