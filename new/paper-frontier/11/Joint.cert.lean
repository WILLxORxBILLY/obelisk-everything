import ForceDictionary
set_option autoImplicit false
namespace Cert_Joint
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, true, false, true, false], [true, false, false, true, false, true], [true, false, false, true, true, false], [false, true, true, false, false, false], [true, false, true, false, false, true], [false, true, false, false, true, false]]
def modelD (i j : Fin 6) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_v3 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)))
theorem alg_v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v3) = [true, true, true, true, true, true] := by decide

def alg_v5 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)))
theorem alg_v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v5) = [true, true, true, true, false, false] := by decide

def alg_v45 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)))
theorem alg_v45_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v45) = [true, true, true, true, false, true] := by decide

def alg_v43 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))
theorem alg_v43_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v43) = [true, true, true, true, true, false] := by decide

def alg_v54 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)))
theorem alg_v54_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v54) = [true, true, false, false, true, true] := by decide

def alg_v51 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))
theorem alg_v51_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v51) = [false, false, true, true, true, true] := by decide

def alg_v34 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)))
theorem alg_v34_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v34) = [true, true, false, true, true, true] := by decide

def alg_v23 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)))
theorem alg_v23_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v23) = [true, true, true, false, true, true] := by decide

def alg_v32 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_v3 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))
theorem alg_v32_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v32) = [false, true, true, false, false, true] := by decide

def alg_v11 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_v3 (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)))
theorem alg_v11_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v11) = [true, false, false, true, true, true] := by decide

def alg_v19 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_v3 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)))
theorem alg_v19_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v19) = [false, true, false, true, true, false] := by decide

def alg_v4 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_v3 (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)))
theorem alg_v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v4) = [true, false, true, true, false, true] := by decide

def alg_v13 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_v5 (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)))
theorem alg_v13_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v13) = [true, false, false, true, false, false] := by decide

def alg_v14 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_v45 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))
theorem alg_v14_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v14) = [false, true, true, false, true, true] := by decide

def alg_v42 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_v45 (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)))
theorem alg_v42_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v42) = [true, false, true, true, true, true] := by decide

def alg_v59 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_v43 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)))
theorem alg_v59_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v59) = [false, true, false, true, true, true] := by decide

def alg_v49 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_v54 (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)))
theorem alg_v49_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v49) = [true, false, false, false, false, true] := by decide

def alg_v27 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_v54 alg_v45)
theorem alg_v27_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v27) = [false, false, true, true, true, false] := by decide

def alg_v52 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_v51 (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)))
theorem alg_v52_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v52) = [false, true, true, true, false, true] := by decide

def alg_v30 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_v51 alg_v45)
theorem alg_v30_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v30) = [true, true, false, false, true, false] := by decide

def alg_v50 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_v34 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)))
theorem alg_v50_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v50) = [false, true, true, true, true, false] := by decide

def alg_v39 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_v34 alg_v5)
theorem alg_v39_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v39) = [false, false, true, false, true, true] := by decide

def alg_v9 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_v34 alg_v43)
theorem alg_v9_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v9) = [false, false, true, false, false, true] := by decide

def alg_v17 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_v34 alg_v51)
theorem alg_v17_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v17) = [true, true, true, false, false, false] := by decide

def alg_v58 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_v23 alg_v45)
theorem alg_v58_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v58) = [false, false, false, true, true, false] := by decide

def alg_v60 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_v23 alg_v43)
theorem alg_v60_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v60) = [false, false, false, true, false, true] := by decide

def alg_v55 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_v32 alg_v23)
theorem alg_v55_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v55) = [true, false, false, false, true, false] := by decide

def alg_v12 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_v11 (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)))
theorem alg_v12_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v12) = [true, true, false, true, false, true] := by decide

def alg_v56 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_v11 alg_v51)
theorem alg_v56_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v56) = [true, false, true, false, false, false] := by decide

def alg_v41 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_v11 alg_v34)
theorem alg_v41_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v41) = [false, true, false, false, false, false] := by decide

def alg_v1 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6))))
theorem alg_v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v1) = [false, true, false, false, false, true] := by decide

def alg_v2 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6))))
theorem alg_v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v2) = [true, false, true, true, true, false] := by decide

def alg_v6 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))
theorem alg_v6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v6) = [false, false, false, false, true, true] := by decide

def alg_v10 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6))))
theorem alg_v10_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v10) = [true, true, false, true, true, false] := by decide

def alg_v15 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)))
theorem alg_v15_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v15) = [false, false, true, false, true, false] := by decide

def alg_v18 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6))))
theorem alg_v18_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v18) = [false, false, false, true, true, true] := by decide

def alg_v20 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6))))
theorem alg_v20_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v20) = [false, false, false, true, false, false] := by decide

def alg_v21 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))
theorem alg_v21_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v21) = [false, true, false, true, false, true] := by decide

def alg_v22 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))
theorem alg_v22_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v22) = [true, false, true, false, true, false] := by decide

def alg_v24 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)))
theorem alg_v24_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v24) = [true, true, false, false, false, true] := by decide

def alg_v25 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)))))
theorem alg_v25_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v25) = [true, false, false, false, false, false] := by decide

def alg_v26 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)))))
theorem alg_v26_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v26) = [false, true, true, true, true, true] := by decide

def alg_v28 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)))))
theorem alg_v28_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v28) = [false, true, true, true, false, false] := by decide

def alg_v29 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))
theorem alg_v29_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v29) = [false, false, true, true, false, true] := by decide

def alg_v31 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6))))
theorem alg_v31_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v31) = [true, false, false, false, true, true] := by decide

def alg_v33 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)))
theorem alg_v33_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v33) = [false, false, true, false, false, false] := by decide

