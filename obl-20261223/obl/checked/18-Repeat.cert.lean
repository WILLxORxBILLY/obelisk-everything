import ForceDictionary
set_option autoImplicit false
namespace Cert_Repeat
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def case_first1 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))]

def case_second1 : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]

def case_first2 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))))]

def case_second2 : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]

def case_first3 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))))]

def case_second3 : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]

def case_first4 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))))))]

def case_second4 : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))))) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]

def case_first23 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))))]

def case_second23 : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]

def read_p1a : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_first1)

def read_p1b : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_first1)

def read_q1a : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_second1)

def read_q1b : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_second1)

def read_p2a : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_first2)

def read_p2b : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_first2)

def read_q2a : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_second2)

def read_q2b : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_second2)

def read_p3a : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_first3)

def read_p3b : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_first3)

def read_q3a : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_second3)

def read_q3b : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_second3)

def read_p4a : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_first4)

def read_p4b : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_first4)

def read_q4a : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_second4)

def read_q4b : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_second4)

def fw_0_list : List Nat := [1, 1]
def fw_0 (i : Fin 2) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [true, false]
def fq_0 (i : Fin 2) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.free 1 0) := by decide

def fw_1_list : List Nat := [1, 1]
def fw_1 (i : Fin 2) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, true]
def fq_1 (i : Fin 2) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_2_list : List Nat := [1, 1]
def fw_2 (i : Fin 2) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false]
def fq_2 (i : Fin 2) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := [1, 1]
def fw_3 (i : Fin 2) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, false]
def fq_3 (i : Fin 2) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := [1, 1]
def fw_4 (i : Fin 2) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, false]
def fq_4 (i : Fin 2) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := [1, 1]
def fw_5 (i : Fin 2) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, false]
def fq_5 (i : Fin 2) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := [1, 1, 1, 1]
def fw_6 (i : Fin 4) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [true, false, false, true]
def fq_6 (i : Fin 4) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 1 fq_6 = (ObeliskDictionary.ForceVal.free 1 0) := by decide

def fw_7_list : List Nat := [1, 1, 1, 1]
def fw_7 (i : Fin 4) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [false, true, false, false]
def fq_7 (i : Fin 4) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_8_list : List Nat := [1, 1, 1, 1]
def fw_8 (i : Fin 4) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [false, false, true, false]
def fq_8 (i : Fin 4) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 1 fq_8 = (ObeliskDictionary.ForceVal.free 0 2) := by decide

def fw_9_list : List Nat := [1, 1, 1, 1]
def fw_9 (i : Fin 4) : Nat := fw_9_list.getD i.1 0
def fq_9_list : List Bool := [false, false, false, false]
def fq_9 (i : Fin 4) : Bool := fq_9_list.getD i.1 false
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 1 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_10_list : List Nat := [1, 1, 1, 1]
def fw_10 (i : Fin 4) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [false, false, false, false]
def fq_10 (i : Fin 4) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 1 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := [1, 1, 1, 1]
def fw_11 (i : Fin 4) : Nat := fw_11_list.getD i.1 0
def fq_11_list : List Bool := [false, false, false, false]
def fq_11 (i : Fin 4) : Bool := fq_11_list.getD i.1 false
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 1 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := [1, 0, 0, 1]
def fw_12 (i : Fin 4) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [false, false, true, true]
def fq_12 (i : Fin 4) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 1 fq_12 = (ObeliskDictionary.ForceVal.free 0 3) := by decide

def r_13_list : List Nat := (ObeliskDictionary.packJointReadings [read_p2a, read_p2b, read_q2a, read_q2b] 4)
def r_13 (i : Fin 4) : Nat := r_13_list.getD i.1 0
def q_13_list : List Nat := [0, 0, 1, 1]
def q_13 (i : Fin 4) : Nat := q_13_list.getD i.1 0
theorem j_13_covers_refuted : ¬ ObeliskUnified.Covers r_13 q_13 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨3, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_13 q_13).mpr h)

def fw_14_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1]
def fw_14 (i : Fin 8) : Nat := fw_14_list.getD i.1 0
def fq_14_list : List Bool := [true, false, false, true, false, false, true, false]
def fq_14 (i : Fin 8) : Bool := fq_14_list.getD i.1 false
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 1 fq_14 = (ObeliskDictionary.ForceVal.free 1 0) := by decide

