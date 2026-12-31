import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Combine
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false, false, false, false, false, false, false], [true, false, false, false, false, false, false, false, false, false], [false, false, false, true, false, false, false, false, false, false], [false, false, true, false, false, false, false, false, false, false], [false, false, false, false, false, true, false, false, false, false], [false, false, false, false, true, false, false, false, false, false], [false, false, false, false, false, false, false, true, false, false], [false, false, false, false, false, false, true, false, false, false], [false, false, false, false, false, false, false, false, false, true], [false, false, false, false, false, false, false, false, true, false]]
def modelD (i j : Fin 10) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_nilp : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)))
theorem alg_nilp_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_nilp) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_w0 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))
theorem alg_w0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w0) = [false, true, false, false, false, false, false, true, false, false] := by decide

def alg_w1 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)))
theorem alg_w1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w1) = [true, true, false, false, false, false, false, false, false, false] := by decide

def alg_w2 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w1 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)))
theorem alg_w2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w2) = [true, true, false, true, false, false, false, false, false, false] := by decide

def alg_w3 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w2 (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))
theorem alg_w3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w3) = [true, true, true, true, false, false, false, false, false, false] := by decide

def alg_w4 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w3 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)))
theorem alg_w4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w4) = [true, true, true, true, false, true, false, false, false, false] := by decide

def alg_w5 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w4 (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))
theorem alg_w5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w5) = [true, true, true, true, true, true, false, false, false, false] := by decide

def alg_w6 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))
theorem alg_w6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w6) = [true, false, false, false, false, false, true, false, false, false] := by decide

def alg_w7 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)))
theorem alg_w7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w7) = [false, false, false, true, false, false, false, false, false, true] := by decide

def alg_w8 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))
theorem alg_w8_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w8) = [false, false, true, false, false, false, false, false, true, false] := by decide

def alg_w9 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))
theorem alg_w9_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w9) = [false, false, false, false, false, true, false, true, false, false] := by decide

def alg_w10 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w9 (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))
theorem alg_w10_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w10) = [false, false, false, false, false, true, true, true, false, false] := by decide

def alg_w11 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))
theorem alg_w11_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w11) = [false, false, false, false, true, false, false, true, false, false] := by decide

def alg_w12 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w11 (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)))
theorem alg_w12_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w12) = [false, false, false, false, true, false, false, true, false, true] := by decide

def alg_w13 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w0 (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))
theorem alg_w13_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w13) = [false, true, false, false, false, false, false, true, true, false] := by decide

def alg_w14 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))
theorem alg_w14_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w14) = [false, true, false, false, false, false, true, false, false, false] := by decide

def alg_w15 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w14 (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)))
theorem alg_w15_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w15) = [false, true, false, false, false, false, true, false, false, true] := by decide

def alg_w16 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w4 (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))
theorem alg_w16_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w16) = [true, true, true, true, false, true, false, true, false, false] := by decide

def alg_w17 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w3 (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))
theorem alg_w17_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w17) = [true, true, true, true, true, false, false, false, false, false] := by decide

def alg_w18 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w17 (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))
theorem alg_w18_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w18) = [true, true, true, true, true, false, true, false, false, false] := by decide

def alg_w19 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w2 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)))
theorem alg_w19_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w19) = [true, true, false, true, false, true, false, false, false, false] := by decide

def alg_w20 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w19 (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))
theorem alg_w20_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w20) = [true, true, false, true, true, true, false, false, false, false] := by decide

def alg_w21 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w20 (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)))
theorem alg_w21_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w21) = [true, true, false, true, true, true, false, false, false, true] := by decide

def alg_w22 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w1 (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))
theorem alg_w22_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w22) = [true, true, true, false, false, false, false, false, false, false] := by decide

def alg_w23 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w22 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)))
theorem alg_w23_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w23) = [true, true, true, false, false, true, false, false, false, false] := by decide

def alg_w24 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w23 (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))
theorem alg_w24_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w24) = [true, true, true, false, true, true, false, false, false, false] := by decide

def alg_w25 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w24 (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))
theorem alg_w25_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w25) = [true, true, true, false, true, true, false, false, true, false] := by decide

def alg_w26 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)))
theorem alg_w26_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w26) = [false, true, false, true, false, false, false, false, false, false] := by decide

def alg_w27 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w26 (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))
theorem alg_w27_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w27) = [false, true, true, true, false, false, false, false, false, false] := by decide

