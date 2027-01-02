import ForceDictionary
set_option autoImplicit false
namespace Cert_Charge
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, true, false, true, false, false, false], [true, false, false, true, false, true, false, false], [true, false, false, true, false, false, true, false], [false, true, true, false, false, false, false, true], [true, false, false, false, false, true, true, false], [false, true, false, false, true, false, false, true], [false, false, true, false, true, false, false, true], [false, false, false, true, false, true, true, false]]
def modelD (i j : Fin 8) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_p3 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_p3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p3) = [true, true, true, true, true, true, false, false] := by decide

def alg_p7 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p3 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_p7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p7) = [false, true, true, false, true, true, true, false] := by decide

def alg_p48 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))
theorem alg_p48_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p48) = [true, true, false, false, true, true, true, true] := by decide

def alg_p176 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p48 (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))
theorem alg_p176_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p176) = [true, true, false, true, true, false, false, true] := by decide

def alg_z0 : Fin 8 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z0) = [false, false, false, false, false, false, false, false] := by decide

def alg_z1 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z0 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z1) = [false, true, true, false, true, false, false, false] := by decide

def alg_z2 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z0 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z2) = [true, false, false, true, false, true, false, false] := by decide

def alg_z3 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z2 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z3) = [true, true, true, true, true, true, false, false] := by decide

def alg_z4 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z0 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_z4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z4) = [true, false, false, true, false, false, true, false] := by decide

def alg_z5 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z4 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z5) = [true, true, true, true, true, false, true, false] := by decide

def alg_z6 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z4 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z6) = [false, false, false, false, false, true, true, false] := by decide

def alg_z7 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z6 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z7) = [false, true, true, false, true, true, true, false] := by decide

def alg_z8 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z0 (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))
theorem alg_z8_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z8) = [false, true, true, false, false, false, false, true] := by decide

def alg_z9 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z8 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z9_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z9) = [false, false, false, false, true, false, false, true] := by decide

def alg_z10 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z8 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z10_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z10) = [true, true, true, true, false, true, false, true] := by decide

def alg_z11 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z10 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z11_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z11) = [true, false, false, true, true, true, false, true] := by decide

def alg_z12 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z8 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_z12_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z12) = [true, true, true, true, false, false, true, true] := by decide

def alg_z13 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z12 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z13_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z13) = [true, false, false, true, true, false, true, true] := by decide

def alg_z14 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z12 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z14_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z14) = [false, true, true, false, false, true, true, true] := by decide

def alg_z15 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z14 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z15_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z15) = [false, false, false, false, true, true, true, true] := by decide

def alg_z16 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z0 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)))
theorem alg_z16_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z16) = [true, false, false, false, false, true, true, false] := by decide

def alg_z17 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z16 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z17_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z17) = [true, true, true, false, true, true, true, false] := by decide

def alg_z18 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z16 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z18_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z18) = [false, false, false, true, false, false, true, false] := by decide

def alg_z19 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z18 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z19_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z19) = [false, true, true, true, true, false, true, false] := by decide

def alg_z20 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z16 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_z20_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z20) = [false, false, false, true, false, true, false, false] := by decide

def alg_z21 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z20 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z21_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z21) = [false, true, true, true, true, true, false, false] := by decide

def alg_z22 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z20 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z22_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z22) = [true, false, false, false, false, false, false, false] := by decide

def alg_z23 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z22 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z23_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z23) = [true, true, true, false, true, false, false, false] := by decide

def alg_z24 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z16 (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))
theorem alg_z24_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z24) = [true, true, true, false, false, true, true, true] := by decide

def alg_z25 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z24 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z25_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z25) = [true, false, false, false, true, true, true, true] := by decide

def alg_z26 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z24 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z26_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z26) = [false, true, true, true, false, false, true, true] := by decide

def alg_z27 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z26 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z27_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z27) = [false, false, false, true, true, false, true, true] := by decide

def alg_z28 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z24 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_z28_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z28) = [false, true, true, true, false, true, false, true] := by decide

def alg_z29 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z28 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z29_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z29) = [false, false, false, true, true, true, false, true] := by decide

def alg_z30 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z28 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z30_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z30) = [true, true, true, false, false, false, false, true] := by decide

def alg_z31 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z30 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z31_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z31) = [true, false, false, false, true, false, false, true] := by decide

def alg_z32 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z0 (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))
theorem alg_z32_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z32) = [false, true, false, false, true, false, false, true] := by decide

def alg_z33 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z32 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z33_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z33) = [false, false, true, false, false, false, false, true] := by decide

def alg_z34 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z32 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z34_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z34) = [true, true, false, true, true, true, false, true] := by decide

def alg_z35 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z34 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z35_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z35) = [true, false, true, true, false, true, false, true] := by decide

def alg_z36 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z32 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_z36_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z36) = [true, true, false, true, true, false, true, true] := by decide

def alg_z37 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z36 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z37_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z37) = [true, false, true, true, false, false, true, true] := by decide

def alg_z38 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z36 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z38_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z38) = [false, true, false, false, true, true, true, true] := by decide

def alg_z39 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z38 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z39_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z39) = [false, false, true, false, false, true, true, true] := by decide

def alg_z40 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z32 (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))
theorem alg_z40_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z40) = [false, false, true, false, true, false, false, false] := by decide

def alg_z41 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z40 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z41_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z41) = [false, true, false, false, false, false, false, false] := by decide

def alg_z42 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z40 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z42_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z42) = [true, false, true, true, true, true, false, false] := by decide

def alg_z43 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z42 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z43_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z43) = [true, true, false, true, false, true, false, false] := by decide

def alg_z44 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z40 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_z44_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z44) = [true, false, true, true, true, false, true, false] := by decide

def alg_z45 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z44 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z45_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z45) = [true, true, false, true, false, false, true, false] := by decide

def alg_z46 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z44 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z46_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z46) = [false, false, true, false, true, true, true, false] := by decide

def alg_z47 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z46 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z47_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z47) = [false, true, false, false, false, true, true, false] := by decide

def alg_z48 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z32 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)))
theorem alg_z48_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z48) = [true, true, false, false, true, true, true, true] := by decide

def alg_z49 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z48 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z49_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z49) = [true, false, true, false, false, true, true, true] := by decide

def alg_z50 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z48 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z50_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z50) = [false, true, false, true, true, false, true, true] := by decide

def alg_z51 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z50 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z51_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z51) = [false, false, true, true, false, false, true, true] := by decide

def alg_z52 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z48 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_z52_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z52) = [false, true, false, true, true, true, false, true] := by decide

def alg_z53 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z52 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z53_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z53) = [false, false, true, true, false, true, false, true] := by decide

def alg_z54 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z52 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z54_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z54) = [true, true, false, false, true, false, false, true] := by decide

def alg_z55 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z54 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z55_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z55) = [true, false, true, false, false, false, false, true] := by decide

def alg_z56 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z48 (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))
theorem alg_z56_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z56) = [true, false, true, false, true, true, true, false] := by decide

def alg_z57 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z56 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z57_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z57) = [true, true, false, false, false, true, true, false] := by decide

def alg_z58 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z56 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z58_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z58) = [false, false, true, true, true, false, true, false] := by decide

