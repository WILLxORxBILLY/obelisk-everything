import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Matrix
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, true, true], [false, true, false, false], [false, true, false, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_I : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_I_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_I) = [false, false, false, false] := by decide

def alg_AB : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_AB_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_AB) = [true, true, true, true] := by decide

def alg_x0w1v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_AB)
theorem alg_x0w1v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w1v0) = [false, true, false, false] := by decide

def alg_x0w1v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x0w1v0)
theorem alg_x0w1v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w1v1) = [false, true, false, false] := by decide

def alg_x0w1v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x0w1v1)
theorem alg_x0w1v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w1v2) = [false, true, false, false] := by decide

def alg_x0w1v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x0w1v2)
theorem alg_x0w1v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w1v3) = [true, true, true, true] := by decide

def alg_x0w2v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_AB)
theorem alg_x0w2v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w2v0) = [false, true, false, false] := by decide

def alg_x0w2v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x0w2v0)
theorem alg_x0w2v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w2v1) = [false, true, false, false] := by decide

def alg_x0w2v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x0w2v1)
theorem alg_x0w2v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w2v2) = [false, true, false, false] := by decide

def alg_x0w2v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x0w2v2)
theorem alg_x0w2v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w2v3) = [true, true, true, true] := by decide

def alg_x0w3v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_AB)
theorem alg_x0w3v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w3v0) = [false, true, false, false] := by decide

def alg_x0w3v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x0w3v0)
theorem alg_x0w3v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w3v1) = [false, true, false, false] := by decide

def alg_x0w3v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x0w3v1)
theorem alg_x0w3v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w3v2) = [false, true, false, false] := by decide

def alg_x0w3v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x0w3v2)
theorem alg_x0w3v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w3v3) = [true, true, true, true] := by decide

def alg_x0w3v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x0w3v3)
theorem alg_x0w3v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w3v4) = [false, true, false, false] := by decide

def alg_x0w3v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x0w3v4)
theorem alg_x0w3v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w3v5) = [false, true, false, false] := by decide

def alg_x0w3v6 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x0w3v5)
theorem alg_x0w3v6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w3v6) = [false, true, false, false] := by decide

def alg_x0w3v7 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x0w3v6)
theorem alg_x0w3v7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w3v7) = [true, true, true, true] := by decide

def alg_x0w4v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_AB)
theorem alg_x0w4v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w4v0) = [true, false, true, true] := by decide

def alg_x0w4v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x0w4v0)
theorem alg_x0w4v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w4v1) = [true, true, true, true] := by decide

def alg_x0w5v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_AB)
theorem alg_x0w5v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w5v0) = [true, false, true, true] := by decide

def alg_x0w5v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x0w5v0)
theorem alg_x0w5v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w5v1) = [true, true, true, true] := by decide

def alg_x0w5v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x0w5v1)
theorem alg_x0w5v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w5v2) = [false, true, false, false] := by decide

def alg_x0w5v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x0w5v2)
theorem alg_x0w5v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w5v3) = [false, true, false, false] := by decide

def alg_x0w5v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x0w5v3)
theorem alg_x0w5v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w5v4) = [false, true, false, false] := by decide

def alg_x0w5v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x0w5v4)
theorem alg_x0w5v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w5v5) = [true, true, true, true] := by decide

def alg_x0w6v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_AB)
theorem alg_x0w6v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w6v0) = [true, false, true, true] := by decide

def alg_x0w6v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x0w6v0)
theorem alg_x0w6v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w6v1) = [true, true, true, true] := by decide

def alg_x0w6v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x0w6v1)
theorem alg_x0w6v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w6v2) = [false, true, false, false] := by decide

def alg_x0w6v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x0w6v2)
theorem alg_x0w6v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w6v3) = [false, true, false, false] := by decide

def alg_x0w6v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x0w6v3)
theorem alg_x0w6v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w6v4) = [false, true, false, false] := by decide

def alg_x0w6v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x0w6v4)
theorem alg_x0w6v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w6v5) = [true, true, true, true] := by decide

def alg_x0w7v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_AB)
theorem alg_x0w7v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w7v0) = [true, false, true, true] := by decide

def alg_x0w7v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x0w7v0)
theorem alg_x0w7v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w7v1) = [true, true, true, true] := by decide

def alg_x0w7v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x0w7v1)
theorem alg_x0w7v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w7v2) = [false, true, false, false] := by decide

def alg_x0w7v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x0w7v2)
theorem alg_x0w7v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w7v3) = [false, true, false, false] := by decide

def alg_x0w7v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x0w7v3)
theorem alg_x0w7v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w7v4) = [false, true, false, false] := by decide

def alg_x0w7v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x0w7v4)
theorem alg_x0w7v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w7v5) = [true, true, true, true] := by decide

def alg_x0w7v6 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x0w7v5)
theorem alg_x0w7v6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w7v6) = [false, true, false, false] := by decide

def alg_x0w7v7 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x0w7v6)
theorem alg_x0w7v7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w7v7) = [false, true, false, false] := by decide

def alg_x0w7v8 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x0w7v7)
theorem alg_x0w7v8_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w7v8) = [false, true, false, false] := by decide

def alg_x0w7v9 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x0w7v8)
theorem alg_x0w7v9_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w7v9) = [true, true, true, true] := by decide

def alg_x0w8v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_AB)
theorem alg_x0w8v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w8v0) = [true, false, true, true] := by decide

def alg_x0w8v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x0w8v0)
theorem alg_x0w8v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w8v1) = [true, true, true, true] := by decide

def alg_x0w9v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_AB)
theorem alg_x0w9v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w9v0) = [true, false, true, true] := by decide

def alg_x0w9v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x0w9v0)
theorem alg_x0w9v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w9v1) = [true, true, true, true] := by decide

def alg_x0w9v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x0w9v1)
theorem alg_x0w9v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w9v2) = [false, true, false, false] := by decide

def alg_x0w9v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x0w9v2)
theorem alg_x0w9v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w9v3) = [false, true, false, false] := by decide

def alg_x0w9v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x0w9v3)
theorem alg_x0w9v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w9v4) = [false, true, false, false] := by decide

def alg_x0w9v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x0w9v4)
theorem alg_x0w9v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w9v5) = [true, true, true, true] := by decide

def alg_x0w10v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_AB)
theorem alg_x0w10v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w10v0) = [true, false, true, true] := by decide

def alg_x0w10v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x0w10v0)
theorem alg_x0w10v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w10v1) = [true, true, true, true] := by decide

def alg_x0w10v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x0w10v1)
theorem alg_x0w10v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w10v2) = [false, true, false, false] := by decide

def alg_x0w10v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x0w10v2)
theorem alg_x0w10v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w10v3) = [false, true, false, false] := by decide

def alg_x0w10v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x0w10v3)
theorem alg_x0w10v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w10v4) = [false, true, false, false] := by decide

def alg_x0w10v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x0w10v4)
theorem alg_x0w10v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w10v5) = [true, true, true, true] := by decide

def alg_x0w11v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_AB)
theorem alg_x0w11v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w11v0) = [true, false, true, true] := by decide

def alg_x0w11v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x0w11v0)
theorem alg_x0w11v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w11v1) = [true, true, true, true] := by decide

def alg_x0w11v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x0w11v1)
theorem alg_x0w11v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w11v2) = [false, true, false, false] := by decide

def alg_x0w11v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x0w11v2)
theorem alg_x0w11v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w11v3) = [false, true, false, false] := by decide

def alg_x0w11v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x0w11v3)
theorem alg_x0w11v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w11v4) = [false, true, false, false] := by decide

def alg_x0w11v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x0w11v4)
theorem alg_x0w11v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w11v5) = [true, true, true, true] := by decide

def alg_x0w11v6 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x0w11v5)
theorem alg_x0w11v6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w11v6) = [false, true, false, false] := by decide

def alg_x0w11v7 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x0w11v6)
theorem alg_x0w11v7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w11v7) = [false, true, false, false] := by decide

def alg_x0w11v8 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x0w11v7)
theorem alg_x0w11v8_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w11v8) = [false, true, false, false] := by decide

def alg_x0w11v9 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x0w11v8)
theorem alg_x0w11v9_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w11v9) = [true, true, true, true] := by decide

def alg_x0w12v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_AB)
theorem alg_x0w12v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w12v0) = [true, false, true, true] := by decide

def alg_x0w12v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x0w12v0)
theorem alg_x0w12v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w12v1) = [true, true, true, true] := by decide

def alg_x0w12v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x0w12v1)
theorem alg_x0w12v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w12v2) = [true, false, true, true] := by decide

def alg_x0w12v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x0w12v2)
theorem alg_x0w12v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w12v3) = [true, true, true, true] := by decide

def alg_x0w13v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_AB)
theorem alg_x0w13v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w13v0) = [true, false, true, true] := by decide

def alg_x0w13v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x0w13v0)
theorem alg_x0w13v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w13v1) = [true, true, true, true] := by decide

def alg_x0w13v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x0w13v1)
theorem alg_x0w13v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w13v2) = [true, false, true, true] := by decide

def alg_x0w13v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x0w13v2)
theorem alg_x0w13v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w13v3) = [true, true, true, true] := by decide

def alg_x0w13v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x0w13v3)
theorem alg_x0w13v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w13v4) = [false, true, false, false] := by decide

def alg_x0w13v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x0w13v4)
theorem alg_x0w13v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w13v5) = [false, true, false, false] := by decide

def alg_x0w13v6 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x0w13v5)
theorem alg_x0w13v6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w13v6) = [false, true, false, false] := by decide

