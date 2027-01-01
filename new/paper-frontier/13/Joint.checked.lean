import ForceDictionary
set_option autoImplicit false
namespace Cert_Joint
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, false, true, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false], [false, false, true, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false], [true, true, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false], [false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false], [false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false], [true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false], [false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false], [false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false], [false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false], [false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false], [false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false], [false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false], [false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false], [false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false], [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false], [false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false], [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false], [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false], [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false], [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false], [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true], [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true, false]]
def modelD (i j : Fin 22) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_old : Fin 22 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)))))
theorem alg_old_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_old) = [false, false, false, false, false, false, false, true, false, false, true, false, false, false, false, false, false, false, false, false, false, false] := by decide +kernel

def alg_next : Fin 22 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22))))))
theorem alg_next_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_next) = [false, false, false, false, false, false, false, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false] := by decide +kernel

def alg_edge0 : Fin 22 → Bool := (ObeliskDictionary.turnProfile modelD alg_old (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)))))
theorem alg_edge0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_edge0) = [false, false, false, false, false, false, false, false, false, true, true, true, false, false, false, false, false, false, false, false, false, false] := by decide +kernel

def alg_edge1 : Fin 22 → Bool := (ObeliskDictionary.turnProfile modelD alg_next alg_edge0)
theorem alg_edge1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_edge1) = [false, false, false, false, false, false, false, true, true, true, true, true, false, false, false, false, false, false, false, false, false, false] := by decide +kernel

def alg_edge2 : Fin 22 → Bool := (ObeliskDictionary.turnProfile modelD alg_old alg_edge1)
theorem alg_edge2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_edge2) = [false, false, false, false, false, false, false, false, true, true, false, true, false, false, false, false, false, false, false, false, false, false] := by decide +kernel

def alg_edge3 : Fin 22 → Bool := (ObeliskDictionary.turnProfile modelD alg_next alg_edge2)
theorem alg_edge3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_edge3) = [false, false, false, false, false, false, false, true, false, true, false, true, false, false, false, false, false, false, false, false, false, false] := by decide +kernel

def alg_a1732 : Fin 22 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22))))))
theorem alg_a1732_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a1732) = [true, true, false, true, false, false, true, true, true, false, false, true, false, false, false, false, false, false, false, false, false, false] := by decide +kernel

def alg_a3652 : Fin 22 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22))))))
theorem alg_a3652_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a3652) = [true, true, false, true, false, false, false, true, true, false, true, true, false, false, false, false, false, false, false, false, false, false] := by decide +kernel

def alg_a1050308 : Fin 22 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨20, by decide⟩ : Fin 22))))))
theorem alg_a1050308_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a1050308) = [true, true, false, true, false, false, true, true, true, false, false, true, false, false, false, false, false, false, false, false, false, true] := by decide +kernel

def alg_a1577 : Fin 22 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)))))
theorem alg_a1577_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a1577) = [true, false, false, false, false, true, false, false, true, false, false, true, false, false, false, false, false, false, false, false, false, false] := by decide +kernel

def alg_a617 : Fin 22 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22)))))
theorem alg_a617_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a617) = [true, false, false, false, false, true, false, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false] := by decide +kernel

def alg_a140 : Fin 22 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)))))
theorem alg_a140_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a140) = [true, true, true, true, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false] := by decide +kernel

def alg_a2060 : Fin 22 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)))))
theorem alg_a2060_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a2060) = [true, true, true, true, false, false, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false] := by decide +kernel

def alg_a1048716 : Fin 22 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨20, by decide⟩ : Fin 22))))))
theorem alg_a1048716_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a1048716) = [true, true, true, true, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, true] := by decide +kernel

def alg_a1908 : Fin 22 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22))))))
theorem alg_a1908_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a1908) = [false, false, false, true, false, false, false, true, true, true, false, true, false, false, false, false, false, false, false, false, false, false] := by decide +kernel

def alg_a602 : Fin 22 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22)))))
theorem alg_a602_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a602) = [false, true, false, false, true, false, false, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false] := by decide +kernel

def alg_a1562 : Fin 22 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)))))
theorem alg_a1562_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a1562) = [false, true, false, false, true, false, false, false, true, false, false, true, false, false, false, false, false, false, false, false, false, false] := by decide +kernel

def alg_dirty : Fin 22 → Bool := (ObeliskDictionary.turnProfile modelD alg_a1908 (ObeliskDictionary.turnProfile modelD alg_a1050308 (ObeliskDictionary.turnProfile modelD alg_a1577 (ObeliskDictionary.turnProfile modelD alg_a1562 (ObeliskDictionary.turnProfile modelD alg_a1048716 (ObeliskDictionary.turnProfile modelD alg_a1908 (ObeliskDictionary.turnProfile modelD alg_a1732 (ObeliskDictionary.turnProfile modelD alg_a1577 (ObeliskDictionary.turnProfile modelD alg_a1562 (ObeliskDictionary.turnProfile modelD alg_a140 (ObeliskDictionary.turnProfile modelD alg_a1908 (ObeliskDictionary.turnProfile modelD alg_a3652 (ObeliskDictionary.turnProfile modelD alg_a617 (ObeliskDictionary.turnProfile modelD alg_a602 (ObeliskDictionary.turnProfile modelD alg_a2060 (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨19, by decide⟩ : Fin 22)))))))))))))))))))
theorem alg_dirty_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dirty) = [true, false, true, false, false, false, false, false, false, false, true, true, false, false, false, false, false, false, true, false, false, true] := by decide +kernel