def alg_z59 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z58 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z59_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z59) = [false, true, false, true, false, false, true, false] := by decide

def alg_z60 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z56 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_z60_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z60) = [false, false, true, true, true, true, false, false] := by decide

def alg_z61 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z60 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z61_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z61) = [false, true, false, true, false, true, false, false] := by decide

def alg_z62 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z60 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z62_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z62) = [true, false, true, false, true, false, false, false] := by decide

def alg_z63 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z62 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z63_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z63) = [true, true, false, false, false, false, false, false] := by decide

def alg_z64 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z0 (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)))
theorem alg_z64_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z64) = [false, false, true, false, true, false, false, true] := by decide

def alg_z65 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z64 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z65_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z65) = [false, true, false, false, false, false, false, true] := by decide

def alg_z66 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z64 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z66_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z66) = [true, false, true, true, true, true, false, true] := by decide

def alg_z67 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z66 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z67_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z67) = [true, true, false, true, false, true, false, true] := by decide

def alg_z68 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z64 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_z68_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z68) = [true, false, true, true, true, false, true, true] := by decide

def alg_z69 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z68 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z69_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z69) = [true, true, false, true, false, false, true, true] := by decide

def alg_z70 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z68 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z70_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z70) = [false, false, true, false, true, true, true, true] := by decide

def alg_z71 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z70 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z71_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z71) = [false, true, false, false, false, true, true, true] := by decide

def alg_z72 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z64 (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))
theorem alg_z72_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z72) = [false, true, false, false, true, false, false, false] := by decide

def alg_z73 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z72 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z73_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z73) = [false, false, true, false, false, false, false, false] := by decide

def alg_z74 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z72 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z74_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z74) = [true, true, false, true, true, true, false, false] := by decide

def alg_z75 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z74 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z75_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z75) = [true, false, true, true, false, true, false, false] := by decide

def alg_z76 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z72 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_z76_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z76) = [true, true, false, true, true, false, true, false] := by decide

def alg_z77 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z76 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z77_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z77) = [true, false, true, true, false, false, true, false] := by decide

def alg_z78 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z76 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z78_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z78) = [false, true, false, false, true, true, true, false] := by decide

def alg_z79 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z78 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z79_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z79) = [false, false, true, false, false, true, true, false] := by decide

def alg_z80 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z64 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)))
theorem alg_z80_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z80) = [true, false, true, false, true, true, true, true] := by decide

def alg_z81 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z80 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z81_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z81) = [true, true, false, false, false, true, true, true] := by decide

def alg_z82 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z80 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z82_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z82) = [false, false, true, true, true, false, true, true] := by decide

def alg_z83 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z82 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z83_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z83) = [false, true, false, true, false, false, true, true] := by decide

def alg_z84 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z80 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_z84_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z84) = [false, false, true, true, true, true, false, true] := by decide

def alg_z85 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z84 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z85_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z85) = [false, true, false, true, false, true, false, true] := by decide

def alg_z86 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z84 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z86_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z86) = [true, false, true, false, true, false, false, true] := by decide

def alg_z87 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z86 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z87_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z87) = [true, true, false, false, false, false, false, true] := by decide

def alg_z88 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z80 (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))
theorem alg_z88_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z88) = [true, true, false, false, true, true, true, false] := by decide

def alg_z89 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z88 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z89_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z89) = [true, false, true, false, false, true, true, false] := by decide

def alg_z90 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z88 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z90_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z90) = [false, true, false, true, true, false, true, false] := by decide

def alg_z91 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z90 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z91_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z91) = [false, false, true, true, false, false, true, false] := by decide

def alg_z92 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z88 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_z92_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z92) = [false, true, false, true, true, true, false, false] := by decide

def alg_z93 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z92 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z93_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z93) = [false, false, true, true, false, true, false, false] := by decide

def alg_z94 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z92 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z94_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z94) = [true, true, false, false, true, false, false, false] := by decide

def alg_z95 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z94 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z95_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z95) = [true, false, true, false, false, false, false, false] := by decide

def alg_z96 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z64 (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))
theorem alg_z96_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z96) = [false, true, true, false, false, false, false, false] := by decide

def alg_z97 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z96 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z97_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z97) = [false, false, false, false, true, false, false, false] := by decide

def alg_z98 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z96 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z98_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z98) = [true, true, true, true, false, true, false, false] := by decide

def alg_z99 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z98 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z99_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z99) = [true, false, false, true, true, true, false, false] := by decide

def alg_z100 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z96 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_z100_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z100) = [true, true, true, true, false, false, true, false] := by decide

def alg_z101 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z100 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z101_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z101) = [true, false, false, true, true, false, true, false] := by decide

def alg_z102 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z100 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z102_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z102) = [false, true, true, false, false, true, true, false] := by decide

def alg_z103 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z102 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z103_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z103) = [false, false, false, false, true, true, true, false] := by decide

def alg_z104 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z96 (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))
theorem alg_z104_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z104) = [false, false, false, false, false, false, false, true] := by decide

def alg_z105 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z104 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z105_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z105) = [false, true, true, false, true, false, false, true] := by decide

def alg_z106 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z104 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z106_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z106) = [true, false, false, true, false, true, false, true] := by decide

def alg_z107 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z106 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z107_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z107) = [true, true, true, true, true, true, false, true] := by decide

def alg_z108 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z104 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_z108_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z108) = [true, false, false, true, false, false, true, true] := by decide

def alg_z109 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z108 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z109_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z109) = [true, true, true, true, true, false, true, true] := by decide

def alg_z110 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z108 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z110_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z110) = [false, false, false, false, false, true, true, true] := by decide

def alg_z111 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z110 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z111_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z111) = [false, true, true, false, true, true, true, true] := by decide

def alg_z112 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z96 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)))
theorem alg_z112_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z112) = [true, true, true, false, false, true, true, false] := by decide

def alg_z113 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z112 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z113_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z113) = [true, false, false, false, true, true, true, false] := by decide

def alg_z114 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z112 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z114_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z114) = [false, true, true, true, false, false, true, false] := by decide

def alg_z115 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z114 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z115_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z115) = [false, false, false, true, true, false, true, false] := by decide

def alg_z116 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z112 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_z116_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z116) = [false, true, true, true, false, true, false, false] := by decide

def alg_z117 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z116 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z117_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z117) = [false, false, false, true, true, true, false, false] := by decide

def alg_z118 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z116 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z118_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z118) = [true, true, true, false, false, false, false, false] := by decide

def alg_z119 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z118 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z119_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z119) = [true, false, false, false, true, false, false, false] := by decide

def alg_z120 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z112 (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))
theorem alg_z120_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z120) = [true, false, false, false, false, true, true, true] := by decide

def alg_z121 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z120 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z121_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z121) = [true, true, true, false, true, true, true, true] := by decide

def alg_z122 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z120 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z122_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z122) = [false, false, false, true, false, false, true, true] := by decide

def alg_z123 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z122 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z123_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z123) = [false, true, true, true, true, false, true, true] := by decide

def alg_z124 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z120 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_z124_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z124) = [false, false, false, true, false, true, false, true] := by decide

def alg_z125 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z124 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z125_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z125) = [false, true, true, true, true, true, false, true] := by decide

