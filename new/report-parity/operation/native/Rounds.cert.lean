import ForceDictionary
set_option autoImplicit false
namespace Cert_Rounds
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, true, true, true], [true, false, true, true, true], [true, true, false, true, true], [true, true, true, false, true], [true, true, true, true, false]]
def modelD (i j : Fin 5) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_AB : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)))
theorem alg_AB_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_AB) = [true, true, false, false, false] := by decide

def alg_AC : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)))
theorem alg_AC_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_AC) = [true, false, true, false, false] := by decide

def alg_AD : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)))
theorem alg_AD_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_AD) = [true, false, false, true, false] := by decide

def alg_AE : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)))
theorem alg_AE_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_AE) = [true, false, false, false, true] := by decide

def alg_BC : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)))
theorem alg_BC_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_BC) = [false, true, true, false, false] := by decide

def alg_BD : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)))
theorem alg_BD_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_BD) = [false, true, false, true, false] := by decide

def alg_BE : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)))
theorem alg_BE_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_BE) = [false, true, false, false, true] := by decide

def alg_CD : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)))
theorem alg_CD_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_CD) = [false, false, true, true, false] := by decide

def alg_CE : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)))
theorem alg_CE_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_CE) = [false, false, true, false, true] := by decide

def alg_DE : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)))
theorem alg_DE_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_DE) = [false, false, false, true, true] := by decide

def case_bank : List (Fin 5 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)), (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)), alg_AB, alg_AC, alg_AD, alg_AE, alg_BC, alg_BD, alg_BE, alg_CD, alg_CE, alg_DE]

def case_results : List (Fin 5 → Bool) := [(ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_AB), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_AC), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_AD), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_AE), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) alg_AB), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) alg_BC), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) alg_BD), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) alg_BE), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) alg_AC), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) alg_BC), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) alg_CD), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) alg_CE), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) alg_AD), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) alg_BD), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) alg_CD), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) alg_DE), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)) alg_AE), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)) alg_BE), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)) alg_CE), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)) alg_DE), (ObeliskDictionary.produceProfile modelD alg_AB (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD alg_AB (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD alg_AB alg_AC), (ObeliskDictionary.produceProfile modelD alg_AB alg_AD), (ObeliskDictionary.produceProfile modelD alg_AB alg_AE), (ObeliskDictionary.produceProfile modelD alg_AB alg_BC), (ObeliskDictionary.produceProfile modelD alg_AB alg_BD), (ObeliskDictionary.produceProfile modelD alg_AB alg_BE), (ObeliskDictionary.produceProfile modelD alg_AC (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD alg_AC (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD alg_AC alg_AB), (ObeliskDictionary.produceProfile modelD alg_AC alg_AD), (ObeliskDictionary.produceProfile modelD alg_AC alg_AE), (ObeliskDictionary.produceProfile modelD alg_AC alg_BC), (ObeliskDictionary.produceProfile modelD alg_AC alg_CD), (ObeliskDictionary.produceProfile modelD alg_AC alg_CE), (ObeliskDictionary.produceProfile modelD alg_AD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD alg_AD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD alg_AD alg_AB), (ObeliskDictionary.produceProfile modelD alg_AD alg_AC), (ObeliskDictionary.produceProfile modelD alg_AD alg_AE), (ObeliskDictionary.produceProfile modelD alg_AD alg_BD), (ObeliskDictionary.produceProfile modelD alg_AD alg_CD), (ObeliskDictionary.produceProfile modelD alg_AD alg_DE), (ObeliskDictionary.produceProfile modelD alg_AE (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD alg_AE (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD alg_AE alg_AB), (ObeliskDictionary.produceProfile modelD alg_AE alg_AC), (ObeliskDictionary.produceProfile modelD alg_AE alg_AD), (ObeliskDictionary.produceProfile modelD alg_AE alg_BE), (ObeliskDictionary.produceProfile modelD alg_AE alg_CE), (ObeliskDictionary.produceProfile modelD alg_AE alg_DE), (ObeliskDictionary.produceProfile modelD alg_BC (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD alg_BC (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD alg_BC alg_AB), (ObeliskDictionary.produceProfile modelD alg_BC alg_AC), (ObeliskDictionary.produceProfile modelD alg_BC alg_BD), (ObeliskDictionary.produceProfile modelD alg_BC alg_BE), (ObeliskDictionary.produceProfile modelD alg_BC alg_CD), (ObeliskDictionary.produceProfile modelD alg_BC alg_CE), (ObeliskDictionary.produceProfile modelD alg_BD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD alg_BD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD alg_BD alg_AB), (ObeliskDictionary.produceProfile modelD alg_BD alg_AD), (ObeliskDictionary.produceProfile modelD alg_BD alg_BC), (ObeliskDictionary.produceProfile modelD alg_BD alg_BE), (ObeliskDictionary.produceProfile modelD alg_BD alg_CD), (ObeliskDictionary.produceProfile modelD alg_BD alg_DE), (ObeliskDictionary.produceProfile modelD alg_BE (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD alg_BE (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD alg_BE alg_AB), (ObeliskDictionary.produceProfile modelD alg_BE alg_AE), (ObeliskDictionary.produceProfile modelD alg_BE alg_BC), (ObeliskDictionary.produceProfile modelD alg_BE alg_BD), (ObeliskDictionary.produceProfile modelD alg_BE alg_CE), (ObeliskDictionary.produceProfile modelD alg_BE alg_DE), (ObeliskDictionary.produceProfile modelD alg_CD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD alg_CD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD alg_CD alg_AC), (ObeliskDictionary.produceProfile modelD alg_CD alg_AD), (ObeliskDictionary.produceProfile modelD alg_CD alg_BC), (ObeliskDictionary.produceProfile modelD alg_CD alg_BD), (ObeliskDictionary.produceProfile modelD alg_CD alg_CE), (ObeliskDictionary.produceProfile modelD alg_CD alg_DE), (ObeliskDictionary.produceProfile modelD alg_CE (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD alg_CE (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD alg_CE alg_AC), (ObeliskDictionary.produceProfile modelD alg_CE alg_AE), (ObeliskDictionary.produceProfile modelD alg_CE alg_BC), (ObeliskDictionary.produceProfile modelD alg_CE alg_BE), (ObeliskDictionary.produceProfile modelD alg_CE alg_CD), (ObeliskDictionary.produceProfile modelD alg_CE alg_DE), (ObeliskDictionary.produceProfile modelD alg_DE (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD alg_DE (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5))), (ObeliskDictionary.produceProfile modelD alg_DE alg_AD), (ObeliskDictionary.produceProfile modelD alg_DE alg_AE), (ObeliskDictionary.produceProfile modelD alg_DE alg_BD), (ObeliskDictionary.produceProfile modelD alg_DE alg_BE), (ObeliskDictionary.produceProfile modelD alg_DE alg_CD), (ObeliskDictionary.produceProfile modelD alg_DE alg_CE)]

def read_r0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) case_bank)

def read_r1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) case_bank)

def read_r2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) case_bank)

def read_r3 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) case_bank)

def read_r4 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)) case_bank)