def alg_back : Fin 22 → Bool := (ObeliskDictionary.turnProfile modelD alg_a2060 (ObeliskDictionary.turnProfile modelD alg_a602 (ObeliskDictionary.turnProfile modelD alg_a617 (ObeliskDictionary.turnProfile modelD alg_a3652 (ObeliskDictionary.turnProfile modelD alg_a1908 (ObeliskDictionary.turnProfile modelD alg_a140 (ObeliskDictionary.turnProfile modelD alg_a1562 (ObeliskDictionary.turnProfile modelD alg_a1577 (ObeliskDictionary.turnProfile modelD alg_a1732 (ObeliskDictionary.turnProfile modelD alg_a1908 (ObeliskDictionary.turnProfile modelD alg_a1048716 (ObeliskDictionary.turnProfile modelD alg_a1562 (ObeliskDictionary.turnProfile modelD alg_a1577 (ObeliskDictionary.turnProfile modelD alg_a1050308 (ObeliskDictionary.turnProfile modelD alg_a1908 alg_dirty)))))))))))))))
theorem alg_back_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_back) = [true, true, true, true, false, true, false, false, false, false, false, false, false, false, false, false, false, false, true, false, false, false] := by decide +kernel

def alg_w0u0 : Fin 22 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)))))
theorem alg_w0u0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w0u0) = [true, true, true, true, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false] := by decide +kernel

def alg_w0u1 : Fin 22 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22))))))
theorem alg_w0u1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w0u1) = [false, true, false, false, true, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false] := by decide +kernel

def alg_w0u2 : Fin 22 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))))
theorem alg_w0u2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w0u2) = [true, false, false, false, false, true, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false] := by decide +kernel

def alg_w0u3 : Fin 22 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)))))
theorem alg_w0u3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w0u3) = [true, true, false, true, false, false, true, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false] := by decide +kernel

def alg_w0u4 : Fin 22 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22))))))
theorem alg_w0u4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w0u4) = [false, false, false, true, false, false, true, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false] := by decide +kernel

def alg_w1u0 : Fin 22 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)))))
theorem alg_w1u0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w1u0) = [true, true, true, true, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false] := by decide +kernel

def alg_w1u1 : Fin 22 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22))))))
theorem alg_w1u1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w1u1) = [false, true, false, false, true, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false] := by decide +kernel

def alg_w1u2 : Fin 22 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))))
theorem alg_w1u2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w1u2) = [true, false, false, false, false, true, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false] := by decide +kernel

def alg_w1u3 : Fin 22 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨12, by decide⟩ : Fin 22))))))
theorem alg_w1u3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w1u3) = [true, true, false, true, false, false, true, false, false, false, false, true, false, true, false, false, false, false, false, false, false, false] := by decide +kernel

def alg_w1u4 : Fin 22 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22))))))
theorem alg_w1u4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w1u4) = [false, false, false, true, false, false, true, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false] := by decide +kernel

def alg_w2u0 : Fin 22 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)))))
theorem alg_w2u0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w2u0) = [true, true, true, true, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false] := by decide +kernel

def alg_w2u1 : Fin 22 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22))))))
theorem alg_w2u1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w2u1) = [false, true, false, false, true, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false] := by decide +kernel

def alg_w2u2 : Fin 22 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))))
theorem alg_w2u2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w2u2) = [true, false, false, false, false, true, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false] := by decide +kernel

def alg_w2u3 : Fin 22 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨14, by decide⟩ : Fin 22))))))
theorem alg_w2u3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w2u3) = [true, true, false, true, false, false, true, false, false, false, false, true, false, false, false, true, false, false, false, false, false, false] := by decide +kernel

def alg_w2u4 : Fin 22 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22))))))
theorem alg_w2u4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w2u4) = [false, false, false, true, false, false, true, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false] := by decide +kernel

def alg_w3u0 : Fin 22 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22)))))
theorem alg_w3u0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w3u0) = [true, true, true, true, false, false, false, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false] := by decide +kernel

def alg_w3u1 : Fin 22 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22))))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22))))))
theorem alg_w3u1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w3u1) = [false, true, false, false, true, false, true, true, false, true, true, false, false, false, false, false, false, false, false, false, false, false] := by decide +kernel

def alg_w3u2 : Fin 22 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22))))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22))))))
theorem alg_w3u2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w3u2) = [true, false, false, false, false, true, true, true, false, true, true, false, false, false, false, false, false, false, false, false, false, false] := by decide +kernel

