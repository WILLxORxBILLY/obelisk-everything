import ForceDictionary
set_option autoImplicit false
namespace Cert_Last
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, true, true, true], [true, false, true, true, true], [true, true, false, true, true], [true, true, true, false, true], [true, true, true, true, false]]
def modelD (i j : Fin 5) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_AB : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)))
theorem alg_AB_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_AB) = [true, true, false, false, false] := by decide

def alg_AC : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)))
theorem alg_AC_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_AC) = [true, false, true, false, false] := by decide

def alg_AD : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)))
theorem alg_AD_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_AD) = [true, false, false, true, false] := by decide

def alg_AE : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)))
theorem alg_AE_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_AE) = [true, false, false, false, true] := by decide

def alg_BC : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)))
theorem alg_BC_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_BC) = [false, true, true, false, false] := by decide

def alg_BD : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)))
theorem alg_BD_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_BD) = [false, true, false, true, false] := by decide

def alg_BE : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)))
theorem alg_BE_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_BE) = [false, true, false, false, true] := by decide

def alg_CD : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)))
theorem alg_CD_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_CD) = [false, false, true, true, false] := by decide

def alg_CE : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)))
theorem alg_CE_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_CE) = [false, false, true, false, true] := by decide

def alg_DE : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)))
theorem alg_DE_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_DE) = [false, false, false, true, true] := by decide

def alg_L10 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)))
theorem alg_L10_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L10) = [false, false, true, true, false] := by decide

def alg_L11 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)))
theorem alg_L11_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L11) = [false, false, true, false, true] := by decide

def alg_L12 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)))
theorem alg_L12_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L12) = [false, false, false, true, true] := by decide

def alg_L13 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_AC alg_AB)
theorem alg_L13_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L13) = [false, true, true, false, false] := by decide

def alg_L14 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_AD alg_AB)
theorem alg_L14_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L14) = [false, true, false, true, false] := by decide

def alg_L15 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_AD alg_AC)
theorem alg_L15_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L15) = [false, false, true, true, false] := by decide

def alg_L16 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_BC (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)))
theorem alg_L16_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L16) = [true, false, true, true, true] := by decide

def alg_L17 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_BC alg_AB)
theorem alg_L17_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L17) = [true, false, true, false, false] := by decide

def alg_L18 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_BC alg_AC)
theorem alg_L18_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L18) = [true, true, false, false, false] := by decide

def alg_L19 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_BE (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)))
theorem alg_L19_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L19) = [true, false, true, true, true] := by decide

def alg_L20 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_BE alg_BC)
theorem alg_L20_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L20) = [false, false, true, false, true] := by decide

def alg_L21 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_CD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)))
theorem alg_L21_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L21) = [true, true, true, false, true] := by decide

def alg_L22 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_CD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)))
theorem alg_L22_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L22) = [true, true, false, true, true] := by decide

def alg_L23 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_CD alg_AC)
theorem alg_L23_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L23) = [true, false, false, true, false] := by decide

def alg_L24 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_CD alg_AD)
theorem alg_L24_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L24) = [true, false, true, false, false] := by decide

def alg_L25 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_CE (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)))
theorem alg_L25_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L25) = [true, true, true, true, false] := by decide

def alg_L26 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_CE alg_AC)
theorem alg_L26_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L26) = [true, false, false, false, true] := by decide

def alg_L27 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_CE alg_BC)
theorem alg_L27_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L27) = [false, true, false, false, true] := by decide

def alg_L28 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_CE alg_BE)
theorem alg_L28_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L28) = [false, true, true, false, false] := by decide

def alg_L29 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_CE alg_CD)
theorem alg_L29_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L29) = [false, false, false, true, true] := by decide

def alg_L30 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_L10 alg_AC)
theorem alg_L30_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L30) = [true, false, false, true, false] := by decide

def alg_L31 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_L10 alg_CE)
theorem alg_L31_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L31) = [false, false, false, true, true] := by decide

def alg_L32 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_L11 alg_BC)
theorem alg_L32_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L32) = [false, true, false, false, true] := by decide

