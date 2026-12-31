import ForceDictionary
set_option autoImplicit false
namespace Cert_Charts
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

def alg_w0f0 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v1 (ObeliskDictionary.turnProfile modelD alg_v40 (ObeliskDictionary.turnProfile modelD alg_v1 alg_v20))) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v2 (ObeliskDictionary.turnProfile modelD alg_v40 (ObeliskDictionary.turnProfile modelD alg_v2 alg_v20))) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v4 (ObeliskDictionary.turnProfile modelD alg_v40 (ObeliskDictionary.turnProfile modelD alg_v4 alg_v20))) alg_v20))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v40 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) alg_v20))) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v40 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) alg_v20))) alg_v20)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD alg_v40 (ObeliskDictionary.turnProfile modelD alg_v32 alg_v20))) alg_v20) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)))))
theorem alg_w0f0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w0f0) = [false, false, false, false, false, false] := by decide

def alg_xw0f0 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v1 alg_w0f0) alg_w0f0)
theorem alg_xw0f0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xw0f0) = [false, false, false, false, false, false] := by decide

def alg_yw0f0 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v10 alg_w0f0) alg_w0f0)
theorem alg_yw0f0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yw0f0) = [false, false, false, false, false, false] := by decide

def alg_orw0f0 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_xw0f0 (ObeliskDictionary.turnProfile modelD alg_xw0f0 alg_yw0f0))
theorem alg_orw0f0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_orw0f0) = [false, false, false, false, false, false] := by decide

def alg_w0f1 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v1 (ObeliskDictionary.turnProfile modelD alg_v40 (ObeliskDictionary.turnProfile modelD alg_v1 alg_v20))) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v14 (ObeliskDictionary.turnProfile modelD alg_v40 (ObeliskDictionary.turnProfile modelD alg_v14 alg_v20))) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD alg_v40 (ObeliskDictionary.turnProfile modelD alg_v22 alg_v20))) alg_v20))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v26 (ObeliskDictionary.turnProfile modelD alg_v40 (ObeliskDictionary.turnProfile modelD alg_v26 alg_v20))) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v28 (ObeliskDictionary.turnProfile modelD alg_v40 (ObeliskDictionary.turnProfile modelD alg_v28 alg_v20))) alg_v20)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD alg_v40 (ObeliskDictionary.turnProfile modelD alg_v32 alg_v20))) alg_v20) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)))))
theorem alg_w0f1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w0f1) = [false, false, false, false, true, true] := by decide

def alg_xw0f1 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v1 alg_w0f1) alg_w0f1)
theorem alg_xw0f1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xw0f1) = [false, true, false, false, false, true] := by decide

def alg_yw0f1 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v10 alg_w0f1) alg_w0f1)
theorem alg_yw0f1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yw0f1) = [true, true, false, true, true, false] := by decide

def alg_orw0f1 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_xw0f1 (ObeliskDictionary.turnProfile modelD alg_xw0f1 alg_yw0f1))
theorem alg_orw0f1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_orw0f1) = [true, true, false, true, true, false] := by decide

def alg_w0f2 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v2 (ObeliskDictionary.turnProfile modelD alg_v40 (ObeliskDictionary.turnProfile modelD alg_v2 alg_v20))) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v13 (ObeliskDictionary.turnProfile modelD alg_v40 (ObeliskDictionary.turnProfile modelD alg_v13 alg_v20))) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v21 (ObeliskDictionary.turnProfile modelD alg_v40 (ObeliskDictionary.turnProfile modelD alg_v21 alg_v20))) alg_v20))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v25 (ObeliskDictionary.turnProfile modelD alg_v40 (ObeliskDictionary.turnProfile modelD alg_v25 alg_v20))) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v28 (ObeliskDictionary.turnProfile modelD alg_v40 (ObeliskDictionary.turnProfile modelD alg_v28 alg_v20))) alg_v20)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD alg_v40 (ObeliskDictionary.turnProfile modelD alg_v32 alg_v20))) alg_v20) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)))))
theorem alg_w0f2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w0f2) = [true, true, true, true, false, false] := by decide

def alg_xw0f2 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v1 alg_w0f2) alg_w0f2)
theorem alg_xw0f2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xw0f2) = [false, false, false, false, false, false] := by decide