def alg_x0w13v7 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x0w13v6)
theorem alg_x0w13v7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w13v7) = [true, true, true, true] := by decide

def alg_x0w14v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_AB)
theorem alg_x0w14v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w14v0) = [true, false, true, true] := by decide

def alg_x0w14v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x0w14v0)
theorem alg_x0w14v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w14v1) = [true, true, true, true] := by decide

def alg_x0w14v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x0w14v1)
theorem alg_x0w14v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w14v2) = [true, false, true, true] := by decide

def alg_x0w14v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x0w14v2)
theorem alg_x0w14v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w14v3) = [true, true, true, true] := by decide

def alg_x0w14v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x0w14v3)
theorem alg_x0w14v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w14v4) = [false, true, false, false] := by decide

def alg_x0w14v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x0w14v4)
theorem alg_x0w14v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w14v5) = [false, true, false, false] := by decide

def alg_x0w14v6 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x0w14v5)
theorem alg_x0w14v6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w14v6) = [false, true, false, false] := by decide

def alg_x0w14v7 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x0w14v6)
theorem alg_x0w14v7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w14v7) = [true, true, true, true] := by decide

def alg_x0w15v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_AB)
theorem alg_x0w15v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w15v0) = [true, false, true, true] := by decide

def alg_x0w15v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x0w15v0)
theorem alg_x0w15v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w15v1) = [true, true, true, true] := by decide

def alg_x0w15v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x0w15v1)
theorem alg_x0w15v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w15v2) = [true, false, true, true] := by decide

def alg_x0w15v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x0w15v2)
theorem alg_x0w15v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w15v3) = [true, true, true, true] := by decide

def alg_x0w15v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x0w15v3)
theorem alg_x0w15v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w15v4) = [false, true, false, false] := by decide

def alg_x0w15v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x0w15v4)
theorem alg_x0w15v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w15v5) = [false, true, false, false] := by decide

def alg_x0w15v6 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x0w15v5)
theorem alg_x0w15v6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w15v6) = [false, true, false, false] := by decide

def alg_x0w15v7 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x0w15v6)
theorem alg_x0w15v7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w15v7) = [true, true, true, true] := by decide

def alg_x0w15v8 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x0w15v7)
theorem alg_x0w15v8_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w15v8) = [false, true, false, false] := by decide

def alg_x0w15v9 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x0w15v8)
theorem alg_x0w15v9_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w15v9) = [false, true, false, false] := by decide

def alg_x0w15v10 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x0w15v9)
theorem alg_x0w15v10_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w15v10) = [false, true, false, false] := by decide

def alg_x0w15v11 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x0w15v10)
theorem alg_x0w15v11_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x0w15v11) = [true, true, true, true] := by decide

def alg_x1w1v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_x1w1v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w1v0) = [true, true, true, true] := by decide

def alg_x1w1v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x1w1v0)
theorem alg_x1w1v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w1v1) = [true, false, true, true] := by decide

def alg_x1w1v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x1w1v1)
theorem alg_x1w1v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w1v2) = [true, true, true, true] := by decide

def alg_x1w1v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x1w1v2)
theorem alg_x1w1v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w1v3) = [false, true, false, false] := by decide

def alg_x1w2v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_x1w2v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w2v0) = [true, true, true, true] := by decide

def alg_x1w2v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x1w2v0)
theorem alg_x1w2v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w2v1) = [true, false, true, true] := by decide

def alg_x1w2v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x1w2v1)
theorem alg_x1w2v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w2v2) = [true, true, true, true] := by decide

def alg_x1w2v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x1w2v2)
theorem alg_x1w2v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w2v3) = [false, true, false, false] := by decide

def alg_x1w3v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_x1w3v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w3v0) = [true, true, true, true] := by decide

def alg_x1w3v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x1w3v0)
theorem alg_x1w3v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w3v1) = [true, false, true, true] := by decide

def alg_x1w3v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x1w3v1)
theorem alg_x1w3v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w3v2) = [true, true, true, true] := by decide

def alg_x1w3v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x1w3v2)
theorem alg_x1w3v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w3v3) = [false, true, false, false] := by decide

def alg_x1w3v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x1w3v3)
theorem alg_x1w3v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w3v4) = [true, true, true, true] := by decide

def alg_x1w3v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x1w3v4)
theorem alg_x1w3v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w3v5) = [true, false, true, true] := by decide

def alg_x1w3v6 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x1w3v5)
theorem alg_x1w3v6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w3v6) = [true, true, true, true] := by decide

def alg_x1w3v7 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x1w3v6)
theorem alg_x1w3v7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w3v7) = [false, true, false, false] := by decide

def alg_x1w4v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_x1w4v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w4v0) = [false, true, false, false] := by decide

def alg_x1w4v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x1w4v0)
theorem alg_x1w4v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w4v1) = [false, true, false, false] := by decide

def alg_x1w5v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_x1w5v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w5v0) = [false, true, false, false] := by decide

def alg_x1w5v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x1w5v0)
theorem alg_x1w5v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w5v1) = [false, true, false, false] := by decide

def alg_x1w5v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x1w5v1)
theorem alg_x1w5v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w5v2) = [true, true, true, true] := by decide

def alg_x1w5v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x1w5v2)
theorem alg_x1w5v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w5v3) = [true, false, true, true] := by decide

def alg_x1w5v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x1w5v3)
theorem alg_x1w5v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w5v4) = [true, true, true, true] := by decide

def alg_x1w5v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x1w5v4)
theorem alg_x1w5v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w5v5) = [false, true, false, false] := by decide

def alg_x1w6v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_x1w6v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w6v0) = [false, true, false, false] := by decide

def alg_x1w6v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x1w6v0)
theorem alg_x1w6v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w6v1) = [false, true, false, false] := by decide

def alg_x1w6v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x1w6v1)
theorem alg_x1w6v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w6v2) = [true, true, true, true] := by decide

def alg_x1w6v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x1w6v2)
theorem alg_x1w6v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w6v3) = [true, false, true, true] := by decide

def alg_x1w6v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x1w6v3)
theorem alg_x1w6v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w6v4) = [true, true, true, true] := by decide

def alg_x1w6v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x1w6v4)
theorem alg_x1w6v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w6v5) = [false, true, false, false] := by decide

def alg_x1w7v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_x1w7v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w7v0) = [false, true, false, false] := by decide

def alg_x1w7v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x1w7v0)
theorem alg_x1w7v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w7v1) = [false, true, false, false] := by decide

def alg_x1w7v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x1w7v1)
theorem alg_x1w7v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w7v2) = [true, true, true, true] := by decide

def alg_x1w7v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x1w7v2)
theorem alg_x1w7v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w7v3) = [true, false, true, true] := by decide

def alg_x1w7v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x1w7v3)
theorem alg_x1w7v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w7v4) = [true, true, true, true] := by decide

def alg_x1w7v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x1w7v4)
theorem alg_x1w7v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w7v5) = [false, true, false, false] := by decide

def alg_x1w7v6 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x1w7v5)
theorem alg_x1w7v6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w7v6) = [true, true, true, true] := by decide

def alg_x1w7v7 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x1w7v6)
theorem alg_x1w7v7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w7v7) = [true, false, true, true] := by decide

def alg_x1w7v8 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x1w7v7)
theorem alg_x1w7v8_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w7v8) = [true, true, true, true] := by decide

def alg_x1w7v9 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x1w7v8)
theorem alg_x1w7v9_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w7v9) = [false, true, false, false] := by decide

def alg_x1w8v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_x1w8v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w8v0) = [false, true, false, false] := by decide

def alg_x1w8v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x1w8v0)
theorem alg_x1w8v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w8v1) = [false, true, false, false] := by decide

def alg_x1w9v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_x1w9v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w9v0) = [false, true, false, false] := by decide

def alg_x1w9v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x1w9v0)
theorem alg_x1w9v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w9v1) = [false, true, false, false] := by decide

def alg_x1w9v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x1w9v1)
theorem alg_x1w9v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w9v2) = [true, true, true, true] := by decide

def alg_x1w9v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x1w9v2)
theorem alg_x1w9v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w9v3) = [true, false, true, true] := by decide

def alg_x1w9v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x1w9v3)
theorem alg_x1w9v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w9v4) = [true, true, true, true] := by decide

def alg_x1w9v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x1w9v4)
theorem alg_x1w9v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w9v5) = [false, true, false, false] := by decide

def alg_x1w10v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_x1w10v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w10v0) = [false, true, false, false] := by decide

def alg_x1w10v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x1w10v0)
theorem alg_x1w10v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w10v1) = [false, true, false, false] := by decide

def alg_x1w10v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x1w10v1)
theorem alg_x1w10v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w10v2) = [true, true, true, true] := by decide

def alg_x1w10v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x1w10v2)
theorem alg_x1w10v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w10v3) = [true, false, true, true] := by decide

def alg_x1w10v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x1w10v3)
theorem alg_x1w10v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w10v4) = [true, true, true, true] := by decide

def alg_x1w10v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x1w10v4)
theorem alg_x1w10v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w10v5) = [false, true, false, false] := by decide

def alg_x1w11v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_x1w11v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w11v0) = [false, true, false, false] := by decide

def alg_x1w11v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x1w11v0)
theorem alg_x1w11v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w11v1) = [false, true, false, false] := by decide

def alg_x1w11v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x1w11v1)
theorem alg_x1w11v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w11v2) = [true, true, true, true] := by decide

def alg_x1w11v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x1w11v2)
theorem alg_x1w11v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w11v3) = [true, false, true, true] := by decide

def alg_x1w11v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x1w11v3)
theorem alg_x1w11v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w11v4) = [true, true, true, true] := by decide

