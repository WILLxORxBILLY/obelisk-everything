import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Tape
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, true, false, true, false, false, false], [true, false, false, true, false, true, false, false], [true, false, false, true, false, false, true, false], [false, true, true, false, false, false, false, true], [true, false, false, false, false, true, true, false], [false, true, false, false, true, false, false, true], [false, false, true, false, true, false, false, true], [false, false, false, true, false, true, true, false]]
def modelD (i j : Fin 8) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_p3 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))
theorem alg_p3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p3) = [true, true, true, true, true, true, false, false] := by decide

def alg_p5 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)))
theorem alg_p5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p5) = [true, true, true, true, true, false, true, false] := by decide

def alg_p17 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)))
theorem alg_p17_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p17) = [true, true, true, false, true, true, true, false] := by decide

def alg_p10 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))
theorem alg_p10_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p10) = [true, true, true, true, false, true, false, true] := by decide

def alg_p34 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))
theorem alg_p34_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p34) = [true, true, false, true, true, true, false, true] := by decide

def alg_p12 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)))
theorem alg_p12_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p12) = [true, true, true, true, false, false, true, true] := by decide

def alg_p68 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)))
theorem alg_p68_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p68) = [true, false, true, true, true, false, true, true] := by decide

def alg_p136 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))
theorem alg_p136_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p136) = [false, true, true, true, false, true, true, true] := by decide

def alg_p48 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)))
theorem alg_p48_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p48) = [true, true, false, false, true, true, true, true] := by decide

def alg_p80 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)))
theorem alg_p80_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p80) = [true, false, true, false, true, true, true, true] := by decide

def alg_p160 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))
theorem alg_p160_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p160) = [false, true, false, true, true, true, true, true] := by decide

def alg_p192 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))
theorem alg_p192_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p192) = [false, false, true, true, true, true, true, true] := by decide

def alg_p11 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) alg_p10)
theorem alg_p11_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p11) = [true, false, false, true, true, true, false, true] := by decide

def alg_p13 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) alg_p12)
theorem alg_p13_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p13) = [true, false, false, true, true, false, true, true] := by decide

def alg_p35 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) alg_p34)
theorem alg_p35_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p35) = [true, false, true, true, false, true, false, true] := by decide

def alg_p49 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) alg_p48)
theorem alg_p49_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p49) = [true, false, true, false, false, true, true, true] := by decide

def alg_p69 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) alg_p68)
theorem alg_p69_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p69) = [true, true, false, true, false, false, true, true] := by decide

def alg_p81 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) alg_p80)
theorem alg_p81_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p81) = [true, true, false, false, false, true, true, true] := by decide

def alg_p7 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) alg_p5)
theorem alg_p7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p7) = [false, true, true, false, true, true, true, false] := by decide

def alg_p14 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) alg_p12)
theorem alg_p14_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p14) = [false, true, true, false, false, true, true, true] := by decide

def alg_p19 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) alg_p17)
theorem alg_p19_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p19) = [false, true, true, true, true, false, true, false] := by decide

def alg_p50 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) alg_p48)
theorem alg_p50_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p50) = [false, true, false, true, true, false, true, true] := by decide

def alg_p138 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) alg_p136)
theorem alg_p138_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p138) = [true, true, true, false, false, false, true, true] := by decide

def alg_p162 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) alg_p160)
theorem alg_p162_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p162) = [true, true, false, false, true, false, true, true] := by decide

def alg_p71 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p3 alg_p68)
theorem alg_p71_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p71) = [false, true, false, false, false, true, true, true] := by decide

def alg_p83 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p3 alg_p80)
theorem alg_p83_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p83) = [false, true, false, true, false, false, true, true] := by decide

def alg_p139 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p3 alg_p136)
theorem alg_p139_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p139) = [true, false, false, false, true, false, true, true] := by decide

def alg_p163 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p3 alg_p160)
theorem alg_p163_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p163) = [true, false, true, false, false, false, true, true] := by decide

def alg_p21 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) alg_p17)
theorem alg_p21_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p21) = [false, true, true, true, true, true, false, false] := by decide

def alg_p84 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) alg_p80)
theorem alg_p84_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p84) = [false, false, true, true, true, true, false, true] := by decide

def alg_p140 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) alg_p136)
theorem alg_p140_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p140) = [true, true, true, false, false, true, false, true] := by decide

def alg_p196 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) alg_p192)
theorem alg_p196_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p196) = [true, false, true, false, true, true, false, true] := by decide

