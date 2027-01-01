import ForceDictionary
set_option autoImplicit false
namespace Cert_Track6
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, false, true, false, false, true], [false, false, true, false, true, false], [true, true, false, true, false, false], [false, false, true, false, false, false], [false, true, false, false, false, false], [true, false, false, false, false, false]]
def modelD (i j : Fin 6) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_zero : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)))
theorem alg_zero_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_zero) = [false, false, false, false, false, false] := by decide

def alg_b0s0x : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6))))
theorem alg_b0s0x_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s0x) = [false, true, false, true, true, true] := by decide

def alg_b0s0y : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))))
theorem alg_b0s0y_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s0y) = [true, true, false, true, true, true] := by decide

def alg_b0s0d0 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_b0s0x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) alg_b0s0x))
theorem alg_b0s0d0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s0d0) = [false, false, false, false, false, false] := by decide

def alg_b0s0l0 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_b0s0y (ObeliskDictionary.turnProfile modelD alg_b0s0d0 alg_b0s0y))
theorem alg_b0s0l0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s0l0) = [false, false, false, false, false, false] := by decide

def alg_b0s0d1 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_b0s0x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) alg_b0s0x))
theorem alg_b0s0d1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s0d1) = [false, false, true, false, true, false] := by decide

def alg_b0s0l1 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_b0s0y (ObeliskDictionary.turnProfile modelD alg_b0s0d1 alg_b0s0y))
theorem alg_b0s0l1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s0l1) = [false, false, true, false, true, false] := by decide

def alg_b0s0d2 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_b0s0x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) alg_b0s0x))
theorem alg_b0s0d2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s0d2) = [false, false, false, false, false, false] := by decide

def alg_b0s0l2 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_b0s0y (ObeliskDictionary.turnProfile modelD alg_b0s0d2 alg_b0s0y))
theorem alg_b0s0l2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s0l2) = [false, false, false, false, false, false] := by decide

def alg_b0s0d3 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_b0s0x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) alg_b0s0x))
theorem alg_b0s0d3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s0d3) = [false, false, true, false, false, false] := by decide

def alg_b0s0l3 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_b0s0y (ObeliskDictionary.turnProfile modelD alg_b0s0d3 alg_b0s0y))
theorem alg_b0s0l3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s0l3) = [false, false, true, false, false, false] := by decide

def alg_b0s0d4 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_b0s0x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) alg_b0s0x))
theorem alg_b0s0d4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s0d4) = [false, true, false, false, false, false] := by decide

def alg_b0s0l4 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_b0s0y (ObeliskDictionary.turnProfile modelD alg_b0s0d4 alg_b0s0y))
theorem alg_b0s0l4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s0l4) = [false, true, false, false, false, false] := by decide

def alg_b0s0d5 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_b0s0x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) alg_b0s0x))
theorem alg_b0s0d5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s0d5) = [true, false, false, false, false, false] := by decide

def alg_b0s0l5 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_b0s0y (ObeliskDictionary.turnProfile modelD alg_b0s0d5 alg_b0s0y))
theorem alg_b0s0l5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s0l5) = [true, false, false, false, false, false] := by decide

def alg_b0s0d : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_b0s0d0 (ObeliskDictionary.otherProfile alg_b0s0d1 alg_b0s0d2)) (ObeliskDictionary.otherProfile alg_b0s0d3 (ObeliskDictionary.otherProfile alg_b0s0d4 alg_b0s0d5)))
theorem alg_b0s0d_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s0d) = [true, true, false, false, true, false] := by decide

def alg_b0s0l : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_b0s0l0 (ObeliskDictionary.otherProfile alg_b0s0l1 alg_b0s0l2)) (ObeliskDictionary.otherProfile alg_b0s0l3 (ObeliskDictionary.otherProfile alg_b0s0l4 alg_b0s0l5)))
theorem alg_b0s0l_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s0l) = [true, true, false, false, true, false] := by decide

def alg_b0s1x : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))))
theorem alg_b0s1x_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s1x) = [true, true, false, true, true, true] := by decide