def alg_x1w11v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x1w11v4)
theorem alg_x1w11v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w11v5) = [false, true, false, false] := by decide

def alg_x1w11v6 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x1w11v5)
theorem alg_x1w11v6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w11v6) = [true, true, true, true] := by decide

def alg_x1w11v7 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x1w11v6)
theorem alg_x1w11v7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w11v7) = [true, false, true, true] := by decide

def alg_x1w11v8 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x1w11v7)
theorem alg_x1w11v8_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w11v8) = [true, true, true, true] := by decide

def alg_x1w11v9 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x1w11v8)
theorem alg_x1w11v9_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w11v9) = [false, true, false, false] := by decide

def alg_x1w12v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_x1w12v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w12v0) = [false, true, false, false] := by decide

def alg_x1w12v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x1w12v0)
theorem alg_x1w12v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w12v1) = [false, true, false, false] := by decide

def alg_x1w12v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x1w12v1)
theorem alg_x1w12v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w12v2) = [false, true, false, false] := by decide

def alg_x1w12v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x1w12v2)
theorem alg_x1w12v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w12v3) = [false, true, false, false] := by decide

def alg_x1w13v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_x1w13v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w13v0) = [false, true, false, false] := by decide

def alg_x1w13v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x1w13v0)
theorem alg_x1w13v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w13v1) = [false, true, false, false] := by decide

def alg_x1w13v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x1w13v1)
theorem alg_x1w13v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w13v2) = [false, true, false, false] := by decide

def alg_x1w13v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x1w13v2)
theorem alg_x1w13v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w13v3) = [false, true, false, false] := by decide

def alg_x1w13v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x1w13v3)
theorem alg_x1w13v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w13v4) = [true, true, true, true] := by decide

def alg_x1w13v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x1w13v4)
theorem alg_x1w13v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w13v5) = [true, false, true, true] := by decide

def alg_x1w13v6 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x1w13v5)
theorem alg_x1w13v6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w13v6) = [true, true, true, true] := by decide

def alg_x1w13v7 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x1w13v6)
theorem alg_x1w13v7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w13v7) = [false, true, false, false] := by decide

def alg_x1w14v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_x1w14v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w14v0) = [false, true, false, false] := by decide

def alg_x1w14v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x1w14v0)
theorem alg_x1w14v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w14v1) = [false, true, false, false] := by decide

def alg_x1w14v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x1w14v1)
theorem alg_x1w14v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w14v2) = [false, true, false, false] := by decide

def alg_x1w14v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x1w14v2)
theorem alg_x1w14v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w14v3) = [false, true, false, false] := by decide

def alg_x1w14v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x1w14v3)
theorem alg_x1w14v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w14v4) = [true, true, true, true] := by decide

def alg_x1w14v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x1w14v4)
theorem alg_x1w14v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w14v5) = [true, false, true, true] := by decide

def alg_x1w14v6 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x1w14v5)
theorem alg_x1w14v6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w14v6) = [true, true, true, true] := by decide

def alg_x1w14v7 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x1w14v6)
theorem alg_x1w14v7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w14v7) = [false, true, false, false] := by decide

def alg_x1w15v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_x1w15v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w15v0) = [false, true, false, false] := by decide

def alg_x1w15v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x1w15v0)
theorem alg_x1w15v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w15v1) = [false, true, false, false] := by decide

def alg_x1w15v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x1w15v1)
theorem alg_x1w15v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w15v2) = [false, true, false, false] := by decide

def alg_x1w15v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x1w15v2)
theorem alg_x1w15v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w15v3) = [false, true, false, false] := by decide

def alg_x1w15v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x1w15v3)
theorem alg_x1w15v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w15v4) = [true, true, true, true] := by decide

def alg_x1w15v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x1w15v4)
theorem alg_x1w15v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w15v5) = [true, false, true, true] := by decide

def alg_x1w15v6 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x1w15v5)
theorem alg_x1w15v6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w15v6) = [true, true, true, true] := by decide

def alg_x1w15v7 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x1w15v6)
theorem alg_x1w15v7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w15v7) = [false, true, false, false] := by decide

def alg_x1w15v8 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x1w15v7)
theorem alg_x1w15v8_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w15v8) = [true, true, true, true] := by decide

def alg_x1w15v9 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x1w15v8)
theorem alg_x1w15v9_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w15v9) = [true, false, true, true] := by decide

def alg_x1w15v10 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x1w15v9)
theorem alg_x1w15v10_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w15v10) = [true, true, true, true] := by decide

def alg_x1w15v11 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x1w15v10)
theorem alg_x1w15v11_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x1w15v11) = [false, true, false, false] := by decide

def alg_x2w1v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_x2w1v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w1v0) = [true, false, true, true] := by decide

def alg_x2w1v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x2w1v0)
theorem alg_x2w1v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w1v1) = [true, true, true, true] := by decide

def alg_x2w1v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x2w1v1)
theorem alg_x2w1v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w1v2) = [true, false, true, true] := by decide

def alg_x2w1v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x2w1v2)
theorem alg_x2w1v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w1v3) = [true, false, true, true] := by decide

def alg_x2w2v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_x2w2v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w2v0) = [true, false, true, true] := by decide

def alg_x2w2v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x2w2v0)
theorem alg_x2w2v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w2v1) = [true, true, true, true] := by decide

def alg_x2w2v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x2w2v1)
theorem alg_x2w2v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w2v2) = [true, false, true, true] := by decide

def alg_x2w2v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x2w2v2)
theorem alg_x2w2v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w2v3) = [true, false, true, true] := by decide

def alg_x2w3v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_x2w3v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w3v0) = [true, false, true, true] := by decide

def alg_x2w3v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x2w3v0)
theorem alg_x2w3v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w3v1) = [true, true, true, true] := by decide

def alg_x2w3v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x2w3v1)
theorem alg_x2w3v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w3v2) = [true, false, true, true] := by decide

def alg_x2w3v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x2w3v2)
theorem alg_x2w3v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w3v3) = [true, false, true, true] := by decide

def alg_x2w3v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x2w3v3)
theorem alg_x2w3v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w3v4) = [true, false, true, true] := by decide

def alg_x2w3v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x2w3v4)
theorem alg_x2w3v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w3v5) = [true, true, true, true] := by decide

def alg_x2w3v6 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x2w3v5)
theorem alg_x2w3v6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w3v6) = [true, false, true, true] := by decide

def alg_x2w3v7 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x2w3v6)
theorem alg_x2w3v7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w3v7) = [true, false, true, true] := by decide

def alg_x2w4v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_x2w4v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w4v0) = [true, true, true, true] := by decide

def alg_x2w4v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x2w4v0)
theorem alg_x2w4v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w4v1) = [true, false, true, true] := by decide

def alg_x2w5v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_x2w5v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w5v0) = [true, true, true, true] := by decide

def alg_x2w5v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x2w5v0)
theorem alg_x2w5v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w5v1) = [true, false, true, true] := by decide

def alg_x2w5v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x2w5v1)
theorem alg_x2w5v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w5v2) = [true, false, true, true] := by decide

def alg_x2w5v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x2w5v2)
theorem alg_x2w5v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w5v3) = [true, true, true, true] := by decide

def alg_x2w5v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x2w5v3)
theorem alg_x2w5v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w5v4) = [true, false, true, true] := by decide

def alg_x2w5v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x2w5v4)
theorem alg_x2w5v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w5v5) = [true, false, true, true] := by decide

def alg_x2w6v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_x2w6v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w6v0) = [true, true, true, true] := by decide

def alg_x2w6v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x2w6v0)
theorem alg_x2w6v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w6v1) = [true, false, true, true] := by decide

def alg_x2w6v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x2w6v1)
theorem alg_x2w6v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w6v2) = [true, false, true, true] := by decide

def alg_x2w6v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x2w6v2)
theorem alg_x2w6v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w6v3) = [true, true, true, true] := by decide

def alg_x2w6v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x2w6v3)
theorem alg_x2w6v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w6v4) = [true, false, true, true] := by decide

def alg_x2w6v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x2w6v4)
theorem alg_x2w6v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w6v5) = [true, false, true, true] := by decide

def alg_x2w7v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_x2w7v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w7v0) = [true, true, true, true] := by decide

def alg_x2w7v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x2w7v0)
theorem alg_x2w7v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w7v1) = [true, false, true, true] := by decide

def alg_x2w7v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x2w7v1)
theorem alg_x2w7v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w7v2) = [true, false, true, true] := by decide

def alg_x2w7v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x2w7v2)
theorem alg_x2w7v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w7v3) = [true, true, true, true] := by decide

def alg_x2w7v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x2w7v3)
theorem alg_x2w7v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w7v4) = [true, false, true, true] := by decide

def alg_x2w7v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x2w7v4)
theorem alg_x2w7v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w7v5) = [true, false, true, true] := by decide

def alg_x2w7v6 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x2w7v5)
theorem alg_x2w7v6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w7v6) = [true, false, true, true] := by decide

def alg_x2w7v7 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x2w7v6)
theorem alg_x2w7v7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w7v7) = [true, true, true, true] := by decide

def alg_x2w7v8 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x2w7v7)
theorem alg_x2w7v8_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w7v8) = [true, false, true, true] := by decide

def alg_x2w7v9 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x2w7v8)
theorem alg_x2w7v9_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w7v9) = [true, false, true, true] := by decide

def alg_x2w8v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_x2w8v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w8v0) = [true, true, true, true] := by decide

def alg_x2w8v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x2w8v0)
theorem alg_x2w8v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w8v1) = [true, false, true, true] := by decide