def alg_yw0f2 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v10 alg_w0f2) alg_w0f2)
theorem alg_yw0f2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yw0f2) = [true, true, false, true, true, false] := by decide

def alg_orw0f2 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_xw0f2 (ObeliskDictionary.turnProfile modelD alg_xw0f2 alg_yw0f2))
theorem alg_orw0f2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_orw0f2) = [true, true, false, true, true, false] := by decide

def alg_w0f3 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v4 (ObeliskDictionary.turnProfile modelD alg_v40 (ObeliskDictionary.turnProfile modelD alg_v4 alg_v20))) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v11 (ObeliskDictionary.turnProfile modelD alg_v40 (ObeliskDictionary.turnProfile modelD alg_v11 alg_v20))) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v19 (ObeliskDictionary.turnProfile modelD alg_v40 (ObeliskDictionary.turnProfile modelD alg_v19 alg_v20))) alg_v20))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v25 (ObeliskDictionary.turnProfile modelD alg_v40 (ObeliskDictionary.turnProfile modelD alg_v25 alg_v20))) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v26 (ObeliskDictionary.turnProfile modelD alg_v40 (ObeliskDictionary.turnProfile modelD alg_v26 alg_v20))) alg_v20)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD alg_v40 (ObeliskDictionary.turnProfile modelD alg_v32 alg_v20))) alg_v20) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)))))
theorem alg_w0f3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w0f3) = [true, true, true, true, true, true] := by decide

def alg_xw0f3 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v1 alg_w0f3) alg_w0f3)
theorem alg_xw0f3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xw0f3) = [false, true, false, false, false, true] := by decide

def alg_yw0f3 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v10 alg_w0f3) alg_w0f3)
theorem alg_yw0f3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yw0f3) = [false, false, false, false, false, false] := by decide

def alg_orw0f3 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_xw0f3 (ObeliskDictionary.turnProfile modelD alg_xw0f3 alg_yw0f3))
theorem alg_orw0f3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_orw0f3) = [false, true, false, false, false, true] := by decide

def alg_w0f4 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v40 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) alg_v20))) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v40 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) alg_v20))) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v19 (ObeliskDictionary.turnProfile modelD alg_v40 (ObeliskDictionary.turnProfile modelD alg_v19 alg_v20))) alg_v20))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v21 (ObeliskDictionary.turnProfile modelD alg_v40 (ObeliskDictionary.turnProfile modelD alg_v21 alg_v20))) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD alg_v40 (ObeliskDictionary.turnProfile modelD alg_v22 alg_v20))) alg_v20)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD alg_v40 (ObeliskDictionary.turnProfile modelD alg_v32 alg_v20))) alg_v20) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)))))
theorem alg_w0f4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w0f4) = [false, false, false, false, false, false] := by decide

def alg_xw0f4 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v1 alg_w0f4) alg_w0f4)
theorem alg_xw0f4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xw0f4) = [false, false, false, false, false, false] := by decide

def alg_yw0f4 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v10 alg_w0f4) alg_w0f4)
theorem alg_yw0f4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yw0f4) = [false, false, false, false, false, false] := by decide

def alg_orw0f4 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_xw0f4 (ObeliskDictionary.turnProfile modelD alg_xw0f4 alg_yw0f4))
theorem alg_orw0f4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_orw0f4) = [false, false, false, false, false, false] := by decide

def alg_w0f5 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v40 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) alg_v20))) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v11 (ObeliskDictionary.turnProfile modelD alg_v40 (ObeliskDictionary.turnProfile modelD alg_v11 alg_v20))) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v13 (ObeliskDictionary.turnProfile modelD alg_v40 (ObeliskDictionary.turnProfile modelD alg_v13 alg_v20))) alg_v20))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v14 (ObeliskDictionary.turnProfile modelD alg_v40 (ObeliskDictionary.turnProfile modelD alg_v14 alg_v20))) alg_v20) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v40 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) alg_v20))) alg_v20)) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD alg_v40 (ObeliskDictionary.turnProfile modelD alg_v32 alg_v20))) alg_v20) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)))))
theorem alg_w0f5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w0f5) = [false, false, false, false, false, false] := by decide