def alg_v36 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)))
theorem alg_v36_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v36) = [true, true, false, true, false, false] := by decide

def alg_v40 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6))))
theorem alg_v40_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v40) = [false, false, false, false, false, true] := by decide

def alg_v44 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6))))
theorem alg_v44_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v44) = [true, false, true, true, false, false] := by decide

def alg_v46 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)))
theorem alg_v46_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v46) = [false, false, false, false, true, false] := by decide

def alg_v47 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)))))
theorem alg_v47_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v47) = [false, true, false, false, true, true] := by decide

def alg_v48 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))
theorem alg_v48_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v48) = [true, true, false, false, false, false] := by decide

def alg_v53 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)))
theorem alg_v53_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v53) = [false, false, true, true, false, false] := by decide

def alg_v57 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6))))
theorem alg_v57_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v57) = [true, true, true, false, false, true] := by decide

def alg_v61 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))
theorem alg_v61_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v61) = [false, true, false, true, false, false] := by decide

def alg_v62 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))
theorem alg_v62_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v62) = [true, false, true, false, true, true] := by decide

def alg_v63 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)))))
theorem alg_v63_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v63) = [true, true, true, false, true, false] := by decide

def alg_sel0 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))))
theorem alg_sel0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sel0) = [true, true, false, true, false, false] := by decide

def alg_lap0 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) alg_v56) alg_v56) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) alg_v56) alg_v56) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) alg_v56) alg_v56))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) alg_v56) alg_v56) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) alg_v56) alg_v56) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) alg_v56) alg_v56))))
theorem alg_lap0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_lap0) = [true, true, true, true, false, false] := by decide

def alg_z0 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) alg_v20))) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) alg_v20))) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) alg_v20))) alg_v20))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) alg_v20))) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) alg_v20))) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) alg_v20))) alg_v20)))) alg_v5)
theorem alg_z0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z0) = [false, false, false, false, false, false] := by decide

def alg_dir0 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) alg_v56) alg_v56) alg_v20) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) alg_v56) alg_v56) alg_v20) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) alg_v56) alg_v56) alg_v20) alg_v20))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) alg_v56) alg_v56) alg_v20) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) alg_v56) alg_v56) alg_v20) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) alg_v56) alg_v56) alg_v20) alg_v20))))
theorem alg_dir0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dir0) = [false, false, false, false, false, false] := by decide

def alg_feed0 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v32 alg_z0) alg_z0) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) alg_z0) alg_z0) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v24 alg_z0) alg_z0))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v20 alg_z0) alg_z0) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v46 alg_z0) alg_z0) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v17 alg_z0) alg_z0))))
theorem alg_feed0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_feed0) = [false, false, false, false, false, false] := by decide

def alg_reuse0 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) alg_feed0))) alg_feed0) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) alg_feed0))) alg_feed0) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) alg_feed0))) alg_feed0))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) alg_feed0))) alg_feed0) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) alg_feed0))) alg_feed0) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) alg_feed0))) alg_feed0))))
theorem alg_reuse0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_reuse0) = [false, false, false, false, false, false] := by decide

def alg_sel1 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v42 (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD alg_v42 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v41 (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD alg_v41 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v4 (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD alg_v4 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v11 (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD alg_v11 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))))
theorem alg_sel1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sel1) = [false, false, false, false, false, true] := by decide

def alg_lap1 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v42 alg_v56) alg_v56) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v41 alg_v56) alg_v56) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v4 alg_v56) alg_v56))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) alg_v56) alg_v56) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) alg_v56) alg_v56) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v11 alg_v56) alg_v56))))
theorem alg_lap1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_lap1) = [true, true, true, true, false, false] := by decide

def alg_z1 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v42 (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD alg_v42 alg_v20))) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v41 (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD alg_v41 alg_v20))) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v4 (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD alg_v4 alg_v20))) alg_v20))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) alg_v20))) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) alg_v20))) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v11 (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD alg_v11 alg_v20))) alg_v20)))) alg_v5)
theorem alg_z1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z1) = [true, true, false, true, true, true] := by decide

def alg_dir1 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v42 alg_v56) alg_v56) alg_v20) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v41 alg_v56) alg_v56) alg_v20) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v4 alg_v56) alg_v56) alg_v20) alg_v20))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) alg_v56) alg_v56) alg_v20) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) alg_v56) alg_v56) alg_v20) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v11 alg_v56) alg_v56) alg_v20) alg_v20))))
theorem alg_dir1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dir1) = [true, true, false, true, true, true] := by decide

def alg_feed1 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v32 alg_z1) alg_z1) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) alg_z1) alg_z1) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v24 alg_z1) alg_z1))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v20 alg_z1) alg_z1) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v46 alg_z1) alg_z1) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v17 alg_z1) alg_z1))))
theorem alg_feed1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_feed1) = [false, true, false, false, false, true] := by decide

def alg_reuse1 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v42 (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD alg_v42 alg_feed1))) alg_feed1) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v41 (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD alg_v41 alg_feed1))) alg_feed1) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v4 (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD alg_v4 alg_feed1))) alg_feed1))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) alg_feed1))) alg_feed1) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) alg_feed1))) alg_feed1) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v11 (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD alg_v11 alg_feed1))) alg_feed1))))
theorem alg_reuse1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_reuse1) = [false, false, true, false, true, true] := by decide

def alg_sel2 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v50 (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD alg_v50 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v49 (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD alg_v49 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v4 (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD alg_v4 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v19 (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD alg_v19 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))))
theorem alg_sel2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sel2) = [true, true, false, false, false, false] := by decide

