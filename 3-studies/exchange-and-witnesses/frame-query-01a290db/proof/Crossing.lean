import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Crossing
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_Z : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_Z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_Z) = [false, false] := by decide

def alg_F : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_F_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_F) = [true, true] := by decide

def alg_p012 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_Z (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))))
theorem alg_p012_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p012) = [true, false] := by decide

def alg_c012 : Bool := (ObeliskDictionary.pairD modelD alg_F alg_p012)
theorem alg_c012_verified : alg_c012 = true := by decide

def alg_l012 : Bool := (ObeliskDictionary.pairD modelD alg_Z (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_l012_verified : alg_l012 = false := by decide

def alg_r012 : Bool := (ObeliskDictionary.pairD modelD alg_Z (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_r012_verified : alg_r012 = false := by decide

def alg_p013 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_Z (ObeliskDictionary.turnProfile modelD alg_F (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))))
theorem alg_p013_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p013) = [true, true] := by decide

def alg_c013 : Bool := (ObeliskDictionary.pairD modelD alg_F alg_p013)
theorem alg_c013_verified : alg_c013 = false := by decide

def alg_l013 : Bool := (ObeliskDictionary.pairD modelD alg_Z (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_l013_verified : alg_l013 = false := by decide

def alg_r013 : Bool := (ObeliskDictionary.pairD modelD alg_Z alg_F)
theorem alg_r013_verified : alg_r013 = false := by decide

def alg_p021 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_Z (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))))
theorem alg_p021_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p021) = [true, false] := by decide

def alg_c021 : Bool := (ObeliskDictionary.pairD modelD alg_F alg_p021)
theorem alg_c021_verified : alg_c021 = true := by decide

def alg_l021 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_l021_verified : alg_l021 = true := by decide

def alg_r021 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_Z)
theorem alg_r021_verified : alg_r021 = false := by decide

def alg_p031 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_F (ObeliskDictionary.turnProfile modelD alg_Z (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))))
theorem alg_p031_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p031) = [true, true] := by decide

def alg_c031 : Bool := (ObeliskDictionary.pairD modelD alg_F alg_p031)
theorem alg_c031_verified : alg_c031 = false := by decide

def alg_l031 : Bool := (ObeliskDictionary.pairD modelD alg_F (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_l031_verified : alg_l031 = true := by decide

def alg_r031 : Bool := (ObeliskDictionary.pairD modelD alg_F alg_Z)
theorem alg_r031_verified : alg_r031 = false := by decide

def alg_p102 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_Z (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))))
theorem alg_p102_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p102) = [true, false] := by decide

def alg_c102 : Bool := (ObeliskDictionary.pairD modelD alg_F alg_p102)
theorem alg_c102_verified : alg_c102 = true := by decide

def alg_l102 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_Z)
theorem alg_l102_verified : alg_l102 = false := by decide

def alg_r102 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_r102_verified : alg_r102 = true := by decide

def alg_p103 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_Z (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_F (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))))
theorem alg_p103_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p103) = [true, true] := by decide

def alg_c103 : Bool := (ObeliskDictionary.pairD modelD alg_F alg_p103)
theorem alg_c103_verified : alg_c103 = false := by decide

def alg_l103 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_Z)
theorem alg_l103_verified : alg_l103 = false := by decide

def alg_r103 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_F)
theorem alg_r103_verified : alg_r103 = true := by decide

def alg_p120 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_Z (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))))
theorem alg_p120_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p120) = [true, true] := by decide

def alg_c120 : Bool := (ObeliskDictionary.pairD modelD alg_F alg_p120)
theorem alg_c120_verified : alg_c120 = false := by decide

def alg_l120 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_Z)
theorem alg_l120_verified : alg_l120 = false := by decide

def alg_r120 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_r120_verified : alg_r120 = true := by decide

def alg_p123 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_Z (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_F (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))))
theorem alg_p123_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p123) = [true, false] := by decide

def alg_c123 : Bool := (ObeliskDictionary.pairD modelD alg_F alg_p123)
theorem alg_c123_verified : alg_c123 = true := by decide

def alg_l123 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_Z)
theorem alg_l123_verified : alg_l123 = false := by decide

def alg_r123 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_F)
theorem alg_r123_verified : alg_r123 = true := by decide

def alg_p130 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_Z (ObeliskDictionary.turnProfile modelD alg_F (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))))
theorem alg_p130_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p130) = [true, false] := by decide

def alg_c130 : Bool := (ObeliskDictionary.pairD modelD alg_F alg_p130)
theorem alg_c130_verified : alg_c130 = true := by decide

def alg_l130 : Bool := (ObeliskDictionary.pairD modelD alg_F alg_Z)
theorem alg_l130_verified : alg_l130 = false := by decide

def alg_r130 : Bool := (ObeliskDictionary.pairD modelD alg_F (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_r130_verified : alg_r130 = true := by decide

def alg_p132 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_Z (ObeliskDictionary.turnProfile modelD alg_F (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))))
theorem alg_p132_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p132) = [true, true] := by decide

def alg_c132 : Bool := (ObeliskDictionary.pairD modelD alg_F alg_p132)
theorem alg_c132_verified : alg_c132 = false := by decide

def alg_l132 : Bool := (ObeliskDictionary.pairD modelD alg_F alg_Z)
theorem alg_l132_verified : alg_l132 = false := by decide

def alg_r132 : Bool := (ObeliskDictionary.pairD modelD alg_F (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_r132_verified : alg_r132 = true := by decide

def alg_p201 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_Z (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))))
theorem alg_p201_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p201) = [true, true] := by decide

