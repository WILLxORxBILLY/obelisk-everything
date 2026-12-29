import ForceDictionary
set_option autoImplicit false
namespace Cert_Seven
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false, false, false, false, false], [true, false, true, false, false, false, false, false], [false, true, false, true, false, false, false, false], [false, false, true, false, true, false, false, false], [false, false, false, true, false, true, false, false], [false, false, false, false, true, false, true, false], [false, false, false, false, false, true, false, true], [false, false, false, false, false, false, true, false]]
def modelD (i j : Fin 8) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_AB : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_AB_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_AB) = [true, true, true, false, false, false, false, false] := by decide

def alg_BC : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_BC_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_BC) = [true, true, true, true, false, false, false, false] := by decide

def alg_CD : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))
theorem alg_CD_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_CD) = [false, true, true, true, true, false, false, false] := by decide

def alg_DE : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)))
theorem alg_DE_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_DE) = [false, false, true, true, true, true, false, false] := by decide

def alg_EF : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))
theorem alg_EF_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_EF) = [false, false, false, true, true, true, true, false] := by decide

def alg_FG : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)))
theorem alg_FG_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_FG) = [false, false, false, false, true, true, true, true] := by decide

def alg_GX : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))
theorem alg_GX_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_GX) = [false, false, false, false, false, true, true, true] := by decide

def alg_ABC : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) alg_BC)
theorem alg_ABC_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ABC) = [true, false, true, true, false, false, false, false] := by decide

def alg_BCD : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) alg_CD)
theorem alg_BCD_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_BCD) = [true, true, false, true, true, false, false, false] := by decide

def alg_CDE : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) alg_DE)
theorem alg_CDE_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_CDE) = [false, true, true, false, true, true, false, false] := by decide

def alg_DEF : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_EF)
theorem alg_DEF_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_DEF) = [false, false, true, true, false, true, true, false] := by decide

def alg_EFG : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) alg_FG)
theorem alg_EFG_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_EFG) = [false, false, false, true, true, false, true, true] := by decide

def alg_FGX : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_GX)
theorem alg_FGX_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_FGX) = [false, false, false, false, true, true, false, true] := by decide

def alg_ABCD : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_AB alg_CD)
theorem alg_ABCD_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ABCD) = [true, false, false, true, true, false, false, false] := by decide

def alg_BCDE : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_BC alg_DE)
theorem alg_BCDE_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_BCDE) = [true, true, false, false, true, true, false, false] := by decide

def alg_CDEF : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_CD alg_EF)
theorem alg_CDEF_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_CDEF) = [false, true, true, false, false, true, true, false] := by decide

def alg_DEFG : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_DE alg_FG)
theorem alg_DEFG_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_DEFG) = [false, false, true, true, false, false, true, true] := by decide

def alg_EFGX : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_EF alg_GX)
theorem alg_EFGX_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_EFGX) = [false, false, false, true, true, false, false, true] := by decide

def alg_ABCDE : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_AB alg_CDE)
theorem alg_ABCDE_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ABCDE) = [true, false, false, false, true, true, false, false] := by decide

def alg_BCDEF : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_BC alg_DEF)
theorem alg_BCDEF_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_BCDEF) = [true, true, false, false, false, true, true, false] := by decide

def alg_CDEFG : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_CD alg_EFG)
theorem alg_CDEFG_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_CDEFG) = [false, true, true, false, false, false, true, true] := by decide

def alg_DEFGX : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_DE alg_FGX)
theorem alg_DEFGX_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_DEFGX) = [false, false, true, true, false, false, false, true] := by decide

def alg_ABCDEF : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_ABC alg_DEF)
theorem alg_ABCDEF_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ABCDEF) = [true, false, false, false, false, true, true, false] := by decide

def alg_BCDEFG : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_BCD alg_EFG)
theorem alg_BCDEFG_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_BCDEFG) = [true, true, false, false, false, false, true, true] := by decide

def alg_CDEFGX : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_CDE alg_FGX)
theorem alg_CDEFGX_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_CDEFGX) = [false, true, true, false, false, false, false, true] := by decide

def alg_ABCDEFG : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_ABC alg_DEFG)
theorem alg_ABCDEFG_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ABCDEFG) = [true, false, false, false, false, false, true, true] := by decide

def alg_BCDEFGX : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_BCD alg_EFGX)
theorem alg_BCDEFGX_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_BCDEFGX) = [true, true, false, false, false, false, false, true] := by decide

def alg_ABCDEFGX : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_ABCD alg_EFGX)
theorem alg_ABCDEFGX_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ABCDEFGX) = [true, false, false, false, false, false, false, true] := by decide

