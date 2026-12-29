import ForceDictionary
set_option autoImplicit false
namespace Cert_Inside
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

def alg_R : Fin 5 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.otherProfile alg_BC alg_DE))
theorem alg_R_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R) = [false, false, false, false, false] := by decide

def case_start : List (Fin 5 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)), (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)), alg_AB, alg_AC, alg_AD, alg_AE, alg_BC, alg_BD, alg_BE, alg_CD, alg_CE, alg_DE]

def case_step1 : List (Fin 5 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_AB), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_AC), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_AD), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_AE), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_BC), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_BD), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_BE), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_CD), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_CE), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_DE)]

def case_step2 : List (Fin 5 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_AB)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_AC)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_AD)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_AE)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_BC)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_BD)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_BE)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_CD)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_CE)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_DE))]

def case_step3 : List (Fin 5 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_AB))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_AC))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_AD))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_AE))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_BC))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_BD))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_BE))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_CD))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_CE))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_DE)))]

def case_step4 : List (Fin 5 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_AB)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_AC)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_AD)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_AE)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_BC)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_BD)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_BE)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_CD)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_CE)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) alg_DE))))]

def case_afterAB : List (Fin 5 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_AB (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5))), (ObeliskDictionary.turnProfile modelD alg_AB (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5))), (ObeliskDictionary.turnProfile modelD alg_AB (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5))), (ObeliskDictionary.turnProfile modelD alg_AB (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5))), (ObeliskDictionary.turnProfile modelD alg_AB (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5))), (ObeliskDictionary.turnProfile modelD alg_AB alg_AB), (ObeliskDictionary.turnProfile modelD alg_AB alg_AC), (ObeliskDictionary.turnProfile modelD alg_AB alg_AD), (ObeliskDictionary.turnProfile modelD alg_AB alg_AE), (ObeliskDictionary.turnProfile modelD alg_AB alg_BC), (ObeliskDictionary.turnProfile modelD alg_AB alg_BD), (ObeliskDictionary.turnProfile modelD alg_AB alg_BE), (ObeliskDictionary.turnProfile modelD alg_AB alg_CD), (ObeliskDictionary.turnProfile modelD alg_AB alg_CE), (ObeliskDictionary.turnProfile modelD alg_AB alg_DE)]

def case_afterC : List (Fin 5 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD alg_AB (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD alg_AB (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD alg_AB (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD alg_AB (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD alg_AB (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD alg_AB alg_AB)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD alg_AB alg_AC)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD alg_AB alg_AD)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD alg_AB alg_AE)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD alg_AB alg_BC)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD alg_AB alg_BD)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD alg_AB alg_BE)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD alg_AB alg_CD)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD alg_AB alg_CE)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.turnProfile modelD alg_AB alg_DE))]

def read_qA : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) case_start)

def read_qB : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) case_start)

def read_qC : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) case_start)

def read_qD : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) case_start)

def read_qE : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)) case_start)

def read_z : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_R case_start)

def read_f1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) case_start)

def read_f2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) case_step1)

def read_f3 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) case_step2)

def read_f4 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) case_step3)

def read_a : List Nat := read_f1

def read_b : List Nat := (ObeliskDictionary.otherNatLists read_a read_f2)

def read_c : List Nat := (ObeliskDictionary.otherNatLists read_b read_f3)

def read_d : List Nat := (ObeliskDictionary.otherNatLists read_c read_f4)

def read_e : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_a read_b) (ObeliskDictionary.otherNatLists read_c read_d))

def read_ab : List Nat := (ObeliskDictionary.changeNatLists read_a read_b)

def read_cd : List Nat := (ObeliskDictionary.changeNatLists read_c read_d)

def read_three : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_ab (ObeliskDictionary.otherNatLists read_c read_d)) (ObeliskDictionary.changeNatLists read_cd (ObeliskDictionary.otherNatLists read_a read_b)))

def read_single : List Nat := (ObeliskDictionary.otherNatLists read_three (ObeliskDictionary.changeNatLists read_ab read_cd))

def read_gA : List Nat := (ObeliskDictionary.otherNatLists read_a read_single)

def read_gB : List Nat := (ObeliskDictionary.otherNatLists read_b read_single)