def alg_c201 : Bool := (ObeliskDictionary.pairD modelD alg_F alg_p201)
theorem alg_c201_verified : alg_c201 = false := by decide

def alg_l201 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_l201_verified : alg_l201 = true := by decide

def alg_r201 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_Z)
theorem alg_r201_verified : alg_r201 = false := by decide

def alg_p210 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_Z (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))))
theorem alg_p210_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p210) = [true, true] := by decide

def alg_c210 : Bool := (ObeliskDictionary.pairD modelD alg_F alg_p210)
theorem alg_c210_verified : alg_c210 = false := by decide

def alg_l210 : Bool := (ObeliskDictionary.pairD modelD alg_Z (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_l210_verified : alg_l210 = false := by decide

def alg_r210 : Bool := (ObeliskDictionary.pairD modelD alg_Z (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_r210_verified : alg_r210 = false := by decide

def alg_p213 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_Z (ObeliskDictionary.turnProfile modelD alg_F (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))))
theorem alg_p213_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p213) = [true, false] := by decide

def alg_c213 : Bool := (ObeliskDictionary.pairD modelD alg_F alg_p213)
theorem alg_c213_verified : alg_c213 = true := by decide

def alg_l213 : Bool := (ObeliskDictionary.pairD modelD alg_Z (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_l213_verified : alg_l213 = false := by decide

def alg_r213 : Bool := (ObeliskDictionary.pairD modelD alg_Z alg_F)
theorem alg_r213_verified : alg_r213 = false := by decide

def alg_p231 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_F (ObeliskDictionary.turnProfile modelD alg_Z (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))))
theorem alg_p231_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p231) = [true, false] := by decide

def alg_c231 : Bool := (ObeliskDictionary.pairD modelD alg_F alg_p231)
theorem alg_c231_verified : alg_c231 = true := by decide

def alg_l231 : Bool := (ObeliskDictionary.pairD modelD alg_F (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_l231_verified : alg_l231 = true := by decide

def alg_r231 : Bool := (ObeliskDictionary.pairD modelD alg_F alg_Z)
theorem alg_r231_verified : alg_r231 = false := by decide

def alg_p301 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_F (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_Z (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))))
theorem alg_p301_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p301) = [true, false] := by decide

def alg_c301 : Bool := (ObeliskDictionary.pairD modelD alg_F alg_p301)
theorem alg_c301_verified : alg_c301 = true := by decide

def alg_l301 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_F)
theorem alg_l301_verified : alg_l301 = true := by decide

def alg_r301 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_Z)
theorem alg_r301_verified : alg_r301 = false := by decide

def alg_p310 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_F (ObeliskDictionary.turnProfile modelD alg_Z (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))))
theorem alg_p310_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p310) = [true, false] := by decide

def alg_c310 : Bool := (ObeliskDictionary.pairD modelD alg_F alg_p310)
theorem alg_c310_verified : alg_c310 = true := by decide

def alg_l310 : Bool := (ObeliskDictionary.pairD modelD alg_Z alg_F)
theorem alg_l310_verified : alg_l310 = false := by decide

def alg_r310 : Bool := (ObeliskDictionary.pairD modelD alg_Z (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_r310_verified : alg_r310 = false := by decide

def alg_p312 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_F (ObeliskDictionary.turnProfile modelD alg_Z (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))))
theorem alg_p312_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p312) = [true, true] := by decide

def alg_c312 : Bool := (ObeliskDictionary.pairD modelD alg_F alg_p312)
theorem alg_c312_verified : alg_c312 = false := by decide

def alg_l312 : Bool := (ObeliskDictionary.pairD modelD alg_Z alg_F)
theorem alg_l312_verified : alg_l312 = false := by decide

def alg_r312 : Bool := (ObeliskDictionary.pairD modelD alg_Z (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_r312_verified : alg_r312 = false := by decide

def alg_p321 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_F (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_Z (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))))
theorem alg_p321_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p321) = [true, true] := by decide

def alg_c321 : Bool := (ObeliskDictionary.pairD modelD alg_F alg_p321)
theorem alg_c321_verified : alg_c321 = false := by decide

def alg_l321 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_F)
theorem alg_l321_verified : alg_l321 = true := by decide

def alg_r321 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_Z)
theorem alg_r321_verified : alg_r321 = false := by decide

def case_triples : List (List (Fin 2 → Bool)) := [[(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))], [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_Z, alg_F], [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_Z], [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_F, alg_Z], [alg_Z, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))], [alg_Z, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_F], [alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))], [alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F], [alg_Z, alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))], [alg_Z, alg_F, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))], [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_Z], [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_Z, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))], [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_Z, alg_F], [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F, alg_Z], [alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_Z], [alg_F, alg_Z, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))], [alg_F, alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))], [alg_F, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_Z]]

def read_incident : List Nat := (ObeliskDictionary.packJointReadings [[(if alg_l012 then 1 else 0), (if alg_l013 then 1 else 0), (if alg_l021 then 1 else 0), (if alg_l031 then 1 else 0), (if alg_l102 then 1 else 0), (if alg_l103 then 1 else 0), (if alg_l120 then 1 else 0), (if alg_l123 then 1 else 0), (if alg_l130 then 1 else 0), (if alg_l132 then 1 else 0), (if alg_l201 then 1 else 0), (if alg_l210 then 1 else 0), (if alg_l213 then 1 else 0), (if alg_l231 then 1 else 0), (if alg_l301 then 1 else 0), (if alg_l310 then 1 else 0), (if alg_l312 then 1 else 0), (if alg_l321 then 1 else 0)], [(if alg_r012 then 1 else 0), (if alg_r013 then 1 else 0), (if alg_r021 then 1 else 0), (if alg_r031 then 1 else 0), (if alg_r102 then 1 else 0), (if alg_r103 then 1 else 0), (if alg_r120 then 1 else 0), (if alg_r123 then 1 else 0), (if alg_r130 then 1 else 0), (if alg_r132 then 1 else 0), (if alg_r201 then 1 else 0), (if alg_r210 then 1 else 0), (if alg_r213 then 1 else 0), (if alg_r231 then 1 else 0), (if alg_r301 then 1 else 0), (if alg_r310 then 1 else 0), (if alg_r312 then 1 else 0), (if alg_r321 then 1 else 0)]] 18)