def alg_lap2 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v50 alg_v56) alg_v56) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v49 alg_v56) alg_v56) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v4 alg_v56) alg_v56))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) alg_v56) alg_v56) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) alg_v56) alg_v56) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v19 alg_v56) alg_v56))))
theorem alg_lap2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_lap2) = [true, true, true, true, false, false] := by decide

def alg_z2 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v50 (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD alg_v50 alg_v20))) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v49 (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD alg_v49 alg_v20))) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v4 (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD alg_v4 alg_v20))) alg_v20))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) alg_v20))) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) alg_v20))) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v19 (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD alg_v19 alg_v20))) alg_v20)))) alg_v5)
theorem alg_z2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z2) = [false, false, false, false, false, false] := by decide

def alg_dir2 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v50 alg_v56) alg_v56) alg_v20) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v49 alg_v56) alg_v56) alg_v20) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v4 alg_v56) alg_v56) alg_v20) alg_v20))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) alg_v56) alg_v56) alg_v20) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) alg_v56) alg_v56) alg_v20) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v19 alg_v56) alg_v56) alg_v20) alg_v20))))
theorem alg_dir2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dir2) = [false, false, false, false, false, false] := by decide

def alg_feed2 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v32 alg_z2) alg_z2) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) alg_z2) alg_z2) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v24 alg_z2) alg_z2))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v20 alg_z2) alg_z2) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v46 alg_z2) alg_z2) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v17 alg_z2) alg_z2))))
theorem alg_feed2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_feed2) = [false, false, false, false, false, false] := by decide

def alg_reuse2 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v50 (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD alg_v50 alg_feed2))) alg_feed2) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v49 (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD alg_v49 alg_feed2))) alg_feed2) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v4 (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD alg_v4 alg_feed2))) alg_feed2))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) alg_feed2))) alg_feed2) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) alg_feed2))) alg_feed2) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v19 (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD alg_v19 alg_feed2))) alg_feed2))))
theorem alg_reuse2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_reuse2) = [false, false, false, false, false, false] := by decide

def alg_sel3 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v11 (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD alg_v11 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v19 (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD alg_v19 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)))))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v41 (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD alg_v41 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v42 (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD alg_v42 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v49 (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD alg_v49 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v50 (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD alg_v50 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)))))))
theorem alg_sel3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sel3) = [false, false, false, true, false, true] := by decide

def alg_lap3 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) alg_v56) alg_v56) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v11 alg_v56) alg_v56)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v19 alg_v56) alg_v56) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) alg_v56) alg_v56) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) alg_v56) alg_v56)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) alg_v56) alg_v56) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v41 alg_v56) alg_v56)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v42 alg_v56) alg_v56) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v49 alg_v56) alg_v56) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v50 alg_v56) alg_v56)))))
theorem alg_lap3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_lap3) = [true, true, true, true, false, false] := by decide

def alg_z3 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) alg_v20))) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v11 (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD alg_v11 alg_v20))) alg_v20)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v19 (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD alg_v19 alg_v20))) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) alg_v20))) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) alg_v20))) alg_v20)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) alg_v20))) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v41 (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD alg_v41 alg_v20))) alg_v20)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v42 (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD alg_v42 alg_v20))) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v49 (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD alg_v49 alg_v20))) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v50 (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD alg_v50 alg_v20))) alg_v20))))) alg_v5)
theorem alg_z3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z3) = [true, true, false, true, true, true] := by decide

def alg_dir3 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) alg_v56) alg_v56) alg_v20) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v11 alg_v56) alg_v56) alg_v20) alg_v20)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v19 alg_v56) alg_v56) alg_v20) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) alg_v56) alg_v56) alg_v20) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) alg_v56) alg_v56) alg_v20) alg_v20)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) alg_v56) alg_v56) alg_v20) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v41 alg_v56) alg_v56) alg_v20) alg_v20)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v42 alg_v56) alg_v56) alg_v20) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v49 alg_v56) alg_v56) alg_v20) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v50 alg_v56) alg_v56) alg_v20) alg_v20)))))
theorem alg_dir3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dir3) = [true, true, false, true, true, true] := by decide

def alg_feed3 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v32 alg_z3) alg_z3) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) alg_z3) alg_z3) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v24 alg_z3) alg_z3))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v20 alg_z3) alg_z3) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v46 alg_z3) alg_z3) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v17 alg_z3) alg_z3))))
theorem alg_feed3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_feed3) = [false, true, false, false, false, true] := by decide

def alg_reuse3 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) alg_feed3))) alg_feed3) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v11 (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD alg_v11 alg_feed3))) alg_feed3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v19 (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD alg_v19 alg_feed3))) alg_feed3) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) alg_feed3))) alg_feed3) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) alg_feed3))) alg_feed3)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) alg_feed3))) alg_feed3) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v41 (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD alg_v41 alg_feed3))) alg_feed3)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v42 (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD alg_v42 alg_feed3))) alg_feed3) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v49 (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD alg_v49 alg_feed3))) alg_feed3) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v50 (ObeliskDictionary.turnProfile modelD alg_v56 (ObeliskDictionary.turnProfile modelD alg_v50 alg_feed3))) alg_feed3)))))
theorem alg_reuse3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_reuse3) = [true, true, true, true, false, false] := by decide

def case_x0W : List (Fin 6 → Bool) := [alg_sel3, alg_sel3, alg_sel0, alg_sel0, alg_sel0, alg_sel1, alg_sel1, alg_sel2, alg_sel2]

def case_y0W : List (Fin 6 → Bool) := [alg_sel3, alg_sel3, alg_sel0, alg_sel0, alg_sel0, alg_sel1, alg_sel1, alg_sel2, alg_sel2]

def case_w0W : List (Fin 6 → Bool) := [alg_sel3, alg_sel3, alg_sel0, alg_sel0, alg_sel0, alg_sel1, alg_sel1, alg_sel2, alg_sel2]