def alg_b0s1d0 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_b0s1x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) alg_b0s1x))
theorem alg_b0s1d0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s1d0) = [false, false, true, false, false, true] := by decide

def alg_b0s1d1 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_b0s1x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) alg_b0s1x))
theorem alg_b0s1d1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s1d1) = [false, false, true, false, true, false] := by decide

def alg_b0s1d2 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_b0s1x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) alg_b0s1x))
theorem alg_b0s1d2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s1d2) = [false, false, false, false, false, false] := by decide

def alg_b0s1d3 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_b0s1x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) alg_b0s1x))
theorem alg_b0s1d3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s1d3) = [false, false, true, false, false, false] := by decide

def alg_b0s1d4 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_b0s1x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) alg_b0s1x))
theorem alg_b0s1d4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s1d4) = [false, true, false, false, false, false] := by decide

def alg_b0s1d5 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_b0s1x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) alg_b0s1x))
theorem alg_b0s1d5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s1d5) = [true, false, false, false, false, false] := by decide

def alg_b0s1d : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_b0s1d0 (ObeliskDictionary.otherProfile alg_b0s1d1 alg_b0s1d2)) (ObeliskDictionary.otherProfile alg_b0s1d3 (ObeliskDictionary.otherProfile alg_b0s1d4 alg_b0s1d5)))
theorem alg_b0s1d_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0s1d) = [true, true, true, false, true, true] := by decide

def alg_axis0x0 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_b0s0l alg_b0s1d)
theorem alg_axis0x0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_axis0x0) = [false, false, true, false, false, true] := by decide

def alg_axis0x5 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)))))
theorem alg_axis0x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_axis0x5) = [true, false, false, false, false, false] := by decide

def alg_b1s0x : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6))))
theorem alg_b1s0x_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s0x) = [false, true, false, true, true, true] := by decide

def alg_b1s0y : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))))
theorem alg_b1s0y_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s0y) = [true, true, false, true, true, true] := by decide

def alg_b1s0d0 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_b1s0x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)))) alg_b1s0x))
theorem alg_b1s0d0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s0d0) = [false, false, false, false, false, false] := by decide

def alg_b1s0l0 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_b1s0y (ObeliskDictionary.turnProfile modelD alg_b1s0d0 alg_b1s0y))
theorem alg_b1s0l0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s0l0) = [false, false, false, false, false, false] := by decide

def alg_b1s0d1 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_b1s0x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)))) alg_b1s0x))
theorem alg_b1s0d1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s0d1) = [true, true, false, true, false, true] := by decide

def alg_b1s0l1 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_b1s0y (ObeliskDictionary.turnProfile modelD alg_b1s0d1 alg_b1s0y))
theorem alg_b1s0l1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s0l1) = [false, false, false, false, false, false] := by decide

def alg_b1s0d2 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_b1s0x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)))) alg_b1s0x))
theorem alg_b1s0d2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s0d2) = [false, false, false, false, false, false] := by decide

def alg_b1s0l2 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_b1s0y (ObeliskDictionary.turnProfile modelD alg_b1s0d2 alg_b1s0y))
theorem alg_b1s0l2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s0l2) = [false, false, false, false, false, false] := by decide

def alg_b1s0d3 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_b1s0x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))) alg_b1s0x))
theorem alg_b1s0d3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s0d3) = [true, true, false, true, true, true] := by decide

def alg_b1s0l3 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_b1s0y (ObeliskDictionary.turnProfile modelD alg_b1s0d3 alg_b1s0y))
theorem alg_b1s0l3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s0l3) = [false, false, false, false, false, false] := by decide

def alg_b1s0d4 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_b1s0x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) alg_b1s0x))
theorem alg_b1s0d4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s0d4) = [false, true, false, false, false, false] := by decide

def alg_b1s0l4 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_b1s0y (ObeliskDictionary.turnProfile modelD alg_b1s0d4 alg_b1s0y))
theorem alg_b1s0l4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s0l4) = [false, true, false, false, false, false] := by decide