def read_eligible : List Nat := (ObeliskDictionary.otherNatLists [(if alg_l012 then 1 else 0), (if alg_l013 then 1 else 0), (if alg_l021 then 1 else 0), (if alg_l031 then 1 else 0), (if alg_l102 then 1 else 0), (if alg_l103 then 1 else 0), (if alg_l120 then 1 else 0), (if alg_l123 then 1 else 0), (if alg_l130 then 1 else 0), (if alg_l132 then 1 else 0), (if alg_l201 then 1 else 0), (if alg_l210 then 1 else 0), (if alg_l213 then 1 else 0), (if alg_l231 then 1 else 0), (if alg_l301 then 1 else 0), (if alg_l310 then 1 else 0), (if alg_l312 then 1 else 0), (if alg_l321 then 1 else 0)] [(if alg_r012 then 1 else 0), (if alg_r013 then 1 else 0), (if alg_r021 then 1 else 0), (if alg_r031 then 1 else 0), (if alg_r102 then 1 else 0), (if alg_r103 then 1 else 0), (if alg_r120 then 1 else 0), (if alg_r123 then 1 else 0), (if alg_r130 then 1 else 0), (if alg_r132 then 1 else 0), (if alg_r201 then 1 else 0), (if alg_r210 then 1 else 0), (if alg_r213 then 1 else 0), (if alg_r231 then 1 else 0), (if alg_r301 then 1 else 0), (if alg_r310 then 1 else 0), (if alg_r312 then 1 else 0), (if alg_r321 then 1 else 0)])

def read_grant : List Nat := (ObeliskDictionary.changeNatLists read_eligible [(if alg_c012 then 1 else 0), (if alg_c013 then 1 else 0), (if alg_c021 then 1 else 0), (if alg_c031 then 1 else 0), (if alg_c102 then 1 else 0), (if alg_c103 then 1 else 0), (if alg_c120 then 1 else 0), (if alg_c123 then 1 else 0), (if alg_c130 then 1 else 0), (if alg_c132 then 1 else 0), (if alg_c201 then 1 else 0), (if alg_c210 then 1 else 0), (if alg_c213 then 1 else 0), (if alg_c231 then 1 else 0), (if alg_c301 then 1 else 0), (if alg_c310 then 1 else 0), (if alg_c312 then 1 else 0), (if alg_c321 then 1 else 0)])

def read_localState : List Nat := (ObeliskDictionary.packJointReadings [read_incident, [(if alg_c012 then 1 else 0), (if alg_c013 then 1 else 0), (if alg_c021 then 1 else 0), (if alg_c031 then 1 else 0), (if alg_c102 then 1 else 0), (if alg_c103 then 1 else 0), (if alg_c120 then 1 else 0), (if alg_c123 then 1 else 0), (if alg_c130 then 1 else 0), (if alg_c132 then 1 else 0), (if alg_c201 then 1 else 0), (if alg_c210 then 1 else 0), (if alg_c213 then 1 else 0), (if alg_c231 then 1 else 0), (if alg_c301 then 1 else 0), (if alg_c310 then 1 else 0), (if alg_c312 then 1 else 0), (if alg_c321 then 1 else 0)]] 18)

def read_zeroRead : List Nat := (ObeliskDictionary.otherNatLists [(if alg_c012 then 1 else 0), (if alg_c013 then 1 else 0), (if alg_c021 then 1 else 0), (if alg_c031 then 1 else 0), (if alg_c102 then 1 else 0), (if alg_c103 then 1 else 0), (if alg_c120 then 1 else 0), (if alg_c123 then 1 else 0), (if alg_c130 then 1 else 0), (if alg_c132 then 1 else 0), (if alg_c201 then 1 else 0), (if alg_c210 then 1 else 0), (if alg_c213 then 1 else 0), (if alg_c231 then 1 else 0), (if alg_c301 then 1 else 0), (if alg_c310 then 1 else 0), (if alg_c312 then 1 else 0), (if alg_c321 then 1 else 0)] [(if alg_c012 then 1 else 0), (if alg_c013 then 1 else 0), (if alg_c021 then 1 else 0), (if alg_c031 then 1 else 0), (if alg_c102 then 1 else 0), (if alg_c103 then 1 else 0), (if alg_c120 then 1 else 0), (if alg_c123 then 1 else 0), (if alg_c130 then 1 else 0), (if alg_c132 then 1 else 0), (if alg_c201 then 1 else 0), (if alg_c210 then 1 else 0), (if alg_c213 then 1 else 0), (if alg_c231 then 1 else 0), (if alg_c301 then 1 else 0), (if alg_c310 then 1 else 0), (if alg_c312 then 1 else 0), (if alg_c321 then 1 else 0)])

