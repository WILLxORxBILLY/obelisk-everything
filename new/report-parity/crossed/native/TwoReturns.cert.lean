import ForceDictionary
set_option autoImplicit false
namespace Cert_TwoReturns
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_I : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_I_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_I) = [false, false, false, false] := by decide

def alg_e01 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_e01_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_e01) = [true, true, false, false] := by decide

def alg_e02 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_I)
theorem alg_e02_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_e02) = [true, false, false, false] := by decide

def alg_e03 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_e03_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_e03) = [false, true, false, true] := by decide

def alg_e04 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_e04_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_e04) = [false, true, true, false] := by decide

def alg_e05 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))))
theorem alg_e05_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_e05) = [false, true, true, true] := by decide

def alg_e12 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_I)
theorem alg_e12_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_e12) = [false, true, false, false] := by decide

def alg_e13 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_e13_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_e13) = [true, false, false, true] := by decide

def alg_e14 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_e14_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_e14) = [true, false, true, false] := by decide

def alg_e15 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))))
theorem alg_e15_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_e15) = [true, false, true, true] := by decide

def alg_e23 : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_e01 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_e23_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_e23) = [true, true, false, true] := by decide

def alg_e24 : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_e01 (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_e24_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_e24) = [true, true, true, false] := by decide

def alg_e25 : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_e01 (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))))
theorem alg_e25_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_e25) = [true, true, true, true] := by decide

def alg_e34 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_e34_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_e34) = [false, false, true, true] := by decide

def alg_e35 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_I)
theorem alg_e35_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_e35) = [false, false, true, false] := by decide

def alg_e45 : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_I)
theorem alg_e45_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_e45) = [false, false, false, true] := by decide

def alg_w01 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_e01))))
theorem alg_w01_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w01) = [true, true, false, false] := by decide

def alg_w02 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_e02))))
theorem alg_w02_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w02) = [true, false, false, true] := by decide

def alg_w03 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_e03))))
theorem alg_w03_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w03) = [false, true, false, false] := by decide

def alg_w04 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_e04))))
theorem alg_w04_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w04) = [true, false, true, false] := by decide

def alg_w05 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_e05))))
theorem alg_w05_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w05) = [true, false, true, true] := by decide

def alg_w12 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_e12))))
theorem alg_w12_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w12) = [false, true, false, true] := by decide

def alg_w13 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_e13))))
theorem alg_w13_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w13) = [true, false, false, false] := by decide

def alg_w14 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_e14))))
theorem alg_w14_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w14) = [false, true, true, false] := by decide

def alg_w15 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_e15))))
theorem alg_w15_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w15) = [false, true, true, true] := by decide

def alg_w23 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_e23))))
theorem alg_w23_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w23) = [true, true, false, true] := by decide

def alg_w24 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_e24))))
theorem alg_w24_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w24) = [false, false, true, true] := by decide

def alg_w25 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_e25))))
theorem alg_w25_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w25) = [false, false, true, false] := by decide

def alg_w34 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_e34))))
theorem alg_w34_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w34) = [true, true, true, false] := by decide

def alg_w35 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_e35))))
theorem alg_w35_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w35) = [true, true, true, true] := by decide

def alg_w45 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_e45))))
theorem alg_w45_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w45) = [false, false, false, true] := by decide

def alg_wBase : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_w01 alg_e01)
theorem alg_wBase_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_wBase) = [false, false, false, false] := by decide

def alg_v01 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 alg_e01)))
theorem alg_v01_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v01) = [true, true, false, false] := by decide

def alg_v02 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 alg_e02)))
theorem alg_v02_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v02) = [false, true, true, true] := by decide

def alg_v03 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 alg_e03)))
theorem alg_v03_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v03) = [true, false, false, false] := by decide

def alg_v04 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 alg_e04)))
theorem alg_v04_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v04) = [false, true, false, true] := by decide

def alg_v05 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 alg_e05)))
theorem alg_v05_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v05) = [false, true, true, false] := by decide