def alg_w28 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w27 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)))
theorem alg_w28_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w28) = [false, true, true, true, false, true, false, false, false, false] := by decide

def alg_w29 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w28 (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))
theorem alg_w29_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w29) = [false, true, true, true, true, true, false, false, false, false] := by decide

def alg_w30 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w29 (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))
theorem alg_w30_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w30) = [false, true, true, true, true, true, false, true, false, false] := by decide

def alg_w31 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w30 (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))
theorem alg_w31_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w31) = [false, true, true, true, true, true, true, true, false, false] := by decide

def alg_w32 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)))
theorem alg_w32_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w32) = [true, false, false, true, false, false, false, false, false, false] := by decide

def alg_w33 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w32 (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))
theorem alg_w33_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w33) = [true, false, true, true, false, false, false, false, false, false] := by decide

def alg_w34 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w33 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)))
theorem alg_w34_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w34) = [true, false, true, true, false, true, false, false, false, false] := by decide

def alg_w35 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w34 (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))
theorem alg_w35_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w35) = [true, false, true, true, true, true, false, false, false, false] := by decide

def alg_w36 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w35 (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))
theorem alg_w36_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w36) = [true, false, true, true, true, true, false, true, false, false] := by decide

def alg_w37 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w36 (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)))
theorem alg_w37_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w37) = [true, false, true, true, true, true, false, true, false, true] := by decide

def alg_w38 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)))
theorem alg_w38_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w38) = [false, false, true, false, false, false, false, false, false, true] := by decide

def alg_w39 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w22 (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))
theorem alg_w39_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w39) = [true, true, true, false, false, false, false, false, true, false] := by decide

def alg_w40 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)))
theorem alg_w40_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w40) = [false, false, false, true, false, true, false, false, false, false] := by decide

def alg_w41 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w40 (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))
theorem alg_w41_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w41) = [false, false, false, true, true, true, false, false, false, false] := by decide

def alg_w42 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w41 (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))
theorem alg_w42_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w42) = [false, false, false, true, true, true, false, true, false, false] := by decide

def alg_w43 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w42 (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))
theorem alg_w43_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w43) = [false, false, false, true, true, true, true, true, false, false] := by decide

def alg_w44 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w24 (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))
theorem alg_w44_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w44) = [true, true, true, false, true, true, false, true, false, false] := by decide

def alg_w45 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w44 (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)))
theorem alg_w45_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w45) = [true, true, true, false, true, true, false, true, false, true] := by decide

def alg_w46 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w17 (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))
theorem alg_w46_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w46) = [true, true, true, true, true, false, false, true, false, false] := by decide

def alg_w47 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w46 (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))
theorem alg_w47_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w47) = [true, true, true, true, true, false, false, true, true, false] := by decide

def alg_w48 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w4 (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))
theorem alg_w48_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w48) = [true, true, true, true, false, true, true, false, false, false] := by decide

def alg_w49 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w48 (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)))
theorem alg_w49_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w49) = [true, true, true, true, false, true, true, false, false, true] := by decide

def alg_w50 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))
theorem alg_w50_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w50) = [true, false, false, false, false, false, false, true, false, false] := by decide

def alg_w51 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))
theorem alg_w51_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w51) = [false, false, false, true, false, false, true, false, false, false] := by decide

def alg_w52 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)))
theorem alg_w52_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w52) = [false, false, false, false, false, true, false, false, false, true] := by decide

def alg_w53 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w32 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)))
theorem alg_w53_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w53) = [true, false, false, true, false, true, false, false, false, false] := by decide

def alg_w54 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w53 (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))
theorem alg_w54_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w54) = [true, false, false, true, false, true, false, false, true, false] := by decide

def alg_w55 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))
theorem alg_w55_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w55) = [false, true, true, false, false, false, false, false, false, false] := by decide

def alg_w56 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w55 (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))
theorem alg_w56_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w56) = [false, true, true, false, true, false, false, false, false, false] := by decide

def alg_w57 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w56 (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))
theorem alg_w57_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w57) = [false, true, true, false, true, false, false, true, false, false] := by decide

def alg_w58 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w57 (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))
theorem alg_w58_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w58) = [false, true, true, false, true, false, true, true, false, false] := by decide

def alg_w59 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w20 (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))
theorem alg_w59_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w59) = [true, true, false, true, true, true, false, true, false, false] := by decide