def read_flips : List Nat := (ObeliskDictionary.otherNatLists [(if alg_c210 then 1 else 0), (if alg_c213 then 1 else 0), (if alg_c201 then 1 else 0), (if alg_c231 then 1 else 0), (if alg_c120 then 1 else 0), (if alg_c123 then 1 else 0), (if alg_c102 then 1 else 0), (if alg_c103 then 1 else 0), (if alg_c132 then 1 else 0), (if alg_c130 then 1 else 0), (if alg_c021 then 1 else 0), (if alg_c012 then 1 else 0), (if alg_c013 then 1 else 0), (if alg_c031 then 1 else 0), (if alg_c321 then 1 else 0), (if alg_c312 then 1 else 0), (if alg_c310 then 1 else 0), (if alg_c301 then 1 else 0)] [(if alg_c012 then 1 else 0), (if alg_c013 then 1 else 0), (if alg_c021 then 1 else 0), (if alg_c031 then 1 else 0), (if alg_c102 then 1 else 0), (if alg_c103 then 1 else 0), (if alg_c120 then 1 else 0), (if alg_c123 then 1 else 0), (if alg_c130 then 1 else 0), (if alg_c132 then 1 else 0), (if alg_c201 then 1 else 0), (if alg_c210 then 1 else 0), (if alg_c213 then 1 else 0), (if alg_c231 then 1 else 0), (if alg_c301 then 1 else 0), (if alg_c310 then 1 else 0), (if alg_c312 then 1 else 0), (if alg_c321 then 1 else 0)])

def read_counter : List Nat := (ObeliskDictionary.changeNatLists read_eligible [(if alg_c210 then 1 else 0), (if alg_c213 then 1 else 0), (if alg_c201 then 1 else 0), (if alg_c231 then 1 else 0), (if alg_c120 then 1 else 0), (if alg_c123 then 1 else 0), (if alg_c102 then 1 else 0), (if alg_c103 then 1 else 0), (if alg_c132 then 1 else 0), (if alg_c130 then 1 else 0), (if alg_c021 then 1 else 0), (if alg_c012 then 1 else 0), (if alg_c013 then 1 else 0), (if alg_c031 then 1 else 0), (if alg_c321 then 1 else 0), (if alg_c312 then 1 else 0), (if alg_c310 then 1 else 0), (if alg_c301 then 1 else 0)])

def read_gap : List Nat := (ObeliskDictionary.otherNatLists read_grant read_counter)

def read_internalQ : List Nat := (ObeliskDictionary.compileNerodeClasses 18 read_eligible [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [1])))])

def read_grantQ : List Nat := (ObeliskDictionary.compileNerodeClasses 18 read_grant [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [1])))])

def read_priorQ : List Nat := (ObeliskDictionary.compileNerodeClasses 18 read_localState [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [1])))])

def fw_0_list : List Nat := read_zeroRead
def fw_0 (i : Fin 18) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_flips
def fq_0 (i : Fin 18) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := read_eligible
def fw_1 (i : Fin 18) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := read_gap
def fq_1 (i : Fin 18) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def dreads_cols_2 : List (List Nat) := [[(if alg_l012 then 1 else 0), (if alg_l013 then 1 else 0), (if alg_l021 then 1 else 0), (if alg_l031 then 1 else 0), (if alg_l102 then 1 else 0), (if alg_l103 then 1 else 0), (if alg_l120 then 1 else 0), (if alg_l123 then 1 else 0), (if alg_l130 then 1 else 0), (if alg_l132 then 1 else 0), (if alg_l201 then 1 else 0), (if alg_l210 then 1 else 0), (if alg_l213 then 1 else 0), (if alg_l231 then 1 else 0), (if alg_l301 then 1 else 0), (if alg_l310 then 1 else 0), (if alg_l312 then 1 else 0), (if alg_l321 then 1 else 0)], [(if alg_r012 then 1 else 0), (if alg_r013 then 1 else 0), (if alg_r021 then 1 else 0), (if alg_r031 then 1 else 0), (if alg_r102 then 1 else 0), (if alg_r103 then 1 else 0), (if alg_r120 then 1 else 0), (if alg_r123 then 1 else 0), (if alg_r130 then 1 else 0), (if alg_r132 then 1 else 0), (if alg_r201 then 1 else 0), (if alg_r210 then 1 else 0), (if alg_r213 then 1 else 0), (if alg_r231 then 1 else 0), (if alg_r301 then 1 else 0), (if alg_r310 then 1 else 0), (if alg_r312 then 1 else 0), (if alg_r321 then 1 else 0)], [(if alg_c012 then 1 else 0), (if alg_c013 then 1 else 0), (if alg_c021 then 1 else 0), (if alg_c031 then 1 else 0), (if alg_c102 then 1 else 0), (if alg_c103 then 1 else 0), (if alg_c120 then 1 else 0), (if alg_c123 then 1 else 0), (if alg_c130 then 1 else 0), (if alg_c132 then 1 else 0), (if alg_c201 then 1 else 0), (if alg_c210 then 1 else 0), (if alg_c213 then 1 else 0), (if alg_c231 then 1 else 0), (if alg_c301 then 1 else 0), (if alg_c310 then 1 else 0), (if alg_c312 then 1 else 0), (if alg_c321 then 1 else 0)]]
def dreads_2 (x : Fin 18) (r : Fin 3) : Bool := ((dreads_cols_2.getD r.1 []).getD x.1 0) != 0
def dtgt_2_nat_list : List Nat := read_grant
def dtgt_2 (i : Fin 18) : Bool := (dtgt_2_nat_list.getD i.1 0) != 0
def dform_2 : ObeliskDictionary.Formula 3 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.bit false)))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3))))) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.bit false)))))))
theorem j_2_derive_proved : ∀ x : Fin 18, dform_2.eval (dreads_2 x) = dtgt_2 x := by decide