def alg_b1s0d5 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_b1s0x (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) alg_b1s0x))
theorem alg_b1s0d5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s0d5) = [true, false, false, false, false, false] := by decide

def alg_b1s0l5 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_b1s0y (ObeliskDictionary.turnProfile modelD alg_b1s0d5 alg_b1s0y))
theorem alg_b1s0l5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s0l5) = [true, false, false, false, false, false] := by decide

def alg_b1s0d : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_b1s0d0 (ObeliskDictionary.otherProfile alg_b1s0d1 alg_b1s0d2)) (ObeliskDictionary.otherProfile alg_b1s0d3 (ObeliskDictionary.otherProfile alg_b1s0d4 alg_b1s0d5)))
theorem alg_b1s0d_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s0d) = [true, true, false, false, true, false] := by decide

def alg_b1s0l : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile alg_b1s0l0 (ObeliskDictionary.otherProfile alg_b1s0l1 alg_b1s0l2)) (ObeliskDictionary.otherProfile alg_b1s0l3 (ObeliskDictionary.otherProfile alg_b1s0l4 alg_b1s0l5)))
theorem alg_b1s0l_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s0l) = [true, true, false, false, false, false] := by decide

def alg_b1s1y : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))))
theorem alg_b1s1y_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b1s1y) = [true, true, false, true, true, true] := by decide

def alg_axis1x5 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)))))
theorem alg_axis1x5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_axis1x5) = [true, false, false, false, false, false] := by decide

def fw_0_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_0 (i : Fin 30) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_0 (i : Fin 30) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_1 (i : Fin 36) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_1 (i : Fin 36) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_2_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_2 (i : Fin 90) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_2 (i : Fin 90) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_3 (i : Fin 90) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_3 (i : Fin 90) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_4 (i : Fin 90) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_4 (i : Fin 90) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_5_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
def fw_5 (i : Fin 90) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true, true, true, false, false, false, false, true, true, false, false, false, false, true, true, false, false, false, false, true, true, true, true, true, true, true, true]
def fq_5 (i : Fin 90) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.free 0 60) := by decide

def dreads_mat_6 : List (List Bool) := [[false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true]]
def dreads_6 (x : Fin 90) (r : Fin 1) : Bool := (dreads_mat_6.getD x.1 []).getD r.1 false
def dtgt_6_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def dtgt_6 (i : Fin 90) : Bool := dtgt_6_list.getD i.1 false
def dform_6 : ObeliskDictionary.Formula 1 := (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 1))
theorem j_6_derive_proved : ∀ x : Fin 90, dform_6.eval (dreads_6 x) = dtgt_6 x := by decide

def dreads_mat_7 : List (List Bool) := [[false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true], [false], [true]]
def dreads_7 (x : Fin 90) (r : Fin 1) : Bool := (dreads_mat_7.getD x.1 []).getD r.1 false
def dtgt_7_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false]
def dtgt_7 (i : Fin 90) : Bool := dtgt_7_list.getD i.1 false
theorem j_7_derive_refuted : (∀ r : Fin 1, dreads_7 ⟨0, by decide⟩ r = dreads_7 ⟨2, by decide⟩ r) ∧ dtgt_7 ⟨0, by decide⟩ ≠ dtgt_7 ⟨2, by decide⟩ := by decide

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
#print axioms alg_b0s0d_verified
#print axioms alg_b0s0l_verified
#print axioms alg_b0s1x_verified
#print axioms alg_b0s1d0_verified
#print axioms alg_b0s1d1_verified
#print axioms alg_b0s1d2_verified
#print axioms alg_b0s1d3_verified
#print axioms alg_b0s1d4_verified
#print axioms alg_b0s1d5_verified
#print axioms alg_b0s1d_verified
#print axioms alg_axis0x0_verified
#print axioms alg_axis0x5_verified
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
#print axioms alg_b1s0d_verified
#print axioms alg_b1s0l_verified
#print axioms alg_b1s1y_verified
#print axioms alg_axis1x5_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_derive_proved
#print axioms j_7_derive_refuted
end Cert_Track6