def alg_z126 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z124 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z126_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z126) = [true, false, false, false, false, false, false, true] := by decide

def alg_z127 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z126 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z127_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z127) = [true, true, true, false, true, false, false, true] := by decide

def alg_z128 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z0 (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))
theorem alg_z128_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z128) = [false, false, false, true, false, true, true, false] := by decide

def alg_z129 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z128 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z129_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z129) = [false, true, true, true, true, true, true, false] := by decide

def alg_z130 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z128 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z130_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z130) = [true, false, false, false, false, false, true, false] := by decide

def alg_z131 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z130 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z131_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z131) = [true, true, true, false, true, false, true, false] := by decide

def alg_z132 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z128 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_z132_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z132) = [true, false, false, false, false, true, false, false] := by decide

def alg_z133 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z132 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z133_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z133) = [true, true, true, false, true, true, false, false] := by decide

def alg_z134 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z132 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z134_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z134) = [false, false, false, true, false, false, false, false] := by decide

def alg_z135 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z134 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z135_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z135) = [false, true, true, true, true, false, false, false] := by decide

def alg_z136 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z128 (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))
theorem alg_z136_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z136) = [false, true, true, true, false, true, true, true] := by decide

def alg_z137 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z136 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z137_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z137) = [false, false, false, true, true, true, true, true] := by decide

def alg_z138 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z136 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z138_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z138) = [true, true, true, false, false, false, true, true] := by decide

def alg_z139 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z138 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z139_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z139) = [true, false, false, false, true, false, true, true] := by decide

def alg_z140 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z136 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_z140_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z140) = [true, true, true, false, false, true, false, true] := by decide

def alg_z141 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z140 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z141_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z141) = [true, false, false, false, true, true, false, true] := by decide

def alg_z142 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z140 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z142_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z142) = [false, true, true, true, false, false, false, true] := by decide

def alg_z143 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z142 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z143_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z143) = [false, false, false, true, true, false, false, true] := by decide

def alg_z144 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z128 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)))
theorem alg_z144_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z144) = [true, false, false, true, false, false, false, false] := by decide

def alg_z145 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z144 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z145_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z145) = [true, true, true, true, true, false, false, false] := by decide

def alg_z146 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z144 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z146_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z146) = [false, false, false, false, false, true, false, false] := by decide

def alg_z147 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z146 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z147_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z147) = [false, true, true, false, true, true, false, false] := by decide

def alg_z148 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z144 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_z148_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z148) = [false, false, false, false, false, false, true, false] := by decide

def alg_z149 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z148 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z149_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z149) = [false, true, true, false, true, false, true, false] := by decide

def alg_z150 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z148 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z150_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z150) = [true, false, false, true, false, true, true, false] := by decide

def alg_z151 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z150 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z151_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z151) = [true, true, true, true, true, true, true, false] := by decide

def alg_z152 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z144 (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))
theorem alg_z152_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z152) = [true, true, true, true, false, false, false, true] := by decide

def alg_z153 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z152 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z153_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z153) = [true, false, false, true, true, false, false, true] := by decide

def alg_z154 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z152 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z154_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z154) = [false, true, true, false, false, true, false, true] := by decide

def alg_z155 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z154 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z155_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z155) = [false, false, false, false, true, true, false, true] := by decide

def alg_z156 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z152 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_z156_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z156) = [false, true, true, false, false, false, true, true] := by decide

def alg_z157 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z156 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z157_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z157) = [false, false, false, false, true, false, true, true] := by decide

def alg_z158 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z156 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z158_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z158) = [true, true, true, true, false, true, true, true] := by decide

def alg_z159 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z158 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z159_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z159) = [true, false, false, true, true, true, true, true] := by decide

def alg_z160 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z128 (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))
theorem alg_z160_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z160) = [false, true, false, true, true, true, true, true] := by decide

def alg_z161 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z160 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z161_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z161) = [false, false, true, true, false, true, true, true] := by decide

def alg_z162 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z160 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z162_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z162) = [true, true, false, false, true, false, true, true] := by decide

def alg_z163 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z162 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z163_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z163) = [true, false, true, false, false, false, true, true] := by decide

def alg_z164 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z160 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_z164_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z164) = [true, true, false, false, true, true, false, true] := by decide

def alg_z165 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z164 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z165_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z165) = [true, false, true, false, false, true, false, true] := by decide

def alg_z166 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z164 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z166_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z166) = [false, true, false, true, true, false, false, true] := by decide

def alg_z167 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z166 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z167_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z167) = [false, false, true, true, false, false, false, true] := by decide

def alg_z168 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z160 (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))
theorem alg_z168_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z168) = [false, false, true, true, true, true, true, false] := by decide

def alg_z169 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z168 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z169_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z169) = [false, true, false, true, false, true, true, false] := by decide

def alg_z170 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z168 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z170_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z170) = [true, false, true, false, true, false, true, false] := by decide

def alg_z171 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z170 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z171_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z171) = [true, true, false, false, false, false, true, false] := by decide

def alg_z172 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z168 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_z172_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z172) = [true, false, true, false, true, true, false, false] := by decide

def alg_z173 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z172 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z173_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z173) = [true, true, false, false, false, true, false, false] := by decide

def alg_z174 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z172 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z174_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z174) = [false, false, true, true, true, false, false, false] := by decide

def alg_z175 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z174 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z175_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z175) = [false, true, false, true, false, false, false, false] := by decide

def alg_z176 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z160 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)))
theorem alg_z176_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z176) = [true, true, false, true, true, false, false, true] := by decide

def alg_z177 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z176 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z177_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z177) = [true, false, true, true, false, false, false, true] := by decide

def alg_z178 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z176 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z178_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z178) = [false, true, false, false, true, true, false, true] := by decide

def alg_z179 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z178 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z179_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z179) = [false, false, true, false, false, true, false, true] := by decide

def alg_z180 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z176 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_z180_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z180) = [false, true, false, false, true, false, true, true] := by decide

def alg_z181 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z180 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z181_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z181) = [false, false, true, false, false, false, true, true] := by decide

def alg_z182 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z180 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z182_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z182) = [true, true, false, true, true, true, true, true] := by decide

def alg_z183 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z182 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z183_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z183) = [true, false, true, true, false, true, true, true] := by decide

def alg_z184 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z176 (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))
theorem alg_z184_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z184) = [true, false, true, true, true, false, false, false] := by decide

def alg_z185 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z184 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z185_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z185) = [true, true, false, true, false, false, false, false] := by decide

def alg_z186 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z184 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z186_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z186) = [false, false, true, false, true, true, false, false] := by decide

def alg_z187 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z186 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z187_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z187) = [false, true, false, false, false, true, false, false] := by decide

def alg_z188 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z184 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_z188_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z188) = [false, false, true, false, true, false, true, false] := by decide

def alg_z189 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z188 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z189_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z189) = [false, true, false, false, false, false, true, false] := by decide

def alg_z190 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z188 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z190_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z190) = [true, false, true, true, true, true, true, false] := by decide

def alg_z191 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z190 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z191_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z191) = [true, true, false, true, false, true, true, false] := by decide

def alg_z192 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z128 (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)))
theorem alg_z192_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z192) = [false, false, true, true, true, true, true, true] := by decide