def dreads_cols_3 : List (List Nat) := [[(if alg_l012 then 1 else 0), (if alg_l013 then 1 else 0), (if alg_l021 then 1 else 0), (if alg_l031 then 1 else 0), (if alg_l102 then 1 else 0), (if alg_l103 then 1 else 0), (if alg_l120 then 1 else 0), (if alg_l123 then 1 else 0), (if alg_l130 then 1 else 0), (if alg_l132 then 1 else 0), (if alg_l201 then 1 else 0), (if alg_l210 then 1 else 0), (if alg_l213 then 1 else 0), (if alg_l231 then 1 else 0), (if alg_l301 then 1 else 0), (if alg_l310 then 1 else 0), (if alg_l312 then 1 else 0), (if alg_l321 then 1 else 0)], [(if alg_r012 then 1 else 0), (if alg_r013 then 1 else 0), (if alg_r021 then 1 else 0), (if alg_r031 then 1 else 0), (if alg_r102 then 1 else 0), (if alg_r103 then 1 else 0), (if alg_r120 then 1 else 0), (if alg_r123 then 1 else 0), (if alg_r130 then 1 else 0), (if alg_r132 then 1 else 0), (if alg_r201 then 1 else 0), (if alg_r210 then 1 else 0), (if alg_r213 then 1 else 0), (if alg_r231 then 1 else 0), (if alg_r301 then 1 else 0), (if alg_r310 then 1 else 0), (if alg_r312 then 1 else 0), (if alg_r321 then 1 else 0)]]
def dreads_3 (x : Fin 18) (r : Fin 2) : Bool := ((dreads_cols_3.getD r.1 []).getD x.1 0) != 0
def dtgt_3_nat_list : List Nat := read_grant
def dtgt_3 (i : Fin 18) : Bool := (dtgt_3_nat_list.getD i.1 0) != 0
theorem j_3_derive_refuted : (∀ r : Fin 2, dreads_3 ⟨2, by decide⟩ r = dreads_3 ⟨3, by decide⟩ r) ∧ dtgt_3 ⟨2, by decide⟩ ≠ dtgt_3 ⟨3, by decide⟩ := by decide

def w_4_0_list : List Bool := [false, false, true, true, false, false, false, false, false, false, true, false, false, true, true, false, false, true]
def w_4_0 (i : Fin 18) : Bool := w_4_0_list.getD i.1 false
def w_4_1_list : List Bool := [false, false, false, false, true, true, true, true, true, true, false, false, false, false, false, false, false, false]
def w_4_1 (i : Fin 18) : Bool := w_4_1_list.getD i.1 false
def w_4_2_list : List Bool := [true, false, true, false, true, false, false, true, true, false, false, false, true, true, true, true, false, false]
def w_4_2 (i : Fin 18) : Bool := w_4_2_list.getD i.1 false
def w_4_3 (x : Fin 18) : Bool := (xor false (w_4_2 x)) && (xor (xor (xor true (w_4_0 x)) (w_4_1 x)) (w_4_2 x))
def tgt_4_0_list : List Bool := [false, false, true, false, true, false, false, true, true, false, false, false, false, true, true, false, false, false]
def tgt_4_0 (i : Fin 18) : Bool := tgt_4_0_list.getD i.1 false
def out_4_0 (x : Fin 18) : Bool := (xor false (w_4_3 x))
theorem j_4_build_target_0 : out_4_0 = tgt_4_0 := checkBoolEq_sound rfl

def bw_5_0_list : List Bool := [false, false, true, true, false, false, false, false, false, false, true, false, false, true, true, false, false, true]
def bw_5_0 (i : Fin 18) : Bool := bw_5_0_list.getD i.1 false
def bw_5_1_list : List Bool := [false, false, false, false, true, true, true, true, true, true, false, false, false, false, false, false, false, false]
def bw_5_1 (i : Fin 18) : Bool := bw_5_1_list.getD i.1 false
def bw_5_2_list : List Bool := [true, false, true, false, true, false, false, true, true, false, false, false, true, true, true, true, false, false]
def bw_5_2 (i : Fin 18) : Bool := bw_5_2_list.getD i.1 false
def ftgt_5_list : List Bool := [false, false, true, false, true, false, false, true, true, false, false, false, false, true, true, false, false, false]
def ftgt_5 (i : Fin 18) : Bool := ftgt_5_list.getD i.1 false
inductive Bank_5 : (Fin 18 → Bool) → Prop where
  | w0 : Bank_5 bw_5_0
  | w1 : Bank_5 bw_5_1
  | w2 : Bank_5 bw_5_2
def cancelS_5 : List (Fin 18) := [(⟨0, by decide⟩ : Fin 18), (⟨1, by decide⟩ : Fin 18), (⟨2, by decide⟩ : Fin 18), (⟨3, by decide⟩ : Fin 18)]
theorem j_5_build0_refuted : ¬ InAffine Bank_5 ftgt_5 := by
  apply cancellation_refutes_free_build cancelS_5 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def r_6_list : List Nat := read_incident
