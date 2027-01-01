import ForceDictionary
set_option autoImplicit false
namespace Cert_Atlas8
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, true, false, true, false, false, false], [true, false, false, true, false, true, false, false], [true, false, false, true, false, false, true, false], [false, true, true, false, false, false, false, true], [true, false, false, false, false, true, true, false], [false, true, false, false, true, false, false, true], [false, false, true, false, true, false, false, true], [false, false, false, true, false, true, true, false]]
def modelD (i j : Fin 8) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_zero : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_zero_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_zero) = [false, false, false, false, false, false, false, false] := by decide

def alg_b0s0x : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))))
theorem alg_b0s0x_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s0x) = [false, false, true, false, false, true, true, true] := by decide

def alg_b0s0y : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))))
theorem alg_b0s0y_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s0y) = [false, true, true, false, true, true, true, false] := by decide

def alg_b0s0d0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s0x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) alg_b0s0x))
theorem alg_b0s0d0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s0d0) = [false, false, false, false, false, false, false, false] := by decide

def alg_b0s0l0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s0y (ObeliskDictionary.turnProfile modelD alg_b0s0d0 alg_b0s0y))
theorem alg_b0s0l0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s0l0) = [false, false, false, false, false, false, false, false] := by decide

def alg_b0s0d1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s0x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) alg_b0s0x))
theorem alg_b0s0d1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s0d1) = [false, false, false, false, false, false, false, false] := by decide

def alg_b0s0l1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s0y (ObeliskDictionary.turnProfile modelD alg_b0s0d1 alg_b0s0y))
theorem alg_b0s0l1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s0l1) = [false, false, false, false, false, false, false, false] := by decide

def alg_b0s0d2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s0x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) alg_b0s0x))
theorem alg_b0s0d2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s0d2) = [true, false, false, true, false, false, true, false] := by decide

def alg_b0s0l2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s0y (ObeliskDictionary.turnProfile modelD alg_b0s0d2 alg_b0s0y))
theorem alg_b0s0l2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s0l2) = [true, false, false, true, false, false, true, false] := by decide

def alg_b0s0d3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s0x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_b0s0x))
theorem alg_b0s0d3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s0d3) = [false, false, false, false, false, false, false, false] := by decide

def alg_b0s0l3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s0y (ObeliskDictionary.turnProfile modelD alg_b0s0d3 alg_b0s0y))
theorem alg_b0s0l3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s0l3) = [false, false, false, false, false, false, false, false] := by decide

def alg_b0s0d4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s0x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) alg_b0s0x))
theorem alg_b0s0d4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s0d4) = [false, false, false, false, false, false, false, false] := by decide

def alg_b0s0l4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s0y (ObeliskDictionary.turnProfile modelD alg_b0s0d4 alg_b0s0y))
theorem alg_b0s0l4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s0l4) = [false, false, false, false, false, false, false, false] := by decide

def alg_b0s0d5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s0x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_b0s0x))
theorem alg_b0s0d5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s0d5) = [false, true, false, false, true, false, false, true] := by decide

def alg_b0s0l5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s0y (ObeliskDictionary.turnProfile modelD alg_b0s0d5 alg_b0s0y))
theorem alg_b0s0l5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s0l5) = [false, true, false, false, true, false, false, true] := by decide

def alg_b0s0d6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s0x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_b0s0x))
theorem alg_b0s0d6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s0d6) = [false, false, true, false, true, false, false, true] := by decide

def alg_b0s0l6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s0y (ObeliskDictionary.turnProfile modelD alg_b0s0d6 alg_b0s0y))
theorem alg_b0s0l6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s0l6) = [false, false, true, false, true, false, false, true] := by decide

def alg_b0s0d7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s0x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) alg_b0s0x))
theorem alg_b0s0d7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s0d7) = [false, false, false, true, false, true, true, false] := by decide

def alg_b0s0l7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s0y (ObeliskDictionary.turnProfile modelD alg_b0s0d7 alg_b0s0y))
theorem alg_b0s0l7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s0l7) = [false, false, false, false, false, false, false, false] := by decide

def alg_b0s0d : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_b0s0d0 alg_b0s0d1) (ObeliskDictionary.otherProfile alg_b0s0d2 alg_b0s0d3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_b0s0d4 alg_b0s0d5) (ObeliskDictionary.otherProfile alg_b0s0d6 alg_b0s0d7)))
theorem alg_b0s0d_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s0d) = [true, true, true, false, false, true, false, false] := by decide

def alg_b0s0l : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_b0s0l0 alg_b0s0l1) (ObeliskDictionary.otherProfile alg_b0s0l2 alg_b0s0l3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_b0s0l4 alg_b0s0l5) (ObeliskDictionary.otherProfile alg_b0s0l6 alg_b0s0l7)))
theorem alg_b0s0l_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s0l) = [true, true, true, true, false, false, true, false] := by decide

def alg_b0s1x : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_b0s0l))
theorem alg_b0s1x_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s1x) = [true, true, true, true, true, true, false, false] := by decide

def alg_b0s1y : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_b0s0l))
theorem alg_b0s1y_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s1y) = [true, false, false, true, false, false, true, false] := by decide

def alg_b0s1d0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s1x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) alg_b0s1x))
theorem alg_b0s1d0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s1d0) = [false, true, true, false, true, false, false, false] := by decide

def alg_b0s1l0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s1y (ObeliskDictionary.turnProfile modelD alg_b0s1d0 alg_b0s1y))
theorem alg_b0s1l0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s1l0) = [false, true, true, false, true, false, false, false] := by decide

def alg_b0s1d1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s1x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) alg_b0s1x))
theorem alg_b0s1d1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s1d1) = [true, false, false, true, false, true, false, false] := by decide

def alg_b0s1l1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s1y (ObeliskDictionary.turnProfile modelD alg_b0s1d1 alg_b0s1y))
theorem alg_b0s1l1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s1l1) = [false, false, false, false, false, false, false, false] := by decide

def alg_b0s1d2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s1x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) alg_b0s1x))
theorem alg_b0s1d2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s1d2) = [true, false, false, true, false, false, true, false] := by decide

def alg_b0s1l2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s1y (ObeliskDictionary.turnProfile modelD alg_b0s1d2 alg_b0s1y))
theorem alg_b0s1l2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s1l2) = [false, false, false, false, false, false, false, false] := by decide

def alg_b0s1d3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s1x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_b0s1x))
theorem alg_b0s1d3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s1d3) = [false, true, true, false, false, false, false, true] := by decide