def alg_xw0f5 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v1 alg_w0f5) alg_w0f5)
theorem alg_xw0f5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xw0f5) = [false, false, false, false, false, false] := by decide

def alg_yw0f5 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v10 alg_w0f5) alg_w0f5)
theorem alg_yw0f5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yw0f5) = [false, false, false, false, false, false] := by decide

def alg_orw0f5 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_xw0f5 (ObeliskDictionary.turnProfile modelD alg_xw0f5 alg_yw0f5))
theorem alg_orw0f5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_orw0f5) = [false, false, false, false, false, false] := by decide

def alg_w1f0 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v1 alg_v24))) alg_v24) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v2 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v2 alg_v24))) alg_v24) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v4 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v4 alg_v24))) alg_v24))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) alg_v24))) alg_v24) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) alg_v24))) alg_v24) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v32 alg_v24))) alg_v24))))
theorem alg_w1f0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w1f0) = [false, false, false, false, false, false] := by decide

def alg_xw1f0 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v4 alg_w1f0) alg_w1f0)
theorem alg_xw1f0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xw1f0) = [false, false, false, false, false, false] := by decide

def alg_yw1f0 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v34 alg_w1f0) alg_w1f0)
theorem alg_yw1f0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yw1f0) = [false, false, false, false, false, false] := by decide

def alg_orw1f0 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_xw1f0 (ObeliskDictionary.turnProfile modelD alg_xw1f0 alg_yw1f0))
theorem alg_orw1f0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_orw1f0) = [false, false, false, false, false, false] := by decide

def alg_w1f1 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v1 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v1 alg_v24))) alg_v24) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v14 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v14 alg_v24))) alg_v24) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v22 alg_v24))) alg_v24))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v26 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v26 alg_v24))) alg_v24) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v28 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v28 alg_v24))) alg_v24) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v32 alg_v24))) alg_v24))))
theorem alg_w1f1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w1f1) = [true, true, false, false, false, true] := by decide

def alg_xw1f1 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v4 alg_w1f1) alg_w1f1)
theorem alg_xw1f1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xw1f1) = [true, false, true, true, false, true] := by decide

def alg_yw1f1 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v34 alg_w1f1) alg_w1f1)
theorem alg_yw1f1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yw1f1) = [false, false, false, false, false, false] := by decide

def alg_orw1f1 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_xw1f1 (ObeliskDictionary.turnProfile modelD alg_xw1f1 alg_yw1f1))
theorem alg_orw1f1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_orw1f1) = [true, false, true, true, false, true] := by decide

def alg_w1f2 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v2 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v2 alg_v24))) alg_v24) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v13 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v13 alg_v24))) alg_v24) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v21 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v21 alg_v24))) alg_v24))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v25 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v25 alg_v24))) alg_v24) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v28 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v28 alg_v24))) alg_v24) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v32 alg_v24))) alg_v24))))
theorem alg_w1f2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w1f2) = [false, false, false, false, false, false] := by decide

def alg_xw1f2 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v4 alg_w1f2) alg_w1f2)
theorem alg_xw1f2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xw1f2) = [false, false, false, false, false, false] := by decide

def alg_yw1f2 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v34 alg_w1f2) alg_w1f2)
theorem alg_yw1f2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yw1f2) = [false, false, false, false, false, false] := by decide

def alg_orw1f2 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_xw1f2 (ObeliskDictionary.turnProfile modelD alg_xw1f2 alg_yw1f2))
theorem alg_orw1f2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_orw1f2) = [false, false, false, false, false, false] := by decide

def alg_w1f3 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v4 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v4 alg_v24))) alg_v24) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v11 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v11 alg_v24))) alg_v24) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v19 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v19 alg_v24))) alg_v24))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v25 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v25 alg_v24))) alg_v24) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v26 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v26 alg_v24))) alg_v24) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v32 alg_v24))) alg_v24))))
theorem alg_w1f3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w1f3) = [false, false, false, false, false, false] := by decide

def alg_xw1f3 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v4 alg_w1f3) alg_w1f3)
theorem alg_xw1f3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xw1f3) = [false, false, false, false, false, false] := by decide