def alg_x2w9v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_x2w9v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w9v0) = [true, true, true, true] := by decide

def alg_x2w9v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x2w9v0)
theorem alg_x2w9v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w9v1) = [true, false, true, true] := by decide

def alg_x2w9v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x2w9v1)
theorem alg_x2w9v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w9v2) = [true, false, true, true] := by decide

def alg_x2w9v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x2w9v2)
theorem alg_x2w9v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w9v3) = [true, true, true, true] := by decide

def alg_x2w9v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x2w9v3)
theorem alg_x2w9v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w9v4) = [true, false, true, true] := by decide

def alg_x2w9v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x2w9v4)
theorem alg_x2w9v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w9v5) = [true, false, true, true] := by decide

def alg_x2w10v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_x2w10v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w10v0) = [true, true, true, true] := by decide

def alg_x2w10v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x2w10v0)
theorem alg_x2w10v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w10v1) = [true, false, true, true] := by decide

def alg_x2w10v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x2w10v1)
theorem alg_x2w10v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w10v2) = [true, false, true, true] := by decide

def alg_x2w10v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x2w10v2)
theorem alg_x2w10v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w10v3) = [true, true, true, true] := by decide

def alg_x2w10v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x2w10v3)
theorem alg_x2w10v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w10v4) = [true, false, true, true] := by decide

def alg_x2w10v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x2w10v4)
theorem alg_x2w10v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w10v5) = [true, false, true, true] := by decide

def alg_x2w11v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_x2w11v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w11v0) = [true, true, true, true] := by decide

def alg_x2w11v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x2w11v0)
theorem alg_x2w11v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w11v1) = [true, false, true, true] := by decide

def alg_x2w11v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x2w11v1)
theorem alg_x2w11v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w11v2) = [true, false, true, true] := by decide

def alg_x2w11v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x2w11v2)
theorem alg_x2w11v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w11v3) = [true, true, true, true] := by decide

def alg_x2w11v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x2w11v3)
theorem alg_x2w11v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w11v4) = [true, false, true, true] := by decide

def alg_x2w11v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x2w11v4)
theorem alg_x2w11v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w11v5) = [true, false, true, true] := by decide

def alg_x2w11v6 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x2w11v5)
theorem alg_x2w11v6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w11v6) = [true, false, true, true] := by decide

def alg_x2w11v7 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x2w11v6)
theorem alg_x2w11v7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w11v7) = [true, true, true, true] := by decide

def alg_x2w11v8 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x2w11v7)
theorem alg_x2w11v8_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w11v8) = [true, false, true, true] := by decide

def alg_x2w11v9 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x2w11v8)
theorem alg_x2w11v9_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w11v9) = [true, false, true, true] := by decide

def alg_x2w12v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_x2w12v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w12v0) = [true, true, true, true] := by decide

def alg_x2w12v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x2w12v0)
theorem alg_x2w12v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w12v1) = [true, false, true, true] := by decide

def alg_x2w12v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x2w12v1)
theorem alg_x2w12v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w12v2) = [true, true, true, true] := by decide

def alg_x2w12v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x2w12v2)
theorem alg_x2w12v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w12v3) = [true, false, true, true] := by decide

def alg_x2w13v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_x2w13v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w13v0) = [true, true, true, true] := by decide

def alg_x2w13v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x2w13v0)
theorem alg_x2w13v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w13v1) = [true, false, true, true] := by decide

def alg_x2w13v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x2w13v1)
theorem alg_x2w13v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w13v2) = [true, true, true, true] := by decide

def alg_x2w13v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x2w13v2)
theorem alg_x2w13v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w13v3) = [true, false, true, true] := by decide

def alg_x2w13v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x2w13v3)
theorem alg_x2w13v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w13v4) = [true, false, true, true] := by decide

def alg_x2w13v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x2w13v4)
theorem alg_x2w13v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w13v5) = [true, true, true, true] := by decide

def alg_x2w13v6 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x2w13v5)
theorem alg_x2w13v6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w13v6) = [true, false, true, true] := by decide

def alg_x2w13v7 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x2w13v6)
theorem alg_x2w13v7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w13v7) = [true, false, true, true] := by decide

def alg_x2w14v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_x2w14v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w14v0) = [true, true, true, true] := by decide

def alg_x2w14v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x2w14v0)
theorem alg_x2w14v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w14v1) = [true, false, true, true] := by decide

def alg_x2w14v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x2w14v1)
theorem alg_x2w14v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w14v2) = [true, true, true, true] := by decide

def alg_x2w14v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x2w14v2)
theorem alg_x2w14v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w14v3) = [true, false, true, true] := by decide

def alg_x2w14v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x2w14v3)
theorem alg_x2w14v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w14v4) = [true, false, true, true] := by decide

def alg_x2w14v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x2w14v4)
theorem alg_x2w14v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w14v5) = [true, true, true, true] := by decide

def alg_x2w14v6 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x2w14v5)
theorem alg_x2w14v6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w14v6) = [true, false, true, true] := by decide

def alg_x2w14v7 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x2w14v6)
theorem alg_x2w14v7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w14v7) = [true, false, true, true] := by decide

def alg_x2w15v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_x2w15v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w15v0) = [true, true, true, true] := by decide

def alg_x2w15v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x2w15v0)
theorem alg_x2w15v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w15v1) = [true, false, true, true] := by decide

def alg_x2w15v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x2w15v1)
theorem alg_x2w15v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w15v2) = [true, true, true, true] := by decide

def alg_x2w15v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x2w15v2)
theorem alg_x2w15v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w15v3) = [true, false, true, true] := by decide

def alg_x2w15v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x2w15v3)
theorem alg_x2w15v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w15v4) = [true, false, true, true] := by decide

def alg_x2w15v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x2w15v4)
theorem alg_x2w15v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w15v5) = [true, true, true, true] := by decide

def alg_x2w15v6 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x2w15v5)
theorem alg_x2w15v6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w15v6) = [true, false, true, true] := by decide

def alg_x2w15v7 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x2w15v6)
theorem alg_x2w15v7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w15v7) = [true, false, true, true] := by decide

def alg_x2w15v8 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x2w15v7)
theorem alg_x2w15v8_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w15v8) = [true, false, true, true] := by decide

def alg_x2w15v9 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x2w15v8)
theorem alg_x2w15v9_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w15v9) = [true, true, true, true] := by decide

def alg_x2w15v10 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x2w15v9)
theorem alg_x2w15v10_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w15v10) = [true, false, true, true] := by decide

def alg_x2w15v11 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x2w15v10)
theorem alg_x2w15v11_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x2w15v11) = [true, false, true, true] := by decide

def alg_x3w1v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_I)
theorem alg_x3w1v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w1v0) = [false, false, false, false] := by decide

def alg_x3w1v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x3w1v0)
theorem alg_x3w1v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w1v1) = [false, false, false, false] := by decide

def alg_x3w1v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x3w1v1)
theorem alg_x3w1v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w1v2) = [false, false, false, false] := by decide

def alg_x3w1v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x3w1v2)
theorem alg_x3w1v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w1v3) = [false, false, false, false] := by decide

def alg_x3w2v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_I)
theorem alg_x3w2v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w2v0) = [false, false, false, false] := by decide

def alg_x3w2v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x3w2v0)
theorem alg_x3w2v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w2v1) = [false, false, false, false] := by decide

def alg_x3w2v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x3w2v1)
theorem alg_x3w2v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w2v2) = [false, false, false, false] := by decide

def alg_x3w2v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x3w2v2)
theorem alg_x3w2v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w2v3) = [false, false, false, false] := by decide

def alg_x3w3v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_I)
theorem alg_x3w3v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w3v0) = [false, false, false, false] := by decide

def alg_x3w3v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x3w3v0)
theorem alg_x3w3v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w3v1) = [false, false, false, false] := by decide

def alg_x3w3v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x3w3v1)
theorem alg_x3w3v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w3v2) = [false, false, false, false] := by decide

def alg_x3w3v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x3w3v2)
theorem alg_x3w3v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w3v3) = [false, false, false, false] := by decide

def alg_x3w3v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x3w3v3)
theorem alg_x3w3v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w3v4) = [false, false, false, false] := by decide

def alg_x3w3v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x3w3v4)
theorem alg_x3w3v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w3v5) = [false, false, false, false] := by decide

def alg_x3w3v6 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x3w3v5)
theorem alg_x3w3v6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w3v6) = [false, false, false, false] := by decide

def alg_x3w3v7 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x3w3v6)
theorem alg_x3w3v7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w3v7) = [false, false, false, false] := by decide

def alg_x3w4v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_I)
theorem alg_x3w4v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w4v0) = [false, false, false, false] := by decide

def alg_x3w4v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x3w4v0)
theorem alg_x3w4v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w4v1) = [false, false, false, false] := by decide

def alg_x3w5v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_I)
theorem alg_x3w5v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w5v0) = [false, false, false, false] := by decide

def alg_x3w5v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x3w5v0)
theorem alg_x3w5v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w5v1) = [false, false, false, false] := by decide

def alg_x3w5v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x3w5v1)
theorem alg_x3w5v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w5v2) = [false, false, false, false] := by decide

def alg_x3w5v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x3w5v2)
theorem alg_x3w5v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w5v3) = [false, false, false, false] := by decide

def alg_x3w5v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x3w5v3)
theorem alg_x3w5v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w5v4) = [false, false, false, false] := by decide

def alg_x3w5v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x3w5v4)
theorem alg_x3w5v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w5v5) = [false, false, false, false] := by decide

def alg_x3w6v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_I)
theorem alg_x3w6v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w6v0) = [false, false, false, false] := by decide