def alg_w3u3 : Fin 22 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨12, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨14, by decide⟩ : Fin 22))))))
theorem alg_w3u3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w3u3) = [true, true, false, true, false, false, true, false, false, false, false, true, false, true, false, true, false, false, false, false, false, false] := by decide +kernel

def alg_w3u4 : Fin 22 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22))))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22))))))
theorem alg_w3u4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w3u4) = [false, false, false, true, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false] := by decide +kernel

def alg_finish0 : Fin 22 → Bool := (ObeliskDictionary.turnProfile modelD alg_w3u4 (ObeliskDictionary.turnProfile modelD alg_w3u3 (ObeliskDictionary.turnProfile modelD alg_w3u2 (ObeliskDictionary.turnProfile modelD alg_w3u1 (ObeliskDictionary.turnProfile modelD alg_w3u0 (ObeliskDictionary.turnProfile modelD alg_w2u4 (ObeliskDictionary.turnProfile modelD alg_w2u3 (ObeliskDictionary.turnProfile modelD alg_w2u2 (ObeliskDictionary.turnProfile modelD alg_w2u1 (ObeliskDictionary.turnProfile modelD alg_w2u0 (ObeliskDictionary.turnProfile modelD alg_w1u4 (ObeliskDictionary.turnProfile modelD alg_w1u3 (ObeliskDictionary.turnProfile modelD alg_w1u2 (ObeliskDictionary.turnProfile modelD alg_w1u1 (ObeliskDictionary.turnProfile modelD alg_w1u0 (ObeliskDictionary.turnProfile modelD alg_w0u4 (ObeliskDictionary.turnProfile modelD alg_w0u3 (ObeliskDictionary.turnProfile modelD alg_w0u2 (ObeliskDictionary.turnProfile modelD alg_w0u1 (ObeliskDictionary.turnProfile modelD alg_w0u0 (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22))))))))))))))))))))))))
theorem alg_finish0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_finish0) = [false, false, false, true, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false] := by decide +kernel

def alg_restore0 : Fin 22 → Bool := (ObeliskDictionary.turnProfile modelD alg_w0u0 (ObeliskDictionary.turnProfile modelD alg_w0u1 (ObeliskDictionary.turnProfile modelD alg_w0u2 (ObeliskDictionary.turnProfile modelD alg_w0u3 (ObeliskDictionary.turnProfile modelD alg_w0u4 (ObeliskDictionary.turnProfile modelD alg_w1u0 (ObeliskDictionary.turnProfile modelD alg_w1u1 (ObeliskDictionary.turnProfile modelD alg_w1u2 (ObeliskDictionary.turnProfile modelD alg_w1u3 (ObeliskDictionary.turnProfile modelD alg_w1u4 (ObeliskDictionary.turnProfile modelD alg_w2u0 (ObeliskDictionary.turnProfile modelD alg_w2u1 (ObeliskDictionary.turnProfile modelD alg_w2u2 (ObeliskDictionary.turnProfile modelD alg_w2u3 (ObeliskDictionary.turnProfile modelD alg_w2u4 (ObeliskDictionary.turnProfile modelD alg_w3u0 (ObeliskDictionary.turnProfile modelD alg_w3u1 (ObeliskDictionary.turnProfile modelD alg_w3u2 (ObeliskDictionary.turnProfile modelD alg_w3u3 (ObeliskDictionary.turnProfile modelD alg_w3u4 alg_finish0))))))))))))))))))))
theorem alg_restore0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_restore0) = [true, true, false, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false] := by decide +kernel

def alg_finish1 : Fin 22 → Bool := (ObeliskDictionary.turnProfile modelD alg_w2u4 (ObeliskDictionary.turnProfile modelD alg_w2u3 (ObeliskDictionary.turnProfile modelD alg_w2u2 (ObeliskDictionary.turnProfile modelD alg_w2u1 (ObeliskDictionary.turnProfile modelD alg_w2u0 (ObeliskDictionary.turnProfile modelD alg_w3u4 (ObeliskDictionary.turnProfile modelD alg_w3u3 (ObeliskDictionary.turnProfile modelD alg_w3u2 (ObeliskDictionary.turnProfile modelD alg_w3u1 (ObeliskDictionary.turnProfile modelD alg_w3u0 (ObeliskDictionary.turnProfile modelD alg_w0u4 (ObeliskDictionary.turnProfile modelD alg_w0u3 (ObeliskDictionary.turnProfile modelD alg_w0u2 (ObeliskDictionary.turnProfile modelD alg_w0u1 (ObeliskDictionary.turnProfile modelD alg_w0u0 (ObeliskDictionary.turnProfile modelD alg_w1u4 (ObeliskDictionary.turnProfile modelD alg_w1u3 (ObeliskDictionary.turnProfile modelD alg_w1u2 (ObeliskDictionary.turnProfile modelD alg_w1u1 (ObeliskDictionary.turnProfile modelD alg_w1u0 (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22))))))))))))))))))))))))
theorem alg_finish1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_finish1) = [false, false, false, true, false, false, false, false, true, false, false, false, false, false, false, false, false, false, false, false, false, false] := by decide +kernel