def alg_z193 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z192 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z193_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z193) = [false, true, false, true, false, true, true, true] := by decide

def alg_z194 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z192 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z194_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z194) = [true, false, true, false, true, false, true, true] := by decide

def alg_z195 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z194 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z195_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z195) = [true, true, false, false, false, false, true, true] := by decide

def alg_z196 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z192 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_z196_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z196) = [true, false, true, false, true, true, false, true] := by decide

def alg_z197 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z196 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z197_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z197) = [true, true, false, false, false, true, false, true] := by decide

def alg_z198 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z196 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z198_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z198) = [false, false, true, true, true, false, false, true] := by decide

def alg_z199 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z198 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z199_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z199) = [false, true, false, true, false, false, false, true] := by decide

def alg_z200 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z192 (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))
theorem alg_z200_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z200) = [false, true, false, true, true, true, true, false] := by decide

def alg_z201 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z200 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z201_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z201) = [false, false, true, true, false, true, true, false] := by decide

def alg_z202 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z200 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z202_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z202) = [true, true, false, false, true, false, true, false] := by decide

def alg_z203 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z202 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z203_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z203) = [true, false, true, false, false, false, true, false] := by decide

def alg_z204 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z200 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_z204_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z204) = [true, true, false, false, true, true, false, false] := by decide

def alg_z205 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z204 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z205_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z205) = [true, false, true, false, false, true, false, false] := by decide

def alg_z206 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z204 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z206_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z206) = [false, true, false, true, true, false, false, false] := by decide

def alg_z207 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z206 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z207_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z207) = [false, false, true, true, false, false, false, false] := by decide

def alg_z208 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z192 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)))
theorem alg_z208_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z208) = [true, false, true, true, true, false, false, true] := by decide

def alg_z209 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z208 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z209_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z209) = [true, true, false, true, false, false, false, true] := by decide

def alg_z210 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z208 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z210_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z210) = [false, false, true, false, true, true, false, true] := by decide

def alg_z211 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z210 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z211_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z211) = [false, true, false, false, false, true, false, true] := by decide

def alg_z212 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z208 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_z212_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z212) = [false, false, true, false, true, false, true, true] := by decide

def alg_z213 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z212 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z213_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z213) = [false, true, false, false, false, false, true, true] := by decide

def alg_z214 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z212 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z214_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z214) = [true, false, true, true, true, true, true, true] := by decide

def alg_z215 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z214 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z215_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z215) = [true, true, false, true, false, true, true, true] := by decide

def alg_z216 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z208 (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))
theorem alg_z216_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z216) = [true, true, false, true, true, false, false, false] := by decide

def alg_z217 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z216 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z217_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z217) = [true, false, true, true, false, false, false, false] := by decide

def alg_z218 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z216 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z218_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z218) = [false, true, false, false, true, true, false, false] := by decide

def alg_z219 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z218 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z219_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z219) = [false, false, true, false, false, true, false, false] := by decide

def alg_z220 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z216 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_z220_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z220) = [false, true, false, false, true, false, true, false] := by decide

def alg_z221 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z220 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z221_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z221) = [false, false, true, false, false, false, true, false] := by decide

def alg_z222 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z220 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z222_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z222) = [true, true, false, true, true, true, true, false] := by decide

def alg_z223 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z222 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z223_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z223) = [true, false, true, true, false, true, true, false] := by decide

def alg_z224 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z192 (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))
theorem alg_z224_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z224) = [false, true, true, true, false, true, true, false] := by decide

def alg_z225 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z224 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z225_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z225) = [false, false, false, true, true, true, true, false] := by decide

def alg_z226 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z224 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z226_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z226) = [true, true, true, false, false, false, true, false] := by decide

def alg_z227 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z226 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z227_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z227) = [true, false, false, false, true, false, true, false] := by decide

def alg_z228 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z224 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_z228_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z228) = [true, true, true, false, false, true, false, false] := by decide

def alg_z229 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z228 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z229_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z229) = [true, false, false, false, true, true, false, false] := by decide

def alg_z230 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z228 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z230_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z230) = [false, true, true, true, false, false, false, false] := by decide

def alg_z231 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z230 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z231_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z231) = [false, false, false, true, true, false, false, false] := by decide

def alg_z232 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z224 (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))
theorem alg_z232_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z232) = [false, false, false, true, false, true, true, true] := by decide

def alg_z233 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z232 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z233_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z233) = [false, true, true, true, true, true, true, true] := by decide

def alg_z234 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z232 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z234_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z234) = [true, false, false, false, false, false, true, true] := by decide

def alg_z235 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z234 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z235_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z235) = [true, true, true, false, true, false, true, true] := by decide

def alg_z236 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z232 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_z236_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z236) = [true, false, false, false, false, true, false, true] := by decide

def alg_z237 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z236 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z237_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z237) = [true, true, true, false, true, true, false, true] := by decide

def alg_z238 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z236 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z238_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z238) = [false, false, false, true, false, false, false, true] := by decide

def alg_z239 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z238 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z239_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z239) = [false, true, true, true, true, false, false, true] := by decide

def alg_z240 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z224 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)))
theorem alg_z240_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z240) = [true, true, true, true, false, false, false, false] := by decide

def alg_z241 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z240 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z241_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z241) = [true, false, false, true, true, false, false, false] := by decide

def alg_z242 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z240 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z242_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z242) = [false, true, true, false, false, true, false, false] := by decide

def alg_z243 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z242 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z243_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z243) = [false, false, false, false, true, true, false, false] := by decide

def alg_z244 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z240 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_z244_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z244) = [false, true, true, false, false, false, true, false] := by decide

def alg_z245 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z244 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z245_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z245) = [false, false, false, false, true, false, true, false] := by decide

def alg_z246 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z244 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z246_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z246) = [true, true, true, true, false, true, true, false] := by decide

def alg_z247 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z246 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z247_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z247) = [true, false, false, true, true, true, true, false] := by decide

def alg_z248 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z240 (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))
theorem alg_z248_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z248) = [true, false, false, true, false, false, false, true] := by decide

def alg_z249 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z248 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z249_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z249) = [true, true, true, true, true, false, false, true] := by decide

def alg_z250 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z248 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z250_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z250) = [false, false, false, false, false, true, false, true] := by decide

def alg_z251 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z250 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z251_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z251) = [false, true, true, false, true, true, false, true] := by decide

def alg_z252 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z248 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_z252_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z252) = [false, false, false, false, false, false, true, true] := by decide

def alg_z253 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z252 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z253_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z253) = [false, true, true, false, true, false, true, true] := by decide

def alg_z254 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z252 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_z254_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z254) = [true, false, false, true, false, true, true, true] := by decide

def alg_z255 : Fin 8 → Bool := (ObeliskDictionary.otherProfile alg_z254 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)))
theorem alg_z255_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z255) = [true, true, true, true, true, true, true, true] := by decide

def case_c0 : List (Fin 8 → Bool) := [alg_z0, alg_z1, alg_z8, alg_z9, alg_z32, alg_z33, alg_z40, alg_z41, alg_z64, alg_z65, alg_z72, alg_z73, alg_z96, alg_z97, alg_z104, alg_z105]