def alg_L33 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_L12 alg_BE)
theorem alg_L33_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L33) = [false, true, false, true, false] := by decide

def alg_L34 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_L13 alg_CD)
theorem alg_L34_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L34) = [false, true, false, true, false] := by decide

def alg_L35 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_L13 alg_CE)
theorem alg_L35_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L35) = [false, true, false, false, true] := by decide

def alg_L36 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_L14 (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)))
theorem alg_L36_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L36) = [true, false, true, true, true] := by decide

def alg_L37 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_L14 alg_BC)
theorem alg_L37_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L37) = [false, false, true, true, false] := by decide

def alg_L38 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_L14 alg_L10)
theorem alg_L38_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L38) = [false, true, true, false, false] := by decide

def alg_L39 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_L14 alg_L12)
theorem alg_L39_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L39) = [false, true, false, false, true] := by decide

def alg_L40 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_L15 (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)))
theorem alg_L40_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L40) = [true, true, false, true, true] := by decide

def alg_L41 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_L15 alg_L12)
theorem alg_L41_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L41) = [false, false, true, false, true] := by decide

def alg_L42 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_L16 alg_AB)
theorem alg_L42_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L42) = [false, true, true, true, true] := by decide

def alg_L43 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_L17 alg_L10)
theorem alg_L43_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L43) = [true, false, false, true, false] := by decide

def alg_L44 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_L17 alg_L11)
theorem alg_L44_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L44) = [true, false, false, false, true] := by decide

def alg_L45 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_L18 alg_BE)
theorem alg_L45_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L45) = [true, false, false, false, true] := by decide

def alg_L46 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_L20 alg_L10)
theorem alg_L46_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L46) = [false, false, false, true, true] := by decide

def alg_L47 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_L20 alg_L15)
theorem alg_L47_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L47) = [false, false, false, true, true] := by decide

def alg_L48 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_L21 alg_L19)
theorem alg_L48_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L48) = [false, true, false, true, false] := by decide

def alg_L49 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_L22 alg_BC)
theorem alg_L49_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L49) = [true, false, true, true, true] := by decide

def alg_L50 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_L22 alg_L20)
theorem alg_L50_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L50) = [true, true, true, true, false] := by decide

def alg_L51 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_L25 alg_L19)
theorem alg_L51_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L51) = [false, true, false, false, true] := by decide

def alg_L52 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_L28 alg_L14)
theorem alg_L52_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L52) = [false, false, true, true, false] := by decide

def alg_L53 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_L31 alg_AD)
theorem alg_L53_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L53) = [true, false, false, false, true] := by decide

def alg_R10 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)))
theorem alg_R10_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R10) = [false, true, true, false, false] := by decide

def alg_R11 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)))
theorem alg_R11_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R11) = [false, false, true, false, true] := by decide

def alg_R12 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)))
theorem alg_R12_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R12) = [false, true, false, false, true] := by decide

def alg_R13 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_BD alg_AB)
theorem alg_R13_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R13) = [true, false, false, true, false] := by decide

def alg_R14 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_AD alg_AB)
theorem alg_R14_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R14) = [false, true, false, true, false] := by decide

def alg_R15 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_AD alg_BD)
theorem alg_R15_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R15) = [true, true, false, false, false] := by decide

def alg_R16 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_BC (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)))
theorem alg_R16_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R16) = [true, false, true, true, true] := by decide

def alg_R17 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_BC alg_AB)
theorem alg_R17_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R17) = [true, false, true, false, false] := by decide

def alg_R18 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_BC alg_BD)
theorem alg_R18_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R18) = [false, false, true, true, false] := by decide

def alg_R19 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_CE (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)))
theorem alg_R19_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R19) = [true, true, false, true, true] := by decide

def alg_R20 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_CE alg_BC)
theorem alg_R20_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R20) = [false, true, false, false, true] := by decide

def alg_R21 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)))
theorem alg_R21_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R21) = [false, false, true, true, false] := by decide

