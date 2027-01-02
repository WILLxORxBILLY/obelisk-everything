import ForceDictionary
set_option autoImplicit false
namespace Cert_Stripe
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

def alg_m0x4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_axis0x0 alg_axis0x1) (ObeliskDictionary.otherProfile alg_axis0x5 alg_axis0x7))
theorem alg_m0x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m0x4) = [true, false, true, false, false, false, true, true] := by decide

def alg_m0x5 : Fin 8 → Bool := alg_axis0x0
theorem alg_m0x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m0x5) = [false, true, true, false, true, false, false, false] := by decide

def alg_m0x6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_axis0x1 alg_axis0x2) (ObeliskDictionary.otherProfile alg_axis0x3 (ObeliskDictionary.otherProfile alg_axis0x4 alg_axis0x5)))
theorem alg_m0x6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m0x6) = [true, false, true, false, true, false, false, false] := by decide

def alg_m0x7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_axis0x4 (ObeliskDictionary.otherProfile alg_axis0x5 alg_axis0x7))
theorem alg_m0x7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m0x7) = [true, true, false, true, true, false, false, true] := by decide

def alg_m0x8 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_axis0x3 alg_axis0x4) (ObeliskDictionary.otherProfile alg_axis0x5 alg_axis0x7))
theorem alg_m0x8_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m0x8) = [true, false, true, true, true, false, false, false] := by decide

def alg_v0x3 : Fin 8 → Bool := alg_m0x4
theorem alg_v0x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v0x3) = [true, false, true, false, false, false, true, true] := by decide

def alg_v0x4 : Fin 8 → Bool := alg_m0x5
theorem alg_v0x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v0x4) = [false, true, true, false, true, false, false, false] := by decide

def alg_v0x5 : Fin 8 → Bool := alg_m0x6
theorem alg_v0x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v0x5) = [true, false, true, false, true, false, false, false] := by decide

def alg_v0x6 : Fin 8 → Bool := alg_m0x7
theorem alg_v0x6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v0x6) = [true, true, false, true, true, false, false, true] := by decide

def alg_v0x7 : Fin 8 → Bool := alg_m0x8
theorem alg_v0x7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v0x7) = [true, false, true, true, true, false, false, false] := by decide

def alg_v0x26 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_m0x4 alg_m0x5)
theorem alg_v0x26_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v0x26) = [true, true, false, false, true, false, true, true] := by decide

def alg_v0x27 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_m0x4 alg_m0x6)
theorem alg_v0x27_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v0x27) = [false, false, false, false, true, false, true, true] := by decide

def alg_v0x28 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_m0x4 alg_m0x7)
theorem alg_v0x28_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v0x28) = [false, true, true, true, true, false, true, false] := by decide

def alg_v0x29 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_m0x4 alg_m0x8)
theorem alg_v0x29_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v0x29) = [false, false, false, true, true, false, true, true] := by decide

def alg_v0x30 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_m0x5 alg_m0x6)
theorem alg_v0x30_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v0x30) = [true, true, false, false, false, false, false, false] := by decide

def alg_v0x31 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_m0x5 alg_m0x7)
theorem alg_v0x31_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v0x31) = [true, false, true, true, false, false, false, true] := by decide

def alg_v0x32 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_m0x5 alg_m0x8)
theorem alg_v0x32_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v0x32) = [true, true, false, true, false, false, false, false] := by decide

def alg_v0x33 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_m0x6 alg_m0x7)
theorem alg_v0x33_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v0x33) = [false, true, true, true, false, false, false, true] := by decide

def alg_v0x34 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_m0x6 alg_m0x8)
theorem alg_v0x34_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v0x34) = [false, false, false, true, false, false, false, false] := by decide

def alg_v0x35 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_m0x7 alg_m0x8)
theorem alg_v0x35_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v0x35) = [false, true, true, false, false, false, false, true] := by decide

def alg_m1x4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_axis1x0 alg_axis1x1) (ObeliskDictionary.otherProfile alg_axis1x5 alg_axis1x7))
theorem alg_m1x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m1x4) = [true, false, true, false, false, false, true, true] := by decide

def alg_m1x5 : Fin 8 → Bool := alg_axis1x0
theorem alg_m1x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m1x5) = [false, true, true, false, true, false, false, false] := by decide

def alg_m1x6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_axis1x1 alg_axis1x2) (ObeliskDictionary.otherProfile alg_axis1x3 (ObeliskDictionary.otherProfile alg_axis1x4 alg_axis1x5)))
theorem alg_m1x6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m1x6) = [true, false, true, false, true, false, false, false] := by decide