def case_c1 : List (Fin 8 → Bool) := [alg_z22, alg_z23, alg_z30, alg_z31, alg_z54, alg_z55, alg_z62, alg_z63, alg_z86, alg_z87, alg_z94, alg_z95, alg_z118, alg_z119, alg_z126, alg_z127]

def case_c2 : List (Fin 8 → Bool) := [alg_z134, alg_z135, alg_z142, alg_z143, alg_z166, alg_z167, alg_z174, alg_z175, alg_z198, alg_z199, alg_z206, alg_z207, alg_z230, alg_z231, alg_z238, alg_z239]

def case_c3 : List (Fin 8 → Bool) := [alg_z144, alg_z145, alg_z152, alg_z153, alg_z176, alg_z177, alg_z184, alg_z185, alg_z208, alg_z209, alg_z216, alg_z217, alg_z240, alg_z241, alg_z248, alg_z249]

def case_c4 : List (Fin 8 → Bool) := [alg_z146, alg_z147, alg_z154, alg_z155, alg_z178, alg_z179, alg_z186, alg_z187, alg_z210, alg_z211, alg_z218, alg_z219, alg_z242, alg_z243, alg_z250, alg_z251]

def case_c5 : List (Fin 8 → Bool) := [alg_z132, alg_z133, alg_z140, alg_z141, alg_z164, alg_z165, alg_z172, alg_z173, alg_z196, alg_z197, alg_z204, alg_z205, alg_z228, alg_z229, alg_z236, alg_z237]

def case_c6 : List (Fin 8 → Bool) := [alg_z20, alg_z21, alg_z28, alg_z29, alg_z52, alg_z53, alg_z60, alg_z61, alg_z84, alg_z85, alg_z92, alg_z93, alg_z116, alg_z117, alg_z124, alg_z125]

def case_c7 : List (Fin 8 → Bool) := [alg_z2, alg_z3, alg_z10, alg_z11, alg_z34, alg_z35, alg_z42, alg_z43, alg_z66, alg_z67, alg_z74, alg_z75, alg_z98, alg_z99, alg_z106, alg_z107]

def case_c8 : List (Fin 8 → Bool) := [alg_z148, alg_z149, alg_z156, alg_z157, alg_z180, alg_z181, alg_z188, alg_z189, alg_z212, alg_z213, alg_z220, alg_z221, alg_z244, alg_z245, alg_z252, alg_z253]

def case_c9 : List (Fin 8 → Bool) := [alg_z130, alg_z131, alg_z138, alg_z139, alg_z162, alg_z163, alg_z170, alg_z171, alg_z194, alg_z195, alg_z202, alg_z203, alg_z226, alg_z227, alg_z234, alg_z235]

def case_c10 : List (Fin 8 → Bool) := [alg_z18, alg_z19, alg_z26, alg_z27, alg_z50, alg_z51, alg_z58, alg_z59, alg_z82, alg_z83, alg_z90, alg_z91, alg_z114, alg_z115, alg_z122, alg_z123]

def case_c11 : List (Fin 8 → Bool) := [alg_z4, alg_z5, alg_z12, alg_z13, alg_z36, alg_z37, alg_z44, alg_z45, alg_z68, alg_z69, alg_z76, alg_z77, alg_z100, alg_z101, alg_z108, alg_z109]

def case_c12 : List (Fin 8 → Bool) := [alg_z6, alg_z7, alg_z14, alg_z15, alg_z38, alg_z39, alg_z46, alg_z47, alg_z70, alg_z71, alg_z78, alg_z79, alg_z102, alg_z103, alg_z110, alg_z111]

def case_c13 : List (Fin 8 → Bool) := [alg_z16, alg_z17, alg_z24, alg_z25, alg_z48, alg_z49, alg_z56, alg_z57, alg_z80, alg_z81, alg_z88, alg_z89, alg_z112, alg_z113, alg_z120, alg_z121]

def case_c14 : List (Fin 8 → Bool) := [alg_z128, alg_z129, alg_z136, alg_z137, alg_z160, alg_z161, alg_z168, alg_z169, alg_z192, alg_z193, alg_z200, alg_z201, alg_z224, alg_z225, alg_z232, alg_z233]

def case_c15 : List (Fin 8 → Bool) := [alg_z150, alg_z151, alg_z158, alg_z159, alg_z182, alg_z183, alg_z190, alg_z191, alg_z214, alg_z215, alg_z222, alg_z223, alg_z246, alg_z247, alg_z254, alg_z255]

def fw_0_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_0 (i : Fin 16) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_0 (i : Fin 16) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def dreads_mat_1 : List (List Bool) := [[false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false]]
def dreads_1 (x : Fin 16) (r : Fin 1) : Bool := (dreads_mat_1.getD x.1 []).getD r.1 false
def dtgt_1_list : List Bool := [false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false]
def dtgt_1 (i : Fin 16) : Bool := dtgt_1_list.getD i.1 false
theorem j_1_derive_refuted : (∀ r : Fin 1, dreads_1 ⟨0, by decide⟩ r = dreads_1 ⟨1, by decide⟩ r) ∧ dtgt_1 ⟨0, by decide⟩ ≠ dtgt_1 ⟨1, by decide⟩ := by decide

def fw_2_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_2 (i : Fin 16) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_2 (i : Fin 16) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def dreads_mat_3 : List (List Bool) := [[false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false]]
def dreads_3 (x : Fin 16) (r : Fin 1) : Bool := (dreads_mat_3.getD x.1 []).getD r.1 false
def dtgt_3_list : List Bool := [true, true, false, false, false, false, true, true, false, false, true, true, true, true, false, false]
def dtgt_3 (i : Fin 16) : Bool := dtgt_3_list.getD i.1 false
theorem j_3_derive_refuted : (∀ r : Fin 1, dreads_3 ⟨0, by decide⟩ r = dreads_3 ⟨2, by decide⟩ r) ∧ dtgt_3 ⟨0, by decide⟩ ≠ dtgt_3 ⟨2, by decide⟩ := by decide

def fw_4_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_4 (i : Fin 16) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_4 (i : Fin 16) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def dreads_mat_5 : List (List Bool) := [[false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false]]
def dreads_5 (x : Fin 16) (r : Fin 1) : Bool := (dreads_mat_5.getD x.1 []).getD r.1 false
def dtgt_5_list : List Bool := [true, false, true, false, false, true, false, true, false, true, false, true, true, false, true, false]
def dtgt_5 (i : Fin 16) : Bool := dtgt_5_list.getD i.1 false
theorem j_5_derive_refuted : (∀ r : Fin 1, dreads_5 ⟨0, by decide⟩ r = dreads_5 ⟨1, by decide⟩ r) ∧ dtgt_5 ⟨0, by decide⟩ ≠ dtgt_5 ⟨1, by decide⟩ := by decide

def fw_6_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_6 (i : Fin 16) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_6 (i : Fin 16) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def dreads_mat_7 : List (List Bool) := [[false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false]]
def dreads_7 (x : Fin 16) (r : Fin 1) : Bool := (dreads_mat_7.getD x.1 []).getD r.1 false
def dtgt_7_list : List Bool := [false, false, false, false, true, true, true, true, true, true, true, true, false, false, false, false]
def dtgt_7 (i : Fin 16) : Bool := dtgt_7_list.getD i.1 false
theorem j_7_derive_refuted : (∀ r : Fin 1, dreads_7 ⟨0, by decide⟩ r = dreads_7 ⟨4, by decide⟩ r) ∧ dtgt_7 ⟨0, by decide⟩ ≠ dtgt_7 ⟨4, by decide⟩ := by decide