def fw_15_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1]
def fw_15 (i : Fin 8) : Nat := fw_15_list.getD i.1 0
def fq_15_list : List Bool := [false, true, false, false, true, false, false, true]
def fq_15 (i : Fin 8) : Bool := fq_15_list.getD i.1 false
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 1 fq_15 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_16_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1]
def fw_16 (i : Fin 8) : Nat := fw_16_list.getD i.1 0
def fq_16_list : List Bool := [false, false, true, false, false, true, false, false]
def fq_16 (i : Fin 8) : Bool := fq_16_list.getD i.1 false
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 1 fq_16 = (ObeliskDictionary.ForceVal.free 0 2) := by decide

def fw_17_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1]
def fw_17 (i : Fin 8) : Nat := fw_17_list.getD i.1 0
def fq_17_list : List Bool := [false, false, false, false, false, false, false, false]
def fq_17 (i : Fin 8) : Bool := fq_17_list.getD i.1 false
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 1 fq_17 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_18_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1]
def fw_18 (i : Fin 8) : Nat := fw_18_list.getD i.1 0
def fq_18_list : List Bool := [false, false, false, false, false, false, false, false]
def fq_18 (i : Fin 8) : Bool := fq_18_list.getD i.1 false
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 1 fq_18 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_19_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1]
def fw_19 (i : Fin 8) : Nat := fw_19_list.getD i.1 0
def fq_19_list : List Bool := [false, false, false, false, false, false, false, false]
def fq_19 (i : Fin 8) : Bool := fq_19_list.getD i.1 false
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 1 fq_19 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_20_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_20 (i : Fin 16) : Nat := fw_20_list.getD i.1 0
def fq_20_list : List Bool := [true, false, false, true, false, false, true, false, false, true, false, false, true, false, false, true]
def fq_20 (i : Fin 16) : Bool := fq_20_list.getD i.1 false
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 1 fq_20 = (ObeliskDictionary.ForceVal.free 1 0) := by decide

def fw_21_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_21 (i : Fin 16) : Nat := fw_21_list.getD i.1 0
def fq_21_list : List Bool := [false, true, false, false, true, false, false, true, false, false, true, false, false, true, false, false]
def fq_21 (i : Fin 16) : Bool := fq_21_list.getD i.1 false
theorem j_21_force_checked : ObeliskDictionary.evalForce fw_21 1 fq_21 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_22_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_22 (i : Fin 16) : Nat := fw_22_list.getD i.1 0
def fq_22_list : List Bool := [false, false, true, false, false, true, false, false, true, false, false, true, false, false, true, false]
def fq_22 (i : Fin 16) : Bool := fq_22_list.getD i.1 false
theorem j_22_force_checked : ObeliskDictionary.evalForce fw_22 1 fq_22 = (ObeliskDictionary.ForceVal.free 0 2) := by decide

def fw_23_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_23 (i : Fin 16) : Nat := fw_23_list.getD i.1 0
def fq_23_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_23 (i : Fin 16) : Bool := fq_23_list.getD i.1 false
theorem j_23_force_checked : ObeliskDictionary.evalForce fw_23 1 fq_23 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_24_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_24 (i : Fin 16) : Nat := fw_24_list.getD i.1 0
def fq_24_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_24 (i : Fin 16) : Bool := fq_24_list.getD i.1 false
theorem j_24_force_checked : ObeliskDictionary.evalForce fw_24 1 fq_24 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_25_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_25 (i : Fin 16) : Nat := fw_25_list.getD i.1 0
def fq_25_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_25 (i : Fin 16) : Bool := fq_25_list.getD i.1 false
theorem j_25_force_checked : ObeliskDictionary.evalForce fw_25 1 fq_25 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_26_list : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_first23), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_first23), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_second23), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_second23)] 12)
def r_26 (i : Fin 12) : Nat := r_26_list.getD i.1 0
def q_26_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def q_26 (i : Fin 12) : Nat := q_26_list.getD i.1 0
theorem j_26_covers_proved : ObeliskUnified.Covers r_26 q_26 := (fibre_iff r_26 q_26).mp (checkFibre_sound rfl)

#print axioms modelD_valid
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
#print axioms j_13_covers_refuted
#print axioms j_14_force_checked
#print axioms j_15_force_checked
#print axioms j_16_force_checked
#print axioms j_17_force_checked
#print axioms j_18_force_checked
#print axioms j_19_force_checked
#print axioms j_20_force_checked
#print axioms j_21_force_checked
#print axioms j_22_force_checked
#print axioms j_23_force_checked
#print axioms j_24_force_checked
#print axioms j_25_force_checked
#print axioms j_26_covers_proved
end Cert_Repeat