def alg_restore1 : Fin 22 → Bool := (ObeliskDictionary.turnProfile modelD alg_w1u0 (ObeliskDictionary.turnProfile modelD alg_w1u1 (ObeliskDictionary.turnProfile modelD alg_w1u2 (ObeliskDictionary.turnProfile modelD alg_w1u3 (ObeliskDictionary.turnProfile modelD alg_w1u4 (ObeliskDictionary.turnProfile modelD alg_w0u0 (ObeliskDictionary.turnProfile modelD alg_w0u1 (ObeliskDictionary.turnProfile modelD alg_w0u2 (ObeliskDictionary.turnProfile modelD alg_w0u3 (ObeliskDictionary.turnProfile modelD alg_w0u4 (ObeliskDictionary.turnProfile modelD alg_w3u0 (ObeliskDictionary.turnProfile modelD alg_w3u1 (ObeliskDictionary.turnProfile modelD alg_w3u2 (ObeliskDictionary.turnProfile modelD alg_w3u3 (ObeliskDictionary.turnProfile modelD alg_w3u4 (ObeliskDictionary.turnProfile modelD alg_w2u0 (ObeliskDictionary.turnProfile modelD alg_w2u1 (ObeliskDictionary.turnProfile modelD alg_w2u2 (ObeliskDictionary.turnProfile modelD alg_w2u3 (ObeliskDictionary.turnProfile modelD alg_w2u4 alg_finish1))))))))))))))))))))
theorem alg_restore1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_restore1) = [true, true, false, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false] := by decide +kernel

def case_col6x0 : List (Fin 22 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 22)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 22))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 22)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 22))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 22))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 22))))]

def case_col6x1 : List (Fin 22 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 22)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 22))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)))), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 22))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)))]

def case_col8x0 : List (Fin 22 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨12, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨13, by decide⟩ : Fin 22)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨12, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨13, by decide⟩ : Fin 22)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨12, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨13, by decide⟩ : Fin 22)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨12, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨13, by decide⟩ : Fin 22))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨12, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨13, by decide⟩ : Fin 22))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨12, by decide⟩ : Fin 22))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨12, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨13, by decide⟩ : Fin 22)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨12, by decide⟩ : Fin 22))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨12, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨13, by decide⟩ : Fin 22)))))]

def case_col8x1 : List (Fin 22 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨12, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨13, by decide⟩ : Fin 22)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨12, by decide⟩ : Fin 22))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨12, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨13, by decide⟩ : Fin 22)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨12, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨13, by decide⟩ : Fin 22))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨12, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨13, by decide⟩ : Fin 22))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨12, by decide⟩ : Fin 22))))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22))))]

def case_prev : List (Fin 22 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)))), alg_edge0, alg_edge1, alg_edge2, (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)))), alg_edge0, alg_edge1, alg_edge2, (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)))), alg_edge0, alg_edge1, alg_edge2, (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)))), alg_edge0, alg_edge1, alg_edge2]

def case_live : List (Fin 22 → Bool) := [alg_edge0, alg_edge1, alg_edge2, alg_edge3, alg_edge0, alg_edge1, alg_edge2, alg_edge3, alg_edge0, alg_edge1, alg_edge2, alg_edge3, alg_edge0, alg_edge1, alg_edge2, alg_edge3]

def case_diff : List (Fin 22 → Bool) := [(ObeliskDictionary.otherProfile alg_back (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨19, by decide⟩ : Fin 22))))), (ObeliskDictionary.otherProfile alg_restore0 (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22))))), (ObeliskDictionary.otherProfile alg_restore1 (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22))))), (ObeliskDictionary.otherProfile alg_finish0 alg_finish1), (ObeliskDictionary.otherProfile alg_back (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨19, by decide⟩ : Fin 22))))), (ObeliskDictionary.otherProfile alg_restore0 (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22))))), (ObeliskDictionary.otherProfile alg_restore1 (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22))))), (ObeliskDictionary.otherProfile alg_finish0 alg_finish1), (ObeliskDictionary.otherProfile alg_back (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨19, by decide⟩ : Fin 22))))), (ObeliskDictionary.otherProfile alg_restore0 (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22))))), (ObeliskDictionary.otherProfile alg_restore1 (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22))))), (ObeliskDictionary.otherProfile alg_finish0 alg_finish1), (ObeliskDictionary.otherProfile alg_back (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨19, by decide⟩ : Fin 22))))), (ObeliskDictionary.otherProfile alg_restore0 (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22))))), (ObeliskDictionary.otherProfile alg_restore1 (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22))))), (ObeliskDictionary.otherProfile alg_finish0 alg_finish1)]