def alg_R22 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)))
theorem alg_R22_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R22) = [false, true, false, true, false] := by decide

def alg_R23 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) alg_BD)
theorem alg_R23_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R23) = [true, false, true, true, true] := by decide

def alg_R24 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) alg_AD)
theorem alg_R24_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R24) = [false, true, true, true, true] := by decide

def alg_R25 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_CD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)))
theorem alg_R25_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R25) = [true, true, true, false, true] := by decide

def alg_R26 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_CD alg_BD)
theorem alg_R26_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R26) = [false, true, true, false, false] := by decide

def alg_R27 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_CD alg_BC)
theorem alg_R27_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R27) = [false, true, false, true, false] := by decide

def alg_R28 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_CD alg_CE)
theorem alg_R28_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R28) = [false, false, false, true, true] := by decide

def alg_R29 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_CD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)))
theorem alg_R29_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R29) = [true, true, false, true, true] := by decide

def alg_R30 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_R10 alg_BD)
theorem alg_R30_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R30) = [false, false, true, true, false] := by decide

def alg_R31 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_R10 alg_CD)
theorem alg_R31_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R31) = [false, true, false, true, false] := by decide

def alg_R32 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_R11 alg_BC)
theorem alg_R32_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R32) = [false, true, false, false, true] := by decide

def alg_R33 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_R12 alg_CE)
theorem alg_R33_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R33) = [false, true, true, false, false] := by decide

def alg_R34 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_R13 (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)))
theorem alg_R34_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R34) = [false, true, true, true, true] := by decide

def alg_R35 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_R13 alg_CD)
theorem alg_R35_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R35) = [true, false, true, false, false] := by decide

def alg_R36 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_R14 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)))
theorem alg_R36_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R36) = [true, true, true, false, true] := by decide

def alg_R37 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_R14 alg_BC)
theorem alg_R37_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R37) = [false, false, true, true, false] := by decide

def alg_R38 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_R14 alg_R10)
theorem alg_R38_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R38) = [false, false, true, true, false] := by decide

def alg_R39 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_R14 alg_R12)
theorem alg_R39_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R39) = [false, false, false, true, true] := by decide

def alg_R40 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_R15 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)))
theorem alg_R40_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R40) = [false, true, true, true, true] := by decide

def alg_R41 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_R15 alg_R12)
theorem alg_R41_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R41) = [true, false, false, false, true] := by decide

def alg_R42 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_R16 alg_AB)
theorem alg_R42_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R42) = [false, true, true, true, true] := by decide

def alg_R43 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_R17 alg_R10)
theorem alg_R43_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R43) = [true, true, false, false, false] := by decide

def alg_R44 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_R17 alg_R11)
theorem alg_R44_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R44) = [true, false, false, false, true] := by decide

def alg_R45 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_R18 alg_CE)
theorem alg_R45_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R45) = [false, false, false, true, true] := by decide

def alg_R46 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_R20 alg_R10)
theorem alg_R46_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R46) = [false, false, true, false, true] := by decide

def alg_R47 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_R20 alg_R15)
theorem alg_R47_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R47) = [true, false, false, false, true] := by decide

def alg_R48 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_R21 alg_R19)
theorem alg_R48_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R48) = [true, true, true, false, true] := by decide

def alg_R49 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_R22 alg_BC)
theorem alg_R49_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R49) = [false, false, true, true, false] := by decide

def alg_R50 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_R22 alg_R20)
theorem alg_R50_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R50) = [false, false, false, true, true] := by decide

def alg_R51 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_R25 alg_R19)
theorem alg_R51_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R51) = [false, false, true, true, false] := by decide

def alg_R52 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_R28 alg_R14)
theorem alg_R52_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R52) = [false, true, false, false, true] := by decide

def alg_R53 : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_R31 alg_AD)
theorem alg_R53_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R53) = [true, true, false, false, false] := by decide