def r_6 (i : Fin 18) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := [(if alg_c012 then 1 else 0), (if alg_c013 then 1 else 0), (if alg_c021 then 1 else 0), (if alg_c031 then 1 else 0), (if alg_c102 then 1 else 0), (if alg_c103 then 1 else 0), (if alg_c120 then 1 else 0), (if alg_c123 then 1 else 0), (if alg_c130 then 1 else 0), (if alg_c132 then 1 else 0), (if alg_c201 then 1 else 0), (if alg_c210 then 1 else 0), (if alg_c213 then 1 else 0), (if alg_c231 then 1 else 0), (if alg_c301 then 1 else 0), (if alg_c310 then 1 else 0), (if alg_c312 then 1 else 0), (if alg_c321 then 1 else 0)]
def q_6 (i : Fin 18) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_refuted : ¬ ObeliskUnified.Covers r_6 q_6 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 18)) (y := (⟨1, by decide⟩ : Fin 18)) rfl (by decide) ((fibre_iff r_6 q_6).mpr h)

def fw_7_list : List Nat := read_eligible
def fw_7 (i : Fin 18) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := read_grant
def fq_7 (i : Fin 18) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = (ObeliskDictionary.ForceVal.free 3 2) := by decide

def fw_8_list : List Nat := read_eligible
def fw_8 (i : Fin 18) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := read_grant
def fq_8 (i : Fin 18) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def ccls_9_list : List Nat := (ObeliskDictionary.compileNerodeClasses 18 read_eligible [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [1])))])
def ccls_9 (i : Fin 18) : Nat := ccls_9_list.getD i.1 0
def cview_9_list : List Nat := read_eligible
def cview_9 (i : Fin 18) : Nat := cview_9_list.getD i.1 0
def en_fns_cm_9 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_9 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [1])))]
def mach_cm_9 : Machine (Fin 18) (Fin 2) where
  enabled s a := (en_fns_cm_9.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_9.getD a.1 (fun x => x)) s.1) % 18, Nat.mod_lt _ (by decide)⟩
def rec_cm_9_list : List Nat := (ObeliskDictionary.compileNerodeClasses 18 read_eligible [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [1])))])
def rec_cm_9 (i : Fin 18) : Nat := rec_cm_9_list.getD i.1 0
def lab_cm_9_list : List Nat := [0, 1]
def lab_cm_9 (i : Fin 2) : Nat := lab_cm_9_list.getD i.1 0
theorem j_9_compile_checked : ObeliskDictionary.countDistinctNat ccls_9_list = 3 ∧ ObeliskUnified.Covers ccls_9 cview_9 ∧ Reusable mach_cm_9 rec_cm_9 lab_cm_9 :=
  ⟨by decide, ⟨(fibre_iff ccls_9 cview_9).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def ccls_10_list : List Nat := (ObeliskDictionary.compileNerodeClasses 18 read_grant [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [1])))])
def ccls_10 (i : Fin 18) : Nat := ccls_10_list.getD i.1 0
def cview_10_list : List Nat := read_grant
def cview_10 (i : Fin 18) : Nat := cview_10_list.getD i.1 0
def en_fns_cm_10 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_10 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [1])))]
def mach_cm_10 : Machine (Fin 18) (Fin 2) where
  enabled s a := (en_fns_cm_10.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_10.getD a.1 (fun x => x)) s.1) % 18, Nat.mod_lt _ (by decide)⟩
def rec_cm_10_list : List Nat := (ObeliskDictionary.compileNerodeClasses 18 read_grant [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [1])))])
def rec_cm_10 (i : Fin 18) : Nat := rec_cm_10_list.getD i.1 0
def lab_cm_10_list : List Nat := [0, 1]
def lab_cm_10 (i : Fin 2) : Nat := lab_cm_10_list.getD i.1 0
theorem j_10_compile_checked : ObeliskDictionary.countDistinctNat ccls_10_list = 4 ∧ ObeliskUnified.Covers ccls_10 cview_10 ∧ Reusable mach_cm_10 rec_cm_10 lab_cm_10 :=
  ⟨by decide, ⟨(fibre_iff ccls_10 cview_10).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def ccls_11_list : List Nat := (ObeliskDictionary.compileNerodeClasses 18 read_localState [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [1])))])
def ccls_11 (i : Fin 18) : Nat := ccls_11_list.getD i.1 0
def cview_11_list : List Nat := read_localState
def cview_11 (i : Fin 18) : Nat := cview_11_list.getD i.1 0
def en_fns_cm_11 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_11 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [1])))]
def mach_cm_11 : Machine (Fin 18) (Fin 2) where
  enabled s a := (en_fns_cm_11.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_11.getD a.1 (fun x => x)) s.1) % 18, Nat.mod_lt _ (by decide)⟩
def rec_cm_11_list : List Nat := (ObeliskDictionary.compileNerodeClasses 18 read_localState [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [1])))])
def rec_cm_11 (i : Fin 18) : Nat := rec_cm_11_list.getD i.1 0
def lab_cm_11_list : List Nat := [0, 1]
def lab_cm_11 (i : Fin 2) : Nat := lab_cm_11_list.getD i.1 0
theorem j_11_compile_checked : ObeliskDictionary.countDistinctNat ccls_11_list = 6 ∧ ObeliskUnified.Covers ccls_11 cview_11 ∧ Reusable mach_cm_11 rec_cm_11 lab_cm_11 :=
  ⟨by decide, ⟨(fibre_iff ccls_11 cview_11).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def en_fns_12 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_12 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [1])))]
def mach_12 : Machine (Fin 18) (Fin 2) where
  enabled s a := (en_fns_12.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_12.getD a.1 (fun x => x)) s.1) % 18, Nat.mod_lt _ (by decide)⟩
def rec_12_list : List Nat := read_incident
def rec_12 (i : Fin 18) : Nat := rec_12_list.getD i.1 0
def lab_12_list : List Nat := [0, 1]
def lab_12 (i : Fin 2) : Nat := lab_12_list.getD i.1 0
theorem j_12_reuse_proved : Reusable mach_12 rec_12 lab_12 := checkReusable_sound rfl