def alg_m1x7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_axis1x4 (ObeliskDictionary.otherProfile alg_axis1x5 alg_axis1x7))
theorem alg_m1x7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m1x7) = [true, true, false, true, true, false, false, true] := by decide

def alg_m1x8 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_axis1x3 alg_axis1x4) (ObeliskDictionary.otherProfile alg_axis1x5 alg_axis1x7))
theorem alg_m1x8_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m1x8) = [true, false, true, true, true, false, false, false] := by decide

def alg_v1x3 : Fin 8 → Bool := alg_m1x4
theorem alg_v1x3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v1x3) = [true, false, true, false, false, false, true, true] := by decide

def alg_v1x4 : Fin 8 → Bool := alg_m1x5
theorem alg_v1x4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v1x4) = [false, true, true, false, true, false, false, false] := by decide

def alg_v1x5 : Fin 8 → Bool := alg_m1x6
theorem alg_v1x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v1x5) = [true, false, true, false, true, false, false, false] := by decide

def alg_v1x6 : Fin 8 → Bool := alg_m1x7
theorem alg_v1x6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v1x6) = [true, true, false, true, true, false, false, true] := by decide

def alg_v1x7 : Fin 8 → Bool := alg_m1x8
theorem alg_v1x7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v1x7) = [true, false, true, true, true, false, false, false] := by decide

def alg_v1x26 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_m1x4 alg_m1x5)
theorem alg_v1x26_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v1x26) = [true, true, false, false, true, false, true, true] := by decide

def alg_v1x27 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_m1x4 alg_m1x6)
theorem alg_v1x27_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v1x27) = [false, false, false, false, true, false, true, true] := by decide

def alg_v1x28 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_m1x4 alg_m1x7)
theorem alg_v1x28_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v1x28) = [false, true, true, true, true, false, true, false] := by decide

def alg_v1x29 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_m1x4 alg_m1x8)
theorem alg_v1x29_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v1x29) = [false, false, false, true, true, false, true, true] := by decide

def alg_v1x30 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_m1x5 alg_m1x6)
theorem alg_v1x30_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v1x30) = [true, true, false, false, false, false, false, false] := by decide

def alg_v1x31 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_m1x5 alg_m1x7)
theorem alg_v1x31_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v1x31) = [true, false, true, true, false, false, false, true] := by decide

def alg_v1x32 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_m1x5 alg_m1x8)
theorem alg_v1x32_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v1x32) = [true, true, false, true, false, false, false, false] := by decide

def alg_v1x33 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_m1x6 alg_m1x7)
theorem alg_v1x33_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v1x33) = [false, true, true, true, false, false, false, true] := by decide

def alg_v1x34 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_m1x6 alg_m1x8)
theorem alg_v1x34_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v1x34) = [false, false, false, true, false, false, false, false] := by decide

def alg_v1x35 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_m1x7 alg_m1x8)
theorem alg_v1x35_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v1x35) = [false, true, true, false, false, false, false, true] := by decide