def alg_b0s1l3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s1y (ObeliskDictionary.turnProfile modelD alg_b0s1d3 alg_b0s1y))
theorem alg_b0s1l3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s1l3) = [false, true, true, false, false, false, false, true] := by decide

def alg_b0s1d4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s1x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) alg_b0s1x))
theorem alg_b0s1d4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s1d4) = [true, false, false, false, false, true, true, false] := by decide

def alg_b0s1l4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s1y (ObeliskDictionary.turnProfile modelD alg_b0s1d4 alg_b0s1y))
theorem alg_b0s1l4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s1l4) = [false, false, false, false, false, false, false, false] := by decide

def alg_b0s1d5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s1x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_b0s1x))
theorem alg_b0s1d5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s1d5) = [false, true, false, false, true, false, false, true] := by decide

def alg_b0s1l5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s1y (ObeliskDictionary.turnProfile modelD alg_b0s1d5 alg_b0s1y))
theorem alg_b0s1l5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s1l5) = [false, false, false, false, false, false, false, false] := by decide

def alg_b0s1d6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s1x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_b0s1x))
theorem alg_b0s1d6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s1d6) = [false, false, false, false, false, false, false, false] := by decide

def alg_b0s1l6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s1y (ObeliskDictionary.turnProfile modelD alg_b0s1d6 alg_b0s1y))
theorem alg_b0s1l6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s1l6) = [false, false, false, false, false, false, false, false] := by decide

def alg_b0s1d7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s1x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) alg_b0s1x))
theorem alg_b0s1d7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s1d7) = [false, false, false, false, false, false, false, false] := by decide

def alg_b0s1l7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s1y (ObeliskDictionary.turnProfile modelD alg_b0s1d7 alg_b0s1y))
theorem alg_b0s1l7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s1l7) = [false, false, false, false, false, false, false, false] := by decide

def alg_b0s1d : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_b0s1d0 alg_b0s1d1) (ObeliskDictionary.otherProfile alg_b0s1d2 alg_b0s1d3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_b0s1d4 alg_b0s1d5) (ObeliskDictionary.otherProfile alg_b0s1d6 alg_b0s1d7)))
theorem alg_b0s1d_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s1d) = [true, true, false, false, false, false, false, false] := by decide

def alg_b0s1l : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_b0s1l0 alg_b0s1l1) (ObeliskDictionary.otherProfile alg_b0s1l2 alg_b0s1l3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_b0s1l4 alg_b0s1l5) (ObeliskDictionary.otherProfile alg_b0s1l6 alg_b0s1l7)))
theorem alg_b0s1l_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s1l) = [false, false, false, false, true, false, false, true] := by decide

def alg_b0s2x : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_b0s0l))
theorem alg_b0s2x_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s2x) = [true, true, true, true, true, true, false, false] := by decide

def alg_b0s2y : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile alg_b0s0l alg_b0s1l)))
theorem alg_b0s2y_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s2y) = [true, false, false, true, true, false, true, true] := by decide

def alg_b0s2d0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s2x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) alg_b0s2x))
theorem alg_b0s2d0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s2d0) = [false, true, true, false, true, false, false, false] := by decide

def alg_b0s2l0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s2y (ObeliskDictionary.turnProfile modelD alg_b0s2d0 alg_b0s2y))
theorem alg_b0s2l0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s2l0) = [false, true, true, false, true, false, false, false] := by decide

def alg_b0s2d1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s2x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) alg_b0s2x))
theorem alg_b0s2d1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s2d1) = [true, false, false, true, false, true, false, false] := by decide

def alg_b0s2l1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s2y (ObeliskDictionary.turnProfile modelD alg_b0s2d1 alg_b0s2y))
theorem alg_b0s2l1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s2l1) = [false, false, false, false, false, false, false, false] := by decide

def alg_b0s2d2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s2x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) alg_b0s2x))
theorem alg_b0s2d2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s2d2) = [true, false, false, true, false, false, true, false] := by decide

def alg_b0s2l2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s2y (ObeliskDictionary.turnProfile modelD alg_b0s2d2 alg_b0s2y))
theorem alg_b0s2l2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s2l2) = [false, false, false, false, false, false, false, false] := by decide

def alg_b0s2d3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s2x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_b0s2x))
theorem alg_b0s2d3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s2d3) = [false, true, true, false, false, false, false, true] := by decide

def alg_b0s2l3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s2y (ObeliskDictionary.turnProfile modelD alg_b0s2d3 alg_b0s2y))
theorem alg_b0s2l3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s2l3) = [false, true, true, false, false, false, false, true] := by decide

def alg_b0s2d4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s2x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) alg_b0s2x))
theorem alg_b0s2d4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s2d4) = [true, false, false, false, false, true, true, false] := by decide

def alg_b0s2l4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s2y (ObeliskDictionary.turnProfile modelD alg_b0s2d4 alg_b0s2y))
theorem alg_b0s2l4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s2l4) = [true, false, false, false, false, true, true, false] := by decide

def alg_b0s2d5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s2x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_b0s2x))
theorem alg_b0s2d5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s2d5) = [false, true, false, false, true, false, false, true] := by decide

def alg_b0s2l5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s2y (ObeliskDictionary.turnProfile modelD alg_b0s2d5 alg_b0s2y))
theorem alg_b0s2l5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s2l5) = [false, false, false, false, false, false, false, false] := by decide

def alg_b0s2d6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s2x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_b0s2x))
theorem alg_b0s2d6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s2d6) = [false, false, false, false, false, false, false, false] := by decide

def alg_b0s2l6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s2y (ObeliskDictionary.turnProfile modelD alg_b0s2d6 alg_b0s2y))
theorem alg_b0s2l6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s2l6) = [false, false, false, false, false, false, false, false] := by decide

def alg_b0s2d7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s2x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) alg_b0s2x))
theorem alg_b0s2d7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s2d7) = [false, false, false, false, false, false, false, false] := by decide

def alg_b0s2l7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s2y (ObeliskDictionary.turnProfile modelD alg_b0s2d7 alg_b0s2y))
theorem alg_b0s2l7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s2l7) = [false, false, false, false, false, false, false, false] := by decide

def alg_b0s2d : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_b0s2d0 alg_b0s2d1) (ObeliskDictionary.otherProfile alg_b0s2d2 alg_b0s2d3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_b0s2d4 alg_b0s2d5) (ObeliskDictionary.otherProfile alg_b0s2d6 alg_b0s2d7)))
theorem alg_b0s2d_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s2d) = [true, true, false, false, false, false, false, false] := by decide