def alg_yw1f3 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v34 alg_w1f3) alg_w1f3)
theorem alg_yw1f3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yw1f3) = [false, false, false, false, false, false] := by decide

def alg_orw1f3 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_xw1f3 (ObeliskDictionary.turnProfile modelD alg_xw1f3 alg_yw1f3))
theorem alg_orw1f3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_orw1f3) = [false, false, false, false, false, false] := by decide

def alg_w1f4 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) alg_v24))) alg_v24) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) alg_v24))) alg_v24) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v19 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v19 alg_v24))) alg_v24))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v21 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v21 alg_v24))) alg_v24) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v22 alg_v24))) alg_v24) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v32 alg_v24))) alg_v24))))
theorem alg_w1f4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w1f4) = [true, true, true, false, false, false] := by decide

def alg_xw1f4 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v4 alg_w1f4) alg_w1f4)
theorem alg_xw1f4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xw1f4) = [false, false, false, false, false, false] := by decide

def alg_yw1f4 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v34 alg_w1f4) alg_w1f4)
theorem alg_yw1f4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yw1f4) = [true, true, false, true, true, true] := by decide

def alg_orw1f4 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_xw1f4 (ObeliskDictionary.turnProfile modelD alg_xw1f4 alg_yw1f4))
theorem alg_orw1f4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_orw1f4) = [true, true, false, true, true, true] := by decide

def alg_w1f5 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) alg_v24))) alg_v24) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v11 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v11 alg_v24))) alg_v24) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v13 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v13 alg_v24))) alg_v24))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v14 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v14 alg_v24))) alg_v24) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) alg_v24))) alg_v24) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v32 alg_v24))) alg_v24))))
theorem alg_w1f5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w1f5) = [false, false, true, false, false, true] := by decide

def alg_xw1f5 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v4 alg_w1f5) alg_w1f5)
theorem alg_xw1f5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xw1f5) = [true, false, true, true, false, true] := by decide

def alg_yw1f5 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v34 alg_w1f5) alg_w1f5)
theorem alg_yw1f5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yw1f5) = [true, true, false, true, true, true] := by decide

def alg_orw1f5 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_xw1f5 (ObeliskDictionary.turnProfile modelD alg_xw1f5 alg_yw1f5))
theorem alg_orw1f5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_orw1f5) = [true, true, false, true, true, true] := by decide

def alg_w2f0 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v1 (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD alg_v1 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v2 (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD alg_v2 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v4 (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD alg_v4 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))) alg_v21)))
theorem alg_w2f0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w2f0) = [false, false, false, true, false, false] := by decide

def alg_xw2f0 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v1 alg_w2f0) alg_w2f0)
theorem alg_xw2f0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xw2f0) = [false, false, false, false, false, false] := by decide

def alg_yw2f0 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v10 alg_w2f0) alg_w2f0)
theorem alg_yw2f0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yw2f0) = [true, true, false, true, true, false] := by decide

def alg_orw2f0 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_xw2f0 (ObeliskDictionary.turnProfile modelD alg_xw2f0 alg_yw2f0))
theorem alg_orw2f0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_orw2f0) = [true, true, false, true, true, false] := by decide

def alg_w2f1 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v1 (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD alg_v1 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v14 (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD alg_v14 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v26 (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD alg_v26 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v28 (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD alg_v28 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))) alg_v21)))
theorem alg_w2f1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w2f1) = [false, false, false, false, false, false] := by decide

def alg_xw2f1 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v1 alg_w2f1) alg_w2f1)
theorem alg_xw2f1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xw2f1) = [false, false, false, false, false, false] := by decide

def alg_yw2f1 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v10 alg_w2f1) alg_w2f1)
theorem alg_yw2f1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yw2f1) = [false, false, false, false, false, false] := by decide

def alg_orw2f1 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_xw2f1 (ObeliskDictionary.turnProfile modelD alg_xw2f1 alg_yw2f1))
theorem alg_orw2f1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_orw2f1) = [false, false, false, false, false, false] := by decide

def alg_w2f2 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v2 (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD alg_v2 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v13 (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD alg_v13 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v21 (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD alg_v21 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v25 (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD alg_v25 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v28 (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD alg_v28 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))) alg_v21)))
theorem alg_w2f2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w2f2) = [false, false, false, false, false, false] := by decide