def fw_0_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_0 (i : Fin 72) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_0 (i : Fin 72) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_1 (i : Fin 36) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_1 (i : Fin 36) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_2_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_2 (i : Fin 21) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_2 (i : Fin 21) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_3_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_3 (i : Fin 21) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_3 (i : Fin 21) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_4 (i : Fin 254) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_4 (i : Fin 254) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_5 (i : Fin 254) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_5 (i : Fin 254) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def dreads_mat_6 : List (List Bool) := [[false, false, true], [true, false, true], [true, false, true], [true, true, false], [true, true, false], [false, true, false], [false, true, false], [false, false, false], [false, false, false], [true, false, false], [true, false, false], [true, true, false], [true, true, false], [false, true, false], [false, true, false], [false, false, false], [false, false, false], [true, false, false], [true, false, false], [true, true, false], [true, true, false], [false, true, false], [false, true, false], [false, false, false], [false, false, false], [true, false, false], [true, false, false], [true, true, false], [true, true, false], [false, true, false], [false, true, false], [false, false, false], [false, false, false], [true, false, false], [true, false, false], [true, true, false], [true, true, false], [false, true, false], [false, true, false], [false, false, false], [false, false, false], [true, false, false], [true, false, false], [true, true, false], [true, true, false], [false, true, false], [false, true, false], [false, false, false], [false, false, false], [true, false, false], [true, false, false], [true, true, false], [true, true, false], [false, true, false], [false, true, false], [false, false, false], [false, false, false], [true, false, false], [true, false, false], [true, true, false], [true, true, false], [false, true, false], [false, true, false], [false, false, false], [false, false, false], [true, false, false], [true, false, false], [true, true, false], [true, true, false], [false, true, false], [false, true, false], [false, false, false], [false, false, false], [true, false, false], [true, false, false], [true, true, false], [true, true, false], [false, true, false], [false, true, false], [false, false, false], [false, false, false], [true, false, false], [true, false, false], [true, true, false], [true, true, false], [false, true, false], [false, true, false], [false, false, false], [false, false, false], [true, false, false], [true, false, false], [true, true, false], [true, true, false], [false, true, false], [false, true, false], [false, false, false], [false, false, false], [true, false, false], [true, false, false], [true, true, false], [true, true, false], [false, true, false], [false, true, false], [false, false, false], [false, false, false], [true, false, false], [true, false, false], [true, true, false], [true, true, false], [false, true, false], [false, true, false], [false, false, false], [false, false, false], [true, false, false], [true, false, false], [true, true, false], [true, true, false], [false, true, false], [false, true, false], [false, false, false], [false, false, false], [true, false, false], [true, false, false], [true, true, false], [true, true, false], [false, true, false], [false, true, false], [false, false, false], [false, false, false], [true, false, false], [true, false, false], [true, true, false], [true, true, false], [false, true, false], [false, true, false], [false, false, false], [false, false, false], [true, false, false], [true, false, false], [true, true, false], [true, true, false], [false, true, false], [false, true, false], [false, false, false], [false, false, false], [true, false, false], [true, false, false], [true, true, false], [true, true, false], [false, true, false], [false, true, false], [false, false, false], [false, false, false], [true, false, false], [true, false, false], [true, true, false], [true, true, false], [false, true, false], [false, true, false], [false, false, false], [false, false, false], [true, false, false], [true, false, false], [true, true, false], [true, true, false], [false, true, false], [false, true, false], [false, false, false], [false, false, false], [true, false, false], [true, false, false], [true, true, false], [true, true, false], [false, true, false], [false, true, false], [false, false, false], [false, false, false], [true, false, false], [true, false, false], [true, true, false], [true, true, false], [false, true, false], [false, true, false], [false, false, false], [false, false, false], [true, false, false], [true, false, false], [true, true, false], [true, true, false], [false, true, false], [false, true, false], [false, false, false], [false, false, false], [true, false, false], [true, false, false], [true, true, false], [true, true, false], [false, true, false], [false, true, false], [false, false, false], [false, false, false], [true, false, false], [true, false, false], [true, true, false], [true, true, false], [false, true, false], [false, true, false], [false, false, false], [false, false, false], [true, false, false], [true, false, false], [true, true, false], [true, true, false], [false, true, false], [false, true, false], [false, false, false], [false, false, false], [true, false, false], [true, false, false], [true, true, false], [true, true, false], [false, true, false], [false, true, false], [false, false, false], [false, false, false], [true, false, false], [true, false, false], [true, true, false], [true, true, false], [false, true, false], [false, true, false], [false, false, false], [false, false, false], [true, false, false], [true, false, false], [true, true, false], [true, true, false], [false, true, false], [false, true, false], [false, false, false], [false, false, false], [true, false, false], [true, false, false], [true, true, false], [true, true, false], [false, true, false], [false, true, false], [false, false, false], [false, false, false], [true, false, false], [true, false, false], [false, true, true], [false, true, true], [true, true, true]]
def dreads_6 (x : Fin 254) (r : Fin 3) : Bool := (dreads_mat_6.getD x.1 []).getD r.1 false
def dtgt_6_list : List Bool := [false, false, false, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, false]
def dtgt_6 (i : Fin 254) : Bool := dtgt_6_list.getD i.1 false
def dform_6 : ObeliskDictionary.Formula 3 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3))) (ObeliskDictionary.Formula.bit false)))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3)))))) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3))) (ObeliskDictionary.Formula.bit false)))))))
theorem j_6_derive_proved : ∀ x : Fin 254, dform_6.eval (dreads_6 x) = dtgt_6 x := by decide