def alg_b0s2l : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_b0s2l0 alg_b0s2l1) (ObeliskDictionary.otherProfile alg_b0s2l2 alg_b0s2l3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_b0s2l4 alg_b0s2l5) (ObeliskDictionary.otherProfile alg_b0s2l6 alg_b0s2l7)))
theorem alg_b0s2l_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s2l) = [true, false, false, false, true, true, true, true] := by decide

def alg_axis0x0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile alg_b0s2d alg_b0s2l))
theorem alg_axis0x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_axis0x0) = [false, true, true, false, true, false, false, false] := by decide

def alg_axis0x1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_b0s0l) (ObeliskDictionary.otherProfile alg_b0s2d alg_b0s2l))
theorem alg_axis0x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_axis0x1) = [true, false, false, true, false, true, false, false] := by decide

def alg_axis0x2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_b0s0l))
theorem alg_axis0x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_axis0x2) = [true, false, false, true, false, false, true, false] := by decide

def alg_axis0x3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))) alg_b0s2d) (ObeliskDictionary.otherProfile alg_b0s1l alg_b0s2l))
theorem alg_axis0x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_axis0x3) = [false, true, true, false, false, false, false, true] := by decide

def alg_axis0x4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s1l alg_b0s2l)
theorem alg_axis0x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_axis0x4) = [true, false, false, false, false, true, true, false] := by decide

def alg_axis0x5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))))
theorem alg_axis0x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_axis0x5) = [false, true, false, false, true, false, false, true] := by decide

def alg_axis0x7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b0s0d alg_b0s0l)
theorem alg_axis0x7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_axis0x7) = [false, false, false, true, false, true, true, false] := by decide

def alg_b1s0x : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))))
theorem alg_b1s0x_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s0x) = [false, false, true, false, false, true, true, true] := by decide

def alg_b1s0y : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))))
theorem alg_b1s0y_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s0y) = [false, true, true, false, true, true, true, false] := by decide

def alg_b1s0d0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b1s0x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_b1s0x))
theorem alg_b1s0d0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s0d0) = [false, true, true, false, false, true, true, true] := by decide

def alg_b1s0l0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b1s0y (ObeliskDictionary.turnProfile modelD alg_b1s0d0 alg_b1s0y))
theorem alg_b1s0l0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s0l0) = [false, false, false, false, false, false, false, false] := by decide

def alg_b1s0d1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b1s0x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_b1s0x))
theorem alg_b1s0d1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s0d1) = [true, false, false, true, true, false, true, true] := by decide

def alg_b1s0l1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b1s0y (ObeliskDictionary.turnProfile modelD alg_b1s0d1 alg_b1s0y))
theorem alg_b1s0l1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s0l1) = [true, false, false, true, true, false, true, true] := by decide

def alg_b1s0d2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b1s0x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_b1s0x))
theorem alg_b1s0d2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s0d2) = [false, false, false, false, false, false, false, false] := by decide

def alg_b1s0l2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b1s0y (ObeliskDictionary.turnProfile modelD alg_b1s0d2 alg_b1s0y))
theorem alg_b1s0l2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s0l2) = [false, false, false, false, false, false, false, false] := by decide

def alg_b1s0d3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b1s0x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) alg_b1s0x))
theorem alg_b1s0d3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s0d3) = [false, true, true, false, true, true, true, false] := by decide

def alg_b1s0l3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b1s0y (ObeliskDictionary.turnProfile modelD alg_b1s0d3 alg_b1s0y))
theorem alg_b1s0l3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s0l3) = [false, false, false, false, false, false, false, false] := by decide

def alg_b1s0d4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b1s0x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) alg_b1s0x))
theorem alg_b1s0d4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s0d4) = [false, false, false, false, false, false, false, false] := by decide

def alg_b1s0l4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b1s0y (ObeliskDictionary.turnProfile modelD alg_b1s0d4 alg_b1s0y))
theorem alg_b1s0l4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s0l4) = [false, false, false, false, false, false, false, false] := by decide

def alg_b1s0d5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b1s0x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_b1s0x))
theorem alg_b1s0d5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s0d5) = [false, true, false, false, true, false, false, true] := by decide

def alg_b1s0l5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b1s0y (ObeliskDictionary.turnProfile modelD alg_b1s0d5 alg_b1s0y))
theorem alg_b1s0l5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s0l5) = [false, true, false, false, true, false, false, true] := by decide

def alg_b1s0d6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b1s0x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_b1s0x))
theorem alg_b1s0d6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s0d6) = [false, false, true, false, true, false, false, true] := by decide

def alg_b1s0l6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b1s0y (ObeliskDictionary.turnProfile modelD alg_b1s0d6 alg_b1s0y))
theorem alg_b1s0l6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s0l6) = [false, false, true, false, true, false, false, true] := by decide

def alg_b1s0d7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b1s0x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) alg_b1s0x))
theorem alg_b1s0d7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s0d7) = [false, false, false, true, false, true, true, false] := by decide

def alg_b1s0l7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b1s0y (ObeliskDictionary.turnProfile modelD alg_b1s0d7 alg_b1s0y))
theorem alg_b1s0l7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s0l7) = [false, false, false, false, false, false, false, false] := by decide

def alg_b1s0d : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_b1s0d0 alg_b1s0d1) (ObeliskDictionary.otherProfile alg_b1s0d2 alg_b1s0d3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_b1s0d4 alg_b1s0d5) (ObeliskDictionary.otherProfile alg_b1s0d6 alg_b1s0d7)))
theorem alg_b1s0d_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s0d) = [true, true, true, false, false, true, false, false] := by decide

def alg_b1s0l : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_b1s0l0 alg_b1s0l1) (ObeliskDictionary.otherProfile alg_b1s0l2 alg_b1s0l3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_b1s0l4 alg_b1s0l5) (ObeliskDictionary.otherProfile alg_b1s0l6 alg_b1s0l7)))
theorem alg_b1s0l_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s0l) = [true, true, true, true, true, false, true, true] := by decide

def alg_b1s1x : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))))
theorem alg_b1s1x_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s1x) = [false, true, true, false, true, true, true, false] := by decide

def alg_b1s1y : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_b1s0l))
theorem alg_b1s1y_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s1y) = [true, true, true, true, false, true, false, true] := by decide

def alg_b1s1d0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b1s1x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_b1s1x))
theorem alg_b1s1d0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s1d0) = [false, false, false, false, false, false, false, false] := by decide

def alg_b1s1l0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b1s1y (ObeliskDictionary.turnProfile modelD alg_b1s1d0 alg_b1s1y))
theorem alg_b1s1l0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s1l0) = [false, false, false, false, false, false, false, false] := by decide