def alg_w60 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w59 (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))
theorem alg_w60_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w60) = [true, true, false, true, true, true, false, true, true, false] := by decide

def alg_w61 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w2 (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))
theorem alg_w61_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w61) = [true, true, false, true, false, false, false, false, true, false] := by decide

def alg_w62 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)))
theorem alg_w62_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w62) = [false, false, true, false, false, true, false, false, false, false] := by decide

def alg_w63 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w62 (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))
theorem alg_w63_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w63) = [false, false, true, false, true, true, false, false, false, false] := by decide

def alg_w64 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w63 (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))
theorem alg_w64_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w64) = [false, false, true, false, true, true, false, true, false, false] := by decide

def alg_w65 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w64 (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))
theorem alg_w65_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w65) = [false, false, true, false, true, true, true, true, false, false] := by decide

def alg_w66 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w59 (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)))
theorem alg_w66_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w66) = [true, true, false, true, true, true, false, true, false, true] := by decide

def alg_w67 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))
theorem alg_w67_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w67) = [false, false, false, true, false, false, false, true, false, false] := by decide

def alg_w68 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))
theorem alg_w68_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w68) = [false, false, true, false, false, false, true, false, false, false] := by decide

def alg_w69 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))
theorem alg_w69_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w69) = [false, false, true, true, false, false, false, false, false, false] := by decide

def alg_w70 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w69 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)))
theorem alg_w70_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w70) = [false, false, true, true, false, true, false, false, false, false] := by decide

def alg_w71 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w70 (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))
theorem alg_w71_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w71) = [false, false, true, true, false, true, false, false, true, false] := by decide

def alg_w72 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w1 (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))
theorem alg_w72_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w72) = [true, true, false, false, true, false, false, false, false, false] := by decide

def alg_w73 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w72 (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))
theorem alg_w73_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w73) = [true, true, false, false, true, false, false, true, false, false] := by decide

def alg_w74 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w73 (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))
theorem alg_w74_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w74) = [true, true, false, false, true, false, true, true, false, false] := by decide

def alg_w75 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w30 (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))
theorem alg_w75_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w75) = [false, true, true, true, true, true, false, true, true, false] := by decide

def case_port0 : List (Fin 10 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w0 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w16 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w0 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w50 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w0 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w67 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))]

def case_port1 : List (Fin 10 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w6 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w18 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w6 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w51 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w6 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w68 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))]

def case_port2 : List (Fin 10 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w7 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w21 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w38 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w52 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w7 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w52 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))]

def case_port3 : List (Fin 10 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w8 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w25 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w39 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w54 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w61 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w71 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)))]

def case_port4 : List (Fin 10 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w10 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w31 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w43 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w58 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w65 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w74 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))]

def case_port5 : List (Fin 10 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w12 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w37 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w45 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w37 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w66 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w37 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))]

def case_port6 : List (Fin 10 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w13 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w13 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w47 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w60 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w47 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w75 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))]

def case_port7 : List (Fin 10 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w15 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w15 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w49 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w49 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w49 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w49 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))]

def case_restored : List (Fin 10 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w0 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w0 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w6 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w6 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w7 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w7 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w8 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w8 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w10 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w10 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w12 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w12 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w13 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w13 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w15 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w15 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w16 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w16 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w18 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w18 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w21 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w21 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w25 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w25 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w31 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w31 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w37 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w37 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w13 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w13 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w15 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w15 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w0 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w0 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w6 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w6 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w38 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w38 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w39 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w39 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w43 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w43 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w45 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w45 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w47 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w47 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w49 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w49 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w50 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w50 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w51 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w51 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w52 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w52 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w54 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w54 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w58 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w58 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w37 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w37 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w60 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w60 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w49 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w49 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w0 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w0 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w6 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w6 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w7 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w7 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w61 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w61 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w65 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w65 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w66 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w66 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w47 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w47 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w49 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w49 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w67 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w67 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w68 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w68 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w52 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w52 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w71 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w71 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w74 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w74 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w37 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w37 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w75 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w75 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10))), (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w49 alg_w5) alg_w5) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_w49 alg_w5) alg_w5) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))]

def read_s1p0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) case_port0)

def read_s2p0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) case_port0)

def read_s4p0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) case_port0)

def read_s14p0 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_w27 case_port0)

def read_s22p0 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_w56 case_port0)

def read_s1p1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) case_port1)

def read_s2p1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) case_port1)

def read_s4p1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) case_port1)

def read_s14p1 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_w27 case_port1)

