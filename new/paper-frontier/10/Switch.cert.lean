import ForceDictionary
set_option autoImplicit false
namespace Cert_Switch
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

def case_s4Wire : List (Fin 6 → Bool) := [alg_sel0, alg_sel1, alg_sel2, alg_sel3]

def case_s8Wire : List (Fin 6 → Bool) := [alg_sel0, alg_sel1, alg_sel2, alg_sel3]

def case_s16Wire : List (Fin 6 → Bool) := [alg_sel0, alg_sel1, alg_sel2, alg_sel3]

def case_aggregateWire : List (Fin 6 → Bool) := [alg_lap0, alg_lap1, alg_lap2, alg_lap3]

def case_beforeWire : List (Fin 6 → Bool) := [alg_z0, alg_z1, alg_z2, alg_z3]

def case_twoTurnWire : List (Fin 6 → Bool) := [alg_dir0, alg_dir1, alg_dir2, alg_dir3]

def case_afterWire : List (Fin 6 → Bool) := [alg_reuse0, alg_reuse1, alg_reuse2, alg_reuse3]

def case_aliasWire : List (Fin 6 → Bool) := [alg_reuse0, alg_reuse1, alg_reuse2, alg_reuse1]

def read_s4 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_v24 case_s4Wire)

def read_s8 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_v20 case_s8Wire)

def read_s16 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_v46 case_s16Wire)

def read_aggregate : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_v32 case_aggregateWire)

def read_before : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_beforeWire)

def read_twoTurn : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_twoTurnWire)

def read_after : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_afterWire)

def read_alias : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_aliasWire)

def read_broken : List Nat := (ObeliskDictionary.otherNatLists read_before read_after)

def read_parity : List Nat := (ObeliskDictionary.otherNatLists read_s4 (ObeliskDictionary.otherNatLists read_s8 read_s16))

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
def fq_2_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_before read_twoTurn)
def fq_2 (i : Fin 4) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := [0, 0, 0, 0]
def fw_3 (i : Fin 4) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, false, false, false]
def fq_3 (i : Fin 4) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_4_list : List Nat := read_before
def r_4 (i : Fin 4) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := read_after
def q_4 (i : Fin 4) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 4)) (y := (⟨3, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def r_5_list : List Nat := read_aggregate
def r_5 (i : Fin 4) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := read_broken
def q_5 (i : Fin 4) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨3, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def r_6_list : List Nat := read_s4
def r_6 (i : Fin 4) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := read_broken
def q_6 (i : Fin 4) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_refuted : ¬ ObeliskUnified.Covers r_6 q_6 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨3, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_6 q_6).mpr h)

def r_7_list : List Nat := read_s8
def r_7 (i : Fin 4) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := read_broken
def q_7 (i : Fin 4) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_refuted : ¬ ObeliskUnified.Covers r_7 q_7 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 4)) (y := (⟨3, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_7 q_7).mpr h)

def r_8_list : List Nat := read_s16
def r_8 (i : Fin 4) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := read_broken
def q_8 (i : Fin 4) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_refuted : ¬ ObeliskUnified.Covers r_8 q_8 := fun h =>
  collision_refutes (x := (⟨2, by decide⟩ : Fin 4)) (y := (⟨3, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_8 q_8).mpr h)

def r_9_list : List Nat := (ObeliskDictionary.packJointReadings [read_s4, read_s8] 4)
def r_9 (i : Fin 4) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := read_broken
def q_9 (i : Fin 4) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_proved : ObeliskUnified.Covers r_9 q_9 := (fibre_iff r_9 q_9).mp (checkFibre_sound rfl)

def r_10_list : List Nat := (ObeliskDictionary.packJointReadings [read_s4, read_s8] 4)
def r_10 (i : Fin 4) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := read_s16
def q_10 (i : Fin 4) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_proved : ObeliskUnified.Covers r_10 q_10 := (fibre_iff r_10 q_10).mp (checkFibre_sound rfl)

def r_11_list : List Nat := (ObeliskDictionary.packJointReadings [read_before, read_alias] 4)
def r_11 (i : Fin 4) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := read_broken
def q_11 (i : Fin 4) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_refuted : ¬ ObeliskUnified.Covers r_11 q_11 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 4)) (y := (⟨3, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_11 q_11).mpr h)

def r_12_list : List Nat := (ObeliskDictionary.packJointReadings [read_before, read_after] 4)
def r_12 (i : Fin 4) : Nat := r_12_list.getD i.1 0
def q_12_list : List Nat := read_broken
def q_12 (i : Fin 4) : Nat := q_12_list.getD i.1 0
theorem j_12_covers_proved : ObeliskUnified.Covers r_12 q_12 := (fibre_iff r_12 q_12).mp (checkFibre_sound rfl)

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
#print axioms j_4_covers_refuted
#print axioms j_5_covers_refuted
#print axioms j_6_covers_refuted
#print axioms j_7_covers_refuted
#print axioms j_8_covers_refuted
#print axioms j_9_covers_proved
#print axioms j_10_covers_proved
#print axioms j_11_covers_refuted
#print axioms j_12_covers_proved
end Cert_Switch
