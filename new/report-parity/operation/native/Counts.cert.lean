import ForceDictionary
set_option autoImplicit false
namespace Cert_Counts
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, true, true, true, true, true], [true, false, true, true, true, true, true], [true, true, false, true, true, true, true], [true, true, true, false, true, true, true], [true, true, true, true, false, true, true], [true, true, true, true, true, false, true], [true, true, true, true, true, true, false]]
def modelD (i j : Fin 7) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_AB : Fin 7 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 7)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 7)))
theorem alg_AB_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_AB) = [true, true, false, false, false, false, false] := by decide

def alg_AC : Fin 7 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 7)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 7)))
theorem alg_AC_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_AC) = [true, false, true, false, false, false, false] := by decide

def alg_AD : Fin 7 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 7)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 7)))
theorem alg_AD_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_AD) = [true, false, false, true, false, false, false] := by decide

def alg_AE : Fin 7 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 7)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 7)))
theorem alg_AE_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_AE) = [true, false, false, false, true, false, false] := by decide

def alg_AF : Fin 7 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 7)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 7)))
theorem alg_AF_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_AF) = [true, false, false, false, false, true, false] := by decide

def alg_AG : Fin 7 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 7)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 7)))
theorem alg_AG_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_AG) = [true, false, false, false, false, false, true] := by decide

def alg_BC : Fin 7 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 7)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 7)))
theorem alg_BC_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_BC) = [false, true, true, false, false, false, false] := by decide

def alg_BD : Fin 7 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 7)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 7)))
theorem alg_BD_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_BD) = [false, true, false, true, false, false, false] := by decide

def alg_BE : Fin 7 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 7)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 7)))
theorem alg_BE_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_BE) = [false, true, false, false, true, false, false] := by decide

def alg_BF : Fin 7 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 7)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 7)))
theorem alg_BF_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_BF) = [false, true, false, false, false, true, false] := by decide

def alg_BG : Fin 7 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 7)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 7)))
theorem alg_BG_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_BG) = [false, true, false, false, false, false, true] := by decide

def alg_CD : Fin 7 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 7)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 7)))
theorem alg_CD_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_CD) = [false, false, true, true, false, false, false] := by decide

def alg_CE : Fin 7 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 7)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 7)))
theorem alg_CE_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_CE) = [false, false, true, false, true, false, false] := by decide

def alg_CF : Fin 7 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 7)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 7)))
theorem alg_CF_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_CF) = [false, false, true, false, false, true, false] := by decide

def alg_CG : Fin 7 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 7)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 7)))
theorem alg_CG_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_CG) = [false, false, true, false, false, false, true] := by decide

def alg_DE : Fin 7 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 7)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 7)))
theorem alg_DE_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_DE) = [false, false, false, true, true, false, false] := by decide

def alg_DF : Fin 7 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 7)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 7)))
theorem alg_DF_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_DF) = [false, false, false, true, false, true, false] := by decide

def alg_DG : Fin 7 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 7)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 7)))
theorem alg_DG_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_DG) = [false, false, false, true, false, false, true] := by decide

def alg_EF : Fin 7 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 7)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 7)))
theorem alg_EF_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_EF) = [false, false, false, false, true, true, false] := by decide

def alg_EG : Fin 7 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 7)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 7)))
theorem alg_EG_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_EG) = [false, false, false, false, true, false, true] := by decide

def alg_FG : Fin 7 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 7)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 7)))
theorem alg_FG_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_FG) = [false, false, false, false, false, true, true] := by decide

def alg_totalL : Fin 7 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 7)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 7)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 7)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 7)) (ObeliskDictionary.otherProfile alg_AB (ObeliskDictionary.otherProfile alg_AC (ObeliskDictionary.otherProfile alg_AD (ObeliskDictionary.otherProfile alg_AE (ObeliskDictionary.otherProfile alg_AF (ObeliskDictionary.otherProfile alg_AG (ObeliskDictionary.otherProfile alg_BC (ObeliskDictionary.otherProfile alg_BD (ObeliskDictionary.otherProfile alg_BE (ObeliskDictionary.otherProfile alg_BF (ObeliskDictionary.otherProfile alg_BG (ObeliskDictionary.otherProfile alg_CD (ObeliskDictionary.otherProfile alg_CE (ObeliskDictionary.otherProfile alg_CF (ObeliskDictionary.otherProfile alg_CG (ObeliskDictionary.otherProfile alg_EF (ObeliskDictionary.otherProfile alg_EG alg_FG)))))))))))))))))))))
theorem alg_totalL_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_totalL) = [false, false, false, false, false, false, false] := by decide