def alg_p39 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p5 alg_p34)
theorem alg_p39_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p39) = [false, false, true, false, false, true, true, true] := by decide

def alg_p53 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p5 alg_p48)
theorem alg_p53_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p53) = [false, false, true, true, false, true, false, true] := by decide

def alg_p141 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p5 alg_p136)
theorem alg_p141_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p141) = [true, false, false, false, true, true, false, true] := by decide

def alg_p197 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p5 alg_p192)
theorem alg_p197_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p197) = [true, true, false, false, false, true, false, true] := by decide

def alg_p42 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p34)
theorem alg_p42_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p42) = [true, false, true, true, true, true, false, false] := by decide

def alg_p76 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p68)
theorem alg_p76_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p76) = [true, true, false, true, true, false, true, false] := by decide

def alg_p168 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p160)
theorem alg_p168_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p168) = [false, false, true, true, true, true, true, false] := by decide

def alg_p200 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p192)
theorem alg_p200_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p200) = [false, true, false, true, true, true, true, false] := by decide

def alg_p27 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p10 alg_p17)
theorem alg_p27_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p27) = [false, false, false, true, true, false, true, true] := by decide

def alg_p58 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p10 alg_p48)
theorem alg_p58_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p58) = [false, false, true, true, true, false, true, false] := by decide

def alg_p78 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p10 alg_p68)
theorem alg_p78_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p78) = [false, true, false, false, true, true, true, false] := by decide

def alg_p202 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p10 alg_p192)
theorem alg_p202_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p202) = [true, true, false, false, true, false, true, false] := by decide

def alg_p29 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p12 alg_p17)
theorem alg_p29_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p29) = [false, false, false, true, true, true, false, true] := by decide

def alg_p46 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p12 alg_p34)
theorem alg_p46_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p46) = [false, false, true, false, true, true, true, false] := by decide

def alg_p92 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p12 alg_p80)
theorem alg_p92_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p92) = [false, true, false, true, true, true, false, false] := by decide

def alg_p172 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p12 alg_p160)
theorem alg_p172_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p172) = [true, false, true, false, true, true, false, false] := by decide

def alg_p176 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) alg_p160)
theorem alg_p176_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p176) = [true, true, false, true, true, false, false, true] := by decide

def alg_p208 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) alg_p192)
theorem alg_p208_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p208) = [true, false, true, true, true, false, false, true] := by decide

def alg_p177 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p17 alg_p160)
theorem alg_p177_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p177) = [true, false, true, true, false, false, false, true] := by decide

def alg_p209 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p17 alg_p192)
theorem alg_p209_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p209) = [true, true, false, true, false, false, false, true] := by decide

def alg_p112 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_p80)
theorem alg_p112_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p112) = [true, true, true, false, false, true, true, false] := by decide

def alg_p224 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_p192)
theorem alg_p224_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p224) = [false, true, true, true, false, true, true, false] := by decide

def alg_p114 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p34 alg_p80)
theorem alg_p114_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p114) = [false, true, true, true, false, false, true, false] := by decide

def alg_p226 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p34 alg_p192)
theorem alg_p226_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p226) = [true, true, true, false, false, false, true, false] := by decide

def alg_p116 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p48 alg_p68)
theorem alg_p116_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p116) = [false, true, true, true, false, true, false, false] := by decide

def alg_p184 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p48 alg_p136)
theorem alg_p184_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p184) = [true, false, true, true, true, false, false, false] := by decide

def alg_p228 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p68 alg_p160)
theorem alg_p228_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p228) = [true, true, true, false, false, true, false, false] := by decide

def alg_p216 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p80 alg_p136)
theorem alg_p216_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p216) = [true, true, false, true, true, false, false, false] := by decide

def alg_p43 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) alg_p42)
theorem alg_p43_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p43) = [true, true, false, true, false, true, false, false] := by decide

def alg_p77 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) alg_p76)
theorem alg_p77_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p77) = [true, false, true, true, false, false, true, false] := by decide

def alg_p113 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) alg_p112)
theorem alg_p113_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p113) = [true, false, false, false, true, true, true, false] := by decide

def alg_p173 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) alg_p172)
theorem alg_p173_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p173) = [true, true, false, false, false, true, false, false] := by decide

def alg_p185 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) alg_p184)
theorem alg_p185_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p185) = [true, true, false, true, false, false, false, false] := by decide

def alg_p203 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) alg_p202)
theorem alg_p203_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p203) = [true, false, true, false, false, false, true, false] := by decide