def alg_v12 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 alg_e12)))
theorem alg_v12_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v12) = [true, false, true, true] := by decide

def alg_v13 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 alg_e13)))
theorem alg_v13_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v13) = [false, true, false, false] := by decide

def alg_v14 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 alg_e14)))
theorem alg_v14_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v14) = [true, false, false, true] := by decide

def alg_v15 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 alg_e15)))
theorem alg_v15_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v15) = [true, false, true, false] := by decide

def alg_v23 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 alg_e23)))
theorem alg_v23_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v23) = [true, true, true, true] := by decide

def alg_v24 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 alg_e24)))
theorem alg_v24_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v24) = [false, false, true, false] := by decide

def alg_v25 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 alg_e25)))
theorem alg_v25_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v25) = [false, false, false, true] := by decide

def alg_v34 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 alg_e34)))
theorem alg_v34_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v34) = [true, true, false, true] := by decide

def alg_v35 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 alg_e35)))
theorem alg_v35_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v35) = [true, true, true, false] := by decide

def alg_v45 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 alg_e45)))
theorem alg_v45_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v45) = [false, false, true, true] := by decide

def alg_vBase : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_v01 alg_e01)
theorem alg_vBase_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_vBase) = [false, false, false, false] := by decide

def alg_u01 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e34 alg_w01)
theorem alg_u01_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_u01) = [true, true, false, false] := by decide

def alg_u02 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e34 alg_w02)
theorem alg_u02_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_u02) = [true, false, true, false] := by decide

def alg_u03 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e34 alg_w03)
theorem alg_u03_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_u03) = [false, true, false, false] := by decide

def alg_u04 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e34 alg_w04)
theorem alg_u04_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_u04) = [true, false, false, true] := by decide

def alg_u05 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e34 alg_w05)
theorem alg_u05_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_u05) = [true, false, true, true] := by decide

def alg_u12 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e34 alg_w12)
theorem alg_u12_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_u12) = [false, true, true, false] := by decide

def alg_u13 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e34 alg_w13)
theorem alg_u13_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_u13) = [true, false, false, false] := by decide

def alg_u14 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e34 alg_w14)
theorem alg_u14_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_u14) = [false, true, false, true] := by decide

def alg_u15 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e34 alg_w15)
theorem alg_u15_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_u15) = [false, true, true, true] := by decide

def alg_u23 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e34 alg_w23)
theorem alg_u23_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_u23) = [true, true, true, false] := by decide

def alg_u24 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e34 alg_w24)
theorem alg_u24_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_u24) = [false, false, true, true] := by decide

def alg_u25 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e34 alg_w25)
theorem alg_u25_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_u25) = [false, false, false, true] := by decide

def alg_u34 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e34 alg_w34)
theorem alg_u34_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_u34) = [true, true, false, true] := by decide

def alg_u35 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e34 alg_w35)
theorem alg_u35_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_u35) = [true, true, true, true] := by decide

def alg_u45 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e34 alg_w45)
theorem alg_u45_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_u45) = [false, false, true, false] := by decide

def alg_uBase : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_u01 alg_e01)
theorem alg_uBase_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_uBase) = [false, false, false, false] := by decide

def alg_t01 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e45 alg_e01)
theorem alg_t01_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t01) = [true, true, false, false] := by decide

def alg_t02 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e45 alg_e02)
theorem alg_t02_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t02) = [true, false, false, false] := by decide

def alg_t03 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e45 alg_e03)
theorem alg_t03_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t03) = [false, true, false, true] := by decide

def alg_t04 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e45 alg_e04)
theorem alg_t04_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t04) = [false, true, true, true] := by decide

def alg_t05 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e45 alg_e05)
theorem alg_t05_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t05) = [false, true, true, false] := by decide

def alg_t12 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e45 alg_e12)
theorem alg_t12_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t12) = [false, true, false, false] := by decide

def alg_t13 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e45 alg_e13)
theorem alg_t13_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t13) = [true, false, false, true] := by decide