def fw_8_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_8 (i : Fin 16) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_8 (i : Fin 16) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def dreads_mat_9 : List (List Bool) := [[false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false]]
def dreads_9 (x : Fin 16) (r : Fin 1) : Bool := (dreads_mat_9.getD x.1 []).getD r.1 false
def dtgt_9_list : List Bool := [true, false, false, true, true, false, false, true, false, true, true, false, false, true, true, false]
def dtgt_9 (i : Fin 16) : Bool := dtgt_9_list.getD i.1 false
theorem j_9_derive_refuted : (∀ r : Fin 1, dreads_9 ⟨0, by decide⟩ r = dreads_9 ⟨1, by decide⟩ r) ∧ dtgt_9 ⟨0, by decide⟩ ≠ dtgt_9 ⟨1, by decide⟩ := by decide

def fw_10_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_10 (i : Fin 16) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_10 (i : Fin 16) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def dreads_mat_11 : List (List Bool) := [[false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false]]
def dreads_11 (x : Fin 16) (r : Fin 1) : Bool := (dreads_mat_11.getD x.1 []).getD r.1 false
def dtgt_11_list : List Bool := [false, false, true, true, false, false, true, true, true, true, false, false, true, true, false, false]
def dtgt_11 (i : Fin 16) : Bool := dtgt_11_list.getD i.1 false
theorem j_11_derive_refuted : (∀ r : Fin 1, dreads_11 ⟨0, by decide⟩ r = dreads_11 ⟨2, by decide⟩ r) ∧ dtgt_11 ⟨0, by decide⟩ ≠ dtgt_11 ⟨2, by decide⟩ := by decide

def fw_12_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_12 (i : Fin 16) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_12 (i : Fin 16) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def dreads_mat_13 : List (List Bool) := [[false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false]]
def dreads_13 (x : Fin 16) (r : Fin 1) : Bool := (dreads_mat_13.getD x.1 []).getD r.1 false
def dtgt_13_list : List Bool := [false, true, false, true, false, true, false, true, true, false, true, false, true, false, true, false]
def dtgt_13 (i : Fin 16) : Bool := dtgt_13_list.getD i.1 false
theorem j_13_derive_refuted : (∀ r : Fin 1, dreads_13 ⟨0, by decide⟩ r = dreads_13 ⟨1, by decide⟩ r) ∧ dtgt_13 ⟨0, by decide⟩ ≠ dtgt_13 ⟨1, by decide⟩ := by decide

def fw_14_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_14 (i : Fin 16) : Nat := fw_14_list.getD i.1 0
def fq_14_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_14 (i : Fin 16) : Bool := fq_14_list.getD i.1 false
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def dreads_mat_15 : List (List Bool) := [[false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false]]
def dreads_15 (x : Fin 16) (r : Fin 1) : Bool := (dreads_mat_15.getD x.1 []).getD r.1 false
def dtgt_15_list : List Bool := [true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false]
def dtgt_15 (i : Fin 16) : Bool := dtgt_15_list.getD i.1 false
theorem j_15_derive_refuted : (∀ r : Fin 1, dreads_15 ⟨0, by decide⟩ r = dreads_15 ⟨8, by decide⟩ r) ∧ dtgt_15 ⟨0, by decide⟩ ≠ dtgt_15 ⟨8, by decide⟩ := by decide

def fw_16_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_16 (i : Fin 16) : Nat := fw_16_list.getD i.1 0
def fq_16_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_16 (i : Fin 16) : Bool := fq_16_list.getD i.1 false
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def dreads_mat_17 : List (List Bool) := [[false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false]]
def dreads_17 (x : Fin 16) (r : Fin 1) : Bool := (dreads_mat_17.getD x.1 []).getD r.1 false
def dtgt_17_list : List Bool := [true, false, false, true, false, true, true, false, true, false, false, true, false, true, true, false]
def dtgt_17 (i : Fin 16) : Bool := dtgt_17_list.getD i.1 false
theorem j_17_derive_refuted : (∀ r : Fin 1, dreads_17 ⟨0, by decide⟩ r = dreads_17 ⟨1, by decide⟩ r) ∧ dtgt_17 ⟨0, by decide⟩ ≠ dtgt_17 ⟨1, by decide⟩ := by decide

def fw_18_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_18 (i : Fin 16) : Nat := fw_18_list.getD i.1 0
def fq_18_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_18 (i : Fin 16) : Bool := fq_18_list.getD i.1 false
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 0 fq_18 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def dreads_mat_19 : List (List Bool) := [[false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false]]
def dreads_19 (x : Fin 16) (r : Fin 1) : Bool := (dreads_mat_19.getD x.1 []).getD r.1 false
def dtgt_19_list : List Bool := [false, false, true, true, true, true, false, false, false, false, true, true, true, true, false, false]
def dtgt_19 (i : Fin 16) : Bool := dtgt_19_list.getD i.1 false
theorem j_19_derive_refuted : (∀ r : Fin 1, dreads_19 ⟨0, by decide⟩ r = dreads_19 ⟨2, by decide⟩ r) ∧ dtgt_19 ⟨0, by decide⟩ ≠ dtgt_19 ⟨2, by decide⟩ := by decide

def fw_20_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_20 (i : Fin 16) : Nat := fw_20_list.getD i.1 0
def fq_20_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_20 (i : Fin 16) : Bool := fq_20_list.getD i.1 false
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 0 fq_20 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def dreads_mat_21 : List (List Bool) := [[false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false]]
def dreads_21 (x : Fin 16) (r : Fin 1) : Bool := (dreads_mat_21.getD x.1 []).getD r.1 false
def dtgt_21_list : List Bool := [false, true, false, true, true, false, true, false, false, true, false, true, true, false, true, false]
def dtgt_21 (i : Fin 16) : Bool := dtgt_21_list.getD i.1 false
theorem j_21_derive_refuted : (∀ r : Fin 1, dreads_21 ⟨0, by decide⟩ r = dreads_21 ⟨1, by decide⟩ r) ∧ dtgt_21 ⟨0, by decide⟩ ≠ dtgt_21 ⟨1, by decide⟩ := by decide

def fw_22_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_22 (i : Fin 16) : Nat := fw_22_list.getD i.1 0
def fq_22_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_22 (i : Fin 16) : Bool := fq_22_list.getD i.1 false
theorem j_22_force_checked : ObeliskDictionary.evalForce fw_22 0 fq_22 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def dreads_mat_23 : List (List Bool) := [[false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false]]
def dreads_23 (x : Fin 16) (r : Fin 1) : Bool := (dreads_mat_23.getD x.1 []).getD r.1 false
def dtgt_23_list : List Bool := [true, true, true, true, false, false, false, false, true, true, true, true, false, false, false, false]
def dtgt_23 (i : Fin 16) : Bool := dtgt_23_list.getD i.1 false
theorem j_23_derive_refuted : (∀ r : Fin 1, dreads_23 ⟨0, by decide⟩ r = dreads_23 ⟨4, by decide⟩ r) ∧ dtgt_23 ⟨0, by decide⟩ ≠ dtgt_23 ⟨4, by decide⟩ := by decide