def dreads_mat_7 : List (List Bool) := [[false, false, false, false, false, false], [false, false, false, false, false, false], [false, false, false, false, false, false], [true, false, false, false, false, false], [true, false, false, false, false, false], [true, false, false, false, false, false], [true, false, false, false, false, false], [false, true, false, false, false, false], [false, true, false, false, false, false], [false, true, false, false, false, false], [false, true, false, false, false, false], [true, true, false, false, false, false], [true, true, false, false, false, false], [true, true, false, false, false, false], [true, true, false, false, false, false], [false, false, true, false, false, false], [false, false, true, false, false, false], [false, false, true, false, false, false], [false, false, true, false, false, false], [true, false, true, false, false, false], [true, false, true, false, false, false], [true, false, true, false, false, false], [true, false, true, false, false, false], [false, true, true, false, false, false], [false, true, true, false, false, false], [false, true, true, false, false, false], [false, true, true, false, false, false], [true, true, true, false, false, false], [true, true, true, false, false, false], [true, true, true, false, false, false], [true, true, true, false, false, false], [false, false, false, true, false, false], [false, false, false, true, false, false], [false, false, false, true, false, false], [false, false, false, true, false, false], [true, false, false, true, false, false], [true, false, false, true, false, false], [true, false, false, true, false, false], [true, false, false, true, false, false], [false, true, false, true, false, false], [false, true, false, true, false, false], [false, true, false, true, false, false], [false, true, false, true, false, false], [true, true, false, true, false, false], [true, true, false, true, false, false], [true, true, false, true, false, false], [true, true, false, true, false, false], [false, false, true, true, false, false], [false, false, true, true, false, false], [false, false, true, true, false, false], [false, false, true, true, false, false], [true, false, true, true, false, false], [true, false, true, true, false, false], [true, false, true, true, false, false], [true, false, true, true, false, false], [false, true, true, true, false, false], [false, true, true, true, false, false], [false, true, true, true, false, false], [false, true, true, true, false, false], [true, true, true, true, false, false], [true, true, true, true, false, false], [true, true, true, true, false, false], [true, true, true, true, false, false], [false, false, false, false, true, false], [false, false, false, false, true, false], [false, false, false, false, true, false], [false, false, false, false, true, false], [true, false, false, false, true, false], [true, false, false, false, true, false], [true, false, false, false, true, false], [true, false, false, false, true, false], [false, true, false, false, true, false], [false, true, false, false, true, false], [false, true, false, false, true, false], [false, true, false, false, true, false], [true, true, false, false, true, false], [true, true, false, false, true, false], [true, true, false, false, true, false], [true, true, false, false, true, false], [false, false, true, false, true, false], [false, false, true, false, true, false], [false, false, true, false, true, false], [false, false, true, false, true, false], [true, false, true, false, true, false], [true, false, true, false, true, false], [true, false, true, false, true, false], [true, false, true, false, true, false], [false, true, true, false, true, false], [false, true, true, false, true, false], [false, true, true, false, true, false], [false, true, true, false, true, false], [true, true, true, false, true, false], [true, true, true, false, true, false], [true, true, true, false, true, false], [true, true, true, false, true, false], [false, false, false, true, true, false], [false, false, false, true, true, false], [false, false, false, true, true, false], [false, false, false, true, true, false], [true, false, false, true, true, false], [true, false, false, true, true, false], [true, false, false, true, true, false], [true, false, false, true, true, false], [false, true, false, true, true, false], [false, true, false, true, true, false], [false, true, false, true, true, false], [false, true, false, true, true, false], [true, true, false, true, true, false], [true, true, false, true, true, false], [true, true, false, true, true, false], [true, true, false, true, true, false], [false, false, true, true, true, false], [false, false, true, true, true, false], [false, false, true, true, true, false], [false, false, true, true, true, false], [true, false, true, true, true, false], [true, false, true, true, true, false], [true, false, true, true, true, false], [true, false, true, true, true, false], [false, true, true, true, true, false], [false, true, true, true, true, false], [false, true, true, true, true, false], [false, true, true, true, true, false], [true, true, true, true, true, false], [true, true, true, true, true, false], [true, true, true, true, true, false], [true, true, true, true, true, false], [false, false, false, false, false, true], [false, false, false, false, false, true], [false, false, false, false, false, true], [false, false, false, false, false, true], [true, false, false, false, false, true], [true, false, false, false, false, true], [true, false, false, false, false, true], [true, false, false, false, false, true], [false, true, false, false, false, true], [false, true, false, false, false, true], [false, true, false, false, false, true], [false, true, false, false, false, true], [true, true, false, false, false, true], [true, true, false, false, false, true], [true, true, false, false, false, true], [true, true, false, false, false, true], [false, false, true, false, false, true], [false, false, true, false, false, true], [false, false, true, false, false, true], [false, false, true, false, false, true], [true, false, true, false, false, true], [true, false, true, false, false, true], [true, false, true, false, false, true], [true, false, true, false, false, true], [false, true, true, false, false, true], [false, true, true, false, false, true], [false, true, true, false, false, true], [false, true, true, false, false, true], [true, true, true, false, false, true], [true, true, true, false, false, true], [true, true, true, false, false, true], [true, true, true, false, false, true], [false, false, false, true, false, true], [false, false, false, true, false, true], [false, false, false, true, false, true], [false, false, false, true, false, true], [true, false, false, true, false, true], [true, false, false, true, false, true], [true, false, false, true, false, true], [true, false, false, true, false, true], [false, true, false, true, false, true], [false, true, false, true, false, true], [false, true, false, true, false, true], [false, true, false, true, false, true], [true, true, false, true, false, true], [true, true, false, true, false, true], [true, true, false, true, false, true], [true, true, false, true, false, true], [false, false, true, true, false, true], [false, false, true, true, false, true], [false, false, true, true, false, true], [false, false, true, true, false, true], [true, false, true, true, false, true], [true, false, true, true, false, true], [true, false, true, true, false, true], [true, false, true, true, false, true], [false, true, true, true, false, true], [false, true, true, true, false, true], [false, true, true, true, false, true], [false, true, true, true, false, true], [true, true, true, true, false, true], [true, true, true, true, false, true], [true, true, true, true, false, true], [true, true, true, true, false, true], [false, false, false, false, true, true], [false, false, false, false, true, true], [false, false, false, false, true, true], [false, false, false, false, true, true], [true, false, false, false, true, true], [true, false, false, false, true, true], [true, false, false, false, true, true], [true, false, false, false, true, true], [false, true, false, false, true, true], [false, true, false, false, true, true], [false, true, false, false, true, true], [false, true, false, false, true, true], [true, true, false, false, true, true], [true, true, false, false, true, true], [true, true, false, false, true, true], [true, true, false, false, true, true], [false, false, true, false, true, true], [false, false, true, false, true, true], [false, false, true, false, true, true], [false, false, true, false, true, true], [true, false, true, false, true, true], [true, false, true, false, true, true], [true, false, true, false, true, true], [true, false, true, false, true, true], [false, true, true, false, true, true], [false, true, true, false, true, true], [false, true, true, false, true, true], [false, true, true, false, true, true], [true, true, true, false, true, true], [true, true, true, false, true, true], [true, true, true, false, true, true], [true, true, true, false, true, true], [false, false, false, true, true, true], [false, false, false, true, true, true], [false, false, false, true, true, true], [false, false, false, true, true, true], [true, false, false, true, true, true], [true, false, false, true, true, true], [true, false, false, true, true, true], [true, false, false, true, true, true], [false, true, false, true, true, true], [false, true, false, true, true, true], [false, true, false, true, true, true], [false, true, false, true, true, true], [true, true, false, true, true, true], [true, true, false, true, true, true], [true, true, false, true, true, true], [true, true, false, true, true, true], [false, false, true, true, true, true], [false, false, true, true, true, true], [false, false, true, true, true, true], [false, false, true, true, true, true], [true, false, true, true, true, true], [true, false, true, true, true, true], [true, false, true, true, true, true], [true, false, true, true, true, true], [false, true, true, true, true, true], [false, true, true, true, true, true], [false, true, true, true, true, true], [false, true, true, true, true, true], [true, true, true, true, true, true], [true, true, true, true, true, true], [true, true, true, true, true, true]]
def dreads_7 (x : Fin 254) (r : Fin 6) : Bool := (dreads_mat_7.getD x.1 []).getD r.1 false
def dtgt_7_list : List Bool := [false, false, false, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, false]
def dtgt_7 (i : Fin 254) : Bool := dtgt_7_list.getD i.1 false
theorem j_7_derive_refuted : (∀ r : Fin 6, dreads_7 ⟨3, by decide⟩ r = dreads_7 ⟨5, by decide⟩ r) ∧ dtgt_7 ⟨3, by decide⟩ ≠ dtgt_7 ⟨5, by decide⟩ := by decide