def alg_t14 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e45 alg_e14)
theorem alg_t14_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t14) = [true, false, true, true] := by decide

def alg_t15 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e45 alg_e15)
theorem alg_t15_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t15) = [true, false, true, false] := by decide

def alg_t23 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e45 alg_e23)
theorem alg_t23_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t23) = [true, true, false, true] := by decide

def alg_t24 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e45 alg_e24)
theorem alg_t24_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t24) = [true, true, true, true] := by decide

def alg_t25 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e45 alg_e25)
theorem alg_t25_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t25) = [true, true, true, false] := by decide

def alg_t34 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e45 alg_e34)
theorem alg_t34_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t34) = [false, false, true, false] := by decide

def alg_t35 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e45 alg_e35)
theorem alg_t35_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t35) = [false, false, true, true] := by decide

def alg_t45 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_e45 alg_e45)
theorem alg_t45_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t45) = [false, false, false, true] := by decide

def alg_tBase : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_t01 alg_e01)
theorem alg_tBase_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_tBase) = [false, false, false, false] := by decide

def case_edges : List (Fin 4 → Bool) := [alg_e01, alg_e02, alg_e03, alg_e04, alg_e05, alg_e12, alg_e13, alg_e14, alg_e15, alg_e23, alg_e24, alg_e25, alg_e34, alg_e35, alg_e45]

def case_w : List (Fin 4 → Bool) := [alg_w01, alg_w02, alg_w03, alg_w04, alg_w05, alg_w12, alg_w13, alg_w14, alg_w15, alg_w23, alg_w24, alg_w25, alg_w34, alg_w35, alg_w45]

def case_wGoal : List (Fin 4 → Bool) := [alg_e01, alg_e13, alg_e12, alg_e14, alg_e15, alg_e03, alg_e02, alg_e04, alg_e05, alg_e23, alg_e34, alg_e35, alg_e24, alg_e25, alg_e45]

def case_w2 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_w01)))), (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_w02)))), (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_w03)))), (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_w04)))), (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_w05)))), (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_w12)))), (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_w13)))), (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_w14)))), (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_w15)))), (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_w23)))), (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_w24)))), (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_w25)))), (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_w34)))), (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_w35)))), (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_w45))))]

def case_v : List (Fin 4 → Bool) := [alg_v01, alg_v02, alg_v03, alg_v04, alg_v05, alg_v12, alg_v13, alg_v14, alg_v15, alg_v23, alg_v24, alg_v25, alg_v34, alg_v35, alg_v45]

def case_vGoal : List (Fin 4 → Bool) := [alg_e01, alg_e05, alg_e02, alg_e03, alg_e04, alg_e15, alg_e12, alg_e13, alg_e14, alg_e25, alg_e35, alg_e45, alg_e23, alg_e24, alg_e34]

def case_v4 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 alg_v01))))))))), (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 alg_v02))))))))), (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 alg_v03))))))))), (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 alg_v04))))))))), (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 alg_v05))))))))), (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 alg_v12))))))))), (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 alg_v13))))))))), (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 alg_v14))))))))), (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 alg_v15))))))))), (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 alg_v23))))))))), (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 alg_v24))))))))), (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 alg_v25))))))))), (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 alg_v34))))))))), (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 alg_v35))))))))), (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e45 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 alg_v45)))))))))]

def case_u : List (Fin 4 → Bool) := [alg_u01, alg_u02, alg_u03, alg_u04, alg_u05, alg_u12, alg_u13, alg_u14, alg_u15, alg_u23, alg_u24, alg_u25, alg_u34, alg_u35, alg_u45]

def case_uGoal : List (Fin 4 → Bool) := [alg_e01, alg_e14, alg_e12, alg_e13, alg_e15, alg_e04, alg_e02, alg_e03, alg_e05, alg_e24, alg_e34, alg_e45, alg_e23, alg_e25, alg_e35]