def alg_p217 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) alg_p216)
theorem alg_p217_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p217) = [true, false, true, true, false, false, false, false] := by decide

def alg_p227 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) alg_p226)
theorem alg_p227_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p227) = [true, false, false, false, true, false, true, false] := by decide

def alg_p229 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) alg_p228)
theorem alg_p229_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p229) = [true, false, false, false, true, true, false, false] := by decide

def alg_p23 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) alg_p21)
theorem alg_p23_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p23) = [true, true, true, false, true, false, false, false] := by decide

def alg_p94 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) alg_p92)
theorem alg_p94_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p94) = [true, true, false, false, true, false, false, false] := by decide

def alg_p118 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) alg_p116)
theorem alg_p118_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p118) = [true, true, true, false, false, false, false, false] := by decide

def alg_p142 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) alg_p140)
theorem alg_p142_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p142) = [false, true, true, true, false, false, false, true] := by decide

def alg_p178 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) alg_p176)
theorem alg_p178_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p178) = [false, true, false, false, true, true, false, true] := by decide

def alg_p199 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) alg_p197)
theorem alg_p199_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p199) = [false, true, false, true, false, false, false, true] := by decide

def alg_p211 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) alg_p209)
theorem alg_p211_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p211) = [false, true, false, false, false, true, false, true] := by decide

def alg_p218 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) alg_p216)
theorem alg_p218_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p218) = [false, true, false, false, true, true, false, false] := by decide

def alg_p230 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) alg_p228)
theorem alg_p230_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p230) = [false, true, true, true, false, false, false, false] := by decide

def alg_p22 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p3 alg_p21)
theorem alg_p22_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p22) = [true, false, false, false, false, false, false, false] := by decide

def alg_p41 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p3 alg_p42)
theorem alg_p41_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p41) = [false, true, false, false, false, false, false, false] := by decide

def alg_p95 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p3 alg_p92)
theorem alg_p95_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p95) = [true, false, true, false, false, false, false, false] := by decide

def alg_p119 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p3 alg_p116)
theorem alg_p119_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p119) = [true, false, false, false, true, false, false, false] := by decide

def alg_p175 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p3 alg_p172)
theorem alg_p175_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p175) = [false, true, false, true, false, false, false, false] := by decide

def alg_p187 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p3 alg_p184)
theorem alg_p187_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p187) = [false, true, false, false, false, true, false, false] := by decide

def alg_p62 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) alg_p58)
theorem alg_p62_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p62) = [true, false, true, false, true, false, false, false] := by decide

def alg_p167 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) alg_p163)
theorem alg_p167_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p167) = [false, false, true, true, false, false, false, true] := by decide

def alg_p181 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) alg_p177)
theorem alg_p181_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p181) = [false, false, true, false, false, false, true, true] := by decide

def alg_p188 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) alg_p184)
theorem alg_p188_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p188) = [false, false, true, false, true, false, true, false] := by decide

def alg_p212 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) alg_p208)
theorem alg_p212_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p212) = [false, false, true, false, true, false, true, true] := by decide

def alg_p63 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p5 alg_p58)
theorem alg_p63_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p63) = [true, true, false, false, false, false, false, false] := by decide

def alg_p73 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p5 alg_p76)
theorem alg_p73_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p73) = [false, false, true, false, false, false, false, false] := by decide

def alg_p207 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p5 alg_p202)
theorem alg_p207_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p207) = [false, false, true, true, false, false, false, false] := by decide

def alg_p221 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p5 alg_p216)
theorem alg_p221_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p221) = [false, false, true, false, false, false, true, false] := by decide

def alg_p61 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p7 alg_p58)
theorem alg_p61_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p61) = [false, true, false, true, false, true, false, false] := by decide

def alg_p91 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p7 alg_p92)
theorem alg_p91_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p91) = [false, false, true, true, false, false, true, false] := by decide

def alg_p122 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p114)
theorem alg_p122_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p122) = [false, false, false, true, false, false, true, true] := by decide

def alg_p124 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p116)
theorem alg_p124_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p124) = [false, false, false, true, false, true, false, true] := by decide

def alg_p232 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p224)
theorem alg_p232_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p232) = [false, false, false, true, false, true, true, true] := by decide

def alg_p134 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p10 alg_p140)
theorem alg_p134_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p134) = [false, false, false, true, false, false, false, false] := by decide

def alg_p238 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p10 alg_p228)
theorem alg_p238_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p238) = [false, false, false, true, false, false, false, true] := by decide

