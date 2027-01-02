import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Anchors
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

def case_slotE0 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_Z, alg_Z, alg_Z, alg_Z, alg_Z, alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F, alg_F, alg_F, alg_F]

def case_slotE1 : List (Fin 2 → Bool) := [alg_Z, alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F, alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_Z, alg_Z, alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_Z, alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]

def case_slotE2 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F, alg_Z, alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_Z, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_F, alg_Z, alg_Z, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_Z]

def case_slotM0 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_Z, alg_Z, alg_Z, alg_Z, alg_Z, alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F, alg_F, alg_F, alg_F]

def case_slotM1 : List (Fin 2 → Bool) := [alg_Z, alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F, alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_Z, alg_Z, alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_Z, alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]

def case_slotM2 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F, alg_Z, alg_Z, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_F, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_Z, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_F, alg_Z, alg_Z, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_Z]

def read_hE0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_slotE0)

def read_hE1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_slotE1)

def read_hE2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_slotE2)

def read_hM0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_slotM0)

def read_hM1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_slotM1)

def read_hM2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_slotM2)

def read_relational : List Nat := (ObeliskDictionary.packJointReadings [[(if alg_l012 then 1 else 0), (if alg_l013 then 1 else 0), (if alg_l021 then 1 else 0), (if alg_l031 then 1 else 0), (if alg_l102 then 1 else 0), (if alg_l103 then 1 else 0), (if alg_l120 then 1 else 0), (if alg_l123 then 1 else 0), (if alg_l130 then 1 else 0), (if alg_l132 then 1 else 0), (if alg_l201 then 1 else 0), (if alg_l210 then 1 else 0), (if alg_l213 then 1 else 0), (if alg_l231 then 1 else 0), (if alg_l301 then 1 else 0), (if alg_l310 then 1 else 0), (if alg_l312 then 1 else 0), (if alg_l321 then 1 else 0)], [(if alg_r012 then 1 else 0), (if alg_r013 then 1 else 0), (if alg_r021 then 1 else 0), (if alg_r031 then 1 else 0), (if alg_r102 then 1 else 0), (if alg_r103 then 1 else 0), (if alg_r120 then 1 else 0), (if alg_r123 then 1 else 0), (if alg_r130 then 1 else 0), (if alg_r132 then 1 else 0), (if alg_r201 then 1 else 0), (if alg_r210 then 1 else 0), (if alg_r213 then 1 else 0), (if alg_r231 then 1 else 0), (if alg_r301 then 1 else 0), (if alg_r310 then 1 else 0), (if alg_r312 then 1 else 0), (if alg_r321 then 1 else 0)]] 18)

def read_oneAxis : List Nat := (ObeliskDictionary.packJointReadings [[(if alg_l012 then 1 else 0), (if alg_l013 then 1 else 0), (if alg_l021 then 1 else 0), (if alg_l031 then 1 else 0), (if alg_l102 then 1 else 0), (if alg_l103 then 1 else 0), (if alg_l120 then 1 else 0), (if alg_l123 then 1 else 0), (if alg_l130 then 1 else 0), (if alg_l132 then 1 else 0), (if alg_l201 then 1 else 0), (if alg_l210 then 1 else 0), (if alg_l213 then 1 else 0), (if alg_l231 then 1 else 0), (if alg_l301 then 1 else 0), (if alg_l310 then 1 else 0), (if alg_l312 then 1 else 0), (if alg_l321 then 1 else 0)], [(if alg_r012 then 1 else 0), (if alg_r013 then 1 else 0), (if alg_r021 then 1 else 0), (if alg_r031 then 1 else 0), (if alg_r102 then 1 else 0), (if alg_r103 then 1 else 0), (if alg_r120 then 1 else 0), (if alg_r123 then 1 else 0), (if alg_r130 then 1 else 0), (if alg_r132 then 1 else 0), (if alg_r201 then 1 else 0), (if alg_r210 then 1 else 0), (if alg_r213 then 1 else 0), (if alg_r231 then 1 else 0), (if alg_r301 then 1 else 0), (if alg_r310 then 1 else 0), (if alg_r312 then 1 else 0), (if alg_r321 then 1 else 0)], read_hE0, read_hE1, read_hE2] 18)

def read_axes : List Nat := (ObeliskDictionary.packJointReadings [read_hE0, read_hE1, read_hE2, read_hM0, read_hM1, read_hM2] 18)

def read_relQ : List Nat := (ObeliskDictionary.compileNerodeClasses 18 read_relational [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [1])))])