def alg_totalR : Fin 7 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 7)) (ObeliskDictionary.otherProfile alg_BC (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 7)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 7)) (ObeliskDictionary.otherProfile alg_BG (ObeliskDictionary.otherProfile alg_AB (ObeliskDictionary.otherProfile alg_FG (ObeliskDictionary.otherProfile alg_AE (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 7)) (ObeliskDictionary.otherProfile alg_AG (ObeliskDictionary.otherProfile alg_AC (ObeliskDictionary.otherProfile alg_BD (ObeliskDictionary.otherProfile alg_EG (ObeliskDictionary.otherProfile alg_BF (ObeliskDictionary.otherProfile alg_CF (ObeliskDictionary.otherProfile alg_CD (ObeliskDictionary.otherProfile alg_CE (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 7)) (ObeliskDictionary.otherProfile alg_DG (ObeliskDictionary.otherProfile alg_EF (ObeliskDictionary.otherProfile alg_AD alg_CG)))))))))))))))))))))
theorem alg_totalR_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_totalR) = [false, false, false, false, false, false, false] := by decide

def case_bank : List (Fin 7 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 7)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 7)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 7)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 7)), (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 7)), (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 7)), (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 7)), alg_AB, alg_AC, alg_AD, alg_AE, alg_AF, alg_AG, alg_BC, alg_BD, alg_BE, alg_BF, alg_BG, alg_CD, alg_CE, alg_CF, alg_CG, alg_DE, alg_DF, alg_DG, alg_EF, alg_EG, alg_FG]

def case_sL : List (Fin 7 → Bool) := [(ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 7)), (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 7)), (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 7)), (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 7)), alg_AB, alg_AC, alg_AD, alg_AE, alg_AF, alg_AG, alg_BC, alg_BD, alg_BE, alg_BF, alg_BG, alg_CD, alg_CE, alg_CF, alg_CG, alg_EF, alg_EG, alg_FG]

def case_fillL : List (Fin 7 → Bool) := [(ObeliskDictionary.produceProfile modelD alg_AD alg_AG), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 7)) alg_CE), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 7)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 7))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 7)) alg_BD), (ObeliskDictionary.produceProfile modelD alg_CD alg_CE), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 7)) alg_AG)]

def case_sR : List (Fin 7 → Bool) := [(ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 7)), alg_BC, (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 7)), (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 7)), alg_BG, alg_AB, alg_FG, alg_AE, (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 7)), alg_AG, alg_AC, alg_BD, alg_EG, alg_BF, alg_CF, alg_CD, alg_CE, (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 7)), alg_DG, alg_EF, alg_AD, alg_CG]

def case_fillR : List (Fin 7 → Bool) := [(ObeliskDictionary.produceProfile modelD alg_FG alg_AG), (ObeliskDictionary.produceProfile modelD alg_BC alg_CE), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 7)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 7))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 7)) alg_BD), (ObeliskDictionary.produceProfile modelD alg_CD alg_CE), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 7)) alg_AG)]

def read_rA : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 7)) case_bank)

def read_rB : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 7)) case_bank)

def read_rC : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 7)) case_bank)

def read_rD : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 7)) case_bank)

def read_rE : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 7)) case_bank)

def read_rF : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 7)) case_bank)

def read_rG : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 7)) case_bank)

def read_cLA : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 7)) case_fillL)

def read_cLB : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 7)) case_fillL)

def read_cLC : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 7)) case_fillL)

def read_cLD : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 7)) case_fillL)

def read_cLE : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 7)) case_fillL)

def read_cLF : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 7)) case_fillL)

def read_cLG : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 7)) case_fillL)

def read_silentL : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_totalL case_bank)

def read_cRA : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 7)) case_fillR)

def read_cRB : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 7)) case_fillR)

def read_cRC : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 7)) case_fillR)

def read_cRD : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 7)) case_fillR)

def read_cRE : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 7)) case_fillR)

def read_cRF : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 7)) case_fillR)

def read_cRG : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 7)) case_fillR)

def read_silentR : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_totalR case_bank)