def alg_b1s1d1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b1s1x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_b1s1x))
theorem alg_b1s1d1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s1d1) = [true, false, false, true, true, false, true, true] := by decide

def alg_b1s1l1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b1s1y (ObeliskDictionary.turnProfile modelD alg_b1s1d1 alg_b1s1y))
theorem alg_b1s1l1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s1l1) = [true, false, false, true, true, false, true, true] := by decide

def alg_b1s1d2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b1s1x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))) alg_b1s1x))
theorem alg_b1s1d2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s1d2) = [true, false, false, true, true, true, false, true] := by decide

def alg_b1s1l2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b1s1y (ObeliskDictionary.turnProfile modelD alg_b1s1d2 alg_b1s1y))
theorem alg_b1s1l2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s1l2) = [true, false, false, true, true, true, false, true] := by decide

def alg_b1s1d3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b1s1x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) alg_b1s1x))
theorem alg_b1s1d3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s1d3) = [false, false, false, false, false, false, false, false] := by decide

def alg_b1s1l3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b1s1y (ObeliskDictionary.turnProfile modelD alg_b1s1d3 alg_b1s1y))
theorem alg_b1s1l3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s1l3) = [false, false, false, false, false, false, false, false] := by decide

def alg_b1s1d4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b1s1x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) alg_b1s1x))
theorem alg_b1s1d4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s1d4) = [true, false, false, false, false, true, true, false] := by decide

def alg_b1s1l4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b1s1y (ObeliskDictionary.turnProfile modelD alg_b1s1d4 alg_b1s1y))
theorem alg_b1s1l4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s1l4) = [false, false, false, false, false, false, false, false] := by decide

def alg_b1s1d5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b1s1x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_b1s1x))
theorem alg_b1s1d5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s1d5) = [false, true, false, false, true, false, false, true] := by decide

def alg_b1s1l5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b1s1y (ObeliskDictionary.turnProfile modelD alg_b1s1d5 alg_b1s1y))
theorem alg_b1s1l5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s1l5) = [false, true, false, false, true, false, false, true] := by decide

def alg_b1s1d6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b1s1x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) alg_b1s1x))
theorem alg_b1s1d6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s1d6) = [false, false, true, false, true, false, false, true] := by decide

def alg_b1s1l6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b1s1y (ObeliskDictionary.turnProfile modelD alg_b1s1d6 alg_b1s1y))
theorem alg_b1s1l6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s1l6) = [false, false, false, false, false, false, false, false] := by decide

def alg_b1s1d7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b1s1x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) alg_b1s1x))
theorem alg_b1s1d7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s1d7) = [false, false, false, false, false, false, false, false] := by decide

def alg_b1s1l7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_b1s1y (ObeliskDictionary.turnProfile modelD alg_b1s1d7 alg_b1s1y))
theorem alg_b1s1l7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s1l7) = [false, false, false, false, false, false, false, false] := by decide

def alg_b1s1d : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_b1s1d0 alg_b1s1d1) (ObeliskDictionary.otherProfile alg_b1s1d2 alg_b1s1d3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_b1s1d4 alg_b1s1d5) (ObeliskDictionary.otherProfile alg_b1s1d6 alg_b1s1d7)))
theorem alg_b1s1d_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s1d) = [true, true, true, false, false, false, false, false] := by decide

def alg_b1s1l : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_b1s1l0 alg_b1s1l1) (ObeliskDictionary.otherProfile alg_b1s1l2 alg_b1s1l3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_b1s1l4 alg_b1s1l5) (ObeliskDictionary.otherProfile alg_b1s1l6 alg_b1s1l7)))
theorem alg_b1s1l_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s1l) = [false, true, false, false, true, true, true, true] := by decide

def alg_axis1x0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))) alg_b1s1l)
theorem alg_axis1x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_axis1x0) = [false, true, true, false, true, false, false, false] := by decide

def alg_axis1x1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) alg_b1s1l))
theorem alg_axis1x1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_axis1x1) = [true, false, false, true, false, true, false, false] := by decide

def alg_axis1x2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))))
theorem alg_axis1x2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_axis1x2) = [true, false, false, true, false, false, true, false] := by decide

def alg_axis1x3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile alg_b1s0l alg_b1s1l))
theorem alg_axis1x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_axis1x3) = [false, true, true, false, false, false, false, true] := by decide

def alg_axis1x4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile alg_b1s1d alg_b1s1l))
theorem alg_axis1x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_axis1x4) = [true, false, false, false, false, true, true, false] := by decide

def alg_axis1x5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))))
theorem alg_axis1x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_axis1x5) = [false, true, false, false, true, false, false, true] := by decide

def alg_axis1x7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) alg_b1s0d))
theorem alg_axis1x7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_axis1x7) = [false, false, false, true, false, true, true, false] := by decide

def alg_wall : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))) (ObeliskDictionary.otherProfile alg_b1s0d alg_b1s0l))
theorem alg_wall_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_wall) = [false, true, true, true, false, false, false, true] := by decide

def alg_mark : Fin 8 → Bool := alg_b0s0d
theorem alg_mark_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_mark) = [true, true, true, false, false, true, false, false] := by decide

def alg_nextmark : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_mark)
theorem alg_nextmark_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_nextmark) = [true, false, true, false, true, true, false, true] := by decide

def alg_third : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_mark (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))))
theorem alg_third_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_third) = [true, false, false, false, true, false, true, false] := by decide

def alg_fourth : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_third (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)))
theorem alg_fourth_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_fourth) = [true, false, true, false, false, false, true, true] := by decide

def alg_g0 : Fin 8 → Bool := alg_mark
theorem alg_g0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_g0) = [true, true, true, false, false, true, false, false] := by decide

def alg_g1 : Fin 8 → Bool := alg_nextmark
theorem alg_g1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_g1) = [true, false, true, false, true, true, false, true] := by decide

def alg_g2 : Fin 8 → Bool := alg_third
theorem alg_g2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_g2) = [true, false, false, false, true, false, true, false] := by decide

def alg_g3 : Fin 8 → Bool := alg_fourth
theorem alg_g3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_g3) = [true, false, true, false, false, false, true, true] := by decide

def alg_g4 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_g0 alg_g1)
theorem alg_g4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_g4) = [false, true, false, false, true, false, false, true] := by decide

def alg_g5 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_g0 alg_g2)
theorem alg_g5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_g5) = [false, true, true, false, true, true, true, false] := by decide

def alg_g6 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_g0 alg_g3)
theorem alg_g6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_g6) = [false, true, false, false, false, true, true, true] := by decide