def read_oneQ : List Nat := (ObeliskDictionary.compileNerodeClasses 18 read_oneAxis [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [1])))])

def read_bothQ : List Nat := (ObeliskDictionary.compileNerodeClasses 18 read_axes [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [1])))])

def ccls_0_list : List Nat := (ObeliskDictionary.compileNerodeClasses 18 read_relational [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [1])))])
def ccls_0 (i : Fin 18) : Nat := ccls_0_list.getD i.1 0
def cview_0_list : List Nat := read_relational
def cview_0 (i : Fin 18) : Nat := cview_0_list.getD i.1 0
def en_fns_cm_0 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_0 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [1])))]
def mach_cm_0 : Machine (Fin 18) (Fin 2) where
  enabled s a := (en_fns_cm_0.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_0.getD a.1 (fun x => x)) s.1) % 18, Nat.mod_lt _ (by decide)⟩
def rec_cm_0_list : List Nat := (ObeliskDictionary.compileNerodeClasses 18 read_relational [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [1])))])
def rec_cm_0 (i : Fin 18) : Nat := rec_cm_0_list.getD i.1 0
def lab_cm_0_list : List Nat := [0, 1]
def lab_cm_0 (i : Fin 2) : Nat := lab_cm_0_list.getD i.1 0
theorem j_0_compile_checked : ObeliskDictionary.countDistinctNat ccls_0_list = 3 ∧ ObeliskUnified.Covers ccls_0 cview_0 ∧ Reusable mach_cm_0 rec_cm_0 lab_cm_0 :=
  ⟨by decide, ⟨(fibre_iff ccls_0 cview_0).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def ccls_1_list : List Nat := (ObeliskDictionary.compileNerodeClasses 18 read_oneAxis [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [1])))])
def ccls_1 (i : Fin 18) : Nat := ccls_1_list.getD i.1 0
def cview_1_list : List Nat := read_oneAxis
def cview_1 (i : Fin 18) : Nat := cview_1_list.getD i.1 0
def en_fns_cm_1 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_1 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [1])))]
def mach_cm_1 : Machine (Fin 18) (Fin 2) where
  enabled s a := (en_fns_cm_1.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_1.getD a.1 (fun x => x)) s.1) % 18, Nat.mod_lt _ (by decide)⟩
def rec_cm_1_list : List Nat := (ObeliskDictionary.compileNerodeClasses 18 read_oneAxis [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [1])))])
def rec_cm_1 (i : Fin 18) : Nat := rec_cm_1_list.getD i.1 0
def lab_cm_1_list : List Nat := [0, 1]
def lab_cm_1 (i : Fin 2) : Nat := lab_cm_1_list.getD i.1 0
theorem j_1_compile_checked : ObeliskDictionary.countDistinctNat ccls_1_list = 9 ∧ ObeliskUnified.Covers ccls_1 cview_1 ∧ Reusable mach_cm_1 rec_cm_1 lab_cm_1 :=
  ⟨by decide, ⟨(fibre_iff ccls_1 cview_1).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def ccls_2_list : List Nat := (ObeliskDictionary.compileNerodeClasses 18 read_axes [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [1])))])
def ccls_2 (i : Fin 18) : Nat := ccls_2_list.getD i.1 0
def cview_2_list : List Nat := read_axes
def cview_2 (i : Fin 18) : Nat := cview_2_list.getD i.1 0
def en_fns_cm_2 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_2 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [1])))]
def mach_cm_2 : Machine (Fin 18) (Fin 2) where
  enabled s a := (en_fns_cm_2.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_2.getD a.1 (fun x => x)) s.1) % 18, Nat.mod_lt _ (by decide)⟩
def rec_cm_2_list : List Nat := (ObeliskDictionary.compileNerodeClasses 18 read_axes [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_triples (ObeliskDictionary.braidWord modelD (case_triples.getD s []) [1])))])
def rec_cm_2 (i : Fin 18) : Nat := rec_cm_2_list.getD i.1 0
def lab_cm_2_list : List Nat := [0, 1]
def lab_cm_2 (i : Fin 2) : Nat := lab_cm_2_list.getD i.1 0
theorem j_2_compile_checked : ObeliskDictionary.countDistinctNat ccls_2_list = 18 ∧ ObeliskUnified.Covers ccls_2 cview_2 ∧ Reusable mach_cm_2 rec_cm_2 lab_cm_2 :=
  ⟨by decide, ⟨(fibre_iff ccls_2 cview_2).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def r_3_list : List Nat := read_relQ