def fw_0_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_0 (i : Fin 44) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_0 (i : Fin 44) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := [1, 0]
def fw_1 (i : Fin 2) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [true, false]
def fq_1 (i : Fin 2) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_2_list : List Nat := [1, 0]
def fw_2 (i : Fin 2) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [true, false]
def fq_2 (i : Fin 2) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_3_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_3 (i : Fin 44) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def fq_3 (i : Fin 44) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_4_list : List Nat := [1, 0]
def fw_4 (i : Fin 2) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, true]
def fq_4 (i : Fin 2) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := [1, 0]
def fw_5 (i : Fin 2) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, true]
def fq_5 (i : Fin 2) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

#print axioms modelD_valid
#print axioms alg_AB_verified
#print axioms alg_AC_verified
#print axioms alg_AD_verified
#print axioms alg_AE_verified
#print axioms alg_BC_verified
#print axioms alg_BD_verified
#print axioms alg_BE_verified
#print axioms alg_CD_verified
#print axioms alg_CE_verified
#print axioms alg_DE_verified
#print axioms alg_L10_verified
#print axioms alg_L11_verified
#print axioms alg_L12_verified
#print axioms alg_L13_verified
#print axioms alg_L14_verified
#print axioms alg_L15_verified
#print axioms alg_L16_verified
#print axioms alg_L17_verified
#print axioms alg_L18_verified
#print axioms alg_L19_verified
#print axioms alg_L20_verified
#print axioms alg_L21_verified
#print axioms alg_L22_verified
#print axioms alg_L23_verified
#print axioms alg_L24_verified
#print axioms alg_L25_verified
#print axioms alg_L26_verified
#print axioms alg_L27_verified
#print axioms alg_L28_verified
#print axioms alg_L29_verified
#print axioms alg_L30_verified
#print axioms alg_L31_verified
#print axioms alg_L32_verified
#print axioms alg_L33_verified
#print axioms alg_L34_verified
#print axioms alg_L35_verified
#print axioms alg_L36_verified
#print axioms alg_L37_verified
#print axioms alg_L38_verified
#print axioms alg_L39_verified
#print axioms alg_L40_verified
#print axioms alg_L41_verified
#print axioms alg_L42_verified
#print axioms alg_L43_verified
#print axioms alg_L44_verified
#print axioms alg_L45_verified
#print axioms alg_L46_verified
#print axioms alg_L47_verified
#print axioms alg_L48_verified
#print axioms alg_L49_verified
#print axioms alg_L50_verified
#print axioms alg_L51_verified
#print axioms alg_L52_verified
#print axioms alg_L53_verified
#print axioms alg_R10_verified
#print axioms alg_R11_verified
#print axioms alg_R12_verified
#print axioms alg_R13_verified
#print axioms alg_R14_verified
#print axioms alg_R15_verified
#print axioms alg_R16_verified
#print axioms alg_R17_verified
#print axioms alg_R18_verified
#print axioms alg_R19_verified
#print axioms alg_R20_verified
#print axioms alg_R21_verified
#print axioms alg_R22_verified
#print axioms alg_R23_verified
#print axioms alg_R24_verified
#print axioms alg_R25_verified
#print axioms alg_R26_verified
#print axioms alg_R27_verified
#print axioms alg_R28_verified
#print axioms alg_R29_verified
#print axioms alg_R30_verified
#print axioms alg_R31_verified
#print axioms alg_R32_verified
#print axioms alg_R33_verified
#print axioms alg_R34_verified
#print axioms alg_R35_verified
#print axioms alg_R36_verified
#print axioms alg_R37_verified
#print axioms alg_R38_verified
#print axioms alg_R39_verified
#print axioms alg_R40_verified
#print axioms alg_R41_verified
#print axioms alg_R42_verified
#print axioms alg_R43_verified
#print axioms alg_R44_verified
#print axioms alg_R45_verified
#print axioms alg_R46_verified
#print axioms alg_R47_verified
#print axioms alg_R48_verified
#print axioms alg_R49_verified
#print axioms alg_R50_verified
#print axioms alg_R51_verified
#print axioms alg_R52_verified
#print axioms alg_R53_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
end Cert_Last