def read_s22p1 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_w56 case_port1)

def read_s1p2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) case_port2)

def read_s2p2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) case_port2)

def read_s4p2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) case_port2)

def read_s14p2 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_w27 case_port2)

def read_s22p2 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_w56 case_port2)

def read_s1p3 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) case_port3)

def read_s2p3 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) case_port3)

def read_s4p3 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) case_port3)

def read_s14p3 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_w27 case_port3)

def read_s22p3 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_w56 case_port3)

def read_s1p4 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) case_port4)

def read_s2p4 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) case_port4)

def read_s4p4 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) case_port4)

def read_s14p4 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_w27 case_port4)

def read_s22p4 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_w56 case_port4)

def read_s1p5 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) case_port5)

def read_s2p5 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) case_port5)

def read_s4p5 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) case_port5)

def read_s14p5 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_w27 case_port5)

def read_s22p5 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_w56 case_port5)

def read_s1p6 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) case_port6)

def read_s2p6 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) case_port6)

def read_s4p6 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) case_port6)

def read_s14p6 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_w27 case_port6)

def read_s22p6 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_w56 case_port6)

def read_s1p7 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) case_port7)

def read_s2p7 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) case_port7)

def read_s4p7 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) case_port7)

def read_s14p7 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_w27 case_port7)

def read_s22p7 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_w56 case_port7)

def read_first : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_s1p0 (ObeliskDictionary.changeNatLists read_s2p0 read_s4p0)) (ObeliskDictionary.changeNatLists read_s1p1 (ObeliskDictionary.changeNatLists read_s2p1 read_s4p1))) (ObeliskDictionary.changeNatLists read_s1p2 (ObeliskDictionary.changeNatLists read_s2p2 read_s4p2))) (ObeliskDictionary.changeNatLists read_s1p3 (ObeliskDictionary.changeNatLists read_s2p3 read_s4p3))) (ObeliskDictionary.changeNatLists read_s1p4 (ObeliskDictionary.changeNatLists read_s2p4 read_s4p4))) (ObeliskDictionary.changeNatLists read_s1p5 (ObeliskDictionary.changeNatLists read_s2p5 read_s4p5))) (ObeliskDictionary.changeNatLists read_s1p6 (ObeliskDictionary.changeNatLists read_s2p6 read_s4p6))) (ObeliskDictionary.changeNatLists read_s1p7 (ObeliskDictionary.changeNatLists read_s2p7 read_s4p7)))

def read_second : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_s1p0 (ObeliskDictionary.changeNatLists read_s14p0 read_s22p0)) (ObeliskDictionary.changeNatLists read_s1p1 (ObeliskDictionary.changeNatLists read_s14p1 read_s22p1))) (ObeliskDictionary.changeNatLists read_s1p2 (ObeliskDictionary.changeNatLists read_s14p2 read_s22p2))) (ObeliskDictionary.changeNatLists read_s1p3 (ObeliskDictionary.changeNatLists read_s14p3 read_s22p3))) (ObeliskDictionary.changeNatLists read_s1p4 (ObeliskDictionary.changeNatLists read_s14p4 read_s22p4))) (ObeliskDictionary.changeNatLists read_s1p5 (ObeliskDictionary.changeNatLists read_s14p5 read_s22p5))) (ObeliskDictionary.changeNatLists read_s1p6 (ObeliskDictionary.changeNatLists read_s14p6 read_s22p6))) (ObeliskDictionary.changeNatLists read_s1p7 (ObeliskDictionary.changeNatLists read_s14p7 read_s22p7)))

def read_latch : List Nat := (ObeliskDictionary.otherNatLists read_first read_second)

def read_unright : List Nat := (ObeliskDictionary.otherNatLists read_latch read_second)

def read_clean : List Nat := (ObeliskDictionary.otherNatLists read_unright read_first)

def read_check0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) case_restored)

def read_check1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) case_restored)

def read_check2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) case_restored)

def read_check3 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) case_restored)

def read_check4 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) case_restored)

def read_check5 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) case_restored)

def read_check6 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) case_restored)

def read_check7 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) case_restored)

def read_check8 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)) case_restored)

def read_check9 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) case_restored)

def fw_0_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_0 (i : Fin 6) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, false, false, false]
def fq_0 (i : Fin 6) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_1 (i : Fin 6) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := read_clean
def fq_1 (i : Fin 6) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_2_list : List Nat := read_first
def r_2 (i : Fin 6) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := read_latch
def q_2 (i : Fin 6) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 6)) (y := (⟨2, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_2 q_2).mpr h)