def alg_CEG : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8))))
theorem alg_CEG_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_CEG) = [false, true, false, false, false, false, false, true] := by decide

def alg_R : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) alg_CEG)
theorem alg_R_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R) = [false, false, false, false, false, false, false, true] := by decide

def case_reached : List (Fin 8 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)), alg_AB, alg_BC, alg_CD, alg_DE, alg_EF, alg_FG, alg_ABC, alg_BCD, alg_CDE, alg_DEF, alg_EFG, alg_ABCD, alg_BCDE, alg_CDEF, alg_DEFG, alg_ABCDE, alg_BCDEF, alg_CDEFG, alg_ABCDEF, alg_BCDEFG, alg_ABCDEFG]

def case_probes : List (Fin 8 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8))]

def case_twins : List (Fin 8 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)), alg_CEG]

def case_grown : List (Fin 8 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)), alg_AB, alg_BC, alg_CD, alg_DE, alg_EF, alg_FG, alg_GX, alg_ABC, alg_BCD, alg_CDE, alg_DEF, alg_EFG, alg_FGX, alg_ABCD, alg_BCDE, alg_CDEF, alg_DEFG, alg_EFGX, alg_ABCDE, alg_BCDEF, alg_CDEFG, alg_DEFGX, alg_ABCDEF, alg_BCDEFG, alg_CDEFGX, alg_ABCDEFG, alg_BCDEFGX, alg_ABCDEFGX]

def case_bank : List (Fin 8 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)), (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)), alg_AB, alg_BC, alg_CD, alg_DE, alg_EF, alg_FG, alg_GX, alg_ABC, alg_BCD, alg_CDE, alg_DEF, alg_EFG, alg_FGX, alg_ABCD, alg_BCDE, alg_CDEF, alg_DEFG, alg_EFGX, alg_ABCDE, alg_BCDEF, alg_CDEFG, alg_DEFGX, alg_ABCDEF, alg_BCDEFG, alg_CDEFGX, alg_ABCDEFG, alg_BCDEFGX, alg_ABCDEFGX, alg_CEG]

def read_qa : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) case_reached)

def read_qb : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) case_reached)

def read_qc : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) case_reached)

def read_qd : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) case_reached)

def read_qe : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) case_reached)

def read_qf : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) case_reached)

def read_qg : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) case_reached)

def read_qx : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) case_reached)

def read_r3 : List Nat := read_qg

def read_r2 : List Nat := (ObeliskDictionary.otherNatLists read_qf read_r3)

def read_r1 : List Nat := (ObeliskDictionary.otherNatLists read_qe read_r2)

def read_r0 : List Nat := (ObeliskDictionary.otherNatLists read_qd read_r1)

def read_ab : List Nat := (ObeliskDictionary.changeNatLists read_r0 read_r1)

def read_cd : List Nat := (ObeliskDictionary.changeNatLists read_r2 read_r3)

def read_three : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_ab (ObeliskDictionary.otherNatLists read_r2 read_r3)) (ObeliskDictionary.changeNatLists read_cd (ObeliskDictionary.otherNatLists read_r0 read_r1)))

def read_decoder : List Nat := (ObeliskDictionary.otherNatLists read_three (ObeliskDictionary.changeNatLists read_ab read_cd))

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_qa read_qa)

def read_annihilator : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_R case_probes)

def read_ta : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) case_twins)

def read_tb : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) case_twins)

def read_tc : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) case_twins)

def read_td : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) case_twins)

def read_te : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) case_twins)

def read_tf : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) case_twins)

def read_tg : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) case_twins)

def read_tx : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) case_twins)

def read_ba : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) case_bank)

def read_bb : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) case_bank)

def read_bc : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) case_bank)

def read_bd : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) case_bank)

def read_be : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) case_bank)

def read_bf : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) case_bank)

def read_bg : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) case_bank)

def read_bx : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) case_bank)

def read_xA : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_bb read_bd) (ObeliskDictionary.otherNatLists read_bf read_bx))

def read_xB : List Nat := read_ba

def read_xC : List Nat := (ObeliskDictionary.otherNatLists read_bd (ObeliskDictionary.otherNatLists read_bf read_bx))

def read_xD : List Nat := (ObeliskDictionary.otherNatLists read_ba read_bc)

def read_xE : List Nat := (ObeliskDictionary.otherNatLists read_bf read_bx)

def read_xF : List Nat := (ObeliskDictionary.otherNatLists read_ba (ObeliskDictionary.otherNatLists read_bc read_be))

def read_xG : List Nat := read_bx

def read_xX : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_ba read_bc) (ObeliskDictionary.otherNatLists read_be read_bg))