def read_gC : List Nat := (ObeliskDictionary.otherNatLists read_c read_single)

def read_gD : List Nat := (ObeliskDictionary.otherNatLists read_d read_single)

def read_gE : List Nat := (ObeliskDictionary.otherNatLists read_e read_single)

def read_first : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_AB case_start)

def read_second : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) case_afterAB)

def read_adBit : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_AD case_afterC)

def read_aBit : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) case_afterC)

def read_dBit : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) case_afterC)

def read_anyBit : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_first read_second) (ObeliskDictionary.changeNatLists read_first read_second))

def read_when00 : List Nat := (ObeliskDictionary.otherNatLists read_adBit (ObeliskDictionary.changeNatLists read_anyBit read_adBit))

def read_when01or11 : List Nat := (ObeliskDictionary.changeNatLists read_second (ObeliskDictionary.otherNatLists read_aBit (ObeliskDictionary.changeNatLists read_first (ObeliskDictionary.otherNatLists read_aBit read_dBit))))

def read_third : List Nat := (ObeliskDictionary.otherNatLists read_when00 read_when01or11)

def fw_0_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_0 (i : Fin 15) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_z
def fq_0 (i : Fin 15) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def pr_1_list : List Nat := (ObeliskDictionary.packJointReadings [read_qA, read_qB, read_qC, read_qD] 15)
def pr_1 (i : Fin 15) : Nat := pr_1_list.getD i.1 0
def pid_1 (i : Fin 15) : Nat := i.1
theorem j_1_perp_checked : ObeliskUnified.Covers pr_1 pid_1 := (fibre_iff pr_1 pid_1).mp (checkFibre_sound rfl)

def pr_2_list : List Nat := (ObeliskDictionary.packJointReadings [read_f1, read_f2, read_f3, read_f4] 15)
def pr_2 (i : Fin 15) : Nat := pr_2_list.getD i.1 0
def pid_2 (i : Fin 15) : Nat := i.1
theorem j_2_perp_checked : ObeliskUnified.Covers pr_2 pid_2 := (fibre_iff pr_2 pid_2).mp (checkFibre_sound rfl)

def pr_3_list : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) case_step4), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) case_step4), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) case_step4), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) case_step4)] 15)
def pr_3 (i : Fin 15) : Nat := pr_3_list.getD i.1 0
def pid_3 (i : Fin 15) : Nat := i.1
theorem j_3_perp_checked : ObeliskUnified.Covers pr_3 pid_3 := (fibre_iff pr_3 pid_3).mp (checkFibre_sound rfl)

def fw_4_list : List Nat := read_z
def fw_4 (i : Fin 15) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_a read_qA)
def fq_4 (i : Fin 15) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := read_z
def fw_5 (i : Fin 15) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_b read_qB)
def fq_5 (i : Fin 15) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := read_z
def fw_6 (i : Fin 15) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_c read_qC)
def fq_6 (i : Fin 15) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := read_z
def fw_7 (i : Fin 15) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_d read_qD)
def fq_7 (i : Fin 15) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := read_z
def fw_8 (i : Fin 15) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_e read_qE)
def fq_8 (i : Fin 15) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def pr_9_list : List Nat := (ObeliskDictionary.packJointReadings [read_gA, read_gB, read_gC, read_gD, read_gE] 15)
def pr_9 (i : Fin 15) : Nat := pr_9_list.getD i.1 0
def pid_9 (i : Fin 15) : Nat := i.1
theorem j_9_perp_checked : ObeliskUnified.Covers pr_9 pid_9 := (fibre_iff pr_9 pid_9).mp (checkFibre_sound rfl)

def r_10_list : List Nat := (ObeliskDictionary.packJointReadings [read_f1, read_f2, read_f3, read_f4] 15)
def r_10 (i : Fin 15) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := read_gC
def q_10 (i : Fin 15) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_proved : ObeliskUnified.Covers r_10 q_10 := (fibre_iff r_10 q_10).mp (checkFibre_sound rfl)

def r_11_list : List Nat := (ObeliskDictionary.packJointReadings [read_f1, read_f2, read_f3, read_f4] 15)
def r_11 (i : Fin 15) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := read_single
def q_11 (i : Fin 15) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_proved : ObeliskUnified.Covers r_11 q_11 := (fibre_iff r_11 q_11).mp (checkFibre_sound rfl)