def case_u0W : List (Fin 6 → Bool) := [alg_z3, alg_z3, alg_z0, alg_z0, alg_z0, alg_z1, alg_z1, alg_z2, alg_z2]

def case_next0W : List (Fin 6 → Bool) := [alg_reuse3, alg_reuse3, alg_reuse0, alg_reuse0, alg_reuse0, alg_reuse1, alg_reuse1, alg_reuse2, alg_reuse2]

def case_x1W : List (Fin 6 → Bool) := [alg_sel3, alg_sel0, alg_sel0, alg_sel1, alg_sel2, alg_sel0, alg_sel2, alg_sel0, alg_sel1]

def case_y1W : List (Fin 6 → Bool) := [alg_sel3, alg_sel0, alg_sel0, alg_sel1, alg_sel2, alg_sel0, alg_sel2, alg_sel0, alg_sel1]

def case_w1W : List (Fin 6 → Bool) := [alg_sel3, alg_sel0, alg_sel0, alg_sel1, alg_sel2, alg_sel0, alg_sel2, alg_sel0, alg_sel1]

def case_u1W : List (Fin 6 → Bool) := [alg_z3, alg_z0, alg_z0, alg_z1, alg_z2, alg_z0, alg_z2, alg_z0, alg_z1]

def case_next1W : List (Fin 6 → Bool) := [alg_reuse3, alg_reuse0, alg_reuse0, alg_reuse1, alg_reuse2, alg_reuse0, alg_reuse2, alg_reuse0, alg_reuse1]

def case_x2W : List (Fin 6 → Bool) := [alg_sel3, alg_sel1, alg_sel2, alg_sel2, alg_sel1, alg_sel2, alg_sel0, alg_sel1, alg_sel0]

def case_y2W : List (Fin 6 → Bool) := [alg_sel3, alg_sel1, alg_sel2, alg_sel2, alg_sel1, alg_sel2, alg_sel0, alg_sel1, alg_sel0]

def case_w2W : List (Fin 6 → Bool) := [alg_sel3, alg_sel1, alg_sel2, alg_sel2, alg_sel1, alg_sel2, alg_sel0, alg_sel1, alg_sel0]

def case_u2W : List (Fin 6 → Bool) := [alg_z3, alg_z1, alg_z2, alg_z2, alg_z1, alg_z2, alg_z0, alg_z1, alg_z0]

def case_next2W : List (Fin 6 → Bool) := [alg_reuse3, alg_reuse1, alg_reuse2, alg_reuse2, alg_reuse1, alg_reuse2, alg_reuse0, alg_reuse1, alg_reuse0]

def case_x3W : List (Fin 6 → Bool) := [alg_sel3, alg_sel0, alg_sel0, alg_sel0, alg_sel0, alg_sel1, alg_sel2, alg_sel1, alg_sel2]

def case_y3W : List (Fin 6 → Bool) := [alg_sel3, alg_sel0, alg_sel0, alg_sel0, alg_sel0, alg_sel1, alg_sel2, alg_sel1, alg_sel2]

def case_w3W : List (Fin 6 → Bool) := [alg_sel3, alg_sel0, alg_sel0, alg_sel0, alg_sel0, alg_sel1, alg_sel2, alg_sel1, alg_sel2]

def case_u3W : List (Fin 6 → Bool) := [alg_z3, alg_z0, alg_z0, alg_z0, alg_z0, alg_z1, alg_z2, alg_z1, alg_z2]

def case_next3W : List (Fin 6 → Bool) := [alg_reuse3, alg_reuse0, alg_reuse0, alg_reuse0, alg_reuse0, alg_reuse1, alg_reuse2, alg_reuse1, alg_reuse2]

def case_x4W : List (Fin 6 → Bool) := [alg_sel3, alg_sel1, alg_sel1, alg_sel1, alg_sel2, alg_sel0, alg_sel0, alg_sel2, alg_sel1]

def case_y4W : List (Fin 6 → Bool) := [alg_sel3, alg_sel1, alg_sel1, alg_sel1, alg_sel2, alg_sel0, alg_sel0, alg_sel2, alg_sel1]

def case_w4W : List (Fin 6 → Bool) := [alg_sel3, alg_sel1, alg_sel1, alg_sel1, alg_sel2, alg_sel0, alg_sel0, alg_sel2, alg_sel1]

def case_u4W : List (Fin 6 → Bool) := [alg_z3, alg_z1, alg_z1, alg_z1, alg_z2, alg_z0, alg_z0, alg_z2, alg_z1]

def case_next4W : List (Fin 6 → Bool) := [alg_reuse3, alg_reuse1, alg_reuse1, alg_reuse1, alg_reuse2, alg_reuse0, alg_reuse0, alg_reuse2, alg_reuse1]

def case_x5W : List (Fin 6 → Bool) := [alg_sel3, alg_sel0, alg_sel0, alg_sel2, alg_sel1, alg_sel2, alg_sel1, alg_sel0, alg_sel0]

def case_y5W : List (Fin 6 → Bool) := [alg_sel3, alg_sel0, alg_sel0, alg_sel2, alg_sel1, alg_sel2, alg_sel1, alg_sel0, alg_sel0]

def case_w5W : List (Fin 6 → Bool) := [alg_sel3, alg_sel0, alg_sel0, alg_sel2, alg_sel1, alg_sel2, alg_sel1, alg_sel0, alg_sel0]

def case_u5W : List (Fin 6 → Bool) := [alg_z3, alg_z0, alg_z0, alg_z2, alg_z1, alg_z2, alg_z1, alg_z0, alg_z0]