def alg_g7 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_g1 alg_g2)
theorem alg_g7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_g7) = [false, false, true, false, false, true, true, true] := by decide

def alg_g8 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_g1 alg_g3)
theorem alg_g8_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_g8) = [false, false, false, false, true, true, true, false] := by decide

def alg_g9 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_g2 alg_g3)
theorem alg_g9_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_g9) = [false, false, true, false, true, false, false, true] := by decide

def alg_walk0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_g7 (ObeliskDictionary.turnProfile modelD alg_g0 (ObeliskDictionary.turnProfile modelD alg_g7 (ObeliskDictionary.turnProfile modelD alg_g0 alg_g1)))) alg_g1)
theorem alg_walk0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_walk0) = [false, false, false, false, false, false, false, false] := by decide

def alg_walk1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_g8 (ObeliskDictionary.turnProfile modelD alg_g0 (ObeliskDictionary.turnProfile modelD alg_g8 (ObeliskDictionary.turnProfile modelD alg_g0 alg_g1)))) alg_g1)
theorem alg_walk1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_walk1) = [false, false, false, false, false, false, false, false] := by decide

def alg_walk2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_g9 (ObeliskDictionary.turnProfile modelD alg_g0 (ObeliskDictionary.turnProfile modelD alg_g9 (ObeliskDictionary.turnProfile modelD alg_g0 alg_g2)))) alg_g2)
theorem alg_walk2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_walk2) = [false, false, false, false, false, false, false, false] := by decide

def alg_walk3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_g5 (ObeliskDictionary.turnProfile modelD alg_g1 (ObeliskDictionary.turnProfile modelD alg_g5 (ObeliskDictionary.turnProfile modelD alg_g1 alg_g0)))) alg_g0)
theorem alg_walk3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_walk3) = [false, false, false, false, false, false, false, false] := by decide

def alg_walk4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_g6 (ObeliskDictionary.turnProfile modelD alg_g1 (ObeliskDictionary.turnProfile modelD alg_g6 (ObeliskDictionary.turnProfile modelD alg_g1 alg_g0)))) alg_g0)
theorem alg_walk4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_walk4) = [false, false, false, false, false, false, false, false] := by decide

def alg_walk5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_g9 (ObeliskDictionary.turnProfile modelD alg_g1 (ObeliskDictionary.turnProfile modelD alg_g9 (ObeliskDictionary.turnProfile modelD alg_g1 alg_g2)))) alg_g2)
theorem alg_walk5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_walk5) = [false, false, false, false, false, false, false, false] := by decide

def alg_walk6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_g4 (ObeliskDictionary.turnProfile modelD alg_g2 (ObeliskDictionary.turnProfile modelD alg_g4 (ObeliskDictionary.turnProfile modelD alg_g2 alg_g0)))) alg_g0)
theorem alg_walk6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_walk6) = [false, false, false, false, false, false, false, false] := by decide

def alg_walk7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_g6 (ObeliskDictionary.turnProfile modelD alg_g2 (ObeliskDictionary.turnProfile modelD alg_g6 (ObeliskDictionary.turnProfile modelD alg_g2 alg_g0)))) alg_g0)
theorem alg_walk7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_walk7) = [false, false, false, false, false, false, false, false] := by decide

def alg_walk8 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_g8 (ObeliskDictionary.turnProfile modelD alg_g2 (ObeliskDictionary.turnProfile modelD alg_g8 (ObeliskDictionary.turnProfile modelD alg_g2 alg_g1)))) alg_g1)
theorem alg_walk8_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_walk8) = [false, false, false, false, false, false, false, false] := by decide

def alg_walk9 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_g4 (ObeliskDictionary.turnProfile modelD alg_g3 (ObeliskDictionary.turnProfile modelD alg_g4 (ObeliskDictionary.turnProfile modelD alg_g3 alg_g0)))) alg_g0)
theorem alg_walk9_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_walk9) = [false, false, false, false, false, false, false, false] := by decide

def alg_walk10 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_g5 (ObeliskDictionary.turnProfile modelD alg_g3 (ObeliskDictionary.turnProfile modelD alg_g5 (ObeliskDictionary.turnProfile modelD alg_g3 alg_g0)))) alg_g0)
theorem alg_walk10_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_walk10) = [false, false, false, false, false, false, false, false] := by decide

def alg_walk11 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_g7 (ObeliskDictionary.turnProfile modelD alg_g3 (ObeliskDictionary.turnProfile modelD alg_g7 (ObeliskDictionary.turnProfile modelD alg_g3 alg_g1)))) alg_g1)
theorem alg_walk11_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_walk11) = [false, false, false, false, false, false, false, false] := by decide

def alg_walk12 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_g9 (ObeliskDictionary.turnProfile modelD alg_g4 (ObeliskDictionary.turnProfile modelD alg_g9 (ObeliskDictionary.turnProfile modelD alg_g4 alg_g5)))) alg_g5)
theorem alg_walk12_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_walk12) = [false, false, false, false, false, false, false, false] := by decide

def alg_walk13 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_g8 (ObeliskDictionary.turnProfile modelD alg_g5 (ObeliskDictionary.turnProfile modelD alg_g8 (ObeliskDictionary.turnProfile modelD alg_g5 alg_g4)))) alg_g4)
theorem alg_walk13_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_walk13) = [false, false, false, false, false, false, false, false] := by decide

def alg_walk14 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_g7 (ObeliskDictionary.turnProfile modelD alg_g6 (ObeliskDictionary.turnProfile modelD alg_g7 (ObeliskDictionary.turnProfile modelD alg_g6 alg_g4)))) alg_g4)
theorem alg_walk14_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_walk14) = [false, false, false, false, false, false, false, false] := by decide

def case_tt : List (Fin 8 → Bool) := [alg_b0s0d, alg_b1s0d]

def case_kk : List (Fin 8 → Bool) := [alg_b0s0l, alg_b1s0l]

def case_diff : List (Fin 8 → Bool) := [(ObeliskDictionary.otherProfile alg_b0s0d (ObeliskDictionary.turnProfile modelD alg_b0s0l alg_b0s0d)), (ObeliskDictionary.otherProfile alg_b1s0d (ObeliskDictionary.turnProfile modelD alg_b1s0l alg_b1s0d))]

def case_res0 : List (Fin 8 → Bool) := [(ObeliskDictionary.otherProfile alg_axis0x0 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8))), (ObeliskDictionary.otherProfile alg_axis1x0 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))]