def en_fns_13 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_13 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [1])))]
def mach_13 : Machine (Fin 18) (Fin 2) where
  enabled s a := (en_fns_13.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_13.getD a.1 (fun x => x)) s.1) % 18, Nat.mod_lt _ (by decide)⟩
def rec_13_list : List Nat := [(if alg_c012 then 1 else 0), (if alg_c013 then 1 else 0), (if alg_c021 then 1 else 0), (if alg_c031 then 1 else 0), (if alg_c102 then 1 else 0), (if alg_c103 then 1 else 0), (if alg_c120 then 1 else 0), (if alg_c123 then 1 else 0), (if alg_c130 then 1 else 0), (if alg_c132 then 1 else 0), (if alg_c201 then 1 else 0), (if alg_c210 then 1 else 0), (if alg_c213 then 1 else 0), (if alg_c231 then 1 else 0), (if alg_c301 then 1 else 0), (if alg_c310 then 1 else 0), (if alg_c312 then 1 else 0), (if alg_c321 then 1 else 0)]
def rec_13 (i : Fin 18) : Nat := rec_13_list.getD i.1 0
def lab_13_list : List Nat := [0, 1]
def lab_13 (i : Fin 2) : Nat := lab_13_list.getD i.1 0
theorem j_13_reuse_proved : Reusable mach_13 rec_13 lab_13 := checkReusable_sound rfl

def en_fns_14 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_14 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [1])))]
def mach_14 : Machine (Fin 18) (Fin 2) where
  enabled s a := (en_fns_14.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_14.getD a.1 (fun x => x)) s.1) % 18, Nat.mod_lt _ (by decide)⟩
def rec_14_list : List Nat := read_grant
def rec_14 (i : Fin 18) : Nat := rec_14_list.getD i.1 0
def lab_14_list : List Nat := [0, 1]
def lab_14 (i : Fin 2) : Nat := lab_14_list.getD i.1 0
theorem j_14_reuse_refuted : ¬ Reusable mach_14 rec_14 lab_14 :=
  reusable_not_of_witness ⟨0, by decide⟩ ⟨1, by decide⟩ ⟨0, by decide⟩ ⟨0, by decide⟩ rfl rfl rfl

def en_fns_15 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_15 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [1])))]
def mach_15 : Machine (Fin 18) (Fin 2) where
  enabled s a := (en_fns_15.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_15.getD a.1 (fun x => x)) s.1) % 18, Nat.mod_lt _ (by decide)⟩
def rec_15_list : List Nat := read_grantQ
def rec_15 (i : Fin 18) : Nat := rec_15_list.getD i.1 0
def lab_15_list : List Nat := [0, 1]
def lab_15 (i : Fin 2) : Nat := lab_15_list.getD i.1 0
theorem j_15_reuse_proved : Reusable mach_15 rec_15 lab_15 := checkReusable_sound rfl

def rw_16_list : List Nat := read_grantQ
def rw_16 (i : Fin 18) : Nat := rw_16_list.getD i.1 0
def rview_16_list : List Nat := read_grant
def rview_16 (i : Fin 18) : Nat := rview_16_list.getD i.1 0
def rtr_fns_16 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [1])))]
def rstep_16 (s : Fin 18) (a : Fin 2) : Fin 18 := ⟨((rtr_fns_16.getD a.1 (fun x => x)) s.1) % 18, Nat.mod_lt _ (by decide)⟩
theorem j_16_reversible_proved : ObeliskUnified.Covers rw_16 (ObeliskUnified.futureView rstep_16 rview_16) ∧ (∀ act x y, ObeliskUnified.Covers rw_16 (fun h => rw_16 (rstep_16 h act)) ∧ (rw_16 (rstep_16 x act) = rw_16 (rstep_16 y act) → rw_16 x = rw_16 y)) :=
  (ObeliskUnified.zero_record_reversible_iff rstep_16 rview_16 rw_16).mpr (by unfold ObeliskUnified.Covers; decide)

def rw_17_list : List Nat := read_priorQ
def rw_17 (i : Fin 18) : Nat := rw_17_list.getD i.1 0
def rview_17_list : List Nat := read_grant
def rview_17 (i : Fin 18) : Nat := rview_17_list.getD i.1 0
def rtr_fns_17 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [1])))]
def rstep_17 (s : Fin 18) (a : Fin 2) : Fin 18 := ⟨((rtr_fns_17.getD a.1 (fun x => x)) s.1) % 18, Nat.mod_lt _ (by decide)⟩
theorem j_17_reversible_proved : ObeliskUnified.Covers rw_17 (ObeliskUnified.futureView rstep_17 rview_17) ∧ (∀ act x y, ObeliskUnified.Covers rw_17 (fun h => rw_17 (rstep_17 h act)) ∧ (rw_17 (rstep_17 x act) = rw_17 (rstep_17 y act) → rw_17 x = rw_17 y)) :=
  (ObeliskUnified.zero_record_reversible_iff rstep_17 rview_17 rw_17).mpr (by unfold ObeliskUnified.Covers; decide)