def case_next5W : List (Fin 6 → Bool) := [alg_reuse3, alg_reuse0, alg_reuse0, alg_reuse2, alg_reuse1, alg_reuse2, alg_reuse1, alg_reuse0, alg_reuse0]

def case_x6W : List (Fin 6 → Bool) := [alg_sel3, alg_sel2, alg_sel2, alg_sel0, alg_sel0, alg_sel0, alg_sel0, alg_sel0, alg_sel0]

def case_y6W : List (Fin 6 → Bool) := [alg_sel3, alg_sel2, alg_sel2, alg_sel0, alg_sel0, alg_sel0, alg_sel0, alg_sel0, alg_sel0]

def case_w6W : List (Fin 6 → Bool) := [alg_sel3, alg_sel2, alg_sel2, alg_sel0, alg_sel0, alg_sel0, alg_sel0, alg_sel0, alg_sel0]

def case_u6W : List (Fin 6 → Bool) := [alg_z3, alg_z2, alg_z2, alg_z0, alg_z0, alg_z0, alg_z0, alg_z0, alg_z0]

def case_next6W : List (Fin 6 → Bool) := [alg_reuse3, alg_reuse2, alg_reuse2, alg_reuse0, alg_reuse0, alg_reuse0, alg_reuse0, alg_reuse0, alg_reuse0]

def case_x7W : List (Fin 6 → Bool) := [alg_sel3, alg_sel2, alg_sel2, alg_sel0, alg_sel0, alg_sel0, alg_sel0, alg_sel0, alg_sel0]

def case_y7W : List (Fin 6 → Bool) := [alg_sel3, alg_sel2, alg_sel2, alg_sel0, alg_sel0, alg_sel0, alg_sel0, alg_sel0, alg_sel0]

def case_w7W : List (Fin 6 → Bool) := [alg_sel3, alg_sel2, alg_sel2, alg_sel0, alg_sel0, alg_sel0, alg_sel0, alg_sel0, alg_sel0]

def case_u7W : List (Fin 6 → Bool) := [alg_z3, alg_z2, alg_z2, alg_z0, alg_z0, alg_z0, alg_z0, alg_z0, alg_z0]

def case_next7W : List (Fin 6 → Bool) := [alg_reuse3, alg_reuse2, alg_reuse2, alg_reuse0, alg_reuse0, alg_reuse0, alg_reuse0, alg_reuse0, alg_reuse0]

def case_x8W : List (Fin 6 → Bool) := [alg_sel3, alg_sel1, alg_sel1, alg_sel0, alg_sel0, alg_sel0, alg_sel0, alg_sel0, alg_sel0]

def case_y8W : List (Fin 6 → Bool) := [alg_sel3, alg_sel1, alg_sel1, alg_sel0, alg_sel0, alg_sel0, alg_sel0, alg_sel0, alg_sel0]

def case_w8W : List (Fin 6 → Bool) := [alg_sel3, alg_sel1, alg_sel1, alg_sel0, alg_sel0, alg_sel0, alg_sel0, alg_sel0, alg_sel0]

def case_u8W : List (Fin 6 → Bool) := [alg_z3, alg_z1, alg_z1, alg_z0, alg_z0, alg_z0, alg_z0, alg_z0, alg_z0]

def case_next8W : List (Fin 6 → Bool) := [alg_reuse3, alg_reuse1, alg_reuse1, alg_reuse0, alg_reuse0, alg_reuse0, alg_reuse0, alg_reuse0, alg_reuse0]

def read_x0 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_v24 case_x0W)

def read_y0 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_v20 case_y0W)

def read_w0 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_v46 case_w0W)

def read_u0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_u0W)

def read_next0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_next0W)

def read_d0 : List Nat := (ObeliskDictionary.otherNatLists read_u0 read_next0)

def read_x1 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_v24 case_x1W)

def read_y1 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_v20 case_y1W)

def read_w1 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_v46 case_w1W)

def read_u1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_u1W)

def read_next1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_next1W)

def read_d1 : List Nat := (ObeliskDictionary.otherNatLists read_u1 read_next1)

def read_x2 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_v24 case_x2W)

def read_y2 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_v20 case_y2W)

def read_w2 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_v46 case_w2W)

def read_u2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_u2W)

def read_next2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_next2W)

def read_d2 : List Nat := (ObeliskDictionary.otherNatLists read_u2 read_next2)

def read_x3 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_v24 case_x3W)

def read_y3 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_v20 case_y3W)

def read_w3 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_v46 case_w3W)

def read_u3 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_u3W)

def read_next3 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_next3W)

def read_d3 : List Nat := (ObeliskDictionary.otherNatLists read_u3 read_next3)

def read_x4 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_v24 case_x4W)

def read_y4 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_v20 case_y4W)

def read_w4 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_v46 case_w4W)

def read_u4 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_u4W)

def read_next4 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_next4W)

def read_d4 : List Nat := (ObeliskDictionary.otherNatLists read_u4 read_next4)

def read_x5 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_v24 case_x5W)

def read_y5 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_v20 case_y5W)

def read_w5 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_v46 case_w5W)

def read_u5 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_u5W)

def read_next5 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_next5W)

def read_d5 : List Nat := (ObeliskDictionary.otherNatLists read_u5 read_next5)

def read_x6 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_v24 case_x6W)

def read_y6 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_v20 case_y6W)

def read_w6 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_v46 case_w6W)

def read_u6 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_u6W)

def read_next6 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_next6W)

def read_d6 : List Nat := (ObeliskDictionary.otherNatLists read_u6 read_next6)

def read_x7 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_v24 case_x7W)

def read_y7 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_v20 case_y7W)

def read_w7 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_v46 case_w7W)

def read_u7 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_u7W)

def read_next7 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_next7W)

def read_d7 : List Nat := (ObeliskDictionary.otherNatLists read_u7 read_next7)

