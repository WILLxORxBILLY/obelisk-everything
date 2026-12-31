import ForceDictionary
set_option autoImplicit false
namespace Cert_Carrier
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, false, true, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false], [false, false, true, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false], [true, true, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false], [false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false], [false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false], [true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false], [false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false], [false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false], [false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false], [false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false], [false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false], [false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false], [false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false], [false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false], [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false], [false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false], [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false], [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false], [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false], [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false], [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true], [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false]]
def modelD (i j : Fin 22) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_a140 : Fin 22 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22))))
theorem alg_a140_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a140) = [true, true, true, true, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false] := by decide

def alg_a602 : Fin 22 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22)))))
theorem alg_a602_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a602) = [false, true, false, false, true, false, false, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false] := by decide

def alg_a617 : Fin 22 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22)))))
theorem alg_a617_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a617) = [true, false, false, false, false, true, false, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false] := by decide

def alg_a1562 : Fin 22 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)))))
theorem alg_a1562_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a1562) = [false, true, false, false, true, false, false, false, true, false, false, true, false, false, false, false, false, false, false, false, false, false] := by decide

def alg_a1577 : Fin 22 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)))))
theorem alg_a1577_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a1577) = [true, false, false, false, false, true, false, false, true, false, false, true, false, false, false, false, false, false, false, false, false, false] := by decide

def alg_a1732 : Fin 22 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)))))
theorem alg_a1732_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a1732) = [true, true, false, true, false, false, true, true, true, false, false, true, false, false, false, false, false, false, false, false, false, false] := by decide

def alg_a1908 : Fin 22 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)))))
theorem alg_a1908_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a1908) = [false, false, false, true, false, false, false, true, true, true, false, true, false, false, false, false, false, false, false, false, false, false] := by decide

def alg_a2060 : Fin 22 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22))))
theorem alg_a2060_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a2060) = [true, true, true, true, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false] := by decide

def alg_a3652 : Fin 22 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)))))
theorem alg_a3652_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a3652) = [true, true, false, true, false, false, false, true, true, false, true, true, false, false, false, false, false, false, false, false, false, false] := by decide

def alg_a5722 : Fin 22 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨12, by decide⟩ : Fin 22)))))
theorem alg_a5722_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a5722) = [false, true, false, false, true, false, false, true, true, false, false, true, false, true, false, false, false, false, false, false, false, false] := by decide

def alg_a5737 : Fin 22 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨12, by decide⟩ : Fin 22)))))
theorem alg_a5737_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a5737) = [true, false, false, false, false, true, false, true, true, false, false, true, false, true, false, false, false, false, false, false, false, false] := by decide

def alg_a8460 : Fin 22 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨13, by decide⟩ : Fin 22))))
theorem alg_a8460_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a8460) = [true, true, true, true, false, false, false, false, false, true, false, false, true, false, false, false, false, false, false, false, false, false] := by decide

def alg_a10052 : Fin 22 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨13, by decide⟩ : Fin 22)))))
theorem alg_a10052_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a10052) = [true, true, false, true, false, false, false, true, true, true, false, true, true, false, false, false, false, false, false, false, false, false] := by decide

def alg_a196608 : Fin 22 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨16, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨17, by decide⟩ : Fin 22)))
theorem alg_a196608_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a196608) = [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, true, false, false, false, false] := by decide

def alg_a266240 : Fin 22 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨12, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨18, by decide⟩ : Fin 22)))
theorem alg_a266240_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a266240) = [false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false] := by decide

def alg_a270336 : Fin 22 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨13, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨18, by decide⟩ : Fin 22)))
theorem alg_a270336_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a270336) = [false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, true, false, false] := by decide

def alg_a278528 : Fin 22 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨14, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨18, by decide⟩ : Fin 22)))
theorem alg_a278528_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a278528) = [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, true, false, false] := by decide

def alg_a294912 : Fin 22 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨15, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨18, by decide⟩ : Fin 22)))
theorem alg_a294912_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a294912) = [false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, true, false, false] := by decide

def alg_a327680 : Fin 22 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨16, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨18, by decide⟩ : Fin 22)))
theorem alg_a327680_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a327680) = [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, true, false, false] := by decide

def alg_a1048716 : Fin 22 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨20, by decide⟩ : Fin 22))))
theorem alg_a1048716_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a1048716) = [true, true, true, true, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true] := by decide

def alg_a1050308 : Fin 22 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨20, by decide⟩ : Fin 22)))))
theorem alg_a1050308_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a1050308) = [true, true, false, true, false, false, true, true, true, false, false, true, false, false, false, false, false, false, false, false, false, true] := by decide

def alg_a1310720 : Fin 22 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨18, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨20, by decide⟩ : Fin 22)))
theorem alg_a1310720_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a1310720) = [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, true] := by decide

def alg_start : Fin 22 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨19, by decide⟩ : Fin 22))))
theorem alg_start_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_start) = [true, true, true, true, false, true, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false] := by decide

def alg_seed : Fin 22 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)))
theorem alg_seed_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_seed) = [true, true, true, true, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false] := by decide

def alg_l0 : Fin 22 → Bool := (ObeliskDictionary.turnProfile modelD alg_a1908 (ObeliskDictionary.turnProfile modelD alg_a10052 (ObeliskDictionary.turnProfile modelD alg_a5737 (ObeliskDictionary.turnProfile modelD alg_a5722 (ObeliskDictionary.turnProfile modelD alg_a8460 alg_seed)))))
theorem alg_l0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_l0) = [true, false, true, false, false, false, false, false, false, true, false, false, true, true, false, false, false, false, false, false, false, false] := by decide