def dreads_mat_8 : List (List Bool) := [[false, false, false, false, false, false, false], [false, false, false, false, false, false, true], [false, false, false, false, false, false, true], [true, false, false, false, false, false, true], [true, false, false, false, false, false, true], [true, false, false, false, false, false, false], [true, false, false, false, false, false, false], [false, true, false, false, false, false, false], [false, true, false, false, false, false, false], [false, true, false, false, false, false, true], [false, true, false, false, false, false, true], [true, true, false, false, false, false, true], [true, true, false, false, false, false, true], [true, true, false, false, false, false, false], [true, true, false, false, false, false, false], [false, false, true, false, false, false, false], [false, false, true, false, false, false, false], [false, false, true, false, false, false, true], [false, false, true, false, false, false, true], [true, false, true, false, false, false, true], [true, false, true, false, false, false, true], [true, false, true, false, false, false, false], [true, false, true, false, false, false, false], [false, true, true, false, false, false, false], [false, true, true, false, false, false, false], [false, true, true, false, false, false, true], [false, true, true, false, false, false, true], [true, true, true, false, false, false, true], [true, true, true, false, false, false, true], [true, true, true, false, false, false, false], [true, true, true, false, false, false, false], [false, false, false, true, false, false, false], [false, false, false, true, false, false, false], [false, false, false, true, false, false, true], [false, false, false, true, false, false, true], [true, false, false, true, false, false, true], [true, false, false, true, false, false, true], [true, false, false, true, false, false, false], [true, false, false, true, false, false, false], [false, true, false, true, false, false, false], [false, true, false, true, false, false, false], [false, true, false, true, false, false, true], [false, true, false, true, false, false, true], [true, true, false, true, false, false, true], [true, true, false, true, false, false, true], [true, true, false, true, false, false, false], [true, true, false, true, false, false, false], [false, false, true, true, false, false, false], [false, false, true, true, false, false, false], [false, false, true, true, false, false, true], [false, false, true, true, false, false, true], [true, false, true, true, false, false, true], [true, false, true, true, false, false, true], [true, false, true, true, false, false, false], [true, false, true, true, false, false, false], [false, true, true, true, false, false, false], [false, true, true, true, false, false, false], [false, true, true, true, false, false, true], [false, true, true, true, false, false, true], [true, true, true, true, false, false, true], [true, true, true, true, false, false, true], [true, true, true, true, false, false, false], [true, true, true, true, false, false, false], [false, false, false, false, true, false, false], [false, false, false, false, true, false, false], [false, false, false, false, true, false, true], [false, false, false, false, true, false, true], [true, false, false, false, true, false, true], [true, false, false, false, true, false, true], [true, false, false, false, true, false, false], [true, false, false, false, true, false, false], [false, true, false, false, true, false, false], [false, true, false, false, true, false, false], [false, true, false, false, true, false, true], [false, true, false, false, true, false, true], [true, true, false, false, true, false, true], [true, true, false, false, true, false, true], [true, true, false, false, true, false, false], [true, true, false, false, true, false, false], [false, false, true, false, true, false, false], [false, false, true, false, true, false, false], [false, false, true, false, true, false, true], [false, false, true, false, true, false, true], [true, false, true, false, true, false, true], [true, false, true, false, true, false, true], [true, false, true, false, true, false, false], [true, false, true, false, true, false, false], [false, true, true, false, true, false, false], [false, true, true, false, true, false, false], [false, true, true, false, true, false, true], [false, true, true, false, true, false, true], [true, true, true, false, true, false, true], [true, true, true, false, true, false, true], [true, true, true, false, true, false, false], [true, true, true, false, true, false, false], [false, false, false, true, true, false, false], [false, false, false, true, true, false, false], [false, false, false, true, true, false, true], [false, false, false, true, true, false, true], [true, false, false, true, true, false, true], [true, false, false, true, true, false, true], [true, false, false, true, true, false, false], [true, false, false, true, true, false, false], [false, true, false, true, true, false, false], [false, true, false, true, true, false, false], [false, true, false, true, true, false, true], [false, true, false, true, true, false, true], [true, true, false, true, true, false, true], [true, true, false, true, true, false, true], [true, true, false, true, true, false, false], [true, true, false, true, true, false, false], [false, false, true, true, true, false, false], [false, false, true, true, true, false, false], [false, false, true, true, true, false, true], [false, false, true, true, true, false, true], [true, false, true, true, true, false, true], [true, false, true, true, true, false, true], [true, false, true, true, true, false, false], [true, false, true, true, true, false, false], [false, true, true, true, true, false, false], [false, true, true, true, true, false, false], [false, true, true, true, true, false, true], [false, true, true, true, true, false, true], [true, true, true, true, true, false, true], [true, true, true, true, true, false, true], [true, true, true, true, true, false, false], [true, true, true, true, true, false, false], [false, false, false, false, false, true, false], [false, false, false, false, false, true, false], [false, false, false, false, false, true, true], [false, false, false, false, false, true, true], [true, false, false, false, false, true, true], [true, false, false, false, false, true, true], [true, false, false, false, false, true, false], [true, false, false, false, false, true, false], [false, true, false, false, false, true, false], [false, true, false, false, false, true, false], [false, true, false, false, false, true, true], [false, true, false, false, false, true, true], [true, true, false, false, false, true, true], [true, true, false, false, false, true, true], [true, true, false, false, false, true, false], [true, true, false, false, false, true, false], [false, false, true, false, false, true, false], [false, false, true, false, false, true, false], [false, false, true, false, false, true, true], [false, false, true, false, false, true, true], [true, false, true, false, false, true, true], [true, false, true, false, false, true, true], [true, false, true, false, false, true, false], [true, false, true, false, false, true, false], [false, true, true, false, false, true, false], [false, true, true, false, false, true, false], [false, true, true, false, false, true, true], [false, true, true, false, false, true, true], [true, true, true, false, false, true, true], [true, true, true, false, false, true, true], [true, true, true, false, false, true, false], [true, true, true, false, false, true, false], [false, false, false, true, false, true, false], [false, false, false, true, false, true, false], [false, false, false, true, false, true, true], [false, false, false, true, false, true, true], [true, false, false, true, false, true, true], [true, false, false, true, false, true, true], [true, false, false, true, false, true, false], [true, false, false, true, false, true, false], [false, true, false, true, false, true, false], [false, true, false, true, false, true, false], [false, true, false, true, false, true, true], [false, true, false, true, false, true, true], [true, true, false, true, false, true, true], [true, true, false, true, false, true, true], [true, true, false, true, false, true, false], [true, true, false, true, false, true, false], [false, false, true, true, false, true, false], [false, false, true, true, false, true, false], [false, false, true, true, false, true, true], [false, false, true, true, false, true, true], [true, false, true, true, false, true, true], [true, false, true, true, false, true, true], [true, false, true, true, false, true, false], [true, false, true, true, false, true, false], [false, true, true, true, false, true, false], [false, true, true, true, false, true, false], [false, true, true, true, false, true, true], [false, true, true, true, false, true, true], [true, true, true, true, false, true, true], [true, true, true, true, false, true, true], [true, true, true, true, false, true, false], [true, true, true, true, false, true, false], [false, false, false, false, true, true, false], [false, false, false, false, true, true, false], [false, false, false, false, true, true, true], [false, false, false, false, true, true, true], [true, false, false, false, true, true, true], [true, false, false, false, true, true, true], [true, false, false, false, true, true, false], [true, false, false, false, true, true, false], [false, true, false, false, true, true, false], [false, true, false, false, true, true, false], [false, true, false, false, true, true, true], [false, true, false, false, true, true, true], [true, true, false, false, true, true, true], [true, true, false, false, true, true, true], [true, true, false, false, true, true, false], [true, true, false, false, true, true, false], [false, false, true, false, true, true, false], [false, false, true, false, true, true, false], [false, false, true, false, true, true, true], [false, false, true, false, true, true, true], [true, false, true, false, true, true, true], [true, false, true, false, true, true, true], [true, false, true, false, true, true, false], [true, false, true, false, true, true, false], [false, true, true, false, true, true, false], [false, true, true, false, true, true, false], [false, true, true, false, true, true, true], [false, true, true, false, true, true, true], [true, true, true, false, true, true, true], [true, true, true, false, true, true, true], [true, true, true, false, true, true, false], [true, true, true, false, true, true, false], [false, false, false, true, true, true, false], [false, false, false, true, true, true, false], [false, false, false, true, true, true, true], [false, false, false, true, true, true, true], [true, false, false, true, true, true, true], [true, false, false, true, true, true, true], [true, false, false, true, true, true, false], [true, false, false, true, true, true, false], [false, true, false, true, true, true, false], [false, true, false, true, true, true, false], [false, true, false, true, true, true, true], [false, true, false, true, true, true, true], [true, true, false, true, true, true, true], [true, true, false, true, true, true, true], [true, true, false, true, true, true, false], [true, true, false, true, true, true, false], [false, false, true, true, true, true, false], [false, false, true, true, true, true, false], [false, false, true, true, true, true, true], [false, false, true, true, true, true, true], [true, false, true, true, true, true, true], [true, false, true, true, true, true, true], [true, false, true, true, true, true, false], [true, false, true, true, true, true, false], [false, true, true, true, true, true, false], [false, true, true, true, true, true, false], [false, true, true, true, true, true, true], [false, true, true, true, true, true, true], [true, true, true, true, true, true, false], [true, true, true, true, true, true, false], [true, true, true, true, true, true, true]]
def dreads_8 (x : Fin 254) (r : Fin 7) : Bool := (dreads_mat_8.getD x.1 []).getD r.1 false
def dtgt_8_list : List Bool := [true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false]
def dtgt_8 (i : Fin 254) : Bool := dtgt_8_list.getD i.1 false
theorem j_8_derive_refuted : (∀ r : Fin 7, dreads_8 ⟨1, by decide⟩ r = dreads_8 ⟨2, by decide⟩ r) ∧ dtgt_8 ⟨1, by decide⟩ ≠ dtgt_8 ⟨2, by decide⟩ := by decide