def case_qbase : List (Fin 22 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨19, by decide⟩ : Fin 22)))), alg_dirty, (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨19, by decide⟩ : Fin 22)))), alg_dirty, (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨19, by decide⟩ : Fin 22)))), alg_dirty, (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨19, by decide⟩ : Fin 22)))), alg_dirty, (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨19, by decide⟩ : Fin 22)))), alg_dirty, (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨19, by decide⟩ : Fin 22)))), alg_dirty, (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨19, by decide⟩ : Fin 22)))), alg_dirty, (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨19, by decide⟩ : Fin 22)))), alg_dirty]

def case_seenset : List (Fin 22 → Bool) := [alg_restore0, alg_restore1, alg_restore0, (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)))), alg_restore0, alg_restore1, alg_restore0, (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)))), alg_restore0, alg_restore1, alg_restore0, (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)))), alg_restore0, alg_restore1, alg_restore0, (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22))))]

def read_h6x0x0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) case_col6x0)

def read_h6x1x0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) case_col6x0)

def read_h6x0x1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) case_col6x1)

def read_h6x1x1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) case_col6x1)

def read_h8x0x0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) case_col8x0)

def read_h8x1x0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22))) case_col8x0)

def read_h8x0x1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) case_col8x1)

def read_h8x1x1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22))) case_col8x1)

def read_gate0v0prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) case_prev)

def read_gate0v0live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) case_live)

def read_gate0v0r3prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) case_prev)

def read_gate0v0r3live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) case_live)

def read_gate0v0r35prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)))) case_prev)

def read_gate0v0r35live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)))) case_live)

def read_gate0v1prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22))) case_prev)

def read_gate0v1live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22))) case_live)

def read_gate0v1r3prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) case_prev)

def read_gate0v1r3live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) case_live)

def read_gate0v1r35prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)))) case_prev)

def read_gate0v1r35live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)))) case_live)

def read_gate0v2prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22))) case_prev)

def read_gate0v2live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22))) case_live)

def read_gate0v2r3prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) case_prev)

def read_gate0v2r3live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) case_live)

def read_gate0v2r35prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)))) case_prev)

def read_gate0v2r35live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)))) case_live)

def read_gate0v3prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨12, by decide⟩ : Fin 22)))) case_prev)

def read_gate0v3live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨12, by decide⟩ : Fin 22)))) case_live)

def read_gate0v3r3prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) case_prev)

def read_gate0v3r3live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) case_live)

def read_gate0v3r35prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)))) case_prev)

def read_gate0v3r35live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)))) case_live)

def read_gate0v4prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) case_prev)

def read_gate0v4live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) case_live)

def read_gate0v4r3prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) case_prev)

def read_gate0v4r3live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) case_live)

def read_gate0v4r35prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)))) case_prev)

def read_gate0v4r35live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)))) case_live)

def read_gate0v5prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22))) case_prev)

def read_gate0v5live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22))) case_live)

def read_gate0v5r3prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) case_prev)

def read_gate0v5r3live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) case_live)

def read_gate0v5r35prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)))) case_prev)

def read_gate0v5r35live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)))) case_live)

def read_gate0v6prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22))) case_prev)

def read_gate0v6live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22))) case_live)

def read_gate0v6r3prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) case_prev)

def read_gate0v6r3live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) case_live)

def read_gate0v6r35prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)))) case_prev)

def read_gate0v6r35live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)))) case_live)

def read_gate0v7prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨13, by decide⟩ : Fin 22)))) case_prev)

def read_gate0v7live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨13, by decide⟩ : Fin 22)))) case_live)

def read_gate0v7r3prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) case_prev)

def read_gate0v7r3live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) case_live)

def read_gate0v7r35prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)))) case_prev)

def read_gate0v7r35live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)))) case_live)

def read_gate1v0prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨12, by decide⟩ : Fin 22))))) case_prev)

def read_gate1v0live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨12, by decide⟩ : Fin 22))))) case_live)

def read_gate1v0r3prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) case_prev)

def read_gate1v0r3live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) case_live)

def read_gate1v0r35prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)))) case_prev)

def read_gate1v0r35live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)))) case_live)

def read_gate1v1prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨12, by decide⟩ : Fin 22))))) case_prev)

def read_gate1v1live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨12, by decide⟩ : Fin 22))))) case_live)

def read_gate1v1r3prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) case_prev)

def read_gate1v1r3live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) case_live)

def read_gate1v1r35prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)))) case_prev)

def read_gate1v1r35live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)))) case_live)

def read_gate1v2prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨12, by decide⟩ : Fin 22))))) case_prev)

def read_gate1v2live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨12, by decide⟩ : Fin 22))))) case_live)

def read_gate1v2r3prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) case_prev)

def read_gate1v2r3live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) case_live)

def read_gate1v2r35prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)))) case_prev)

def read_gate1v2r35live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)))) case_live)