def alg_l1 : Fin 22 → Bool := (ObeliskDictionary.turnProfile modelD alg_a1908 (ObeliskDictionary.turnProfile modelD alg_a1732 (ObeliskDictionary.turnProfile modelD alg_a1577 (ObeliskDictionary.turnProfile modelD alg_a1562 (ObeliskDictionary.turnProfile modelD alg_a140 alg_l0)))))
theorem alg_l1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_l1) = [false, false, false, true, true, false, true, false, true, true, false, true, true, true, false, false, false, false, false, false, false, false] := by decide

def alg_l2 : Fin 22 → Bool := (ObeliskDictionary.turnProfile modelD alg_a1908 (ObeliskDictionary.turnProfile modelD alg_a3652 (ObeliskDictionary.turnProfile modelD alg_a617 (ObeliskDictionary.turnProfile modelD alg_a602 (ObeliskDictionary.turnProfile modelD alg_a2060 alg_l1)))))
theorem alg_l2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_l2) = [false, true, false, false, true, true, true, false, true, true, true, false, true, true, false, false, false, false, false, false, false, false] := by decide

def alg_left : Fin 22 → Bool := (ObeliskDictionary.turnProfile modelD alg_a1908 (ObeliskDictionary.turnProfile modelD alg_a1732 (ObeliskDictionary.turnProfile modelD alg_a1577 (ObeliskDictionary.turnProfile modelD alg_a1562 (ObeliskDictionary.turnProfile modelD alg_a140 (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨19, by decide⟩ : Fin 22))))))))))
theorem alg_left_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_left) = [true, true, true, true, true, true, true, false, false, true, false, false, false, false, false, false, false, false, true, false, false, false] := by decide

def alg_right : Fin 22 → Bool := (ObeliskDictionary.turnProfile modelD alg_a1908 (ObeliskDictionary.turnProfile modelD alg_a1050308 (ObeliskDictionary.turnProfile modelD alg_a1577 (ObeliskDictionary.turnProfile modelD alg_a1562 (ObeliskDictionary.turnProfile modelD alg_a1048716 (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨19, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨20, by decide⟩ : Fin 22))))))))))
theorem alg_right_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_right) = [true, true, true, true, true, true, true, false, false, true, false, false, false, false, false, false, false, false, true, false, false, false] := by decide

def case_badPath : List (Fin 22 → Bool) := [alg_seed, alg_l0, alg_l1, alg_l2]

def case_merged : List (Fin 22 → Bool) := [alg_left, alg_right, alg_left, alg_right]

def read_b0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 22)) case_badPath)

def read_b1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22)) case_badPath)

def read_b2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)) case_badPath)

def read_b3 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 22)))) case_badPath)

def read_b4 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22))) case_badPath)

def read_b5 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22))) case_badPath)

def read_bQ : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_b0 (ObeliskDictionary.otherNatLists read_b1 read_b4)) (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_b5 (ObeliskDictionary.changeNatLists read_b0 read_b4)) (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_b1 read_b5) (ObeliskDictionary.changeNatLists read_b2 read_b3))))

def read_alias0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨21, by decide⟩ : Fin 22)) case_merged)

def fw_0_list : List Nat := [0, 0, 0, 0]
def fw_0 (i : Fin 4) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, false]
def fq_0 (i : Fin 4) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := [0, 0, 0, 0]
def fw_1 (i : Fin 4) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, false, false, false]
def fq_1 (i : Fin 4) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := [0, 0, 0, 0]
def fw_2 (i : Fin 4) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false, false, false]
def fq_2 (i : Fin 4) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := [0, 0, 0, 0]
def fw_3 (i : Fin 4) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, false, false, false]
def fq_3 (i : Fin 4) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_4_list : List Nat := [1, 1, 1, 1]
def r_4 (i : Fin 4) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := read_bQ
def q_4 (i : Fin 4) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨3, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def r_5_list : List Nat := read_alias0
def r_5 (i : Fin 4) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := [0, 1, 0, 1]
def q_5 (i : Fin 4) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨1, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

#print axioms modelD_valid
#print axioms alg_a140_verified
#print axioms alg_a602_verified
#print axioms alg_a617_verified
#print axioms alg_a1562_verified
#print axioms alg_a1577_verified
#print axioms alg_a1732_verified
#print axioms alg_a1908_verified
#print axioms alg_a2060_verified
#print axioms alg_a3652_verified
#print axioms alg_a5722_verified
#print axioms alg_a5737_verified
#print axioms alg_a8460_verified
#print axioms alg_a10052_verified
#print axioms alg_a196608_verified
#print axioms alg_a266240_verified
#print axioms alg_a270336_verified
#print axioms alg_a278528_verified
#print axioms alg_a294912_verified
#print axioms alg_a327680_verified
#print axioms alg_a1048716_verified
#print axioms alg_a1050308_verified
#print axioms alg_a1310720_verified
#print axioms alg_start_verified
#print axioms alg_seed_verified
#print axioms alg_l0_verified
#print axioms alg_l1_verified
#print axioms alg_l2_verified
#print axioms alg_left_verified
#print axioms alg_right_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_covers_refuted
#print axioms j_5_covers_refuted
end Cert_Carrier