def read_x8 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_v24 case_x8W)

def read_y8 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_v20 case_y8W)

def read_w8 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_v46 case_w8W)

def read_u8 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_u8W)

def read_next8 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_next8W)

def read_d8 : List Nat := (ObeliskDictionary.otherNatLists read_u8 read_next8)

def read_delta0x1 : List Nat := (ObeliskDictionary.otherNatLists read_x0 read_y8)

def read_delta0x3 : List Nat := (ObeliskDictionary.otherNatLists read_x0 read_w6)

def read_delta1x1 : List Nat := (ObeliskDictionary.otherNatLists read_x1 read_y0)

def read_delta1x3 : List Nat := (ObeliskDictionary.otherNatLists read_x1 read_w7)

def read_delta2x1 : List Nat := (ObeliskDictionary.otherNatLists read_x2 read_y1)

def read_delta2x3 : List Nat := (ObeliskDictionary.otherNatLists read_x2 read_w8)

def read_delta3x1 : List Nat := (ObeliskDictionary.otherNatLists read_x3 read_y2)

def read_delta3x3 : List Nat := (ObeliskDictionary.otherNatLists read_x3 read_w0)

def read_delta4x1 : List Nat := (ObeliskDictionary.otherNatLists read_x4 read_y3)

def read_delta4x3 : List Nat := (ObeliskDictionary.otherNatLists read_x4 read_w1)

def read_delta5x1 : List Nat := (ObeliskDictionary.otherNatLists read_x5 read_y4)

def read_delta5x3 : List Nat := (ObeliskDictionary.otherNatLists read_x5 read_w2)

def read_delta6x1 : List Nat := (ObeliskDictionary.otherNatLists read_x6 read_y5)

def read_delta6x3 : List Nat := (ObeliskDictionary.otherNatLists read_x6 read_w3)

def read_delta7x1 : List Nat := (ObeliskDictionary.otherNatLists read_x7 read_y6)

def read_delta7x3 : List Nat := (ObeliskDictionary.otherNatLists read_x7 read_w4)

def read_delta8x1 : List Nat := (ObeliskDictionary.otherNatLists read_x8 read_y7)

def read_delta8x3 : List Nat := (ObeliskDictionary.otherNatLists read_x8 read_w5)

def read_pair0x0 : List Nat := (ObeliskDictionary.otherNatLists read_x0 read_x3)

def read_pair0x1 : List Nat := (ObeliskDictionary.otherNatLists read_y0 read_x4)

def read_pair0x2 : List Nat := (ObeliskDictionary.otherNatLists read_w0 read_x5)

def read_pair1x0 : List Nat := (ObeliskDictionary.otherNatLists read_x1 read_y3)

def read_pair1x1 : List Nat := (ObeliskDictionary.otherNatLists read_y1 read_y4)

def read_pair1x2 : List Nat := (ObeliskDictionary.otherNatLists read_w1 read_y5)

def read_pair2x0 : List Nat := (ObeliskDictionary.otherNatLists read_x2 read_w3)

def read_pair2x1 : List Nat := (ObeliskDictionary.otherNatLists read_y2 read_w4)

def read_pair2x2 : List Nat := (ObeliskDictionary.otherNatLists read_w2 read_w5)

