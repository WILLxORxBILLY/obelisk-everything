import ForceDictionary
set_option autoImplicit false
namespace Cert_Waiting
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

def case_bankL : List (Fin 5 → Bool) := [(ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)), (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)), alg_AB, alg_AC, alg_AD, alg_BC, alg_BE, alg_CD, alg_CE, alg_L10, alg_L11, alg_L12, alg_L13, alg_L14, alg_L15, alg_L16, alg_L17, alg_L18, alg_L19, alg_L20, alg_L21, alg_L22, alg_L23, alg_L24, alg_L25, alg_L26, alg_L27, alg_L28, alg_L29, alg_L30, alg_L31, alg_L32, alg_L33, alg_L34, alg_L35, alg_L36, alg_L37, alg_L38, alg_L39, alg_L40, alg_L41, alg_L42, alg_L43, alg_L44, alg_L45, alg_L46, alg_L47, alg_L48, alg_L49, alg_L50, alg_L51, alg_L52, alg_L53]

def case_bankR : List (Fin 5 → Bool) := [(ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)), (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)), alg_AB, alg_BD, alg_AD, alg_BC, alg_CE, (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)), alg_CD, alg_R10, alg_R11, alg_R12, alg_R13, alg_R14, alg_R15, alg_R16, alg_R17, alg_R18, alg_R19, alg_R20, alg_R21, alg_R22, alg_R23, alg_R24, alg_R25, alg_R26, alg_R27, alg_R28, alg_R29, alg_R30, alg_R31, alg_R32, alg_R33, alg_R34, alg_R35, alg_R36, alg_R37, alg_R38, alg_R39, alg_R40, alg_R41, alg_R42, alg_R43, alg_R44, alg_R45, alg_R46, alg_R47, alg_R48, alg_R49, alg_R50, alg_R51, alg_R52, alg_R53]

def read_testL0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) case_bankL)

def read_testL1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) case_bankL)

def read_testL2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) case_bankL)

def read_testL3 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) case_bankL)

def read_testL4 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)) case_bankL)

def read_testL5 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_AB case_bankL)

def read_testL6 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_AC case_bankL)

def read_testL7 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_AD case_bankL)

def read_testL8 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_AE case_bankL)

def read_testL9 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_BC case_bankL)

def read_testL10 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_BD case_bankL)

def read_testL11 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_BE case_bankL)

def read_testL12 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_CD case_bankL)

def read_testL13 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_CE case_bankL)

def read_testL14 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_DE case_bankL)

def read_testR0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) case_bankR)

def read_testR1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) case_bankR)

def read_testR2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) case_bankR)

def read_testR3 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) case_bankR)

def read_testR4 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)) case_bankR)

def read_testR5 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_AB case_bankR)

def read_testR6 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_AC case_bankR)

def read_testR7 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_AD case_bankR)

def read_testR8 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_AE case_bankR)

def read_testR9 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_BC case_bankR)

def read_testR10 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_BD case_bankR)

def read_testR11 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_BE case_bankR)

def read_testR12 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_CD case_bankR)

def read_testR13 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_CE case_bankR)

def read_testR14 : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_DE case_bankR)