def alg_x3w6v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x3w6v0)
theorem alg_x3w6v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w6v1) = [false, false, false, false] := by decide

def alg_x3w6v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x3w6v1)
theorem alg_x3w6v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w6v2) = [false, false, false, false] := by decide

def alg_x3w6v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x3w6v2)
theorem alg_x3w6v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w6v3) = [false, false, false, false] := by decide

def alg_x3w6v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x3w6v3)
theorem alg_x3w6v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w6v4) = [false, false, false, false] := by decide

def alg_x3w6v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x3w6v4)
theorem alg_x3w6v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w6v5) = [false, false, false, false] := by decide

def alg_x3w7v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_I)
theorem alg_x3w7v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w7v0) = [false, false, false, false] := by decide

def alg_x3w7v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x3w7v0)
theorem alg_x3w7v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w7v1) = [false, false, false, false] := by decide

def alg_x3w7v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x3w7v1)
theorem alg_x3w7v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w7v2) = [false, false, false, false] := by decide

def alg_x3w7v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x3w7v2)
theorem alg_x3w7v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w7v3) = [false, false, false, false] := by decide

def alg_x3w7v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x3w7v3)
theorem alg_x3w7v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w7v4) = [false, false, false, false] := by decide

def alg_x3w7v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x3w7v4)
theorem alg_x3w7v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w7v5) = [false, false, false, false] := by decide

def alg_x3w7v6 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x3w7v5)
theorem alg_x3w7v6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w7v6) = [false, false, false, false] := by decide

def alg_x3w7v7 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x3w7v6)
theorem alg_x3w7v7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w7v7) = [false, false, false, false] := by decide

def alg_x3w7v8 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x3w7v7)
theorem alg_x3w7v8_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w7v8) = [false, false, false, false] := by decide

def alg_x3w7v9 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x3w7v8)
theorem alg_x3w7v9_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w7v9) = [false, false, false, false] := by decide

def alg_x3w8v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_I)
theorem alg_x3w8v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w8v0) = [false, false, false, false] := by decide

def alg_x3w8v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x3w8v0)
theorem alg_x3w8v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w8v1) = [false, false, false, false] := by decide

def alg_x3w9v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_I)
theorem alg_x3w9v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w9v0) = [false, false, false, false] := by decide

def alg_x3w9v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x3w9v0)
theorem alg_x3w9v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w9v1) = [false, false, false, false] := by decide

def alg_x3w9v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x3w9v1)
theorem alg_x3w9v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w9v2) = [false, false, false, false] := by decide

def alg_x3w9v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x3w9v2)
theorem alg_x3w9v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w9v3) = [false, false, false, false] := by decide

def alg_x3w9v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x3w9v3)
theorem alg_x3w9v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w9v4) = [false, false, false, false] := by decide

def alg_x3w9v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x3w9v4)
theorem alg_x3w9v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w9v5) = [false, false, false, false] := by decide

def alg_x3w10v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_I)
theorem alg_x3w10v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w10v0) = [false, false, false, false] := by decide

def alg_x3w10v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x3w10v0)
theorem alg_x3w10v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w10v1) = [false, false, false, false] := by decide

def alg_x3w10v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x3w10v1)
theorem alg_x3w10v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w10v2) = [false, false, false, false] := by decide

def alg_x3w10v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x3w10v2)
theorem alg_x3w10v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w10v3) = [false, false, false, false] := by decide

def alg_x3w10v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x3w10v3)
theorem alg_x3w10v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w10v4) = [false, false, false, false] := by decide

def alg_x3w10v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x3w10v4)
theorem alg_x3w10v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w10v5) = [false, false, false, false] := by decide

def alg_x3w11v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_I)
theorem alg_x3w11v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w11v0) = [false, false, false, false] := by decide

def alg_x3w11v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x3w11v0)
theorem alg_x3w11v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w11v1) = [false, false, false, false] := by decide

def alg_x3w11v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x3w11v1)
theorem alg_x3w11v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w11v2) = [false, false, false, false] := by decide

def alg_x3w11v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x3w11v2)
theorem alg_x3w11v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w11v3) = [false, false, false, false] := by decide

def alg_x3w11v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x3w11v3)
theorem alg_x3w11v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w11v4) = [false, false, false, false] := by decide

def alg_x3w11v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x3w11v4)
theorem alg_x3w11v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w11v5) = [false, false, false, false] := by decide

def alg_x3w11v6 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x3w11v5)
theorem alg_x3w11v6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w11v6) = [false, false, false, false] := by decide

def alg_x3w11v7 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x3w11v6)
theorem alg_x3w11v7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w11v7) = [false, false, false, false] := by decide

def alg_x3w11v8 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x3w11v7)
theorem alg_x3w11v8_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w11v8) = [false, false, false, false] := by decide

def alg_x3w11v9 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x3w11v8)
theorem alg_x3w11v9_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w11v9) = [false, false, false, false] := by decide

def alg_x3w12v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_I)
theorem alg_x3w12v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w12v0) = [false, false, false, false] := by decide

def alg_x3w12v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x3w12v0)
theorem alg_x3w12v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w12v1) = [false, false, false, false] := by decide

def alg_x3w12v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x3w12v1)
theorem alg_x3w12v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w12v2) = [false, false, false, false] := by decide

def alg_x3w12v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x3w12v2)
theorem alg_x3w12v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w12v3) = [false, false, false, false] := by decide

def alg_x3w13v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_I)
theorem alg_x3w13v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w13v0) = [false, false, false, false] := by decide

def alg_x3w13v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x3w13v0)
theorem alg_x3w13v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w13v1) = [false, false, false, false] := by decide

def alg_x3w13v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x3w13v1)
theorem alg_x3w13v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w13v2) = [false, false, false, false] := by decide

def alg_x3w13v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x3w13v2)
theorem alg_x3w13v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w13v3) = [false, false, false, false] := by decide

def alg_x3w13v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x3w13v3)
theorem alg_x3w13v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w13v4) = [false, false, false, false] := by decide

def alg_x3w13v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x3w13v4)
theorem alg_x3w13v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w13v5) = [false, false, false, false] := by decide

def alg_x3w13v6 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x3w13v5)
theorem alg_x3w13v6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w13v6) = [false, false, false, false] := by decide

def alg_x3w13v7 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x3w13v6)
theorem alg_x3w13v7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w13v7) = [false, false, false, false] := by decide

def alg_x3w14v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_I)
theorem alg_x3w14v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w14v0) = [false, false, false, false] := by decide

def alg_x3w14v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x3w14v0)
theorem alg_x3w14v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w14v1) = [false, false, false, false] := by decide

def alg_x3w14v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x3w14v1)
theorem alg_x3w14v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w14v2) = [false, false, false, false] := by decide

def alg_x3w14v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x3w14v2)
theorem alg_x3w14v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w14v3) = [false, false, false, false] := by decide

def alg_x3w14v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x3w14v3)
theorem alg_x3w14v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w14v4) = [false, false, false, false] := by decide

def alg_x3w14v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x3w14v4)
theorem alg_x3w14v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w14v5) = [false, false, false, false] := by decide

def alg_x3w14v6 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x3w14v5)
theorem alg_x3w14v6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w14v6) = [false, false, false, false] := by decide

def alg_x3w14v7 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x3w14v6)
theorem alg_x3w14v7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w14v7) = [false, false, false, false] := by decide

def alg_x3w15v0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_I)
theorem alg_x3w15v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w15v0) = [false, false, false, false] := by decide

def alg_x3w15v1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x3w15v0)
theorem alg_x3w15v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w15v1) = [false, false, false, false] := by decide

def alg_x3w15v2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x3w15v1)
theorem alg_x3w15v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w15v2) = [false, false, false, false] := by decide

def alg_x3w15v3 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x3w15v2)
theorem alg_x3w15v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w15v3) = [false, false, false, false] := by decide

def alg_x3w15v4 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x3w15v3)
theorem alg_x3w15v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w15v4) = [false, false, false, false] := by decide

def alg_x3w15v5 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x3w15v4)
theorem alg_x3w15v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w15v5) = [false, false, false, false] := by decide

def alg_x3w15v6 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x3w15v5)
theorem alg_x3w15v6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w15v6) = [false, false, false, false] := by decide

def alg_x3w15v7 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x3w15v6)
theorem alg_x3w15v7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w15v7) = [false, false, false, false] := by decide

def alg_x3w15v8 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x3w15v7)
theorem alg_x3w15v8_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w15v8) = [false, false, false, false] := by decide

def alg_x3w15v9 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_x3w15v8)
theorem alg_x3w15v9_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w15v9) = [false, false, false, false] := by decide

def alg_x3w15v10 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x3w15v9)
theorem alg_x3w15v10_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w15v10) = [false, false, false, false] := by decide

def alg_x3w15v11 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x3w15v10)
theorem alg_x3w15v11_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x3w15v11) = [false, false, false, false] := by decide

def case_ends0 : List (Fin 4 → Bool) := [alg_AB, alg_x0w1v3, alg_x0w2v3, alg_x0w3v7, alg_x0w4v1, alg_x0w5v5, alg_x0w6v5, alg_x0w7v9, alg_x0w8v1, alg_x0w9v5, alg_x0w10v5, alg_x0w11v9, alg_x0w12v3, alg_x0w13v7, alg_x0w14v7, alg_x0w15v11]

def case_ends1 : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), alg_x1w1v3, alg_x1w2v3, alg_x1w3v7, alg_x1w4v1, alg_x1w5v5, alg_x1w6v5, alg_x1w7v9, alg_x1w8v1, alg_x1w9v5, alg_x1w10v5, alg_x1w11v9, alg_x1w12v3, alg_x1w13v7, alg_x1w14v7, alg_x1w15v11]