def alg_xw2f2 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v1 alg_w2f2) alg_w2f2)
theorem alg_xw2f2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xw2f2) = [false, false, false, false, false, false] := by decide

def alg_yw2f2 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v10 alg_w2f2) alg_w2f2)
theorem alg_yw2f2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yw2f2) = [false, false, false, false, false, false] := by decide

def alg_orw2f2 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_xw2f2 (ObeliskDictionary.turnProfile modelD alg_xw2f2 alg_yw2f2))
theorem alg_orw2f2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_orw2f2) = [false, false, false, false, false, false] := by decide

def alg_w2f3 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v4 (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD alg_v4 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v11 (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD alg_v11 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v19 (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD alg_v19 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v25 (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD alg_v25 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v26 (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD alg_v26 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))) alg_v21)))
theorem alg_w2f3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w2f3) = [false, false, true, false, true, false] := by decide

def alg_xw2f3 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v1 alg_w2f3) alg_w2f3)
theorem alg_xw2f3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xw2f3) = [false, true, false, false, false, true] := by decide

def alg_yw2f3 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v10 alg_w2f3) alg_w2f3)
theorem alg_yw2f3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yw2f3) = [true, true, false, true, true, false] := by decide

def alg_orw2f3 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_xw2f3 (ObeliskDictionary.turnProfile modelD alg_xw2f3 alg_yw2f3))
theorem alg_orw2f3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_orw2f3) = [true, true, false, true, true, false] := by decide

def alg_w2f4 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v19 (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD alg_v19 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v21 (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD alg_v21 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))) alg_v21)))
theorem alg_w2f4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w2f4) = [false, false, false, false, false, false] := by decide

def alg_xw2f4 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v1 alg_w2f4) alg_w2f4)
theorem alg_xw2f4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xw2f4) = [false, false, false, false, false, false] := by decide

def alg_yw2f4 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v10 alg_w2f4) alg_w2f4)
theorem alg_yw2f4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yw2f4) = [false, false, false, false, false, false] := by decide

def alg_orw2f4 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_xw2f4 (ObeliskDictionary.turnProfile modelD alg_xw2f4 alg_yw2f4))
theorem alg_orw2f4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_orw2f4) = [false, false, false, false, false, false] := by decide

def alg_w2f5 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v11 (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD alg_v11 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v13 (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD alg_v13 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v14 (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD alg_v14 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)))) (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.turnProfile modelD alg_v22 (ObeliskDictionary.turnProfile modelD alg_v32 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))) alg_v21)))
theorem alg_w2f5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w2f5) = [false, false, true, true, true, false] := by decide

def alg_xw2f5 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v1 alg_w2f5) alg_w2f5)
theorem alg_xw2f5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xw2f5) = [false, true, false, false, false, true] := by decide

def alg_yw2f5 : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_v10 alg_w2f5) alg_w2f5)
theorem alg_yw2f5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yw2f5) = [false, false, false, false, false, false] := by decide

def alg_orw2f5 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_xw2f5 (ObeliskDictionary.turnProfile modelD alg_xw2f5 alg_yw2f5))
theorem alg_orw2f5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_orw2f5) = [false, true, false, false, false, true] := by decide

def case_ans0 : List (Fin 6 → Bool) := [alg_orw0f0, alg_orw0f1, alg_orw0f2, alg_orw0f3, alg_orw0f4, alg_orw0f5]

def case_ans1 : List (Fin 6 → Bool) := [alg_orw1f0, alg_orw1f1, alg_orw1f2, alg_orw1f3, alg_orw1f4, alg_orw1f5]

def case_ans2 : List (Fin 6 → Bool) := [alg_orw2f0, alg_orw2f1, alg_orw2f2, alg_orw2f3, alg_orw2f4, alg_orw2f5]

def read_fail0 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_v11 case_ans0)

def read_fail1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) case_ans1)

def read_fail2 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_v11 case_ans2)