def case_res1 : List (Fin 8 → Bool) := [(ObeliskDictionary.otherProfile alg_axis0x1 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))), (ObeliskDictionary.otherProfile alg_axis1x1 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))]

def case_res2 : List (Fin 8 → Bool) := [(ObeliskDictionary.otherProfile alg_axis0x2 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))), (ObeliskDictionary.otherProfile alg_axis1x2 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))]

def case_res3 : List (Fin 8 → Bool) := [(ObeliskDictionary.otherProfile alg_axis0x3 (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8))), (ObeliskDictionary.otherProfile alg_axis1x3 (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))]

def case_res4 : List (Fin 8 → Bool) := [(ObeliskDictionary.otherProfile alg_axis0x4 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8))), (ObeliskDictionary.otherProfile alg_axis1x4 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)))]

def case_res5 : List (Fin 8 → Bool) := [(ObeliskDictionary.otherProfile alg_axis0x5 (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))), (ObeliskDictionary.otherProfile alg_axis1x5 (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))]

def case_res7 : List (Fin 8 → Bool) := [(ObeliskDictionary.otherProfile alg_axis0x7 (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8))), (ObeliskDictionary.otherProfile alg_axis1x7 (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))]

def case_candidate : List (Fin 8 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))), (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))), (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8))]

def case_held : List (Fin 8 → Bool) := [alg_b0s0d, alg_b0s0d, alg_b1s0d, alg_b1s0d]

def case_secondheld : List (Fin 8 → Bool) := [alg_b0s0l, alg_b0s0l, alg_b1s0l, alg_b1s0l]

def case_basegrade : List (Fin 8 → Bool) := [alg_g1, alg_g1, alg_g1, alg_g1, alg_g1, alg_g1, alg_g1, alg_g1, alg_g2, alg_g2, alg_g2, alg_g2, alg_g0, alg_g0, alg_g0, alg_g0, alg_g0, alg_g0, alg_g0, alg_g0, alg_g2, alg_g2, alg_g2, alg_g2, alg_g0, alg_g0, alg_g0, alg_g0, alg_g0, alg_g0, alg_g0, alg_g0, alg_g1, alg_g1, alg_g1, alg_g1, alg_g0, alg_g0, alg_g0, alg_g0, alg_g0, alg_g0, alg_g0, alg_g0, alg_g1, alg_g1, alg_g1, alg_g1, alg_g5, alg_g5, alg_g5, alg_g5, alg_g4, alg_g4, alg_g4, alg_g4, alg_g4, alg_g4, alg_g4, alg_g4]

def case_act0 : List (Fin 8 → Bool) := [alg_g0, alg_g0, alg_g0, alg_g0, alg_g0, alg_g0, alg_g0, alg_g0, alg_g0, alg_g0, alg_g0, alg_g0, alg_g1, alg_g1, alg_g1, alg_g1, alg_g1, alg_g1, alg_g1, alg_g1, alg_g1, alg_g1, alg_g1, alg_g1, alg_g2, alg_g2, alg_g2, alg_g2, alg_g2, alg_g2, alg_g2, alg_g2, alg_g2, alg_g2, alg_g2, alg_g2, alg_g3, alg_g3, alg_g3, alg_g3, alg_g3, alg_g3, alg_g3, alg_g3, alg_g3, alg_g3, alg_g3, alg_g3, alg_g4, alg_g4, alg_g4, alg_g4, alg_g5, alg_g5, alg_g5, alg_g5, alg_g6, alg_g6, alg_g6, alg_g6]

def case_act1 : List (Fin 8 → Bool) := [alg_g7, alg_g7, alg_g7, alg_g7, alg_g8, alg_g8, alg_g8, alg_g8, alg_g9, alg_g9, alg_g9, alg_g9, alg_g5, alg_g5, alg_g5, alg_g5, alg_g6, alg_g6, alg_g6, alg_g6, alg_g9, alg_g9, alg_g9, alg_g9, alg_g4, alg_g4, alg_g4, alg_g4, alg_g6, alg_g6, alg_g6, alg_g6, alg_g8, alg_g8, alg_g8, alg_g8, alg_g4, alg_g4, alg_g4, alg_g4, alg_g5, alg_g5, alg_g5, alg_g5, alg_g7, alg_g7, alg_g7, alg_g7, alg_g9, alg_g9, alg_g9, alg_g9, alg_g8, alg_g8, alg_g8, alg_g8, alg_g7, alg_g7, alg_g7, alg_g7]

def case_act2 : List (Fin 8 → Bool) := [alg_g0, alg_g0, alg_g0, alg_g0, alg_g0, alg_g0, alg_g0, alg_g0, alg_g0, alg_g0, alg_g0, alg_g0, alg_g1, alg_g1, alg_g1, alg_g1, alg_g1, alg_g1, alg_g1, alg_g1, alg_g1, alg_g1, alg_g1, alg_g1, alg_g2, alg_g2, alg_g2, alg_g2, alg_g2, alg_g2, alg_g2, alg_g2, alg_g2, alg_g2, alg_g2, alg_g2, alg_g3, alg_g3, alg_g3, alg_g3, alg_g3, alg_g3, alg_g3, alg_g3, alg_g3, alg_g3, alg_g3, alg_g3, alg_g4, alg_g4, alg_g4, alg_g4, alg_g5, alg_g5, alg_g5, alg_g5, alg_g6, alg_g6, alg_g6, alg_g6]

def case_act3 : List (Fin 8 → Bool) := [alg_g7, alg_g7, alg_g7, alg_g7, alg_g8, alg_g8, alg_g8, alg_g8, alg_g9, alg_g9, alg_g9, alg_g9, alg_g5, alg_g5, alg_g5, alg_g5, alg_g6, alg_g6, alg_g6, alg_g6, alg_g9, alg_g9, alg_g9, alg_g9, alg_g4, alg_g4, alg_g4, alg_g4, alg_g6, alg_g6, alg_g6, alg_g6, alg_g8, alg_g8, alg_g8, alg_g8, alg_g4, alg_g4, alg_g4, alg_g4, alg_g5, alg_g5, alg_g5, alg_g5, alg_g7, alg_g7, alg_g7, alg_g7, alg_g9, alg_g9, alg_g9, alg_g9, alg_g8, alg_g8, alg_g8, alg_g8, alg_g7, alg_g7, alg_g7, alg_g7]