def fw_0_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_0 (i : Fin 54) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_0 (i : Fin 54) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_1 (i : Fin 54) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_1 (i : Fin 54) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_2 (i : Fin 54) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_2 (i : Fin 54) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_3 (i : Fin 54) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_3 (i : Fin 54) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_4 (i : Fin 54) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_4 (i : Fin 54) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_5 (i : Fin 54) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_5 (i : Fin 54) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_6 (i : Fin 54) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_6 (i : Fin 54) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_7 (i : Fin 54) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_7 (i : Fin 54) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_8 (i : Fin 54) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_8 (i : Fin 54) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_9_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_9 (i : Fin 54) : Nat := fw_9_list.getD i.1 0
def fq_9_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_9 (i : Fin 54) : Bool := fq_9_list.getD i.1 false
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_10_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_10 (i : Fin 54) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_10 (i : Fin 54) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_11 (i : Fin 54) : Nat := fw_11_list.getD i.1 0
def fq_11_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_11 (i : Fin 54) : Bool := fq_11_list.getD i.1 false
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_12 (i : Fin 54) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_12 (i : Fin 54) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_13_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_13 (i : Fin 54) : Nat := fw_13_list.getD i.1 0
def fq_13_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_13 (i : Fin 54) : Bool := fq_13_list.getD i.1 false
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_14_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_14 (i : Fin 54) : Nat := fw_14_list.getD i.1 0
def fq_14_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_14 (i : Fin 54) : Bool := fq_14_list.getD i.1 false
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_15_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_15 (i : Fin 54) : Nat := fw_15_list.getD i.1 0
def fq_15_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_15 (i : Fin 54) : Bool := fq_15_list.getD i.1 false
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_16_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_16 (i : Fin 54) : Nat := fw_16_list.getD i.1 0
def fq_16_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_16 (i : Fin 54) : Bool := fq_16_list.getD i.1 false
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_17_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_17 (i : Fin 54) : Nat := fw_17_list.getD i.1 0
def fq_17_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_17 (i : Fin 54) : Bool := fq_17_list.getD i.1 false
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 0 fq_17 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_18_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_18 (i : Fin 54) : Nat := fw_18_list.getD i.1 0
def fq_18_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_18 (i : Fin 54) : Bool := fq_18_list.getD i.1 false
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 0 fq_18 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_19_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_19 (i : Fin 54) : Nat := fw_19_list.getD i.1 0
def fq_19_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_19 (i : Fin 54) : Bool := fq_19_list.getD i.1 false
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 0 fq_19 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_20_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_20 (i : Fin 54) : Nat := fw_20_list.getD i.1 0
def fq_20_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_20 (i : Fin 54) : Bool := fq_20_list.getD i.1 false
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 0 fq_20 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_21_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_21 (i : Fin 54) : Nat := fw_21_list.getD i.1 0
def fq_21_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_21 (i : Fin 54) : Bool := fq_21_list.getD i.1 false
theorem j_21_force_checked : ObeliskDictionary.evalForce fw_21 0 fq_21 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_22_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_22 (i : Fin 54) : Nat := fw_22_list.getD i.1 0
def fq_22_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_22 (i : Fin 54) : Bool := fq_22_list.getD i.1 false
theorem j_22_force_checked : ObeliskDictionary.evalForce fw_22 0 fq_22 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_23_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_23 (i : Fin 54) : Nat := fw_23_list.getD i.1 0
def fq_23_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_23 (i : Fin 54) : Bool := fq_23_list.getD i.1 false
theorem j_23_force_checked : ObeliskDictionary.evalForce fw_23 0 fq_23 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_24_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_24 (i : Fin 54) : Nat := fw_24_list.getD i.1 0
def fq_24_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_24 (i : Fin 54) : Bool := fq_24_list.getD i.1 false
theorem j_24_force_checked : ObeliskDictionary.evalForce fw_24 0 fq_24 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_25_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_25 (i : Fin 54) : Nat := fw_25_list.getD i.1 0
def fq_25_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_25 (i : Fin 54) : Bool := fq_25_list.getD i.1 false
theorem j_25_force_checked : ObeliskDictionary.evalForce fw_25 0 fq_25 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_26_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_26 (i : Fin 54) : Nat := fw_26_list.getD i.1 0
def fq_26_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_26 (i : Fin 54) : Bool := fq_26_list.getD i.1 false
theorem j_26_force_checked : ObeliskDictionary.evalForce fw_26 0 fq_26 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_27_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_27 (i : Fin 54) : Nat := fw_27_list.getD i.1 0
def fq_27_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_27 (i : Fin 54) : Bool := fq_27_list.getD i.1 false
theorem j_27_force_checked : ObeliskDictionary.evalForce fw_27 0 fq_27 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_28_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_28 (i : Fin 54) : Nat := fw_28_list.getD i.1 0
def fq_28_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_28 (i : Fin 54) : Bool := fq_28_list.getD i.1 false
theorem j_28_force_checked : ObeliskDictionary.evalForce fw_28 0 fq_28 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_29_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_29 (i : Fin 54) : Nat := fw_29_list.getD i.1 0
def fq_29_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_29 (i : Fin 54) : Bool := fq_29_list.getD i.1 false
theorem j_29_force_checked : ObeliskDictionary.evalForce fw_29 0 fq_29 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
end Cert_Waiting