def alg_p155 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) alg_p139)
theorem alg_p155_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p155) = [false, false, false, false, true, true, false, true] := by decide

def alg_p157 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 8)) alg_p141)
theorem alg_p157_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p157) = [false, false, false, false, true, false, true, true] := by decide

def alg_p97 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p17 alg_p112)
theorem alg_p97_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p97) = [false, false, false, false, true, false, false, false] := by decide

def alg_p243 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p17 alg_p226)
theorem alg_p243_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p243) = [false, false, false, false, true, true, false, false] := by decide

def alg_p245 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p17 alg_p228)
theorem alg_p245_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p245) = [false, false, false, false, true, false, true, false] := by decide

def alg_p103 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p19 alg_p116)
theorem alg_p103_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p103) = [false, false, false, false, true, true, true, false] := by decide

def alg_p110 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) alg_p78)
theorem alg_p110_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p110) = [false, false, false, false, false, true, true, true] := by decide

def alg_p146 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p34 alg_p176)
theorem alg_p146_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p146) = [false, false, false, false, false, true, false, false] := by decide

def alg_p250 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p34 alg_p216)
theorem alg_p250_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p250) = [false, false, false, false, false, true, false, true] := by decide

def alg_p252 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p68 alg_p184)
theorem alg_p252_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p252) = [false, false, false, false, false, false, true, true] := by decide

def alg_p148 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p68 alg_p208)
theorem alg_p148_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p148) = [false, false, false, false, false, false, true, false] := by decide

def alg_p104 : Fin 8 → Bool := (ObeliskDictionary.produceProfile modelD alg_p136 alg_p224)
theorem alg_p104_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p104) = [false, false, false, false, false, false, false, true] := by decide

def case_lb : List (Fin 8 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p3)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p3)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p3)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p3)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p3)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p3)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p3)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p3)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))))]

def case_lf : List (Fin 8 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p3)))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p3)))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p3)))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p3)))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p3)))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p3)))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p3)))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)))))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p3)))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8))))))))]

def case_rb : List (Fin 8 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p104)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p104)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p110)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p110)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p122)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p122)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p124)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p124)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p134)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p134)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p146)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p146)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p148)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p148))]

def case_rf : List (Fin 8 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p104)))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p104)))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p110)))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p110)))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p122)))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p122)))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p124)))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p124)))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 8)))))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p134)))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p134)))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p146)))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p146)))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p148)))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 8)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 8)) alg_p148))))))]

def read_a : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) case_lb) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) case_rb))

def read_b : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) case_lf) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 8)) case_rf))

def read_different : List Nat := (ObeliskDictionary.otherNatLists read_a read_b)

def read_joint : List Nat := (ObeliskDictionary.changeNatLists read_a read_b)

def r_0_list : List Nat := read_a
def r_0 (i : Fin 16) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1]
def q_0 (i : Fin 16) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨5, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_0 q_0).mpr h)

def r_1_list : List Nat := read_b
def r_1 (i : Fin 16) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1]
def q_1 (i : Fin 16) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨1, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

def r_2_list : List Nat := read_joint
def r_2 (i : Fin 16) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1]
def q_2 (i : Fin 16) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨1, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_2 q_2).mpr h)

def r_3_list : List Nat := read_different
def r_3 (i : Fin 16) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1]
def q_3 (i : Fin 16) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_proved : ObeliskUnified.Covers r_3 q_3 := (fibre_iff r_3 q_3).mp (checkFibre_sound rfl)

def r_4_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1]
def r_4 (i : Fin 16) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := read_different
def q_4 (i : Fin 16) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_proved : ObeliskUnified.Covers r_4 q_4 := (fibre_iff r_4 q_4).mp (checkFibre_sound rfl)

def fw_5_list : List Nat := read_a
def fw_5 (i : Fin 16) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def fq_5 (i : Fin 16) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.free 4 1) := by decide

def fw_6_list : List Nat := read_b
def fw_6 (i : Fin 16) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def fq_6 (i : Fin 16) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_7_list : List Nat := read_different
def fw_7 (i : Fin 16) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def fq_7 (i : Fin 16) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_8_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1]
def fw_8 (i : Fin 16) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := read_different
def fq_8 (i : Fin 16) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def dreads_cols_9 : List (List Nat) := [read_a, read_b]
def dreads_9 (x : Fin 16) (r : Fin 2) : Bool := ((dreads_cols_9.getD r.1 []).getD x.1 0) != 0
def dtgt_9_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def dtgt_9 (i : Fin 16) : Bool := dtgt_9_list.getD i.1 false
def dform_9 : ObeliskDictionary.Formula 2 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2)))))
theorem j_9_derive_proved : ∀ x : Fin 16, dform_9.eval (dreads_9 x) = dtgt_9 x := by decide