def fw_0_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_0 (i : Fin 9) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_0 (i : Fin 9) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_1 (i : Fin 9) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_1 (i : Fin 9) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_2 (i : Fin 9) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_2 (i : Fin 9) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_3 (i : Fin 9) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_3 (i : Fin 9) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_4 (i : Fin 9) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_4 (i : Fin 9) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_5 (i : Fin 9) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_5 (i : Fin 9) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_6 (i : Fin 9) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_6 (i : Fin 9) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_7 (i : Fin 9) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_7 (i : Fin 9) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_8 (i : Fin 9) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_8 (i : Fin 9) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_9_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_9 (i : Fin 9) : Nat := fw_9_list.getD i.1 0
def fq_9_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_9 (i : Fin 9) : Bool := fq_9_list.getD i.1 false
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_10_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_10 (i : Fin 9) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_10 (i : Fin 9) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_11 (i : Fin 9) : Nat := fw_11_list.getD i.1 0
def fq_11_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_11 (i : Fin 9) : Bool := fq_11_list.getD i.1 false
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_12 (i : Fin 9) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_12 (i : Fin 9) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_13_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_13 (i : Fin 9) : Nat := fw_13_list.getD i.1 0
def fq_13_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_13 (i : Fin 9) : Bool := fq_13_list.getD i.1 false
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_14_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_14 (i : Fin 9) : Nat := fw_14_list.getD i.1 0
def fq_14_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_14 (i : Fin 9) : Bool := fq_14_list.getD i.1 false
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_15_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_15 (i : Fin 9) : Nat := fw_15_list.getD i.1 0
def fq_15_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_15 (i : Fin 9) : Bool := fq_15_list.getD i.1 false
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_16_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_16 (i : Fin 9) : Nat := fw_16_list.getD i.1 0
def fq_16_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_16 (i : Fin 9) : Bool := fq_16_list.getD i.1 false
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_17_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_17 (i : Fin 9) : Nat := fw_17_list.getD i.1 0
def fq_17_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_17 (i : Fin 9) : Bool := fq_17_list.getD i.1 false
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 0 fq_17 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_18_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_18 (i : Fin 9) : Nat := fw_18_list.getD i.1 0
def fq_18_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_18 (i : Fin 9) : Bool := fq_18_list.getD i.1 false
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 0 fq_18 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_19_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_19 (i : Fin 9) : Nat := fw_19_list.getD i.1 0
def fq_19_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_19 (i : Fin 9) : Bool := fq_19_list.getD i.1 false
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 0 fq_19 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_20_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_20 (i : Fin 9) : Nat := fw_20_list.getD i.1 0
def fq_20_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_20 (i : Fin 9) : Bool := fq_20_list.getD i.1 false
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 0 fq_20 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_21_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_21 (i : Fin 9) : Nat := fw_21_list.getD i.1 0
def fq_21_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_21 (i : Fin 9) : Bool := fq_21_list.getD i.1 false
theorem j_21_force_checked : ObeliskDictionary.evalForce fw_21 0 fq_21 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_22_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_22 (i : Fin 9) : Nat := fw_22_list.getD i.1 0
def fq_22_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_22 (i : Fin 9) : Bool := fq_22_list.getD i.1 false
theorem j_22_force_checked : ObeliskDictionary.evalForce fw_22 0 fq_22 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_23_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_23 (i : Fin 9) : Nat := fw_23_list.getD i.1 0
def fq_23_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_23 (i : Fin 9) : Bool := fq_23_list.getD i.1 false
theorem j_23_force_checked : ObeliskDictionary.evalForce fw_23 0 fq_23 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_24_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_24 (i : Fin 9) : Nat := fw_24_list.getD i.1 0
def fq_24_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_24 (i : Fin 9) : Bool := fq_24_list.getD i.1 false
theorem j_24_force_checked : ObeliskDictionary.evalForce fw_24 0 fq_24 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_25_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_25 (i : Fin 9) : Nat := fw_25_list.getD i.1 0
def fq_25_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_25 (i : Fin 9) : Bool := fq_25_list.getD i.1 false
theorem j_25_force_checked : ObeliskDictionary.evalForce fw_25 0 fq_25 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_26_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_26 (i : Fin 9) : Nat := fw_26_list.getD i.1 0
def fq_26_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_26 (i : Fin 9) : Bool := fq_26_list.getD i.1 false
theorem j_26_force_checked : ObeliskDictionary.evalForce fw_26 0 fq_26 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_27_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_27 (i : Fin 9) : Nat := fw_27_list.getD i.1 0
def fq_27_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_27 (i : Fin 9) : Bool := fq_27_list.getD i.1 false
theorem j_27_force_checked : ObeliskDictionary.evalForce fw_27 0 fq_27 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_28_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_28 (i : Fin 9) : Nat := fw_28_list.getD i.1 0
def fq_28_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_28 (i : Fin 9) : Bool := fq_28_list.getD i.1 false
theorem j_28_force_checked : ObeliskDictionary.evalForce fw_28 0 fq_28 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_29_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_29 (i : Fin 9) : Nat := fw_29_list.getD i.1 0
def fq_29_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_29 (i : Fin 9) : Bool := fq_29_list.getD i.1 false
theorem j_29_force_checked : ObeliskDictionary.evalForce fw_29 0 fq_29 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_30_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_30 (i : Fin 9) : Nat := fw_30_list.getD i.1 0
def fq_30_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_30 (i : Fin 9) : Bool := fq_30_list.getD i.1 false
theorem j_30_force_checked : ObeliskDictionary.evalForce fw_30 0 fq_30 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_31_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_31 (i : Fin 9) : Nat := fw_31_list.getD i.1 0
def fq_31_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_31 (i : Fin 9) : Bool := fq_31_list.getD i.1 false
theorem j_31_force_checked : ObeliskDictionary.evalForce fw_31 0 fq_31 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_32_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_32 (i : Fin 9) : Nat := fw_32_list.getD i.1 0
def fq_32_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_32 (i : Fin 9) : Bool := fq_32_list.getD i.1 false
theorem j_32_force_checked : ObeliskDictionary.evalForce fw_32 0 fq_32 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_33_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_33 (i : Fin 9) : Nat := fw_33_list.getD i.1 0
def fq_33_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_33 (i : Fin 9) : Bool := fq_33_list.getD i.1 false
theorem j_33_force_checked : ObeliskDictionary.evalForce fw_33 0 fq_33 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_34_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_34 (i : Fin 9) : Nat := fw_34_list.getD i.1 0
def fq_34_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_34 (i : Fin 9) : Bool := fq_34_list.getD i.1 false
theorem j_34_force_checked : ObeliskDictionary.evalForce fw_34 0 fq_34 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_35_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_35 (i : Fin 9) : Nat := fw_35_list.getD i.1 0
def fq_35_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_35 (i : Fin 9) : Bool := fq_35_list.getD i.1 false
theorem j_35_force_checked : ObeliskDictionary.evalForce fw_35 0 fq_35 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_36_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_36 (i : Fin 9) : Nat := fw_36_list.getD i.1 0
def fq_36_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_36 (i : Fin 9) : Bool := fq_36_list.getD i.1 false
theorem j_36_force_checked : ObeliskDictionary.evalForce fw_36 0 fq_36 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_37_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_37 (i : Fin 9) : Nat := fw_37_list.getD i.1 0
def fq_37_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_37 (i : Fin 9) : Bool := fq_37_list.getD i.1 false
theorem j_37_force_checked : ObeliskDictionary.evalForce fw_37 0 fq_37 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_38_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_38 (i : Fin 9) : Nat := fw_38_list.getD i.1 0
def fq_38_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_38 (i : Fin 9) : Bool := fq_38_list.getD i.1 false
theorem j_38_force_checked : ObeliskDictionary.evalForce fw_38 0 fq_38 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_39_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_39 (i : Fin 9) : Nat := fw_39_list.getD i.1 0
def fq_39_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_39 (i : Fin 9) : Bool := fq_39_list.getD i.1 false
theorem j_39_force_checked : ObeliskDictionary.evalForce fw_39 0 fq_39 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_40_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_40 (i : Fin 9) : Nat := fw_40_list.getD i.1 0
def fq_40_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_40 (i : Fin 9) : Bool := fq_40_list.getD i.1 false
theorem j_40_force_checked : ObeliskDictionary.evalForce fw_40 0 fq_40 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_41_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_41 (i : Fin 9) : Nat := fw_41_list.getD i.1 0
def fq_41_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_41 (i : Fin 9) : Bool := fq_41_list.getD i.1 false
theorem j_41_force_checked : ObeliskDictionary.evalForce fw_41 0 fq_41 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_42_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_42 (i : Fin 9) : Nat := fw_42_list.getD i.1 0
def fq_42_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_42 (i : Fin 9) : Bool := fq_42_list.getD i.1 false
theorem j_42_force_checked : ObeliskDictionary.evalForce fw_42 0 fq_42 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_43_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_43 (i : Fin 9) : Nat := fw_43_list.getD i.1 0
def fq_43_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_43 (i : Fin 9) : Bool := fq_43_list.getD i.1 false
theorem j_43_force_checked : ObeliskDictionary.evalForce fw_43 0 fq_43 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_44_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_44 (i : Fin 9) : Nat := fw_44_list.getD i.1 0
def fq_44_list : List Bool := [false, false, false, false, false, false, false, false, false]
def fq_44 (i : Fin 9) : Bool := fq_44_list.getD i.1 false
theorem j_44_force_checked : ObeliskDictionary.evalForce fw_44 0 fq_44 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_45_list : List Nat := (ObeliskDictionary.packJointReadings [read_x0, read_y0, read_w0] 9)
def r_45 (i : Fin 9) : Nat := r_45_list.getD i.1 0
def q_45_list : List Nat := read_x1
def q_45 (i : Fin 9) : Nat := q_45_list.getD i.1 0
theorem j_45_covers_refuted : ¬ ObeliskUnified.Covers r_45 q_45 := fun h =>
  collision_refutes (x := (⟨2, by decide⟩ : Fin 9)) (y := (⟨3, by decide⟩ : Fin 9)) rfl (by decide) ((fibre_iff r_45 q_45).mpr h)