def fw_0_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_0 (i : Fin 28) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_0 (i : Fin 28) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_1 (i : Fin 28) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_1 (i : Fin 28) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_2 (i : Fin 28) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_2 (i : Fin 28) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_3 (i : Fin 28) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_3 (i : Fin 28) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_4 (i : Fin 28) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_4 (i : Fin 28) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_5 (i : Fin 28) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_5 (i : Fin 28) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_6 (i : Fin 28) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_6 (i : Fin 28) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_7 (i : Fin 6) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [false, false, false, false, false, false]
def fq_7 (i : Fin 6) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_8 (i : Fin 6) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [false, false, false, false, false, false]
def fq_8 (i : Fin 6) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_9_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_9 (i : Fin 6) : Nat := fw_9_list.getD i.1 0
def fq_9_list : List Bool := [false, false, false, false, false, false]
def fq_9 (i : Fin 6) : Bool := fq_9_list.getD i.1 false
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_10_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_10 (i : Fin 6) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [false, false, false, false, false, false]
def fq_10 (i : Fin 6) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_11 (i : Fin 6) : Nat := fw_11_list.getD i.1 0
def fq_11_list : List Bool := [false, false, false, false, false, false]
def fq_11 (i : Fin 6) : Bool := fq_11_list.getD i.1 false
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_12 (i : Fin 6) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [false, false, false, false, false, false]
def fq_12 (i : Fin 6) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_13_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_13 (i : Fin 6) : Nat := fw_13_list.getD i.1 0
def fq_13_list : List Bool := [false, false, false, false, false, false]
def fq_13 (i : Fin 6) : Bool := fq_13_list.getD i.1 false
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_14_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_14 (i : Fin 28) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := read_silentL
def fq_14 (i : Fin 28) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_15_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_15 (i : Fin 6) : Nat := fw_15_list.getD i.1 0
def fq_15_list : List Bool := [false, false, false, false, false, false]
def fq_15 (i : Fin 6) : Bool := fq_15_list.getD i.1 false
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_16_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_16 (i : Fin 6) : Nat := fw_16_list.getD i.1 0
def fq_16_list : List Bool := [false, false, false, false, false, false]
def fq_16 (i : Fin 6) : Bool := fq_16_list.getD i.1 false
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_17_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_17 (i : Fin 6) : Nat := fw_17_list.getD i.1 0
def fq_17_list : List Bool := [false, false, false, false, false, false]
def fq_17 (i : Fin 6) : Bool := fq_17_list.getD i.1 false
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 0 fq_17 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_18_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_18 (i : Fin 6) : Nat := fw_18_list.getD i.1 0
def fq_18_list : List Bool := [false, false, false, false, false, false]
def fq_18 (i : Fin 6) : Bool := fq_18_list.getD i.1 false
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 0 fq_18 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_19_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_19 (i : Fin 6) : Nat := fw_19_list.getD i.1 0
def fq_19_list : List Bool := [false, false, false, false, false, false]
def fq_19 (i : Fin 6) : Bool := fq_19_list.getD i.1 false
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 0 fq_19 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_20_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_20 (i : Fin 6) : Nat := fw_20_list.getD i.1 0
def fq_20_list : List Bool := [false, false, false, false, false, false]
def fq_20 (i : Fin 6) : Bool := fq_20_list.getD i.1 false
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 0 fq_20 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_21_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_21 (i : Fin 6) : Nat := fw_21_list.getD i.1 0
def fq_21_list : List Bool := [false, false, false, false, false, false]
def fq_21 (i : Fin 6) : Bool := fq_21_list.getD i.1 false
theorem j_21_force_checked : ObeliskDictionary.evalForce fw_21 0 fq_21 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_22_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_22 (i : Fin 28) : Nat := fw_22_list.getD i.1 0
def fq_22_nat_list : List Nat := read_silentR
def fq_22 (i : Fin 28) : Bool := (fq_22_nat_list.getD i.1 0) != 0
theorem j_22_force_checked : ObeliskDictionary.evalForce fw_22 0 fq_22 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms modelD_valid
#print axioms alg_AB_verified
#print axioms alg_AC_verified
#print axioms alg_AD_verified
#print axioms alg_AE_verified
#print axioms alg_AF_verified
#print axioms alg_AG_verified
#print axioms alg_BC_verified
#print axioms alg_BD_verified
#print axioms alg_BE_verified
#print axioms alg_BF_verified
#print axioms alg_BG_verified
#print axioms alg_CD_verified
#print axioms alg_CE_verified
#print axioms alg_CF_verified
#print axioms alg_CG_verified
#print axioms alg_DE_verified
#print axioms alg_DF_verified
#print axioms alg_DG_verified
#print axioms alg_EF_verified
#print axioms alg_EG_verified
#print axioms alg_FG_verified
#print axioms alg_totalL_verified
#print axioms alg_totalR_verified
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
#print axioms j_20_force_checked
#print axioms j_21_force_checked
#print axioms j_22_force_checked
end Cert_Counts