def fw_24_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_24 (i : Fin 16) : Nat := fw_24_list.getD i.1 0
def fq_24_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_24 (i : Fin 16) : Bool := fq_24_list.getD i.1 false
theorem j_24_force_checked : ObeliskDictionary.evalForce fw_24 0 fq_24 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def dreads_mat_25 : List (List Bool) := [[false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false]]
def dreads_25 (x : Fin 16) (r : Fin 1) : Bool := (dreads_mat_25.getD x.1 []).getD r.1 false
def dtgt_25_list : List Bool := [false, true, true, false, false, true, true, false, false, true, true, false, false, true, true, false]
def dtgt_25 (i : Fin 16) : Bool := dtgt_25_list.getD i.1 false
theorem j_25_derive_refuted : (∀ r : Fin 1, dreads_25 ⟨0, by decide⟩ r = dreads_25 ⟨1, by decide⟩ r) ∧ dtgt_25 ⟨0, by decide⟩ ≠ dtgt_25 ⟨1, by decide⟩ := by decide

def fw_26_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_26 (i : Fin 16) : Nat := fw_26_list.getD i.1 0
def fq_26_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_26 (i : Fin 16) : Bool := fq_26_list.getD i.1 false
theorem j_26_force_checked : ObeliskDictionary.evalForce fw_26 0 fq_26 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def dreads_mat_27 : List (List Bool) := [[false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false]]
def dreads_27 (x : Fin 16) (r : Fin 1) : Bool := (dreads_mat_27.getD x.1 []).getD r.1 false
def dtgt_27_list : List Bool := [true, true, false, false, true, true, false, false, true, true, false, false, true, true, false, false]
def dtgt_27 (i : Fin 16) : Bool := dtgt_27_list.getD i.1 false
theorem j_27_derive_refuted : (∀ r : Fin 1, dreads_27 ⟨0, by decide⟩ r = dreads_27 ⟨2, by decide⟩ r) ∧ dtgt_27 ⟨0, by decide⟩ ≠ dtgt_27 ⟨2, by decide⟩ := by decide

def fw_28_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_28 (i : Fin 16) : Nat := fw_28_list.getD i.1 0
def fq_28_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_28 (i : Fin 16) : Bool := fq_28_list.getD i.1 false
theorem j_28_force_checked : ObeliskDictionary.evalForce fw_28 0 fq_28 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def dreads_mat_29 : List (List Bool) := [[false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false]]
def dreads_29 (x : Fin 16) (r : Fin 1) : Bool := (dreads_mat_29.getD x.1 []).getD r.1 false
def dtgt_29_list : List Bool := [true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, false]
def dtgt_29 (i : Fin 16) : Bool := dtgt_29_list.getD i.1 false
theorem j_29_derive_refuted : (∀ r : Fin 1, dreads_29 ⟨0, by decide⟩ r = dreads_29 ⟨1, by decide⟩ r) ∧ dtgt_29 ⟨0, by decide⟩ ≠ dtgt_29 ⟨1, by decide⟩ := by decide

def fw_30_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_30 (i : Fin 16) : Nat := fw_30_list.getD i.1 0
def fq_30_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_30 (i : Fin 16) : Bool := fq_30_list.getD i.1 false
theorem j_30_force_checked : ObeliskDictionary.evalForce fw_30 0 fq_30 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def dreads_mat_31 : List (List Bool) := [[false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false], [false]]
def dreads_31 (x : Fin 16) (r : Fin 1) : Bool := (dreads_mat_31.getD x.1 []).getD r.1 false
def dtgt_31_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def dtgt_31 (i : Fin 16) : Bool := dtgt_31_list.getD i.1 false
def dform_31 : ObeliskDictionary.Formula 1 := (ObeliskDictionary.Formula.bit false)
theorem j_31_derive_proved : ∀ x : Fin 16, dform_31.eval (dreads_31 x) = dtgt_31 x := by decide