def read_gate1v3prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)))) case_prev)

def read_gate1v3live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)))) case_live)

def read_gate1v3r3prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) case_prev)

def read_gate1v3r3live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) case_live)

def read_gate1v3r35prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)))) case_prev)

def read_gate1v3r35live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)))) case_live)

def read_gate1v4prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) case_prev)

def read_gate1v4live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) case_live)

def read_gate1v4r3prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) case_prev)

def read_gate1v4r3live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) case_live)

def read_gate1v4r35prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)))) case_prev)

def read_gate1v4r35live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)))) case_live)

def read_gate1v5prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22))) case_prev)

def read_gate1v5live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22))) case_live)

def read_gate1v5r3prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) case_prev)

def read_gate1v5r3live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) case_live)

def read_gate1v5r35prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)))) case_prev)

def read_gate1v5r35live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)))) case_live)

def read_gate1v6prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22))) case_prev)

def read_gate1v6live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22))) case_live)

def read_gate1v6r3prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) case_prev)

def read_gate1v6r3live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) case_live)

def read_gate1v6r35prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)))) case_prev)

def read_gate1v6r35live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)))) case_live)

def read_gate1v7prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨13, by decide⟩ : Fin 22)))) case_prev)

def read_gate1v7live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨13, by decide⟩ : Fin 22)))) case_live)

def read_gate1v7r3prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) case_prev)

def read_gate1v7r3live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)))) case_live)

def read_gate1v7r35prev : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)))) case_prev)

def read_gate1v7r35live : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)))) case_live)

def read_port0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) case_diff)

def read_port1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) case_diff)

def read_port2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) case_diff)

def read_port3 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)) case_diff)

def read_port4 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22)) case_diff)

def read_port5 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 22)) case_diff)

def read_port6 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 22)) case_diff)

def read_port7 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 22)) case_diff)

def read_port8 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 22)) case_diff)

def read_port9 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 22)) case_diff)

def read_port10 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨10, by decide⟩ : Fin 22)) case_diff)

def read_port11 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨11, by decide⟩ : Fin 22)) case_diff)

def read_port12 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨12, by decide⟩ : Fin 22)) case_diff)

def read_port13 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨13, by decide⟩ : Fin 22)) case_diff)

def read_port14 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨14, by decide⟩ : Fin 22)) case_diff)

def read_port15 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨15, by decide⟩ : Fin 22)) case_diff)

def read_port16 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨16, by decide⟩ : Fin 22)) case_diff)

def read_port17 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨17, by decide⟩ : Fin 22)) case_diff)

def read_port18 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨18, by decide⟩ : Fin 22)) case_diff)

def read_port19 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨19, by decide⟩ : Fin 22)) case_diff)

def read_port20 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨20, by decide⟩ : Fin 22)) case_diff)

def read_port21 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨21, by decide⟩ : Fin 22)) case_diff)

def read_fault0 : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_port0 read_port1) (ObeliskDictionary.changeNatLists read_port0 read_port1))

def read_fault1 : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_fault0 read_port2) (ObeliskDictionary.changeNatLists read_fault0 read_port2))

def read_fault2 : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_fault1 read_port3) (ObeliskDictionary.changeNatLists read_fault1 read_port3))

def read_fault3 : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_fault2 read_port4) (ObeliskDictionary.changeNatLists read_fault2 read_port4))

def read_fault4 : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_fault3 read_port5) (ObeliskDictionary.changeNatLists read_fault3 read_port5))

def read_fault5 : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_fault4 read_port6) (ObeliskDictionary.changeNatLists read_fault4 read_port6))

def read_fault6 : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_fault5 read_port7) (ObeliskDictionary.changeNatLists read_fault5 read_port7))

def read_fault7 : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_fault6 read_port8) (ObeliskDictionary.changeNatLists read_fault6 read_port8))

def read_fault8 : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_fault7 read_port9) (ObeliskDictionary.changeNatLists read_fault7 read_port9))

def read_fault9 : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_fault8 read_port10) (ObeliskDictionary.changeNatLists read_fault8 read_port10))

def read_fault10 : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_fault9 read_port11) (ObeliskDictionary.changeNatLists read_fault9 read_port11))

def read_fault11 : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_fault10 read_port12) (ObeliskDictionary.changeNatLists read_fault10 read_port12))

def read_fault12 : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_fault11 read_port13) (ObeliskDictionary.changeNatLists read_fault11 read_port13))

def read_fault13 : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_fault12 read_port14) (ObeliskDictionary.changeNatLists read_fault12 read_port14))

def read_fault14 : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_fault13 read_port15) (ObeliskDictionary.changeNatLists read_fault13 read_port15))

def read_fault15 : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_fault14 read_port16) (ObeliskDictionary.changeNatLists read_fault14 read_port16))

def read_fault16 : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_fault15 read_port17) (ObeliskDictionary.changeNatLists read_fault15 read_port17))