def case_ends2 : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_x2w1v3, alg_x2w2v3, alg_x2w3v7, alg_x2w4v1, alg_x2w5v5, alg_x2w6v5, alg_x2w7v9, alg_x2w8v1, alg_x2w9v5, alg_x2w10v5, alg_x2w11v9, alg_x2w12v3, alg_x2w13v7, alg_x2w14v7, alg_x2w15v11]

def case_ends3 : List (Fin 4 → Bool) := [alg_I, alg_x3w1v3, alg_x3w2v3, alg_x3w3v7, alg_x3w4v1, alg_x3w5v5, alg_x3w6v5, alg_x3w7v9, alg_x3w8v1, alg_x3w9v5, alg_x3w10v5, alg_x3w11v9, alg_x3w12v3, alg_x3w13v7, alg_x3w14v7, alg_x3w15v11]

def fw_0_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_0 (i : Fin 16) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_ends0)
def fq_0 (i : Fin 16) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_1 (i : Fin 16) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_ends0)
def fq_1 (i : Fin 16) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_2_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_2 (i : Fin 16) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_ends0)
def fq_2 (i : Fin 16) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_3_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_3 (i : Fin 16) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_ends0)
def fq_3 (i : Fin 16) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_4_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_4 (i : Fin 16) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_4 (i : Fin 16) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_5 (i : Fin 16) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_5 (i : Fin 16) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_6 (i : Fin 16) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_ends1)
def fq_6 (i : Fin 16) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_7 (i : Fin 16) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_ends1)
def fq_7 (i : Fin 16) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_8_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_8 (i : Fin 16) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_ends1)
def fq_8 (i : Fin 16) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_9_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_9 (i : Fin 16) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_ends1)
def fq_9 (i : Fin 16) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_10_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_10 (i : Fin 16) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_10 (i : Fin 16) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_11 (i : Fin 16) : Nat := fw_11_list.getD i.1 0
def fq_11_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_11 (i : Fin 16) : Bool := fq_11_list.getD i.1 false
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_12 (i : Fin 16) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_ends2)
def fq_12 (i : Fin 16) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_13_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_13 (i : Fin 16) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_ends2)
def fq_13 (i : Fin 16) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_14_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_14 (i : Fin 16) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_ends2)
def fq_14 (i : Fin 16) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_15_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_15 (i : Fin 16) : Nat := fw_15_list.getD i.1 0
def fq_15_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_ends2)
def fq_15 (i : Fin 16) : Bool := (fq_15_nat_list.getD i.1 0) != 0
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_16_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_16 (i : Fin 16) : Nat := fw_16_list.getD i.1 0
def fq_16_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_16 (i : Fin 16) : Bool := fq_16_list.getD i.1 false
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_17_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_17 (i : Fin 16) : Nat := fw_17_list.getD i.1 0
def fq_17_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_17 (i : Fin 16) : Bool := fq_17_list.getD i.1 false
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 0 fq_17 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_18_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_18 (i : Fin 16) : Nat := fw_18_list.getD i.1 0
def fq_18_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_ends3)
def fq_18 (i : Fin 16) : Bool := (fq_18_nat_list.getD i.1 0) != 0
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 0 fq_18 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_19_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_19 (i : Fin 16) : Nat := fw_19_list.getD i.1 0
def fq_19_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_ends3)
def fq_19 (i : Fin 16) : Bool := (fq_19_nat_list.getD i.1 0) != 0
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 0 fq_19 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_20_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_20 (i : Fin 16) : Nat := fw_20_list.getD i.1 0
def fq_20_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_ends3)
def fq_20 (i : Fin 16) : Bool := (fq_20_nat_list.getD i.1 0) != 0
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 0 fq_20 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_21_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_21 (i : Fin 16) : Nat := fw_21_list.getD i.1 0
def fq_21_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_ends3)
def fq_21 (i : Fin 16) : Bool := (fq_21_nat_list.getD i.1 0) != 0
theorem j_21_force_checked : ObeliskDictionary.evalForce fw_21 0 fq_21 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_22_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_22 (i : Fin 16) : Nat := fw_22_list.getD i.1 0
def fq_22_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_22 (i : Fin 16) : Bool := fq_22_list.getD i.1 false
theorem j_22_force_checked : ObeliskDictionary.evalForce fw_22 0 fq_22 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_23_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_23 (i : Fin 16) : Nat := fw_23_list.getD i.1 0
def fq_23_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_23 (i : Fin 16) : Bool := fq_23_list.getD i.1 false
theorem j_23_force_checked : ObeliskDictionary.evalForce fw_23 0 fq_23 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_24_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_24 (i : Fin 16) : Nat := fw_24_list.getD i.1 0
def fq_24_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_24 (i : Fin 16) : Bool := fq_24_list.getD i.1 false
theorem j_24_force_checked : ObeliskDictionary.evalForce fw_24 0 fq_24 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_25_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_25 (i : Fin 16) : Nat := fw_25_list.getD i.1 0
def fq_25_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_25 (i : Fin 16) : Bool := fq_25_list.getD i.1 false
theorem j_25_force_checked : ObeliskDictionary.evalForce fw_25 0 fq_25 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_26_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_26 (i : Fin 16) : Nat := fw_26_list.getD i.1 0
def fq_26_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_26 (i : Fin 16) : Bool := fq_26_list.getD i.1 false
theorem j_26_force_checked : ObeliskDictionary.evalForce fw_26 0 fq_26 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_27_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_27 (i : Fin 16) : Nat := fw_27_list.getD i.1 0
def fq_27_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_27 (i : Fin 16) : Bool := fq_27_list.getD i.1 false
theorem j_27_force_checked : ObeliskDictionary.evalForce fw_27 0 fq_27 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def pr_28_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]
def pr_28 (i : Fin 16) : Nat := pr_28_list.getD i.1 0
def pid_28 (i : Fin 16) : Nat := i.1
theorem j_28_perp_checked : ObeliskUnified.Covers pr_28 pid_28 := (fibre_iff pr_28 pid_28).mp (checkFibre_sound rfl)

def r_29_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3]
def r_29 (i : Fin 16) : Nat := r_29_list.getD i.1 0
def q_29_list : List Nat := [0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1]
def q_29 (i : Fin 16) : Nat := q_29_list.getD i.1 0
theorem j_29_covers_refuted : ¬ ObeliskUnified.Covers r_29 q_29 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨2, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_29 q_29).mpr h)

def r_30_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0]
def r_30 (i : Fin 16) : Nat := r_30_list.getD i.1 0
def q_30_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 1, 0, 1, 0, 1, 0, 1, 0]
def q_30 (i : Fin 16) : Nat := q_30_list.getD i.1 0
theorem j_30_covers_refuted : ¬ ObeliskUnified.Covers r_30 q_30 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨1, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_30 q_30).mpr h)

def r_31_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1]
def r_31 (i : Fin 16) : Nat := r_31_list.getD i.1 0
def q_31_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 1, 0, 1, 0, 1, 0, 1, 0]
def q_31 (i : Fin 16) : Nat := q_31_list.getD i.1 0
theorem j_31_covers_refuted : ¬ ObeliskUnified.Covers r_31 q_31 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨1, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_31 q_31).mpr h)

def r_32_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, 1, 1, 1, 1]
def r_32 (i : Fin 16) : Nat := r_32_list.getD i.1 0
def q_32_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 1, 0, 1, 0, 1, 0, 1, 0]
def q_32 (i : Fin 16) : Nat := q_32_list.getD i.1 0
theorem j_32_covers_refuted : ¬ ObeliskUnified.Covers r_32 q_32 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨1, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_32 q_32).mpr h)

def r_33_list : List Nat := [0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0]
def r_33 (i : Fin 16) : Nat := r_33_list.getD i.1 0
def q_33_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 1, 0, 1, 0, 1, 0, 1, 0]
def q_33 (i : Fin 16) : Nat := q_33_list.getD i.1 0
theorem j_33_covers_refuted : ¬ ObeliskUnified.Covers r_33 q_33 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨3, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_33 q_33).mpr h)

def r_34_list : List Nat := [0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1]
def r_34 (i : Fin 16) : Nat := r_34_list.getD i.1 0
def q_34_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 1, 0, 1, 0, 1, 0, 1, 0]
def q_34 (i : Fin 16) : Nat := q_34_list.getD i.1 0
theorem j_34_covers_refuted : ¬ ObeliskUnified.Covers r_34 q_34 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨1, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_34 q_34).mpr h)

def r_35_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1]
def r_35 (i : Fin 16) : Nat := r_35_list.getD i.1 0
def q_35_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 1, 0, 1, 0, 1, 0, 1, 0]
def q_35 (i : Fin 16) : Nat := q_35_list.getD i.1 0
theorem j_35_covers_refuted : ¬ ObeliskUnified.Covers r_35 q_35 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨8, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_35 q_35).mpr h)

def r_36_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 1, 1, 0, 0, 1, 0, 1, 1, 0]
def r_36 (i : Fin 16) : Nat := r_36_list.getD i.1 0
def q_36_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 1, 0, 1, 0, 1, 0, 1, 0]
def q_36 (i : Fin 16) : Nat := q_36_list.getD i.1 0
theorem j_36_covers_refuted : ¬ ObeliskUnified.Covers r_36 q_36 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨3, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_36 q_36).mpr h)