def r_3 (i : Fin 18) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [(if alg_c012 then 1 else 0), (if alg_c013 then 1 else 0), (if alg_c021 then 1 else 0), (if alg_c031 then 1 else 0), (if alg_c102 then 1 else 0), (if alg_c103 then 1 else 0), (if alg_c120 then 1 else 0), (if alg_c123 then 1 else 0), (if alg_c130 then 1 else 0), (if alg_c132 then 1 else 0), (if alg_c201 then 1 else 0), (if alg_c210 then 1 else 0), (if alg_c213 then 1 else 0), (if alg_c231 then 1 else 0), (if alg_c301 then 1 else 0), (if alg_c310 then 1 else 0), (if alg_c312 then 1 else 0), (if alg_c321 then 1 else 0)]
def q_3 (i : Fin 18) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_refuted : ¬ ObeliskUnified.Covers r_3 q_3 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 18)) (y := (⟨1, by decide⟩ : Fin 18)) rfl (by decide) ((fibre_iff r_3 q_3).mpr h)

def r_4_list : List Nat := read_oneQ
def r_4 (i : Fin 18) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [(if alg_c012 then 1 else 0), (if alg_c013 then 1 else 0), (if alg_c021 then 1 else 0), (if alg_c031 then 1 else 0), (if alg_c102 then 1 else 0), (if alg_c103 then 1 else 0), (if alg_c120 then 1 else 0), (if alg_c123 then 1 else 0), (if alg_c130 then 1 else 0), (if alg_c132 then 1 else 0), (if alg_c201 then 1 else 0), (if alg_c210 then 1 else 0), (if alg_c213 then 1 else 0), (if alg_c231 then 1 else 0), (if alg_c301 then 1 else 0), (if alg_c310 then 1 else 0), (if alg_c312 then 1 else 0), (if alg_c321 then 1 else 0)]
def q_4 (i : Fin 18) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 18)) (y := (⟨1, by decide⟩ : Fin 18)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def r_5_list : List Nat := read_bothQ
def r_5 (i : Fin 18) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := [(if alg_c012 then 1 else 0), (if alg_c013 then 1 else 0), (if alg_c021 then 1 else 0), (if alg_c031 then 1 else 0), (if alg_c102 then 1 else 0), (if alg_c103 then 1 else 0), (if alg_c120 then 1 else 0), (if alg_c123 then 1 else 0), (if alg_c130 then 1 else 0), (if alg_c132 then 1 else 0), (if alg_c201 then 1 else 0), (if alg_c210 then 1 else 0), (if alg_c213 then 1 else 0), (if alg_c231 then 1 else 0), (if alg_c301 then 1 else 0), (if alg_c310 then 1 else 0), (if alg_c312 then 1 else 0), (if alg_c321 then 1 else 0)]
def q_5 (i : Fin 18) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_proved : ObeliskUnified.Covers r_5 q_5 := (fibre_iff r_5 q_5).mp (checkFibre_sound rfl)

def dreads_cols_6 : List (List Nat) := [[(if alg_l012 then 1 else 0), (if alg_l013 then 1 else 0), (if alg_l021 then 1 else 0), (if alg_l031 then 1 else 0), (if alg_l102 then 1 else 0), (if alg_l103 then 1 else 0), (if alg_l120 then 1 else 0), (if alg_l123 then 1 else 0), (if alg_l130 then 1 else 0), (if alg_l132 then 1 else 0), (if alg_l201 then 1 else 0), (if alg_l210 then 1 else 0), (if alg_l213 then 1 else 0), (if alg_l231 then 1 else 0), (if alg_l301 then 1 else 0), (if alg_l310 then 1 else 0), (if alg_l312 then 1 else 0), (if alg_l321 then 1 else 0)], [(if alg_r012 then 1 else 0), (if alg_r013 then 1 else 0), (if alg_r021 then 1 else 0), (if alg_r031 then 1 else 0), (if alg_r102 then 1 else 0), (if alg_r103 then 1 else 0), (if alg_r120 then 1 else 0), (if alg_r123 then 1 else 0), (if alg_r130 then 1 else 0), (if alg_r132 then 1 else 0), (if alg_r201 then 1 else 0), (if alg_r210 then 1 else 0), (if alg_r213 then 1 else 0), (if alg_r231 then 1 else 0), (if alg_r301 then 1 else 0), (if alg_r310 then 1 else 0), (if alg_r312 then 1 else 0), (if alg_r321 then 1 else 0)], read_hE0, read_hE1, read_hE2]
def dreads_6 (x : Fin 18) (r : Fin 5) : Bool := ((dreads_cols_6.getD r.1 []).getD x.1 0) != 0
def dtgt_6_nat_list : List Nat := [(if alg_c012 then 1 else 0), (if alg_c013 then 1 else 0), (if alg_c021 then 1 else 0), (if alg_c031 then 1 else 0), (if alg_c102 then 1 else 0), (if alg_c103 then 1 else 0), (if alg_c120 then 1 else 0), (if alg_c123 then 1 else 0), (if alg_c130 then 1 else 0), (if alg_c132 then 1 else 0), (if alg_c201 then 1 else 0), (if alg_c210 then 1 else 0), (if alg_c213 then 1 else 0), (if alg_c231 then 1 else 0), (if alg_c301 then 1 else 0), (if alg_c310 then 1 else 0), (if alg_c312 then 1 else 0), (if alg_c321 then 1 else 0)]
def dtgt_6 (i : Fin 18) : Bool := (dtgt_6_nat_list.getD i.1 0) != 0
theorem j_6_derive_refuted : (∀ r : Fin 5, dreads_6 ⟨0, by decide⟩ r = dreads_6 ⟨1, by decide⟩ r) ∧ dtgt_6 ⟨0, by decide⟩ ≠ dtgt_6 ⟨1, by decide⟩ := by decide

def dreads_cols_7 : List (List Nat) := [read_hE0, read_hE1, read_hE2, read_hM0, read_hM1, read_hM2]
def dreads_7 (x : Fin 18) (r : Fin 6) : Bool := ((dreads_cols_7.getD r.1 []).getD x.1 0) != 0
def dtgt_7_nat_list : List Nat := [(if alg_c012 then 1 else 0), (if alg_c013 then 1 else 0), (if alg_c021 then 1 else 0), (if alg_c031 then 1 else 0), (if alg_c102 then 1 else 0), (if alg_c103 then 1 else 0), (if alg_c120 then 1 else 0), (if alg_c123 then 1 else 0), (if alg_c130 then 1 else 0), (if alg_c132 then 1 else 0), (if alg_c201 then 1 else 0), (if alg_c210 then 1 else 0), (if alg_c213 then 1 else 0), (if alg_c231 then 1 else 0), (if alg_c301 then 1 else 0), (if alg_c310 then 1 else 0), (if alg_c312 then 1 else 0), (if alg_c321 then 1 else 0)]
def dtgt_7 (i : Fin 18) : Bool := (dtgt_7_nat_list.getD i.1 0) != 0
def dform_7 : ObeliskDictionary.Formula 6 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6))) (ObeliskDictionary.Formula.bit false)))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6)))))) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6))) (ObeliskDictionary.Formula.bit false))))))) (ObeliskDictionary.Formula.bit false)))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.bit false)))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6)))))) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.bit false))))))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6))))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6)))))))) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.bit false)))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6)))))) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.bit false)))))))))) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6))) (ObeliskDictionary.Formula.bit false)))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6)))))) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6))) (ObeliskDictionary.Formula.bit false))))))) (ObeliskDictionary.Formula.bit false))))))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6))) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6))))) (ObeliskDictionary.Formula.bit false)))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6))))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6)))))))) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6))) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6))))) (ObeliskDictionary.Formula.bit false))))))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6))) (ObeliskDictionary.Formula.bit false)))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6))) (ObeliskDictionary.Formula.bit false))))))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6))) (ObeliskDictionary.Formula.bit false)))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6))) (ObeliskDictionary.Formula.bit false)))))))))) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6))) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6))))) (ObeliskDictionary.Formula.bit false)))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6))))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6)))))))) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6))) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6))))) (ObeliskDictionary.Formula.bit false)))))))))) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6))) (ObeliskDictionary.Formula.bit false)))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6)))))) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6))) (ObeliskDictionary.Formula.bit false))))))) (ObeliskDictionary.Formula.bit false)))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.bit false)))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6)))))) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.bit false))))))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6))))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6)))))))) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.bit false)))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6)))))) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.bit false)))))))))) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6))) (ObeliskDictionary.Formula.bit false)))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6)))))) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨5, by decide⟩ : Fin 6))) (ObeliskDictionary.Formula.bit false))))))) (ObeliskDictionary.Formula.bit false))))))))))
theorem j_7_derive_proved : ∀ x : Fin 18, dform_7.eval (dreads_7 x) = dtgt_7 x := by decide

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
#print axioms j_0_compile_checked
#print axioms j_1_compile_checked
#print axioms j_2_compile_checked
#print axioms j_3_covers_refuted
#print axioms j_4_covers_refuted
#print axioms j_5_covers_proved
#print axioms j_6_derive_refuted
#print axioms j_7_derive_proved
end Cert_Anchors