def read_fault17 : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_fault16 read_port18) (ObeliskDictionary.changeNatLists read_fault16 read_port18))

def read_fault18 : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_fault17 read_port19) (ObeliskDictionary.changeNatLists read_fault17 read_port19))

def read_fault19 : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_fault18 read_port20) (ObeliskDictionary.changeNatLists read_fault18 read_port20))

def read_fault20 : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_fault19 read_port21) (ObeliskDictionary.changeNatLists read_fault19 read_port21))

def read_q0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 22)) case_qbase)

def read_q1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22)) case_qbase)

def read_q2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22)) case_qbase)

def read_q3 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 22)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 22)))) case_qbase)

def read_q4 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22))) case_qbase)

def read_q5 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 22))) case_qbase)

def read_seen : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 22)) case_seenset)

def fw_0_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_0 (i : Fin 16) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_0 (i : Fin 16) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide +kernel

def fw_1_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_1 (i : Fin 16) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_1 (i : Fin 16) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := j_0_force_checked

def fw_2_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_2 (i : Fin 16) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_2 (i : Fin 16) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := j_0_force_checked

def fw_3_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_3 (i : Fin 16) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_3 (i : Fin 16) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := j_0_force_checked

def fw_4_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_4 (i : Fin 16) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_4 (i : Fin 16) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := j_0_force_checked

def fw_5_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_5 (i : Fin 16) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_5 (i : Fin 16) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := j_0_force_checked

def fw_6_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_6 (i : Fin 16) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_6 (i : Fin 16) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := j_0_force_checked

def fw_7_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_7 (i : Fin 16) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_7 (i : Fin 16) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := j_0_force_checked

def fw_8_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_8 (i : Fin 16) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_8 (i : Fin 16) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := j_0_force_checked

def fw_9_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_9 (i : Fin 16) : Nat := fw_9_list.getD i.1 0
def fq_9_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_9 (i : Fin 16) : Bool := fq_9_list.getD i.1 false
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := j_0_force_checked

def fw_10_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_10 (i : Fin 16) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_10 (i : Fin 16) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := j_0_force_checked

def fw_11_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_11 (i : Fin 16) : Nat := fw_11_list.getD i.1 0
def fq_11_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_11 (i : Fin 16) : Bool := fq_11_list.getD i.1 false
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := j_0_force_checked

def fw_12_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_12 (i : Fin 16) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_12 (i : Fin 16) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := j_0_force_checked

def fw_13_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_13 (i : Fin 16) : Nat := fw_13_list.getD i.1 0
def fq_13_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_13 (i : Fin 16) : Bool := fq_13_list.getD i.1 false
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := j_0_force_checked

def fw_14_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_14 (i : Fin 16) : Nat := fw_14_list.getD i.1 0
def fq_14_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_14 (i : Fin 16) : Bool := fq_14_list.getD i.1 false
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 0) := j_0_force_checked

def fw_15_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_15 (i : Fin 16) : Nat := fw_15_list.getD i.1 0
def fq_15_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_15 (i : Fin 16) : Bool := fq_15_list.getD i.1 false
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 0) := j_0_force_checked

def fw_16_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_16 (i : Fin 16) : Nat := fw_16_list.getD i.1 0
def fq_16_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_16 (i : Fin 16) : Bool := fq_16_list.getD i.1 false
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.forcedFalse 0) := j_0_force_checked

def fw_17_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_17 (i : Fin 16) : Nat := fw_17_list.getD i.1 0
def fq_17_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_17 (i : Fin 16) : Bool := fq_17_list.getD i.1 false
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 0 fq_17 = (ObeliskDictionary.ForceVal.forcedFalse 0) := j_0_force_checked

def fw_18_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_18 (i : Fin 16) : Nat := fw_18_list.getD i.1 0
def fq_18_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_18 (i : Fin 16) : Bool := fq_18_list.getD i.1 false
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 0 fq_18 = (ObeliskDictionary.ForceVal.forcedFalse 0) := j_0_force_checked

def fw_19_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_19 (i : Fin 16) : Nat := fw_19_list.getD i.1 0
def fq_19_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_19 (i : Fin 16) : Bool := fq_19_list.getD i.1 false
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 0 fq_19 = (ObeliskDictionary.ForceVal.forcedFalse 0) := j_0_force_checked

def fw_20_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_20 (i : Fin 16) : Nat := fw_20_list.getD i.1 0
def fq_20_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_20 (i : Fin 16) : Bool := fq_20_list.getD i.1 false
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 0 fq_20 = (ObeliskDictionary.ForceVal.forcedFalse 0) := j_0_force_checked

def fw_21_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_21 (i : Fin 16) : Nat := fw_21_list.getD i.1 0
def fq_21_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_21 (i : Fin 16) : Bool := fq_21_list.getD i.1 false
theorem j_21_force_checked : ObeliskDictionary.evalForce fw_21 0 fq_21 = (ObeliskDictionary.ForceVal.forcedFalse 0) := j_0_force_checked