def case_u6 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_u01))))))))))))))))))))))))), (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_u02))))))))))))))))))))))))), (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_u03))))))))))))))))))))))))), (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_u04))))))))))))))))))))))))), (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_u05))))))))))))))))))))))))), (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_u12))))))))))))))))))))))))), (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_u13))))))))))))))))))))))))), (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_u14))))))))))))))))))))))))), (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_u15))))))))))))))))))))))))), (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_u23))))))))))))))))))))))))), (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_u24))))))))))))))))))))))))), (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_u25))))))))))))))))))))))))), (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_u34))))))))))))))))))))))))), (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_u35))))))))))))))))))))))))), (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e34 (ObeliskDictionary.turnProfile modelD alg_e23 (ObeliskDictionary.turnProfile modelD alg_e01 (ObeliskDictionary.turnProfile modelD alg_e02 (ObeliskDictionary.turnProfile modelD alg_e02 alg_u45)))))))))))))))))))))))))]

def case_t : List (Fin 4 → Bool) := [alg_t01, alg_t02, alg_t03, alg_t04, alg_t05, alg_t12, alg_t13, alg_t14, alg_t15, alg_t23, alg_t24, alg_t25, alg_t34, alg_t35, alg_t45]

def case_tGoal : List (Fin 4 → Bool) := [alg_e01, alg_e02, alg_e03, alg_e05, alg_e04, alg_e12, alg_e13, alg_e15, alg_e14, alg_e23, alg_e25, alg_e24, alg_e35, alg_e34, alg_e45]

def case_t2 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_e45 alg_t01), (ObeliskDictionary.turnProfile modelD alg_e45 alg_t02), (ObeliskDictionary.turnProfile modelD alg_e45 alg_t03), (ObeliskDictionary.turnProfile modelD alg_e45 alg_t04), (ObeliskDictionary.turnProfile modelD alg_e45 alg_t05), (ObeliskDictionary.turnProfile modelD alg_e45 alg_t12), (ObeliskDictionary.turnProfile modelD alg_e45 alg_t13), (ObeliskDictionary.turnProfile modelD alg_e45 alg_t14), (ObeliskDictionary.turnProfile modelD alg_e45 alg_t15), (ObeliskDictionary.turnProfile modelD alg_e45 alg_t23), (ObeliskDictionary.turnProfile modelD alg_e45 alg_t24), (ObeliskDictionary.turnProfile modelD alg_e45 alg_t25), (ObeliskDictionary.turnProfile modelD alg_e45 alg_t34), (ObeliskDictionary.turnProfile modelD alg_e45 alg_t35), (ObeliskDictionary.turnProfile modelD alg_e45 alg_t45)]

def read_none : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_I case_edges)

def pr_0_list : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_edges), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_edges), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_edges), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_edges)] 15)
def pr_0 (i : Fin 15) : Nat := pr_0_list.getD i.1 0
def pid_0 (i : Fin 15) : Nat := i.1
theorem j_0_perp_checked : ObeliskUnified.Covers pr_0 pid_0 := (fibre_iff pr_0 pid_0).mp (checkFibre_sound rfl)