def r_3_list : List Nat := read_second
def r_3 (i : Fin 6) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := read_latch
def q_3 (i : Fin 6) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_refuted : ¬ ObeliskUnified.Covers r_3 q_3 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 6)) (y := (⟨5, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_3 q_3).mpr h)

def r_4_list : List Nat := read_latch
def r_4 (i : Fin 6) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := read_first
def q_4 (i : Fin 6) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 6)) (y := (⟨1, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def fw_5_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_5 (i : Fin 48) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := read_check0
def fq_5 (i : Fin 48) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_6 (i : Fin 48) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := read_check1
def fq_6 (i : Fin 48) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_7 (i : Fin 48) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := read_check2
def fq_7 (i : Fin 48) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_8 (i : Fin 48) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := read_check3
def fq_8 (i : Fin 48) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_9_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_9 (i : Fin 48) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := read_check4
def fq_9 (i : Fin 48) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_10_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_10 (i : Fin 48) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := read_check5
def fq_10 (i : Fin 48) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_11 (i : Fin 48) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := read_check6
def fq_11 (i : Fin 48) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_12 (i : Fin 48) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := read_check7
def fq_12 (i : Fin 48) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_13_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_13 (i : Fin 48) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := read_check8
def fq_13 (i : Fin 48) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_14_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_14 (i : Fin 48) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := read_check9
def fq_14 (i : Fin 48) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms modelD_valid
#print axioms alg_nilp_verified
#print axioms alg_w0_verified
#print axioms alg_w1_verified
#print axioms alg_w2_verified
#print axioms alg_w3_verified
#print axioms alg_w4_verified
#print axioms alg_w5_verified
#print axioms alg_w6_verified
#print axioms alg_w7_verified
#print axioms alg_w8_verified
#print axioms alg_w9_verified
#print axioms alg_w10_verified
#print axioms alg_w11_verified
#print axioms alg_w12_verified
#print axioms alg_w13_verified
#print axioms alg_w14_verified
#print axioms alg_w15_verified
#print axioms alg_w16_verified
#print axioms alg_w17_verified
#print axioms alg_w18_verified
#print axioms alg_w19_verified
#print axioms alg_w20_verified
#print axioms alg_w21_verified
#print axioms alg_w22_verified
#print axioms alg_w23_verified
#print axioms alg_w24_verified
#print axioms alg_w25_verified
#print axioms alg_w26_verified
#print axioms alg_w27_verified
#print axioms alg_w28_verified
#print axioms alg_w29_verified
#print axioms alg_w30_verified
#print axioms alg_w31_verified
#print axioms alg_w32_verified
#print axioms alg_w33_verified
#print axioms alg_w34_verified
#print axioms alg_w35_verified
#print axioms alg_w36_verified
#print axioms alg_w37_verified
#print axioms alg_w38_verified
#print axioms alg_w39_verified
#print axioms alg_w40_verified
#print axioms alg_w41_verified
#print axioms alg_w42_verified
#print axioms alg_w43_verified
#print axioms alg_w44_verified
#print axioms alg_w45_verified
#print axioms alg_w46_verified
#print axioms alg_w47_verified
#print axioms alg_w48_verified
#print axioms alg_w49_verified
#print axioms alg_w50_verified
#print axioms alg_w51_verified
#print axioms alg_w52_verified
#print axioms alg_w53_verified
#print axioms alg_w54_verified
#print axioms alg_w55_verified
#print axioms alg_w56_verified
#print axioms alg_w57_verified
#print axioms alg_w58_verified
#print axioms alg_w59_verified
#print axioms alg_w60_verified
#print axioms alg_w61_verified
#print axioms alg_w62_verified
#print axioms alg_w63_verified
#print axioms alg_w64_verified
#print axioms alg_w65_verified
#print axioms alg_w66_verified
#print axioms alg_w67_verified
#print axioms alg_w68_verified
#print axioms alg_w69_verified
#print axioms alg_w70_verified
#print axioms alg_w71_verified
#print axioms alg_w72_verified
#print axioms alg_w73_verified
#print axioms alg_w74_verified
#print axioms alg_w75_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_covers_refuted
#print axioms j_3_covers_refuted
#print axioms j_4_covers_refuted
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
end Cert_Combine