#print axioms modelD_valid
#print axioms alg_v3_verified
#print axioms alg_v5_verified
#print axioms alg_v45_verified
#print axioms alg_v43_verified
#print axioms alg_v54_verified
#print axioms alg_v51_verified
#print axioms alg_v34_verified
#print axioms alg_v23_verified
#print axioms alg_v32_verified
#print axioms alg_v11_verified
#print axioms alg_v19_verified
#print axioms alg_v4_verified
#print axioms alg_v13_verified
#print axioms alg_v14_verified
#print axioms alg_v42_verified
#print axioms alg_v59_verified
#print axioms alg_v49_verified
#print axioms alg_v27_verified
#print axioms alg_v52_verified
#print axioms alg_v30_verified
#print axioms alg_v50_verified
#print axioms alg_v39_verified
#print axioms alg_v9_verified
#print axioms alg_v17_verified
#print axioms alg_v58_verified
#print axioms alg_v60_verified
#print axioms alg_v55_verified
#print axioms alg_v12_verified
#print axioms alg_v56_verified
#print axioms alg_v41_verified
#print axioms alg_v1_verified
#print axioms alg_v2_verified
#print axioms alg_v6_verified
#print axioms alg_v10_verified
#print axioms alg_v15_verified
#print axioms alg_v18_verified
#print axioms alg_v20_verified
#print axioms alg_v21_verified
#print axioms alg_v22_verified
#print axioms alg_v24_verified
#print axioms alg_v25_verified
#print axioms alg_v26_verified
#print axioms alg_v28_verified
#print axioms alg_v29_verified
#print axioms alg_v31_verified
#print axioms alg_v33_verified
#print axioms alg_v36_verified
#print axioms alg_v40_verified
#print axioms alg_v44_verified
#print axioms alg_v46_verified
#print axioms alg_v47_verified
#print axioms alg_v48_verified
#print axioms alg_v53_verified
#print axioms alg_v57_verified
#print axioms alg_v61_verified
#print axioms alg_v62_verified
#print axioms alg_v63_verified
#print axioms alg_sel0_verified
#print axioms alg_lap0_verified
#print axioms alg_z0_verified
#print axioms alg_dir0_verified
#print axioms alg_feed0_verified
#print axioms alg_reuse0_verified
#print axioms alg_sel1_verified
#print axioms alg_lap1_verified
#print axioms alg_z1_verified
#print axioms alg_dir1_verified
#print axioms alg_feed1_verified
#print axioms alg_reuse1_verified
#print axioms alg_sel2_verified
#print axioms alg_lap2_verified
#print axioms alg_z2_verified
#print axioms alg_dir2_verified
#print axioms alg_feed2_verified
#print axioms alg_reuse2_verified
#print axioms alg_sel3_verified
#print axioms alg_lap3_verified
#print axioms alg_z3_verified
#print axioms alg_dir3_verified
#print axioms alg_feed3_verified
#print axioms alg_reuse3_verified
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
#print axioms j_28_force_checked
#print axioms j_29_force_checked
#print axioms j_30_force_checked
#print axioms j_31_force_checked
#print axioms j_32_force_checked
#print axioms j_33_force_checked
#print axioms j_34_force_checked
#print axioms j_35_force_checked
#print axioms j_36_force_checked
#print axioms j_37_force_checked
#print axioms j_38_force_checked
#print axioms j_39_force_checked
#print axioms j_40_force_checked
#print axioms j_41_force_checked
#print axioms j_42_force_checked
#print axioms j_43_force_checked
#print axioms j_44_force_checked
#print axioms j_45_covers_refuted
end Cert_Joint