def r_37_list : List Nat := [0, 0, 1, 1, 0, 0, 1, 1, 1, 1, 0, 0, 1, 1, 0, 0]
def r_37 (i : Fin 16) : Nat := r_37_list.getD i.1 0
def q_37_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 1, 0, 1, 0, 1, 0, 1, 0]
def q_37 (i : Fin 16) : Nat := q_37_list.getD i.1 0
theorem j_37_covers_refuted : ¬ ObeliskUnified.Covers r_37 q_37 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨1, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_37 q_37).mpr h)

def r_38_list : List Nat := [0, 1, 0, 1, 1, 0, 1, 0, 0, 1, 0, 1, 1, 0, 1, 0]
def r_38 (i : Fin 16) : Nat := r_38_list.getD i.1 0
def q_38_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 1, 0, 1, 0, 1, 0, 1, 0]
def q_38 (i : Fin 16) : Nat := q_38_list.getD i.1 0
theorem j_38_covers_refuted : ¬ ObeliskUnified.Covers r_38 q_38 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨5, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_38 q_38).mpr h)

def r_39_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 2, 3, 2, 3, 2, 3, 2, 3]
def r_39 (i : Fin 16) : Nat := r_39_list.getD i.1 0
def q_39_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 1, 0, 1, 0, 1, 0, 1, 0]
def q_39 (i : Fin 16) : Nat := q_39_list.getD i.1 0
theorem j_39_covers_proved : ObeliskUnified.Covers r_39 q_39 := (fibre_iff r_39 q_39).mp (checkFibre_sound rfl)