def case_residual : List (Fin 8 → Bool) := [alg_walk0, alg_walk0, alg_walk0, alg_walk0, alg_walk1, alg_walk1, alg_walk1, alg_walk1, alg_walk2, alg_walk2, alg_walk2, alg_walk2, alg_walk3, alg_walk3, alg_walk3, alg_walk3, alg_walk4, alg_walk4, alg_walk4, alg_walk4, alg_walk5, alg_walk5, alg_walk5, alg_walk5, alg_walk6, alg_walk6, alg_walk6, alg_walk6, alg_walk7, alg_walk7, alg_walk7, alg_walk7, alg_walk8, alg_walk8, alg_walk8, alg_walk8, alg_walk9, alg_walk9, alg_walk9, alg_walk9, alg_walk10, alg_walk10, alg_walk10, alg_walk10, alg_walk11, alg_walk11, alg_walk11, alg_walk11, alg_walk12, alg_walk12, alg_walk12, alg_walk12, alg_walk13, alg_walk13, alg_walk13, alg_walk13, alg_walk14, alg_walk14, alg_walk14, alg_walk14]

def read_vote : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) case_diff)

def read_breaker : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_wall case_candidate)

def read_ha0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) case_held)

def read_hb0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) case_secondheld)

def read_ha1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) case_held)

def read_hb1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) case_secondheld)

def read_ha2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) case_held)

def read_hb2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) case_secondheld)

def read_ha3 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) case_held)

def read_hb3 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) case_secondheld)

def read_ha4 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) case_held)

def read_hb4 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) case_secondheld)

def read_ha5 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) case_held)

def read_hb5 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) case_secondheld)

def read_ha6 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) case_held)

def read_hb6 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) case_secondheld)

def read_ha7 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) case_held)

def read_hb7 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)) case_secondheld)

def fw_0_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_0 (i : Fin 60) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_0 (i : Fin 60) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := [1, 1]
def fw_1 (i : Fin 2) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [true, true]
def fq_1 (i : Fin 2) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_2_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_2 (i : Fin 12) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false]
def fq_2 (i : Fin 12) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_3 (i : Fin 60) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_3 (i : Fin 60) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_4_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_4 (i : Fin 60) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_4 (i : Fin 60) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.free 0 4) := by decide

def dreads_mat_5 : List (List Bool) := [[true, false, false, true, false], [true, false, false, true, false], [true, false, true, true, true], [true, false, true, true, true], [true, true, false, true, false], [true, true, false, true, false], [true, true, true, true, true], [true, true, true, true, true], [true, true, false, true, false], [true, true, false, true, false], [true, true, true, true, true], [true, true, true, true, true], [true, true, false, true, false], [true, true, false, true, false], [true, true, true, true, true], [true, true, true, true, true], [true, true, false, true, false], [true, true, false, true, false], [true, true, true, true, true], [true, true, true, true, true], [true, true, false, true, false], [true, true, false, true, false], [true, true, true, true, true], [true, true, true, true, true], [true, true, false, true, false], [true, true, false, true, false], [true, true, true, true, true], [true, true, true, true, true], [true, true, false, true, false], [true, true, false, true, false], [true, true, true, true, true], [true, true, true, true, true], [true, true, false, true, false], [true, true, false, true, false], [true, true, true, true, true], [true, true, true, true, true], [true, true, false, true, false], [true, true, false, true, false], [true, true, true, true, true], [true, true, true, true, true], [true, true, false, true, false], [true, true, false, true, false], [true, true, true, true, true], [true, true, true, true, true], [true, true, false, true, false], [true, true, false, true, false], [true, true, true, true, true], [true, true, true, true, true], [true, true, false, true, false], [true, true, false, true, false], [true, true, true, true, true], [true, true, true, true, true], [true, true, false, true, false], [true, true, false, true, false], [true, true, true, true, true], [true, true, true, true, true], [true, true, false, true, false], [true, true, false, true, false], [true, true, true, true, true], [true, true, true, true, true]]
def dreads_5 (x : Fin 60) (r : Fin 5) : Bool := (dreads_mat_5.getD x.1 []).getD r.1 false
def dtgt_5_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def dtgt_5 (i : Fin 60) : Bool := dtgt_5_list.getD i.1 false
theorem j_5_derive_refuted : (∀ r : Fin 5, dreads_5 ⟨0, by decide⟩ r = dreads_5 ⟨1, by decide⟩ r) ∧ dtgt_5 ⟨0, by decide⟩ ≠ dtgt_5 ⟨1, by decide⟩ := by decide