def fw_9_list : List Nat := [0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0]
def fw_9 (i : Fin 254) : Nat := fw_9_list.getD i.1 0
def fq_9_list : List Bool := [false, true, true, false, false, false, false, false, false, false, false, false, false, true, true, false, false, true, true, false, false, false, false, false, false, false, false, false, false, true, true, false, false, true, true, false, false, false, false, false, false, false, false, false, false, true, true, false, false, true, true, false, false, false, false, false, false, false, false, false, false, true, true, false, false, true, true, false, false, false, false, false, false, false, false, false, false, true, true, false, false, true, true, false, false, false, false, false, false, false, false, false, false, true, true, false, false, true, true, false, false, false, false, false, false, false, false, false, false, true, true, false, false, true, true, false, false, false, false, false, false, false, false, false, false, true, true, false, false, true, true, false, false, false, false, false, false, false, false, false, false, true, true, false, false, true, true, false, false, false, false, false, false, false, false, false, false, true, true, false, false, true, true, false, false, false, false, false, false, false, false, false, false, true, true, false, false, true, true, false, false, false, false, false, false, false, false, false, false, true, true, false, false, true, true, false, false, false, false, false, false, false, false, false, false, true, true, false, false, true, true, false, false, false, false, false, false, false, false, false, false, true, true, false, false, true, true, false, false, false, false, false, false, false, false, false, false, true, true, false, false, true, true, false, false, false, false, false, false, false, false, true, true, false]
def fq_9 (i : Fin 254) : Bool := fq_9_list.getD i.1 false
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 1 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 3) := by decide