#print axioms modelD_valid
#print axioms alg_p3_verified
#print axioms alg_p7_verified
#print axioms alg_p48_verified
#print axioms alg_p176_verified
#print axioms alg_z0_verified
#print axioms alg_z1_verified
#print axioms alg_z2_verified
#print axioms alg_z3_verified
#print axioms alg_z4_verified
#print axioms alg_z5_verified
#print axioms alg_z6_verified
#print axioms alg_z7_verified
#print axioms alg_z8_verified
#print axioms alg_z9_verified
#print axioms alg_z10_verified
#print axioms alg_z11_verified
#print axioms alg_z12_verified
#print axioms alg_z13_verified
#print axioms alg_z14_verified
#print axioms alg_z15_verified
#print axioms alg_z16_verified
#print axioms alg_z17_verified
#print axioms alg_z18_verified
#print axioms alg_z19_verified
#print axioms alg_z20_verified
#print axioms alg_z21_verified
#print axioms alg_z22_verified
#print axioms alg_z23_verified
#print axioms alg_z24_verified
#print axioms alg_z25_verified
#print axioms alg_z26_verified
#print axioms alg_z27_verified
#print axioms alg_z28_verified
#print axioms alg_z29_verified
#print axioms alg_z30_verified
#print axioms alg_z31_verified
#print axioms alg_z32_verified
#print axioms alg_z33_verified
#print axioms alg_z34_verified
#print axioms alg_z35_verified
#print axioms alg_z36_verified
#print axioms alg_z37_verified
#print axioms alg_z38_verified
#print axioms alg_z39_verified
#print axioms alg_z40_verified
#print axioms alg_z41_verified
#print axioms alg_z42_verified
#print axioms alg_z43_verified
#print axioms alg_z44_verified
#print axioms alg_z45_verified
#print axioms alg_z46_verified
#print axioms alg_z47_verified
#print axioms alg_z48_verified
#print axioms alg_z49_verified
#print axioms alg_z50_verified
#print axioms alg_z51_verified
#print axioms alg_z52_verified
#print axioms alg_z53_verified
#print axioms alg_z54_verified
#print axioms alg_z55_verified
#print axioms alg_z56_verified
#print axioms alg_z57_verified
#print axioms alg_z58_verified
#print axioms alg_z59_verified
#print axioms alg_z60_verified
#print axioms alg_z61_verified
#print axioms alg_z62_verified
#print axioms alg_z63_verified
#print axioms alg_z64_verified
#print axioms alg_z65_verified
#print axioms alg_z66_verified
#print axioms alg_z67_verified
#print axioms alg_z68_verified
#print axioms alg_z69_verified
#print axioms alg_z70_verified
#print axioms alg_z71_verified
#print axioms alg_z72_verified
#print axioms alg_z73_verified
#print axioms alg_z74_verified
#print axioms alg_z75_verified
#print axioms alg_z76_verified
#print axioms alg_z77_verified
#print axioms alg_z78_verified
#print axioms alg_z79_verified
#print axioms alg_z80_verified
#print axioms alg_z81_verified
#print axioms alg_z82_verified
#print axioms alg_z83_verified
#print axioms alg_z84_verified
#print axioms alg_z85_verified
#print axioms alg_z86_verified
#print axioms alg_z87_verified
#print axioms alg_z88_verified
#print axioms alg_z89_verified
#print axioms alg_z90_verified
#print axioms alg_z91_verified
#print axioms alg_z92_verified
#print axioms alg_z93_verified
#print axioms alg_z94_verified
#print axioms alg_z95_verified
#print axioms alg_z96_verified
#print axioms alg_z97_verified
#print axioms alg_z98_verified
#print axioms alg_z99_verified
#print axioms alg_z100_verified
#print axioms alg_z101_verified
#print axioms alg_z102_verified
#print axioms alg_z103_verified
#print axioms alg_z104_verified
#print axioms alg_z105_verified
#print axioms alg_z106_verified
#print axioms alg_z107_verified
#print axioms alg_z108_verified
#print axioms alg_z109_verified
#print axioms alg_z110_verified
#print axioms alg_z111_verified
#print axioms alg_z112_verified
#print axioms alg_z113_verified
#print axioms alg_z114_verified
#print axioms alg_z115_verified
#print axioms alg_z116_verified
#print axioms alg_z117_verified
#print axioms alg_z118_verified
#print axioms alg_z119_verified
#print axioms alg_z120_verified
#print axioms alg_z121_verified
#print axioms alg_z122_verified
#print axioms alg_z123_verified
#print axioms alg_z124_verified
#print axioms alg_z125_verified
#print axioms alg_z126_verified
#print axioms alg_z127_verified
#print axioms alg_z128_verified
#print axioms alg_z129_verified
#print axioms alg_z130_verified
#print axioms alg_z131_verified
#print axioms alg_z132_verified
#print axioms alg_z133_verified
#print axioms alg_z134_verified
#print axioms alg_z135_verified
#print axioms alg_z136_verified
#print axioms alg_z137_verified
#print axioms alg_z138_verified
#print axioms alg_z139_verified
#print axioms alg_z140_verified
#print axioms alg_z141_verified
#print axioms alg_z142_verified
#print axioms alg_z143_verified
#print axioms alg_z144_verified
#print axioms alg_z145_verified
#print axioms alg_z146_verified
#print axioms alg_z147_verified
#print axioms alg_z148_verified
#print axioms alg_z149_verified
#print axioms alg_z150_verified
#print axioms alg_z151_verified
#print axioms alg_z152_verified
#print axioms alg_z153_verified
#print axioms alg_z154_verified
#print axioms alg_z155_verified
#print axioms alg_z156_verified
#print axioms alg_z157_verified
#print axioms alg_z158_verified
#print axioms alg_z159_verified
#print axioms alg_z160_verified
#print axioms alg_z161_verified
#print axioms alg_z162_verified
#print axioms alg_z163_verified
#print axioms alg_z164_verified
#print axioms alg_z165_verified
#print axioms alg_z166_verified
#print axioms alg_z167_verified
#print axioms alg_z168_verified
#print axioms alg_z169_verified
#print axioms alg_z170_verified
#print axioms alg_z171_verified
#print axioms alg_z172_verified
#print axioms alg_z173_verified
#print axioms alg_z174_verified
#print axioms alg_z175_verified
#print axioms alg_z176_verified
#print axioms alg_z177_verified
#print axioms alg_z178_verified
#print axioms alg_z179_verified
#print axioms alg_z180_verified
#print axioms alg_z181_verified
#print axioms alg_z182_verified
#print axioms alg_z183_verified
#print axioms alg_z184_verified
#print axioms alg_z185_verified
#print axioms alg_z186_verified
#print axioms alg_z187_verified
#print axioms alg_z188_verified
#print axioms alg_z189_verified
#print axioms alg_z190_verified
#print axioms alg_z191_verified
#print axioms alg_z192_verified
#print axioms alg_z193_verified
#print axioms alg_z194_verified
#print axioms alg_z195_verified
#print axioms alg_z196_verified
#print axioms alg_z197_verified
#print axioms alg_z198_verified
#print axioms alg_z199_verified
#print axioms alg_z200_verified
#print axioms alg_z201_verified
#print axioms alg_z202_verified
#print axioms alg_z203_verified
#print axioms alg_z204_verified
#print axioms alg_z205_verified
#print axioms alg_z206_verified
#print axioms alg_z207_verified
#print axioms alg_z208_verified
#print axioms alg_z209_verified
#print axioms alg_z210_verified
#print axioms alg_z211_verified
#print axioms alg_z212_verified
#print axioms alg_z213_verified
#print axioms alg_z214_verified
#print axioms alg_z215_verified
#print axioms alg_z216_verified
#print axioms alg_z217_verified
#print axioms alg_z218_verified
#print axioms alg_z219_verified
#print axioms alg_z220_verified
#print axioms alg_z221_verified
#print axioms alg_z222_verified
#print axioms alg_z223_verified
#print axioms alg_z224_verified
#print axioms alg_z225_verified
#print axioms alg_z226_verified
#print axioms alg_z227_verified
#print axioms alg_z228_verified
#print axioms alg_z229_verified
#print axioms alg_z230_verified
#print axioms alg_z231_verified
#print axioms alg_z232_verified
#print axioms alg_z233_verified
#print axioms alg_z234_verified
#print axioms alg_z235_verified
#print axioms alg_z236_verified
#print axioms alg_z237_verified
#print axioms alg_z238_verified
#print axioms alg_z239_verified
#print axioms alg_z240_verified
#print axioms alg_z241_verified
#print axioms alg_z242_verified
#print axioms alg_z243_verified
#print axioms alg_z244_verified
#print axioms alg_z245_verified
#print axioms alg_z246_verified
#print axioms alg_z247_verified
#print axioms alg_z248_verified
#print axioms alg_z249_verified
#print axioms alg_z250_verified
#print axioms alg_z251_verified
#print axioms alg_z252_verified
#print axioms alg_z253_verified
#print axioms alg_z254_verified
#print axioms alg_z255_verified
#print axioms j_0_force_checked
#print axioms j_1_derive_refuted
#print axioms j_2_force_checked
#print axioms j_3_derive_refuted
#print axioms j_4_force_checked
#print axioms j_5_derive_refuted
#print axioms j_6_force_checked
#print axioms j_7_derive_refuted
#print axioms j_8_force_checked
#print axioms j_9_derive_refuted
#print axioms j_10_force_checked
#print axioms j_11_derive_refuted
#print axioms j_12_force_checked
#print axioms j_13_derive_refuted
#print axioms j_14_force_checked
#print axioms j_15_derive_refuted
#print axioms j_16_force_checked
#print axioms j_17_derive_refuted
#print axioms j_18_force_checked
#print axioms j_19_derive_refuted
#print axioms j_20_force_checked
#print axioms j_21_derive_refuted
#print axioms j_22_force_checked
#print axioms j_23_derive_refuted
#print axioms j_24_force_checked
#print axioms j_25_derive_refuted
#print axioms j_26_force_checked
#print axioms j_27_derive_refuted
#print axioms j_28_force_checked
#print axioms j_29_derive_refuted
#print axioms j_30_force_checked
#print axioms j_31_derive_proved
end Cert_Charge