#print axioms modelD_valid
#print axioms alg_I_verified
#print axioms alg_AB_verified
#print axioms alg_x0w1v0_verified
#print axioms alg_x0w1v1_verified
#print axioms alg_x0w1v2_verified
#print axioms alg_x0w1v3_verified
#print axioms alg_x0w2v0_verified
#print axioms alg_x0w2v1_verified
#print axioms alg_x0w2v2_verified
#print axioms alg_x0w2v3_verified
#print axioms alg_x0w3v0_verified
#print axioms alg_x0w3v1_verified
#print axioms alg_x0w3v2_verified
#print axioms alg_x0w3v3_verified
#print axioms alg_x0w3v4_verified
#print axioms alg_x0w3v5_verified
#print axioms alg_x0w3v6_verified
#print axioms alg_x0w3v7_verified
#print axioms alg_x0w4v0_verified
#print axioms alg_x0w4v1_verified
#print axioms alg_x0w5v0_verified
#print axioms alg_x0w5v1_verified
#print axioms alg_x0w5v2_verified
#print axioms alg_x0w5v3_verified
#print axioms alg_x0w5v4_verified
#print axioms alg_x0w5v5_verified
#print axioms alg_x0w6v0_verified
#print axioms alg_x0w6v1_verified
#print axioms alg_x0w6v2_verified
#print axioms alg_x0w6v3_verified
#print axioms alg_x0w6v4_verified
#print axioms alg_x0w6v5_verified
#print axioms alg_x0w7v0_verified
#print axioms alg_x0w7v1_verified
#print axioms alg_x0w7v2_verified
#print axioms alg_x0w7v3_verified
#print axioms alg_x0w7v4_verified
#print axioms alg_x0w7v5_verified
#print axioms alg_x0w7v6_verified
#print axioms alg_x0w7v7_verified
#print axioms alg_x0w7v8_verified
#print axioms alg_x0w7v9_verified
#print axioms alg_x0w8v0_verified
#print axioms alg_x0w8v1_verified
#print axioms alg_x0w9v0_verified
#print axioms alg_x0w9v1_verified
#print axioms alg_x0w9v2_verified
#print axioms alg_x0w9v3_verified
#print axioms alg_x0w9v4_verified
#print axioms alg_x0w9v5_verified
#print axioms alg_x0w10v0_verified
#print axioms alg_x0w10v1_verified
#print axioms alg_x0w10v2_verified
#print axioms alg_x0w10v3_verified
#print axioms alg_x0w10v4_verified
#print axioms alg_x0w10v5_verified
#print axioms alg_x0w11v0_verified
#print axioms alg_x0w11v1_verified
#print axioms alg_x0w11v2_verified
#print axioms alg_x0w11v3_verified
#print axioms alg_x0w11v4_verified
#print axioms alg_x0w11v5_verified
#print axioms alg_x0w11v6_verified
#print axioms alg_x0w11v7_verified
#print axioms alg_x0w11v8_verified
#print axioms alg_x0w11v9_verified
#print axioms alg_x0w12v0_verified
#print axioms alg_x0w12v1_verified
#print axioms alg_x0w12v2_verified
#print axioms alg_x0w12v3_verified
#print axioms alg_x0w13v0_verified
#print axioms alg_x0w13v1_verified
#print axioms alg_x0w13v2_verified
#print axioms alg_x0w13v3_verified
#print axioms alg_x0w13v4_verified
#print axioms alg_x0w13v5_verified
#print axioms alg_x0w13v6_verified
#print axioms alg_x0w13v7_verified
#print axioms alg_x0w14v0_verified
#print axioms alg_x0w14v1_verified
#print axioms alg_x0w14v2_verified
#print axioms alg_x0w14v3_verified
#print axioms alg_x0w14v4_verified
#print axioms alg_x0w14v5_verified
#print axioms alg_x0w14v6_verified
#print axioms alg_x0w14v7_verified
#print axioms alg_x0w15v0_verified
#print axioms alg_x0w15v1_verified
#print axioms alg_x0w15v2_verified
#print axioms alg_x0w15v3_verified
#print axioms alg_x0w15v4_verified
#print axioms alg_x0w15v5_verified
#print axioms alg_x0w15v6_verified
#print axioms alg_x0w15v7_verified
#print axioms alg_x0w15v8_verified
#print axioms alg_x0w15v9_verified
#print axioms alg_x0w15v10_verified
#print axioms alg_x0w15v11_verified
#print axioms alg_x1w1v0_verified
#print axioms alg_x1w1v1_verified
#print axioms alg_x1w1v2_verified
#print axioms alg_x1w1v3_verified
#print axioms alg_x1w2v0_verified
#print axioms alg_x1w2v1_verified
#print axioms alg_x1w2v2_verified
#print axioms alg_x1w2v3_verified
#print axioms alg_x1w3v0_verified
#print axioms alg_x1w3v1_verified
#print axioms alg_x1w3v2_verified
#print axioms alg_x1w3v3_verified
#print axioms alg_x1w3v4_verified
#print axioms alg_x1w3v5_verified
#print axioms alg_x1w3v6_verified
#print axioms alg_x1w3v7_verified
#print axioms alg_x1w4v0_verified
#print axioms alg_x1w4v1_verified
#print axioms alg_x1w5v0_verified
#print axioms alg_x1w5v1_verified
#print axioms alg_x1w5v2_verified
#print axioms alg_x1w5v3_verified
#print axioms alg_x1w5v4_verified
#print axioms alg_x1w5v5_verified
#print axioms alg_x1w6v0_verified
#print axioms alg_x1w6v1_verified
#print axioms alg_x1w6v2_verified
#print axioms alg_x1w6v3_verified
#print axioms alg_x1w6v4_verified
#print axioms alg_x1w6v5_verified
#print axioms alg_x1w7v0_verified
#print axioms alg_x1w7v1_verified
#print axioms alg_x1w7v2_verified
#print axioms alg_x1w7v3_verified
#print axioms alg_x1w7v4_verified
#print axioms alg_x1w7v5_verified
#print axioms alg_x1w7v6_verified
#print axioms alg_x1w7v7_verified
#print axioms alg_x1w7v8_verified
#print axioms alg_x1w7v9_verified
#print axioms alg_x1w8v0_verified
#print axioms alg_x1w8v1_verified
#print axioms alg_x1w9v0_verified
#print axioms alg_x1w9v1_verified
#print axioms alg_x1w9v2_verified
#print axioms alg_x1w9v3_verified
#print axioms alg_x1w9v4_verified
#print axioms alg_x1w9v5_verified
#print axioms alg_x1w10v0_verified
#print axioms alg_x1w10v1_verified
#print axioms alg_x1w10v2_verified
#print axioms alg_x1w10v3_verified
#print axioms alg_x1w10v4_verified
#print axioms alg_x1w10v5_verified
#print axioms alg_x1w11v0_verified
#print axioms alg_x1w11v1_verified
#print axioms alg_x1w11v2_verified
#print axioms alg_x1w11v3_verified
#print axioms alg_x1w11v4_verified
#print axioms alg_x1w11v5_verified
#print axioms alg_x1w11v6_verified
#print axioms alg_x1w11v7_verified
#print axioms alg_x1w11v8_verified
#print axioms alg_x1w11v9_verified
#print axioms alg_x1w12v0_verified
#print axioms alg_x1w12v1_verified
#print axioms alg_x1w12v2_verified
#print axioms alg_x1w12v3_verified
#print axioms alg_x1w13v0_verified
#print axioms alg_x1w13v1_verified
#print axioms alg_x1w13v2_verified
#print axioms alg_x1w13v3_verified
#print axioms alg_x1w13v4_verified
#print axioms alg_x1w13v5_verified
#print axioms alg_x1w13v6_verified
#print axioms alg_x1w13v7_verified
#print axioms alg_x1w14v0_verified
#print axioms alg_x1w14v1_verified
#print axioms alg_x1w14v2_verified
#print axioms alg_x1w14v3_verified
#print axioms alg_x1w14v4_verified
#print axioms alg_x1w14v5_verified
#print axioms alg_x1w14v6_verified
#print axioms alg_x1w14v7_verified
#print axioms alg_x1w15v0_verified
#print axioms alg_x1w15v1_verified
#print axioms alg_x1w15v2_verified
#print axioms alg_x1w15v3_verified
#print axioms alg_x1w15v4_verified
#print axioms alg_x1w15v5_verified
#print axioms alg_x1w15v6_verified
#print axioms alg_x1w15v7_verified
#print axioms alg_x1w15v8_verified
#print axioms alg_x1w15v9_verified
#print axioms alg_x1w15v10_verified
#print axioms alg_x1w15v11_verified
#print axioms alg_x2w1v0_verified
#print axioms alg_x2w1v1_verified
#print axioms alg_x2w1v2_verified
#print axioms alg_x2w1v3_verified
#print axioms alg_x2w2v0_verified
#print axioms alg_x2w2v1_verified
#print axioms alg_x2w2v2_verified
#print axioms alg_x2w2v3_verified
#print axioms alg_x2w3v0_verified
#print axioms alg_x2w3v1_verified
#print axioms alg_x2w3v2_verified
#print axioms alg_x2w3v3_verified
#print axioms alg_x2w3v4_verified
#print axioms alg_x2w3v5_verified
#print axioms alg_x2w3v6_verified
#print axioms alg_x2w3v7_verified
#print axioms alg_x2w4v0_verified
#print axioms alg_x2w4v1_verified
#print axioms alg_x2w5v0_verified
#print axioms alg_x2w5v1_verified
#print axioms alg_x2w5v2_verified
#print axioms alg_x2w5v3_verified
#print axioms alg_x2w5v4_verified
#print axioms alg_x2w5v5_verified
#print axioms alg_x2w6v0_verified
#print axioms alg_x2w6v1_verified
#print axioms alg_x2w6v2_verified
#print axioms alg_x2w6v3_verified
#print axioms alg_x2w6v4_verified
#print axioms alg_x2w6v5_verified
#print axioms alg_x2w7v0_verified
#print axioms alg_x2w7v1_verified
#print axioms alg_x2w7v2_verified
#print axioms alg_x2w7v3_verified
#print axioms alg_x2w7v4_verified
#print axioms alg_x2w7v5_verified
#print axioms alg_x2w7v6_verified
#print axioms alg_x2w7v7_verified
#print axioms alg_x2w7v8_verified
#print axioms alg_x2w7v9_verified
#print axioms alg_x2w8v0_verified
#print axioms alg_x2w8v1_verified
#print axioms alg_x2w9v0_verified
#print axioms alg_x2w9v1_verified
#print axioms alg_x2w9v2_verified
#print axioms alg_x2w9v3_verified
#print axioms alg_x2w9v4_verified
#print axioms alg_x2w9v5_verified
#print axioms alg_x2w10v0_verified
#print axioms alg_x2w10v1_verified
#print axioms alg_x2w10v2_verified
#print axioms alg_x2w10v3_verified
#print axioms alg_x2w10v4_verified
#print axioms alg_x2w10v5_verified
#print axioms alg_x2w11v0_verified
#print axioms alg_x2w11v1_verified
#print axioms alg_x2w11v2_verified
#print axioms alg_x2w11v3_verified
#print axioms alg_x2w11v4_verified
#print axioms alg_x2w11v5_verified
#print axioms alg_x2w11v6_verified
#print axioms alg_x2w11v7_verified
#print axioms alg_x2w11v8_verified
#print axioms alg_x2w11v9_verified
#print axioms alg_x2w12v0_verified
#print axioms alg_x2w12v1_verified
#print axioms alg_x2w12v2_verified
#print axioms alg_x2w12v3_verified
#print axioms alg_x2w13v0_verified
#print axioms alg_x2w13v1_verified
#print axioms alg_x2w13v2_verified
#print axioms alg_x2w13v3_verified
#print axioms alg_x2w13v4_verified
#print axioms alg_x2w13v5_verified
#print axioms alg_x2w13v6_verified
#print axioms alg_x2w13v7_verified
#print axioms alg_x2w14v0_verified
#print axioms alg_x2w14v1_verified
#print axioms alg_x2w14v2_verified
#print axioms alg_x2w14v3_verified
#print axioms alg_x2w14v4_verified
#print axioms alg_x2w14v5_verified
#print axioms alg_x2w14v6_verified
#print axioms alg_x2w14v7_verified
#print axioms alg_x2w15v0_verified
#print axioms alg_x2w15v1_verified
#print axioms alg_x2w15v2_verified
#print axioms alg_x2w15v3_verified
#print axioms alg_x2w15v4_verified
#print axioms alg_x2w15v5_verified
#print axioms alg_x2w15v6_verified
#print axioms alg_x2w15v7_verified
#print axioms alg_x2w15v8_verified
#print axioms alg_x2w15v9_verified
#print axioms alg_x2w15v10_verified
#print axioms alg_x2w15v11_verified
#print axioms alg_x3w1v0_verified
#print axioms alg_x3w1v1_verified
#print axioms alg_x3w1v2_verified
#print axioms alg_x3w1v3_verified
#print axioms alg_x3w2v0_verified
#print axioms alg_x3w2v1_verified
#print axioms alg_x3w2v2_verified
#print axioms alg_x3w2v3_verified
#print axioms alg_x3w3v0_verified
#print axioms alg_x3w3v1_verified
#print axioms alg_x3w3v2_verified
#print axioms alg_x3w3v3_verified
#print axioms alg_x3w3v4_verified
#print axioms alg_x3w3v5_verified
#print axioms alg_x3w3v6_verified
#print axioms alg_x3w3v7_verified
#print axioms alg_x3w4v0_verified
#print axioms alg_x3w4v1_verified
#print axioms alg_x3w5v0_verified
#print axioms alg_x3w5v1_verified
#print axioms alg_x3w5v2_verified
#print axioms alg_x3w5v3_verified
#print axioms alg_x3w5v4_verified
#print axioms alg_x3w5v5_verified
#print axioms alg_x3w6v0_verified
#print axioms alg_x3w6v1_verified
#print axioms alg_x3w6v2_verified
#print axioms alg_x3w6v3_verified
#print axioms alg_x3w6v4_verified
#print axioms alg_x3w6v5_verified
#print axioms alg_x3w7v0_verified
#print axioms alg_x3w7v1_verified
#print axioms alg_x3w7v2_verified
#print axioms alg_x3w7v3_verified
#print axioms alg_x3w7v4_verified
#print axioms alg_x3w7v5_verified
#print axioms alg_x3w7v6_verified
#print axioms alg_x3w7v7_verified
#print axioms alg_x3w7v8_verified
#print axioms alg_x3w7v9_verified
#print axioms alg_x3w8v0_verified
#print axioms alg_x3w8v1_verified
#print axioms alg_x3w9v0_verified
#print axioms alg_x3w9v1_verified
#print axioms alg_x3w9v2_verified
#print axioms alg_x3w9v3_verified
#print axioms alg_x3w9v4_verified
#print axioms alg_x3w9v5_verified
#print axioms alg_x3w10v0_verified
#print axioms alg_x3w10v1_verified
#print axioms alg_x3w10v2_verified
#print axioms alg_x3w10v3_verified
#print axioms alg_x3w10v4_verified
#print axioms alg_x3w10v5_verified
#print axioms alg_x3w11v0_verified
#print axioms alg_x3w11v1_verified
#print axioms alg_x3w11v2_verified
#print axioms alg_x3w11v3_verified
#print axioms alg_x3w11v4_verified
#print axioms alg_x3w11v5_verified
#print axioms alg_x3w11v6_verified
#print axioms alg_x3w11v7_verified
#print axioms alg_x3w11v8_verified
#print axioms alg_x3w11v9_verified
#print axioms alg_x3w12v0_verified
#print axioms alg_x3w12v1_verified
#print axioms alg_x3w12v2_verified
#print axioms alg_x3w12v3_verified
#print axioms alg_x3w13v0_verified
#print axioms alg_x3w13v1_verified
#print axioms alg_x3w13v2_verified
#print axioms alg_x3w13v3_verified
#print axioms alg_x3w13v4_verified
#print axioms alg_x3w13v5_verified
#print axioms alg_x3w13v6_verified
#print axioms alg_x3w13v7_verified
#print axioms alg_x3w14v0_verified
#print axioms alg_x3w14v1_verified
#print axioms alg_x3w14v2_verified
#print axioms alg_x3w14v3_verified
#print axioms alg_x3w14v4_verified
#print axioms alg_x3w14v5_verified
#print axioms alg_x3w14v6_verified
#print axioms alg_x3w14v7_verified
#print axioms alg_x3w15v0_verified
#print axioms alg_x3w15v1_verified
#print axioms alg_x3w15v2_verified
#print axioms alg_x3w15v3_verified
#print axioms alg_x3w15v4_verified
#print axioms alg_x3w15v5_verified
#print axioms alg_x3w15v6_verified
#print axioms alg_x3w15v7_verified
#print axioms alg_x3w15v8_verified
#print axioms alg_x3w15v9_verified
#print axioms alg_x3w15v10_verified
#print axioms alg_x3w15v11_verified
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
#print axioms j_23_force_checked
#print axioms j_24_force_checked
#print axioms j_25_force_checked
#print axioms j_26_force_checked
#print axioms j_27_force_checked
#print axioms j_28_perp_checked
#print axioms j_29_covers_refuted
#print axioms j_30_covers_refuted
#print axioms j_31_covers_refuted
#print axioms j_32_covers_refuted
#print axioms j_33_covers_refuted
#print axioms j_34_covers_refuted
#print axioms j_35_covers_refuted
#print axioms j_36_covers_refuted
#print axioms j_37_covers_refuted
#print axioms j_38_covers_refuted
#print axioms j_39_covers_proved
end Cert_Matrix