def r_18_list : List Nat := read_internalQ
def r_18 (i : Fin 18) : Nat := r_18_list.getD i.1 0
def q_18_list : List Nat := [(if alg_c012 then 1 else 0), (if alg_c013 then 1 else 0), (if alg_c021 then 1 else 0), (if alg_c031 then 1 else 0), (if alg_c102 then 1 else 0), (if alg_c103 then 1 else 0), (if alg_c120 then 1 else 0), (if alg_c123 then 1 else 0), (if alg_c130 then 1 else 0), (if alg_c132 then 1 else 0), (if alg_c201 then 1 else 0), (if alg_c210 then 1 else 0), (if alg_c213 then 1 else 0), (if alg_c231 then 1 else 0), (if alg_c301 then 1 else 0), (if alg_c310 then 1 else 0), (if alg_c312 then 1 else 0), (if alg_c321 then 1 else 0)]
def q_18 (i : Fin 18) : Nat := q_18_list.getD i.1 0
theorem j_18_covers_refuted : ¬ ObeliskUnified.Covers r_18 q_18 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 18)) (y := (⟨1, by decide⟩ : Fin 18)) rfl (by decide) ((fibre_iff r_18 q_18).mpr h)

def r_19_list : List Nat := read_grantQ
def r_19 (i : Fin 18) : Nat := r_19_list.getD i.1 0
def q_19_list : List Nat := [(if alg_c012 then 1 else 0), (if alg_c013 then 1 else 0), (if alg_c021 then 1 else 0), (if alg_c031 then 1 else 0), (if alg_c102 then 1 else 0), (if alg_c103 then 1 else 0), (if alg_c120 then 1 else 0), (if alg_c123 then 1 else 0), (if alg_c130 then 1 else 0), (if alg_c132 then 1 else 0), (if alg_c201 then 1 else 0), (if alg_c210 then 1 else 0), (if alg_c213 then 1 else 0), (if alg_c231 then 1 else 0), (if alg_c301 then 1 else 0), (if alg_c310 then 1 else 0), (if alg_c312 then 1 else 0), (if alg_c321 then 1 else 0)]
def q_19 (i : Fin 18) : Nat := q_19_list.getD i.1 0
theorem j_19_covers_proved : ObeliskUnified.Covers r_19 q_19 := (fibre_iff r_19 q_19).mp (checkFibre_sound rfl)

def r_20_list : List Nat := read_priorQ
def r_20 (i : Fin 18) : Nat := r_20_list.getD i.1 0
def q_20_list : List Nat := read_grant
def q_20 (i : Fin 18) : Nat := q_20_list.getD i.1 0
theorem j_20_covers_proved : ObeliskUnified.Covers r_20 q_20 := (fibre_iff r_20 q_20).mp (checkFibre_sound rfl)

#print axioms modelD_valid
#print axioms alg_Z_verified
#print axioms alg_F_verified
#print axioms alg_p012_verified
#print axioms alg_c012_verified
#print axioms alg_l012_verified
#print axioms alg_r012_verified
#print axioms alg_p013_verified
#print axioms alg_c013_verified
#print axioms alg_l013_verified
#print axioms alg_r013_verified
#print axioms alg_p021_verified
#print axioms alg_c021_verified
#print axioms alg_l021_verified
#print axioms alg_r021_verified
#print axioms alg_p031_verified
#print axioms alg_c031_verified
#print axioms alg_l031_verified
#print axioms alg_r031_verified
#print axioms alg_p102_verified
#print axioms alg_c102_verified
#print axioms alg_l102_verified
#print axioms alg_r102_verified
#print axioms alg_p103_verified
#print axioms alg_c103_verified
#print axioms alg_l103_verified
#print axioms alg_r103_verified
#print axioms alg_p120_verified
#print axioms alg_c120_verified
#print axioms alg_l120_verified
#print axioms alg_r120_verified
#print axioms alg_p123_verified
#print axioms alg_c123_verified
#print axioms alg_l123_verified
#print axioms alg_r123_verified
#print axioms alg_p130_verified
#print axioms alg_c130_verified
#print axioms alg_l130_verified
#print axioms alg_r130_verified
#print axioms alg_p132_verified
#print axioms alg_c132_verified
#print axioms alg_l132_verified
#print axioms alg_r132_verified
#print axioms alg_p201_verified
#print axioms alg_c201_verified
#print axioms alg_l201_verified
#print axioms alg_r201_verified
#print axioms alg_p210_verified
#print axioms alg_c210_verified
#print axioms alg_l210_verified
#print axioms alg_r210_verified
#print axioms alg_p213_verified
#print axioms alg_c213_verified
#print axioms alg_l213_verified
#print axioms alg_r213_verified
#print axioms alg_p231_verified
#print axioms alg_c231_verified
#print axioms alg_l231_verified
#print axioms alg_r231_verified
#print axioms alg_p301_verified
#print axioms alg_c301_verified
#print axioms alg_l301_verified
#print axioms alg_r301_verified
#print axioms alg_p310_verified
#print axioms alg_c310_verified
#print axioms alg_l310_verified
#print axioms alg_r310_verified
#print axioms alg_p312_verified
#print axioms alg_c312_verified
#print axioms alg_l312_verified
#print axioms alg_r312_verified
#print axioms alg_p321_verified
#print axioms alg_c321_verified
#print axioms alg_l321_verified
#print axioms alg_r321_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_derive_proved
#print axioms j_3_derive_refuted
#print axioms j_4_build_target_0
#print axioms j_5_build0_refuted
#print axioms j_6_covers_refuted
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_compile_checked
#print axioms j_10_compile_checked
#print axioms j_11_compile_checked
#print axioms j_12_reuse_proved
#print axioms j_13_reuse_proved
#print axioms j_14_reuse_refuted
#print axioms j_15_reuse_proved
#print axioms j_16_reversible_proved
#print axioms j_17_reversible_proved
#print axioms j_18_covers_refuted
#print axioms j_19_covers_proved
#print axioms j_20_covers_proved
end Cert_Crossing