def fw_10_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_10 (i : Fin 254) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, false, false, false, false, true, true, false, false, false, false, true, true, false]
def fq_10 (i : Fin 254) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 1 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 11) := by decide

def fw_11_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_11 (i : Fin 254) : Nat := fw_11_list.getD i.1 0
def fq_11_list : List Bool := [false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, true, true, false]
def fq_11 (i : Fin 254) : Bool := fq_11_list.getD i.1 false
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 1 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 27) := by decide

def fw_12_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_12 (i : Fin 254) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, true, true, false]
def fq_12 (i : Fin 254) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 1 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 59) := by decide

def fw_13_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_13 (i : Fin 254) : Nat := fw_13_list.getD i.1 0
def fq_13_list : List Bool := [false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, true, false, false, false, false, true, true, false]
def fq_13 (i : Fin 254) : Bool := fq_13_list.getD i.1 false
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 1 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 123) := by decide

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
#print axioms alg_m0x4_verified
#print axioms alg_m0x5_verified
#print axioms alg_m0x6_verified
#print axioms alg_m0x7_verified
#print axioms alg_m0x8_verified
#print axioms alg_v0x3_verified
#print axioms alg_v0x4_verified
#print axioms alg_v0x5_verified
#print axioms alg_v0x6_verified
#print axioms alg_v0x7_verified
#print axioms alg_v0x26_verified
#print axioms alg_v0x27_verified
#print axioms alg_v0x28_verified
#print axioms alg_v0x29_verified
#print axioms alg_v0x30_verified
#print axioms alg_v0x31_verified
#print axioms alg_v0x32_verified
#print axioms alg_v0x33_verified
#print axioms alg_v0x34_verified
#print axioms alg_v0x35_verified
#print axioms alg_m1x4_verified
#print axioms alg_m1x5_verified
#print axioms alg_m1x6_verified
#print axioms alg_m1x7_verified
#print axioms alg_m1x8_verified
#print axioms alg_v1x3_verified
#print axioms alg_v1x4_verified
#print axioms alg_v1x5_verified
#print axioms alg_v1x6_verified
#print axioms alg_v1x7_verified
#print axioms alg_v1x26_verified
#print axioms alg_v1x27_verified
#print axioms alg_v1x28_verified
#print axioms alg_v1x29_verified
#print axioms alg_v1x30_verified
#print axioms alg_v1x31_verified
#print axioms alg_v1x32_verified
#print axioms alg_v1x33_verified
#print axioms alg_v1x34_verified
#print axioms alg_v1x35_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_derive_proved
#print axioms j_7_derive_refuted
#print axioms j_8_derive_refuted
#print axioms j_9_force_checked
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_force_checked
#print axioms j_13_force_checked
end Cert_Stripe