def read_r5 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_AB case_bank)

def read_r6 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_AC case_bank)

def read_r7 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_AD case_bank)

def read_r8 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_AE case_bank)

def read_r9 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_BC case_bank)

def read_r10 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_BD case_bank)

def read_r11 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_BE case_bank)

def read_r12 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_CD case_bank)

def read_r13 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_CE case_bank)

def read_r14 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_DE case_bank)

def read_outA : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) case_results)

def read_outB : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) case_results)

def read_outC : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) case_results)

def read_outD : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) case_results)

def read_outE : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)) case_results)

def fw_0_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_0 (i : Fin 15) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_0 (i : Fin 15) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_1 (i : Fin 15) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_1 (i : Fin 15) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_2 (i : Fin 15) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_2 (i : Fin 15) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_3 (i : Fin 15) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_3 (i : Fin 15) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_4 (i : Fin 15) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_4 (i : Fin 15) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_5 (i : Fin 15) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_5 (i : Fin 15) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_6 (i : Fin 15) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_6 (i : Fin 15) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_7 (i : Fin 15) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_7 (i : Fin 15) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_8 (i : Fin 15) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_8 (i : Fin 15) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_9_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_9 (i : Fin 15) : Nat := fw_9_list.getD i.1 0
def fq_9_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_9 (i : Fin 15) : Bool := fq_9_list.getD i.1 false
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_10_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_10 (i : Fin 15) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_10 (i : Fin 15) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_11 (i : Fin 15) : Nat := fw_11_list.getD i.1 0
def fq_11_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_11 (i : Fin 15) : Bool := fq_11_list.getD i.1 false
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_12 (i : Fin 15) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_12 (i : Fin 15) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_13_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_13 (i : Fin 15) : Nat := fw_13_list.getD i.1 0
def fq_13_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_13 (i : Fin 15) : Bool := fq_13_list.getD i.1 false
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_14_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_14 (i : Fin 15) : Nat := fw_14_list.getD i.1 0
def fq_14_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_14 (i : Fin 15) : Bool := fq_14_list.getD i.1 false
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_15_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_15 (i : Fin 120) : Nat := fw_15_list.getD i.1 0
def fq_15_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_15 (i : Fin 120) : Bool := fq_15_list.getD i.1 false
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_16_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_16 (i : Fin 120) : Nat := fw_16_list.getD i.1 0
def fq_16_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_16 (i : Fin 120) : Bool := fq_16_list.getD i.1 false
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_17_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_17 (i : Fin 120) : Nat := fw_17_list.getD i.1 0
def fq_17_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_17 (i : Fin 120) : Bool := fq_17_list.getD i.1 false
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 0 fq_17 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_18_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_18 (i : Fin 120) : Nat := fw_18_list.getD i.1 0
def fq_18_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_18 (i : Fin 120) : Bool := fq_18_list.getD i.1 false
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 0 fq_18 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_19_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_19 (i : Fin 120) : Nat := fw_19_list.getD i.1 0
def fq_19_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_19 (i : Fin 120) : Bool := fq_19_list.getD i.1 false
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 0 fq_19 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms modelD_valid
#print axioms alg_AB_verified
#print axioms alg_AC_verified
#print axioms alg_AD_verified
#print axioms alg_AE_verified
#print axioms alg_BC_verified
#print axioms alg_BD_verified
#print axioms alg_BE_verified
#print axioms alg_CD_verified
#print axioms alg_CE_verified
#print axioms alg_DE_verified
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
end Cert_Rounds