def read_sites : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_xA read_xB) (ObeliskDictionary.otherNatLists read_xC read_xD)) (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_xE read_xF) (ObeliskDictionary.otherNatLists read_xG read_xX)))

def read_edges : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_xA read_xB) (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_xB read_xC) (ObeliskDictionary.changeNatLists read_xC read_xD))) (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_xD read_xE) (ObeliskDictionary.changeNatLists read_xE read_xF)) (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_xF read_xG) (ObeliskDictionary.changeNatLists read_xG read_xX))))

def read_charge : List Nat := (ObeliskDictionary.otherNatLists read_sites read_edges)

def read_none : List Nat := (ObeliskDictionary.otherNatLists read_ba read_ba)

def pr_0_list : List Nat := (ObeliskDictionary.packJointReadings [read_qa, read_qb, read_qc, read_qd, read_qe, read_qf, read_qg] 28)
def pr_0 (i : Fin 28) : Nat := pr_0_list.getD i.1 0
def pid_0 (i : Fin 28) : Nat := i.1
theorem j_0_perp_checked : ObeliskUnified.Covers pr_0 pid_0 := (fibre_iff pr_0 pid_0).mp (checkFibre_sound rfl)

def r_1_list : List Nat := (ObeliskDictionary.packJointReadings [read_qa, read_qb, read_qc, read_qd, read_qe, read_qf, read_qg] 28)
def r_1 (i : Fin 28) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := read_qx
def q_1 (i : Fin 28) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def fw_2_list : List Nat := read_zero
def fw_2 (i : Fin 28) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_decoder read_qx)
def fq_2 (i : Fin 28) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 1]
def fw_3 (i : Fin 8) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := read_annihilator
def fq_3 (i : Fin 8) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 1]
def fw_4 (i : Fin 8) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := read_annihilator
def fq_4 (i : Fin 8) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.forcedTrue 7) := by decide

def r_5_list : List Nat := (ObeliskDictionary.packJointReadings [read_ta, read_tb, read_tc, read_td, read_te, read_tf, read_tg] 2)
def r_5 (i : Fin 2) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := read_tx
def q_5 (i : Fin 2) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def pr_6_list : List Nat := (ObeliskDictionary.packJointReadings [read_ta, read_tb, read_tc, read_td, read_te, read_tf, read_tg, read_tx] 2)
def pr_6 (i : Fin 2) : Nat := pr_6_list.getD i.1 0
def pid_6 (i : Fin 2) : Nat := i.1
theorem j_6_perp_checked : ObeliskUnified.Covers pr_6 pid_6 := (fibre_iff pr_6 pid_6).mp (checkFibre_sound rfl)

def pr_7_list : List Nat := (ObeliskDictionary.packJointReadings [read_ba, read_bb, read_bc, read_bd, read_be, read_bf, read_bg, read_bx] 37)
def pr_7 (i : Fin 37) : Nat := pr_7_list.getD i.1 0
def pid_7 (i : Fin 37) : Nat := i.1
theorem j_7_perp_checked : ObeliskUnified.Covers pr_7 pid_7 := (fibre_iff pr_7 pid_7).mp (checkFibre_sound rfl)

def fw_8_list : List Nat := read_none
def fw_8 (i : Fin 37) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := read_charge
def fq_8 (i : Fin 37) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

#print axioms modelD_valid
#print axioms alg_AB_verified
#print axioms alg_BC_verified
#print axioms alg_CD_verified
#print axioms alg_DE_verified
#print axioms alg_EF_verified
#print axioms alg_FG_verified
#print axioms alg_GX_verified
#print axioms alg_ABC_verified
#print axioms alg_BCD_verified
#print axioms alg_CDE_verified
#print axioms alg_DEF_verified
#print axioms alg_EFG_verified
#print axioms alg_FGX_verified
#print axioms alg_ABCD_verified
#print axioms alg_BCDE_verified
#print axioms alg_CDEF_verified
#print axioms alg_DEFG_verified
#print axioms alg_EFGX_verified
#print axioms alg_ABCDE_verified
#print axioms alg_BCDEF_verified
#print axioms alg_CDEFG_verified
#print axioms alg_DEFGX_verified
#print axioms alg_ABCDEF_verified
#print axioms alg_BCDEFG_verified
#print axioms alg_CDEFGX_verified
#print axioms alg_ABCDEFG_verified
#print axioms alg_BCDEFGX_verified
#print axioms alg_ABCDEFGX_verified
#print axioms alg_CEG_verified
#print axioms alg_R_verified
#print axioms j_0_perp_checked
#print axioms j_1_covers_proved
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_covers_refuted
#print axioms j_6_perp_checked
#print axioms j_7_perp_checked
#print axioms j_8_force_checked
end Cert_Seven