#print axioms modelD_valid
#print axioms alg_p3_verified
#print axioms alg_p5_verified
#print axioms alg_p17_verified
#print axioms alg_p10_verified
#print axioms alg_p34_verified
#print axioms alg_p12_verified
#print axioms alg_p68_verified
#print axioms alg_p136_verified
#print axioms alg_p48_verified
#print axioms alg_p80_verified
#print axioms alg_p160_verified
#print axioms alg_p192_verified
#print axioms alg_p11_verified
#print axioms alg_p13_verified
#print axioms alg_p35_verified
#print axioms alg_p49_verified
#print axioms alg_p69_verified
#print axioms alg_p81_verified
#print axioms alg_p7_verified
#print axioms alg_p14_verified
#print axioms alg_p19_verified
#print axioms alg_p50_verified
#print axioms alg_p138_verified
#print axioms alg_p162_verified
#print axioms alg_p71_verified
#print axioms alg_p83_verified
#print axioms alg_p139_verified
#print axioms alg_p163_verified
#print axioms alg_p21_verified
#print axioms alg_p84_verified
#print axioms alg_p140_verified
#print axioms alg_p196_verified
#print axioms alg_p39_verified
#print axioms alg_p53_verified
#print axioms alg_p141_verified
#print axioms alg_p197_verified
#print axioms alg_p42_verified
#print axioms alg_p76_verified
#print axioms alg_p168_verified
#print axioms alg_p200_verified
#print axioms alg_p27_verified
#print axioms alg_p58_verified
#print axioms alg_p78_verified
#print axioms alg_p202_verified
#print axioms alg_p29_verified
#print axioms alg_p46_verified
#print axioms alg_p92_verified
#print axioms alg_p172_verified
#print axioms alg_p176_verified
#print axioms alg_p208_verified
#print axioms alg_p177_verified
#print axioms alg_p209_verified
#print axioms alg_p112_verified
#print axioms alg_p224_verified
#print axioms alg_p114_verified
#print axioms alg_p226_verified
#print axioms alg_p116_verified
#print axioms alg_p184_verified
#print axioms alg_p228_verified
#print axioms alg_p216_verified
#print axioms alg_p43_verified
#print axioms alg_p77_verified
#print axioms alg_p113_verified
#print axioms alg_p173_verified
#print axioms alg_p185_verified
#print axioms alg_p203_verified
#print axioms alg_p217_verified
#print axioms alg_p227_verified
#print axioms alg_p229_verified
#print axioms alg_p23_verified
#print axioms alg_p94_verified
#print axioms alg_p118_verified
#print axioms alg_p142_verified
#print axioms alg_p178_verified
#print axioms alg_p199_verified
#print axioms alg_p211_verified
#print axioms alg_p218_verified
#print axioms alg_p230_verified
#print axioms alg_p22_verified
#print axioms alg_p41_verified
#print axioms alg_p95_verified
#print axioms alg_p119_verified
#print axioms alg_p175_verified
#print axioms alg_p187_verified
#print axioms alg_p62_verified
#print axioms alg_p167_verified
#print axioms alg_p181_verified
#print axioms alg_p188_verified
#print axioms alg_p212_verified
#print axioms alg_p63_verified
#print axioms alg_p73_verified
#print axioms alg_p207_verified
#print axioms alg_p221_verified
#print axioms alg_p61_verified
#print axioms alg_p91_verified
#print axioms alg_p122_verified
#print axioms alg_p124_verified
#print axioms alg_p232_verified
#print axioms alg_p134_verified
#print axioms alg_p238_verified
#print axioms alg_p155_verified
#print axioms alg_p157_verified
#print axioms alg_p97_verified
#print axioms alg_p243_verified
#print axioms alg_p245_verified
#print axioms alg_p103_verified
#print axioms alg_p110_verified
#print axioms alg_p146_verified
#print axioms alg_p250_verified
#print axioms alg_p252_verified
#print axioms alg_p148_verified
#print axioms alg_p104_verified
#print axioms j_0_covers_refuted
#print axioms j_1_covers_refuted
#print axioms j_2_covers_refuted
#print axioms j_3_covers_proved
#print axioms j_4_covers_proved
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_derive_proved
end Cert_Tape