def dreads_mat_6 : List (List Bool) := [[true, false, false], [true, false, false], [true, true, true], [true, true, true], [true, false, false], [true, false, false], [true, true, true], [true, true, true], [true, false, false], [true, false, false], [true, true, true], [true, true, true], [true, false, false], [true, false, false], [true, true, true], [true, true, true], [true, false, false], [true, false, false], [true, true, true], [true, true, true], [true, false, false], [true, false, false], [true, true, true], [true, true, true], [true, false, false], [true, false, false], [true, true, true], [true, true, true], [true, false, false], [true, false, false], [true, true, true], [true, true, true], [true, false, false], [true, false, false], [true, true, true], [true, true, true], [true, false, false], [true, false, false], [true, true, true], [true, true, true], [true, false, false], [true, false, false], [true, true, true], [true, true, true], [true, false, false], [true, false, false], [true, true, true], [true, true, true], [true, false, false], [true, false, false], [true, true, true], [true, true, true], [true, false, false], [true, false, false], [true, true, true], [true, true, true], [true, false, false], [true, false, false], [true, true, true], [true, true, true]]
def dreads_6 (x : Fin 60) (r : Fin 3) : Bool := (dreads_mat_6.getD x.1 []).getD r.1 false
def dtgt_6_list : List Bool := [false, false, false, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def dtgt_6 (i : Fin 60) : Bool := dtgt_6_list.getD i.1 false
theorem j_6_derive_refuted : (∀ r : Fin 3, dreads_6 ⟨0, by decide⟩ r = dreads_6 ⟨4, by decide⟩ r) ∧ dtgt_6 ⟨0, by decide⟩ ≠ dtgt_6 ⟨4, by decide⟩ := by decide

def dreads_cols_7 : List (List Nat) := [read_ha0, read_ha1, read_ha2, read_ha3, read_ha4, read_ha5, read_ha6, read_ha7, read_hb0, read_hb1, read_hb2, read_hb3, read_hb4, read_hb5, read_hb6, read_hb7]
def dreads_7 (x : Fin 4) (r : Fin 16) : Bool := ((dreads_cols_7.getD r.1 []).getD x.1 0) != 0
def dtgt_7_list : List Bool := [true, false, true, false]
def dtgt_7 (i : Fin 4) : Bool := dtgt_7_list.getD i.1 false
theorem j_7_derive_refuted : (∀ r : Fin 16, dreads_7 ⟨0, by decide⟩ r = dreads_7 ⟨1, by decide⟩ r) ∧ dtgt_7 ⟨0, by decide⟩ ≠ dtgt_7 ⟨1, by decide⟩ := by decide

#print axioms modelD_valid
#print axioms alg_zero_verified
#print axioms alg_b0s0x_verified
#print axioms alg_b0s0y_verified
#print axioms alg_b0s0d0_verified
#print axioms alg_b0s0l0_verified
#print axioms alg_b0s0d1_verified
#print axioms alg_b0s0l1_verified
#print axioms alg_b0s0d2_verified
#print axioms alg_b0s0l2_verified
#print axioms alg_b0s0d3_verified
#print axioms alg_b0s0l3_verified
#print axioms alg_b0s0d4_verified
#print axioms alg_b0s0l4_verified
#print axioms alg_b0s0d5_verified
#print axioms alg_b0s0l5_verified
#print axioms alg_b0s0d6_verified
#print axioms alg_b0s0l6_verified
#print axioms alg_b0s0d7_verified
#print axioms alg_b0s0l7_verified
#print axioms alg_b0s0d_verified
#print axioms alg_b0s0l_verified
#print axioms alg_b0s1x_verified
#print axioms alg_b0s1y_verified
#print axioms alg_b0s1d0_verified
#print axioms alg_b0s1l0_verified
#print axioms alg_b0s1d1_verified
#print axioms alg_b0s1l1_verified
#print axioms alg_b0s1d2_verified
#print axioms alg_b0s1l2_verified
#print axioms alg_b0s1d3_verified
#print axioms alg_b0s1l3_verified
#print axioms alg_b0s1d4_verified
#print axioms alg_b0s1l4_verified
#print axioms alg_b0s1d5_verified
#print axioms alg_b0s1l5_verified
#print axioms alg_b0s1d6_verified
#print axioms alg_b0s1l6_verified
#print axioms alg_b0s1d7_verified
#print axioms alg_b0s1l7_verified
#print axioms alg_b0s1d_verified
#print axioms alg_b0s1l_verified
#print axioms alg_b0s2x_verified
#print axioms alg_b0s2y_verified
#print axioms alg_b0s2d0_verified
#print axioms alg_b0s2l0_verified
#print axioms alg_b0s2d1_verified
#print axioms alg_b0s2l1_verified
#print axioms alg_b0s2d2_verified
#print axioms alg_b0s2l2_verified
#print axioms alg_b0s2d3_verified
#print axioms alg_b0s2l3_verified
#print axioms alg_b0s2d4_verified
#print axioms alg_b0s2l4_verified
#print axioms alg_b0s2d5_verified
#print axioms alg_b0s2l5_verified
#print axioms alg_b0s2d6_verified
#print axioms alg_b0s2l6_verified
#print axioms alg_b0s2d7_verified
#print axioms alg_b0s2l7_verified
#print axioms alg_b0s2d_verified
#print axioms alg_b0s2l_verified
#print axioms alg_axis0x0_verified
#print axioms alg_axis0x1_verified
#print axioms alg_axis0x2_verified
#print axioms alg_axis0x3_verified
#print axioms alg_axis0x4_verified
#print axioms alg_axis0x5_verified
#print axioms alg_axis0x7_verified
#print axioms alg_b1s0x_verified
#print axioms alg_b1s0y_verified
#print axioms alg_b1s0d0_verified
#print axioms alg_b1s0l0_verified
#print axioms alg_b1s0d1_verified
#print axioms alg_b1s0l1_verified
#print axioms alg_b1s0d2_verified
#print axioms alg_b1s0l2_verified
#print axioms alg_b1s0d3_verified
#print axioms alg_b1s0l3_verified
#print axioms alg_b1s0d4_verified
#print axioms alg_b1s0l4_verified
#print axioms alg_b1s0d5_verified
#print axioms alg_b1s0l5_verified
#print axioms alg_b1s0d6_verified
#print axioms alg_b1s0l6_verified
#print axioms alg_b1s0d7_verified
#print axioms alg_b1s0l7_verified
#print axioms alg_b1s0d_verified
#print axioms alg_b1s0l_verified
#print axioms alg_b1s1x_verified
#print axioms alg_b1s1y_verified
#print axioms alg_b1s1d0_verified
#print axioms alg_b1s1l0_verified
#print axioms alg_b1s1d1_verified
#print axioms alg_b1s1l1_verified
#print axioms alg_b1s1d2_verified
#print axioms alg_b1s1l2_verified
#print axioms alg_b1s1d3_verified
#print axioms alg_b1s1l3_verified
#print axioms alg_b1s1d4_verified
#print axioms alg_b1s1l4_verified
#print axioms alg_b1s1d5_verified
#print axioms alg_b1s1l5_verified
#print axioms alg_b1s1d6_verified
#print axioms alg_b1s1l6_verified
#print axioms alg_b1s1d7_verified
#print axioms alg_b1s1l7_verified
#print axioms alg_b1s1d_verified
#print axioms alg_b1s1l_verified
#print axioms alg_axis1x0_verified
#print axioms alg_axis1x1_verified
#print axioms alg_axis1x2_verified
#print axioms alg_axis1x3_verified
#print axioms alg_axis1x4_verified
#print axioms alg_axis1x5_verified
#print axioms alg_axis1x7_verified
#print axioms alg_wall_verified
#print axioms alg_mark_verified
#print axioms alg_nextmark_verified
#print axioms alg_third_verified
#print axioms alg_fourth_verified
#print axioms alg_g0_verified
#print axioms alg_g1_verified
#print axioms alg_g2_verified
#print axioms alg_g3_verified
#print axioms alg_g4_verified
#print axioms alg_g5_verified
#print axioms alg_g6_verified
#print axioms alg_g7_verified
#print axioms alg_g8_verified
#print axioms alg_g9_verified
#print axioms alg_walk0_verified
#print axioms alg_walk1_verified
#print axioms alg_walk2_verified
#print axioms alg_walk3_verified
#print axioms alg_walk4_verified
#print axioms alg_walk5_verified
#print axioms alg_walk6_verified
#print axioms alg_walk7_verified
#print axioms alg_walk8_verified
#print axioms alg_walk9_verified
#print axioms alg_walk10_verified
#print axioms alg_walk11_verified
#print axioms alg_walk12_verified
#print axioms alg_walk13_verified
#print axioms alg_walk14_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_derive_refuted
#print axioms j_6_derive_refuted
#print axioms j_7_derive_refuted
end Cert_Atlas8