def r_12_list : List Nat := (ObeliskDictionary.packJointReadings [read_qA, read_qB] 15)
def r_12 (i : Fin 15) : Nat := r_12_list.getD i.1 0
def q_12_list : List Nat := read_single
def q_12 (i : Fin 15) : Nat := q_12_list.getD i.1 0
theorem j_12_covers_refuted : ¬ ObeliskUnified.Covers r_12 q_12 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 15)) (y := (⟨9, by decide⟩ : Fin 15)) rfl (by decide) ((fibre_iff r_12 q_12).mpr h)

def r_13_list : List Nat := (ObeliskDictionary.packJointReadings [read_f1, read_f2, read_f3] 15)
def r_13 (i : Fin 15) : Nat := r_13_list.getD i.1 0
def q_13_list : List Nat := read_gC
def q_13 (i : Fin 15) : Nat := q_13_list.getD i.1 0
theorem j_13_covers_refuted : ¬ ObeliskUnified.Covers r_13 q_13 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 15)) (y := (⟨9, by decide⟩ : Fin 15)) rfl (by decide) ((fibre_iff r_13 q_13).mpr h)

def r_14_list : List Nat := (ObeliskDictionary.packJointReadings [read_qA, read_qB, read_qE] 15)
def r_14 (i : Fin 15) : Nat := r_14_list.getD i.1 0
def q_14_list : List Nat := read_gC
def q_14 (i : Fin 15) : Nat := q_14_list.getD i.1 0
theorem j_14_covers_refuted : ¬ ObeliskUnified.Covers r_14 q_14 := fun h =>
  collision_refutes (x := (⟨2, by decide⟩ : Fin 15)) (y := (⟨3, by decide⟩ : Fin 15)) rfl (by decide) ((fibre_iff r_14 q_14).mpr h)

def r_15_list : List Nat := (ObeliskDictionary.packJointReadings [read_qA, read_qB, (ObeliskDictionary.compareProfileCases modelD alg_AB case_start)] 15)
def r_15 (i : Fin 15) : Nat := r_15_list.getD i.1 0
def q_15_list : List Nat := read_gC
def q_15 (i : Fin 15) : Nat := q_15_list.getD i.1 0
theorem j_15_covers_refuted : ¬ ObeliskUnified.Covers r_15 q_15 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 15)) (y := (⟨9, by decide⟩ : Fin 15)) rfl (by decide) ((fibre_iff r_15 q_15).mpr h)

def r_16_list : List Nat := (ObeliskDictionary.packJointReadings [read_first, read_second, read_third] 15)
def r_16 (i : Fin 15) : Nat := r_16_list.getD i.1 0
def q_16_list : List Nat := read_gC
def q_16 (i : Fin 15) : Nat := q_16_list.getD i.1 0
theorem j_16_covers_proved : ObeliskUnified.Covers r_16 q_16 := (fibre_iff r_16 q_16).mp (checkFibre_sound rfl)

def fw_17_list : List Nat := read_anyBit
def fw_17 (i : Fin 15) : Nat := fw_17_list.getD i.1 0
def fq_17_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_gC read_third)
def fq_17 (i : Fin 15) : Bool := (fq_17_nat_list.getD i.1 0) != 0
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 0 fq_17 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def fw_18_list : List Nat := read_anyBit
def fw_18 (i : Fin 15) : Nat := fw_18_list.getD i.1 0
def fq_18_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_gC read_third)
def fq_18 (i : Fin 15) : Bool := (fq_18_nat_list.getD i.1 0) != 0
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 1 fq_18 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
#print axioms alg_R_verified
#print axioms j_0_force_checked
#print axioms j_1_perp_checked
#print axioms j_2_perp_checked
#print axioms j_3_perp_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_perp_checked
#print axioms j_10_covers_proved
#print axioms j_11_covers_proved
#print axioms j_12_covers_refuted
#print axioms j_13_covers_refuted
#print axioms j_14_covers_refuted
#print axioms j_15_covers_refuted
#print axioms j_16_covers_proved
#print axioms j_17_force_checked
#print axioms j_18_force_checked
end Cert_Inside