def fw_1_list : List Nat := read_none
def fw_1 (i : Fin 15) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_w) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_wGoal))
def fq_1 (i : Fin 15) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := read_none
def fw_2 (i : Fin 15) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_w) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_wGoal))
def fq_2 (i : Fin 15) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := read_none
def fw_3 (i : Fin 15) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_w) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_wGoal))
def fq_3 (i : Fin 15) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := read_none
def fw_4 (i : Fin 15) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_w) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_wGoal))
def fq_4 (i : Fin 15) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_I)
def fw_5 (i : Fin 4) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_wBase)
def fq_5 (i : Fin 4) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := read_none
def fw_6 (i : Fin 15) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_w2) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_edges))
def fq_6 (i : Fin 15) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := read_none
def fw_7 (i : Fin 15) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_w2) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_edges))
def fq_7 (i : Fin 15) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := read_none
def fw_8 (i : Fin 15) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_w2) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_edges))
def fq_8 (i : Fin 15) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_9_list : List Nat := read_none
def fw_9 (i : Fin 15) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_w2) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_edges))
def fq_9 (i : Fin 15) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_10_list : List Nat := read_none
def fw_10 (i : Fin 15) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_v) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_vGoal))
def fq_10 (i : Fin 15) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := read_none
def fw_11 (i : Fin 15) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_v) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_vGoal))
def fq_11 (i : Fin 15) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := read_none
def fw_12 (i : Fin 15) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_v) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_vGoal))
def fq_12 (i : Fin 15) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_13_list : List Nat := read_none
def fw_13 (i : Fin 15) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_v) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_vGoal))
def fq_13 (i : Fin 15) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_14_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_I)
def fw_14 (i : Fin 4) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_vBase)
def fq_14 (i : Fin 4) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_15_list : List Nat := read_none
def fw_15 (i : Fin 15) : Nat := fw_15_list.getD i.1 0
def fq_15_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_v4) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_edges))
def fq_15 (i : Fin 15) : Bool := (fq_15_nat_list.getD i.1 0) != 0
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_16_list : List Nat := read_none
def fw_16 (i : Fin 15) : Nat := fw_16_list.getD i.1 0
def fq_16_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_v4) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_edges))
def fq_16 (i : Fin 15) : Bool := (fq_16_nat_list.getD i.1 0) != 0
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_17_list : List Nat := read_none
def fw_17 (i : Fin 15) : Nat := fw_17_list.getD i.1 0
def fq_17_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_v4) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_edges))
def fq_17 (i : Fin 15) : Bool := (fq_17_nat_list.getD i.1 0) != 0
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 0 fq_17 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_18_list : List Nat := read_none
def fw_18 (i : Fin 15) : Nat := fw_18_list.getD i.1 0
def fq_18_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_v4) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_edges))
def fq_18 (i : Fin 15) : Bool := (fq_18_nat_list.getD i.1 0) != 0
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 0 fq_18 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_19_list : List Nat := read_none
def fw_19 (i : Fin 15) : Nat := fw_19_list.getD i.1 0
def fq_19_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_u) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_uGoal))
def fq_19 (i : Fin 15) : Bool := (fq_19_nat_list.getD i.1 0) != 0
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 0 fq_19 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_20_list : List Nat := read_none
def fw_20 (i : Fin 15) : Nat := fw_20_list.getD i.1 0
def fq_20_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_u) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_uGoal))
def fq_20 (i : Fin 15) : Bool := (fq_20_nat_list.getD i.1 0) != 0
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 0 fq_20 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_21_list : List Nat := read_none
def fw_21 (i : Fin 15) : Nat := fw_21_list.getD i.1 0
def fq_21_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_u) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_uGoal))
def fq_21 (i : Fin 15) : Bool := (fq_21_nat_list.getD i.1 0) != 0
theorem j_21_force_checked : ObeliskDictionary.evalForce fw_21 0 fq_21 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_22_list : List Nat := read_none
def fw_22 (i : Fin 15) : Nat := fw_22_list.getD i.1 0
def fq_22_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_u) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_uGoal))
def fq_22 (i : Fin 15) : Bool := (fq_22_nat_list.getD i.1 0) != 0
theorem j_22_force_checked : ObeliskDictionary.evalForce fw_22 0 fq_22 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_23_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_I)
def fw_23 (i : Fin 4) : Nat := fw_23_list.getD i.1 0
def fq_23_nat_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_uBase)
def fq_23 (i : Fin 4) : Bool := (fq_23_nat_list.getD i.1 0) != 0
theorem j_23_force_checked : ObeliskDictionary.evalForce fw_23 0 fq_23 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_24_list : List Nat := read_none
def fw_24 (i : Fin 15) : Nat := fw_24_list.getD i.1 0
def fq_24_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_u6) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_edges))
def fq_24 (i : Fin 15) : Bool := (fq_24_nat_list.getD i.1 0) != 0
theorem j_24_force_checked : ObeliskDictionary.evalForce fw_24 0 fq_24 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_25_list : List Nat := read_none
def fw_25 (i : Fin 15) : Nat := fw_25_list.getD i.1 0
def fq_25_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_u6) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_edges))
def fq_25 (i : Fin 15) : Bool := (fq_25_nat_list.getD i.1 0) != 0
theorem j_25_force_checked : ObeliskDictionary.evalForce fw_25 0 fq_25 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_26_list : List Nat := read_none
def fw_26 (i : Fin 15) : Nat := fw_26_list.getD i.1 0
def fq_26_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_u6) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_edges))
def fq_26 (i : Fin 15) : Bool := (fq_26_nat_list.getD i.1 0) != 0
theorem j_26_force_checked : ObeliskDictionary.evalForce fw_26 0 fq_26 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_27_list : List Nat := read_none
def fw_27 (i : Fin 15) : Nat := fw_27_list.getD i.1 0
def fq_27_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_u6) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_edges))
def fq_27 (i : Fin 15) : Bool := (fq_27_nat_list.getD i.1 0) != 0
theorem j_27_force_checked : ObeliskDictionary.evalForce fw_27 0 fq_27 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_28_list : List Nat := read_none
def fw_28 (i : Fin 15) : Nat := fw_28_list.getD i.1 0
def fq_28_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_t) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_tGoal))
def fq_28 (i : Fin 15) : Bool := (fq_28_nat_list.getD i.1 0) != 0
theorem j_28_force_checked : ObeliskDictionary.evalForce fw_28 0 fq_28 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_29_list : List Nat := read_none
def fw_29 (i : Fin 15) : Nat := fw_29_list.getD i.1 0
def fq_29_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_t) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_tGoal))
def fq_29 (i : Fin 15) : Bool := (fq_29_nat_list.getD i.1 0) != 0
theorem j_29_force_checked : ObeliskDictionary.evalForce fw_29 0 fq_29 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_30_list : List Nat := read_none
def fw_30 (i : Fin 15) : Nat := fw_30_list.getD i.1 0
def fq_30_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_t) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_tGoal))
def fq_30 (i : Fin 15) : Bool := (fq_30_nat_list.getD i.1 0) != 0
theorem j_30_force_checked : ObeliskDictionary.evalForce fw_30 0 fq_30 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_31_list : List Nat := read_none
def fw_31 (i : Fin 15) : Nat := fw_31_list.getD i.1 0
def fq_31_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_t) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_tGoal))
def fq_31 (i : Fin 15) : Bool := (fq_31_nat_list.getD i.1 0) != 0
theorem j_31_force_checked : ObeliskDictionary.evalForce fw_31 0 fq_31 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_32_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_I)
def fw_32 (i : Fin 4) : Nat := fw_32_list.getD i.1 0
def fq_32_nat_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_tBase)
def fq_32 (i : Fin 4) : Bool := (fq_32_nat_list.getD i.1 0) != 0
theorem j_32_force_checked : ObeliskDictionary.evalForce fw_32 0 fq_32 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_33_list : List Nat := read_none
def fw_33 (i : Fin 15) : Nat := fw_33_list.getD i.1 0
def fq_33_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_t2) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_edges))
def fq_33 (i : Fin 15) : Bool := (fq_33_nat_list.getD i.1 0) != 0
theorem j_33_force_checked : ObeliskDictionary.evalForce fw_33 0 fq_33 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_34_list : List Nat := read_none
def fw_34 (i : Fin 15) : Nat := fw_34_list.getD i.1 0
def fq_34_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_t2) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_edges))
def fq_34 (i : Fin 15) : Bool := (fq_34_nat_list.getD i.1 0) != 0
theorem j_34_force_checked : ObeliskDictionary.evalForce fw_34 0 fq_34 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_35_list : List Nat := read_none
def fw_35 (i : Fin 15) : Nat := fw_35_list.getD i.1 0
def fq_35_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_t2) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_edges))
def fq_35 (i : Fin 15) : Bool := (fq_35_nat_list.getD i.1 0) != 0
theorem j_35_force_checked : ObeliskDictionary.evalForce fw_35 0 fq_35 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_36_list : List Nat := read_none
def fw_36 (i : Fin 15) : Nat := fw_36_list.getD i.1 0
def fq_36_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_t2) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_edges))
def fq_36 (i : Fin 15) : Bool := (fq_36_nat_list.getD i.1 0) != 0
theorem j_36_force_checked : ObeliskDictionary.evalForce fw_36 0 fq_36 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms modelD_valid
#print axioms alg_I_verified
#print axioms alg_e01_verified
#print axioms alg_e02_verified
#print axioms alg_e03_verified
#print axioms alg_e04_verified
#print axioms alg_e05_verified
#print axioms alg_e12_verified
#print axioms alg_e13_verified
#print axioms alg_e14_verified
#print axioms alg_e15_verified
#print axioms alg_e23_verified
#print axioms alg_e24_verified
#print axioms alg_e25_verified
#print axioms alg_e34_verified
#print axioms alg_e35_verified
#print axioms alg_e45_verified
#print axioms alg_w01_verified
#print axioms alg_w02_verified
#print axioms alg_w03_verified
#print axioms alg_w04_verified
#print axioms alg_w05_verified
#print axioms alg_w12_verified
#print axioms alg_w13_verified
#print axioms alg_w14_verified
#print axioms alg_w15_verified
#print axioms alg_w23_verified
#print axioms alg_w24_verified
#print axioms alg_w25_verified
#print axioms alg_w34_verified
#print axioms alg_w35_verified
#print axioms alg_w45_verified
#print axioms alg_wBase_verified
#print axioms alg_v01_verified
#print axioms alg_v02_verified
#print axioms alg_v03_verified
#print axioms alg_v04_verified
#print axioms alg_v05_verified
#print axioms alg_v12_verified
#print axioms alg_v13_verified
#print axioms alg_v14_verified
#print axioms alg_v15_verified
#print axioms alg_v23_verified
#print axioms alg_v24_verified
#print axioms alg_v25_verified
#print axioms alg_v34_verified
#print axioms alg_v35_verified
#print axioms alg_v45_verified
#print axioms alg_vBase_verified
#print axioms alg_u01_verified
#print axioms alg_u02_verified
#print axioms alg_u03_verified
#print axioms alg_u04_verified
#print axioms alg_u05_verified
#print axioms alg_u12_verified
#print axioms alg_u13_verified
#print axioms alg_u14_verified
#print axioms alg_u15_verified
#print axioms alg_u23_verified
#print axioms alg_u24_verified
#print axioms alg_u25_verified
#print axioms alg_u34_verified
#print axioms alg_u35_verified
#print axioms alg_u45_verified
#print axioms alg_uBase_verified
#print axioms alg_t01_verified
#print axioms alg_t02_verified
#print axioms alg_t03_verified
#print axioms alg_t04_verified
#print axioms alg_t05_verified
#print axioms alg_t12_verified
#print axioms alg_t13_verified
#print axioms alg_t14_verified
#print axioms alg_t15_verified
#print axioms alg_t23_verified
#print axioms alg_t24_verified
#print axioms alg_t25_verified
#print axioms alg_t34_verified
#print axioms alg_t35_verified
#print axioms alg_t45_verified
#print axioms alg_tBase_verified
#print axioms j_0_perp_checked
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
#print axioms j_28_force_checked
#print axioms j_29_force_checked
#print axioms j_30_force_checked
#print axioms j_31_force_checked
#print axioms j_32_force_checked
#print axioms j_33_force_checked
#print axioms j_34_force_checked
#print axioms j_35_force_checked
#print axioms j_36_force_checked
end Cert_TwoReturns