def fw_22_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_22 (i : Fin 16) : Nat := fw_22_list.getD i.1 0
def fq_22_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_22 (i : Fin 16) : Bool := fq_22_list.getD i.1 false
theorem j_22_force_checked : ObeliskDictionary.evalForce fw_22 0 fq_22 = (ObeliskDictionary.ForceVal.forcedFalse 0) := j_0_force_checked

def fw_23_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_23 (i : Fin 16) : Nat := fw_23_list.getD i.1 0
def fq_23_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_23 (i : Fin 16) : Bool := fq_23_list.getD i.1 false
theorem j_23_force_checked : ObeliskDictionary.evalForce fw_23 0 fq_23 = (ObeliskDictionary.ForceVal.forcedFalse 0) := j_0_force_checked

def fw_24_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_24 (i : Fin 16) : Nat := fw_24_list.getD i.1 0
def fq_24_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_24 (i : Fin 16) : Bool := fq_24_list.getD i.1 false
theorem j_24_force_checked : ObeliskDictionary.evalForce fw_24 0 fq_24 = (ObeliskDictionary.ForceVal.forcedFalse 0) := j_0_force_checked

def fw_25_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_25 (i : Fin 16) : Nat := fw_25_list.getD i.1 0
def fq_25_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_25 (i : Fin 16) : Bool := fq_25_list.getD i.1 false
theorem j_25_force_checked : ObeliskDictionary.evalForce fw_25 0 fq_25 = (ObeliskDictionary.ForceVal.forcedFalse 0) := j_0_force_checked

def r_26_list : List Nat := read_seen
def r_26 (i : Fin 16) : Nat := r_26_list.getD i.1 0
def q_26_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1]
def q_26 (i : Fin 16) : Nat := q_26_list.getD i.1 0
theorem j_26_covers_refuted : ¬ ObeliskUnified.Covers r_26 q_26 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨1, by decide⟩ : Fin 16)) (by decide +kernel) (by decide) ((fibre_iff r_26 q_26).mpr h)

def r_27_list : List Nat := read_seen
def r_27 (i : Fin 16) : Nat := r_27_list.getD i.1 0
def q_27_list : List Nat := [1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0]
def q_27 (i : Fin 16) : Nat := q_27_list.getD i.1 0
theorem j_27_covers_refuted : ¬ ObeliskUnified.Covers r_27 q_27 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨2, by decide⟩ : Fin 16)) (by decide +kernel) (by decide) ((fibre_iff r_27 q_27).mpr h)

def r_28_list : List Nat := read_seen
def r_28 (i : Fin 16) : Nat := r_28_list.getD i.1 0
def q_28_list : List Nat := [1, 1, 1, 0, 1, 1, 1, 0, 1, 1, 1, 0, 1, 1, 1, 0]
def q_28 (i : Fin 16) : Nat := q_28_list.getD i.1 0
theorem j_28_covers_refuted : ¬ ObeliskUnified.Covers r_28 q_28 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨3, by decide⟩ : Fin 16)) (by decide +kernel) (by decide) ((fibre_iff r_28 q_28).mpr h)

#print axioms modelD_valid
#print axioms alg_old_verified
#print axioms alg_next_verified
#print axioms alg_edge0_verified
#print axioms alg_edge1_verified
#print axioms alg_edge2_verified
#print axioms alg_edge3_verified
#print axioms alg_a1732_verified
#print axioms alg_a3652_verified
#print axioms alg_a1050308_verified
#print axioms alg_a1577_verified
#print axioms alg_a617_verified
#print axioms alg_a140_verified
#print axioms alg_a2060_verified
#print axioms alg_a1048716_verified
#print axioms alg_a1908_verified
#print axioms alg_a602_verified
#print axioms alg_a1562_verified
#print axioms alg_dirty_verified
#print axioms alg_back_verified
#print axioms alg_w0u0_verified
#print axioms alg_w0u1_verified
#print axioms alg_w0u2_verified
#print axioms alg_w0u3_verified
#print axioms alg_w0u4_verified
#print axioms alg_w1u0_verified
#print axioms alg_w1u1_verified
#print axioms alg_w1u2_verified
#print axioms alg_w1u3_verified
#print axioms alg_w1u4_verified
#print axioms alg_w2u0_verified
#print axioms alg_w2u1_verified
#print axioms alg_w2u2_verified
#print axioms alg_w2u3_verified
#print axioms alg_w2u4_verified
#print axioms alg_w3u0_verified
#print axioms alg_w3u1_verified
#print axioms alg_w3u2_verified
#print axioms alg_w3u3_verified
#print axioms alg_w3u4_verified
#print axioms alg_finish0_verified
#print axioms alg_restore0_verified
#print axioms alg_finish1_verified
#print axioms alg_restore1_verified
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
#print axioms j_26_covers_refuted
#print axioms j_27_covers_refuted
#print axioms j_28_covers_refuted
end Cert_Joint