def fw_0_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_0 (i : Fin 6) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, false, false, false]
def fq_0 (i : Fin 6) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_1 (i : Fin 6) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, false, false, false, false, false]
def fq_1 (i : Fin 6) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_2 (i : Fin 6) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false, false, false, false, false]
def fq_2 (i : Fin 6) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_3_list : List Nat := (ObeliskDictionary.packJointReadings [read_fail1, read_fail2] 6)
def r_3 (i : Fin 6) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := read_fail0
def q_3 (i : Fin 6) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_refuted : ¬ ObeliskUnified.Covers r_3 q_3 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 6)) (y := (⟨3, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_3 q_3).mpr h)

def r_4_list : List Nat := (ObeliskDictionary.packJointReadings [read_fail2, read_fail0] 6)
def r_4 (i : Fin 6) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := read_fail1
def q_4 (i : Fin 6) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 6)) (y := (⟨5, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def r_5_list : List Nat := (ObeliskDictionary.packJointReadings [read_fail0, read_fail1] 6)
def r_5 (i : Fin 6) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := read_fail2
def q_5 (i : Fin 6) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨2, by decide⟩ : Fin 6)) (y := (⟨3, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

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
#print axioms alg_w0f0_verified
#print axioms alg_xw0f0_verified
#print axioms alg_yw0f0_verified
#print axioms alg_orw0f0_verified
#print axioms alg_w0f1_verified
#print axioms alg_xw0f1_verified
#print axioms alg_yw0f1_verified
#print axioms alg_orw0f1_verified
#print axioms alg_w0f2_verified
#print axioms alg_xw0f2_verified
#print axioms alg_yw0f2_verified
#print axioms alg_orw0f2_verified
#print axioms alg_w0f3_verified
#print axioms alg_xw0f3_verified
#print axioms alg_yw0f3_verified
#print axioms alg_orw0f3_verified
#print axioms alg_w0f4_verified
#print axioms alg_xw0f4_verified
#print axioms alg_yw0f4_verified
#print axioms alg_orw0f4_verified
#print axioms alg_w0f5_verified
#print axioms alg_xw0f5_verified
#print axioms alg_yw0f5_verified
#print axioms alg_orw0f5_verified
#print axioms alg_w1f0_verified
#print axioms alg_xw1f0_verified
#print axioms alg_yw1f0_verified
#print axioms alg_orw1f0_verified
#print axioms alg_w1f1_verified
#print axioms alg_xw1f1_verified
#print axioms alg_yw1f1_verified
#print axioms alg_orw1f1_verified
#print axioms alg_w1f2_verified
#print axioms alg_xw1f2_verified
#print axioms alg_yw1f2_verified
#print axioms alg_orw1f2_verified
#print axioms alg_w1f3_verified
#print axioms alg_xw1f3_verified
#print axioms alg_yw1f3_verified
#print axioms alg_orw1f3_verified
#print axioms alg_w1f4_verified
#print axioms alg_xw1f4_verified
#print axioms alg_yw1f4_verified
#print axioms alg_orw1f4_verified
#print axioms alg_w1f5_verified
#print axioms alg_xw1f5_verified
#print axioms alg_yw1f5_verified
#print axioms alg_orw1f5_verified
#print axioms alg_w2f0_verified
#print axioms alg_xw2f0_verified
#print axioms alg_yw2f0_verified
#print axioms alg_orw2f0_verified
#print axioms alg_w2f1_verified
#print axioms alg_xw2f1_verified
#print axioms alg_yw2f1_verified
#print axioms alg_orw2f1_verified
#print axioms alg_w2f2_verified
#print axioms alg_xw2f2_verified
#print axioms alg_yw2f2_verified
#print axioms alg_orw2f2_verified
#print axioms alg_w2f3_verified
#print axioms alg_xw2f3_verified
#print axioms alg_yw2f3_verified
#print axioms alg_orw2f3_verified
#print axioms alg_w2f4_verified
#print axioms alg_xw2f4_verified
#print axioms alg_yw2f4_verified
#print axioms alg_orw2f4_verified
#print axioms alg_w2f5_verified
#print axioms alg_xw2f5_verified
#print axioms alg_yw2f5_verified
#print axioms alg_orw2f5_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_covers_refuted
#print axioms j_4_covers_refuted
#print axioms j_5_covers_refuted
end Cert_Charts
