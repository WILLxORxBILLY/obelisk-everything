import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Root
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

def alg_w6 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_w0 alg_w5)
theorem alg_w6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w6) = [true, false, true, true, true, true, false, true, false, false] := by decide

def alg_w7 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w6 alg_w5)
theorem alg_w7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w7) = [false, true, false, false, false, false, false, true, false, false] := by decide

def alg_w8 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))
theorem alg_w8_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w8) = [true, false, false, false, false, false, true, false, false, false] := by decide

def alg_w9 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_w8 alg_w5)
theorem alg_w9_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w9) = [false, true, true, true, true, true, true, false, false, false] := by decide

def alg_w10 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w9 alg_w5)
theorem alg_w10_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w10) = [true, false, false, false, false, false, true, false, false, false] := by decide

def alg_w11 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_w7 (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))
theorem alg_w11_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w11) = [false, true, false, false, false, false, true, true, false, false] := by decide

def alg_w12 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_w10 (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))
theorem alg_w12_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w12) = [true, false, false, false, false, false, true, true, false, false] := by decide

def alg_w13 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w11 (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))
theorem alg_w13_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w13) = [false, true, false, false, false, false, false, true, false, false] := by decide

def alg_w14 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w12 (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))
theorem alg_w14_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w14) = [true, false, false, false, false, false, true, false, false, false] := by decide

def alg_w15 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_w10 alg_w12)
theorem alg_w15_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w15) = [false, false, false, false, false, false, false, true, false, false] := by decide

def alg_w16 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_w7 alg_w11)
theorem alg_w16_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w16) = [false, false, false, false, false, false, true, false, false, false] := by decide

def alg_w17 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w16 (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))
theorem alg_w17_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w17) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_w18 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w15 (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))
theorem alg_w18_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w18) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_w19 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))
theorem alg_w19_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w19) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_w20 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_w7 (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))
theorem alg_w20_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w20) = [false, false, false, false, false, false, false, true, false, false] := by decide

def alg_w21 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_w10 (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))
theorem alg_w21_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w21) = [false, false, false, false, false, false, true, false, false, false] := by decide

def alg_w22 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w21 (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))
theorem alg_w22_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w22) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_w23 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w20 (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))
theorem alg_w23_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w23) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_w24 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_w10 alg_w21)
theorem alg_w24_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w24) = [false, false, false, false, false, false, true, false, false, false] := by decide

def alg_w25 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_w7 alg_w20)
theorem alg_w25_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w25) = [false, false, false, false, false, false, false, true, false, false] := by decide

def alg_w26 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w24 (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))
theorem alg_w26_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w26) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_w27 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w25 (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))
theorem alg_w27_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w27) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_w28 : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) alg_w7)
theorem alg_w28_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w28) = [false, true, false, false, false, false, true, true, false, false] := by decide

def alg_w29 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w28 (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))
theorem alg_w29_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w29) = [false, true, false, false, false, false, false, true, false, false] := by decide

def alg_w30 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w28 alg_w28)
theorem alg_w30_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w30) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_w31 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_w7 alg_w16)
theorem alg_w31_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w31) = [false, true, false, false, false, false, true, true, false, false] := by decide

def alg_w32 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w31 (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))
theorem alg_w32_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w32) = [false, true, false, false, false, false, false, true, false, false] := by decide

def alg_w33 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_w7 alg_w31)
theorem alg_w33_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w33) = [false, false, false, false, false, false, true, false, false, false] := by decide

def alg_w34 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_w7 alg_w33)
theorem alg_w34_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w34) = [false, true, false, false, false, false, true, true, false, false] := by decide

def alg_w35 : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD alg_w7 alg_w34)
theorem alg_w35_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w35) = [false, false, false, false, false, false, true, false, false, false] := by decide

def alg_w36 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w35 (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))
theorem alg_w36_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w36) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_w37 : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_w33 (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)))
theorem alg_w37_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w37) = [false, false, false, false, false, false, false, false, false, false] := by decide

def case_tap0 : List (Fin 10 → Bool) := [alg_w13, alg_w19, alg_w19, alg_w22, alg_w29, alg_w13, alg_w32, alg_w17]

def case_tap1 : List (Fin 10 → Bool) := [alg_w14, alg_w14, alg_w14, alg_w23, alg_w14, alg_w14, alg_w14, alg_w14]

def case_restored : List (Fin 10 → Bool) := [alg_w17, alg_w18, alg_w19, alg_w19, alg_w18, alg_w19, alg_w19, alg_w18, alg_w17, alg_w26, alg_w27, alg_w19, alg_w30, alg_w18, alg_w19, alg_w19, alg_w18, alg_w17, alg_w36, alg_w18, alg_w19, alg_w37, alg_w18, alg_w19]

def read_gate0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) case_tap0)

def read_gate1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) case_tap1)

def read_accept : List Nat := (ObeliskDictionary.changeNatLists read_gate0 read_gate1)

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

def fw_0_list : List Nat := [1, 1, 1, 1, 0, 0, 0, 0]
def fw_0 (i : Fin 8) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, false, true, true, true, false]
def fq_0 (i : Fin 8) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_1_list : List Nat := read_accept
def r_1 (i : Fin 8) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [1, 0, 0, 0, 0, 0, 0, 0]
def q_1 (i : Fin 8) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨4, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

def fw_2_list : List Nat := read_accept
def fw_2 (i : Fin 8) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [true, false, false, false, false, false, false, false]
def fq_2 (i : Fin 8) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.free 4 0) := by decide

def fw_3_list : List Nat := [1, 0, 0, 0, 0, 0, 0, 0]
def fw_3 (i : Fin 8) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := read_accept
def fq_3 (i : Fin 8) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_4_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_4 (i : Fin 24) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := read_check0
def fq_4 (i : Fin 24) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_5 (i : Fin 24) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := read_check1
def fq_5 (i : Fin 24) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_6 (i : Fin 24) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := read_check2
def fq_6 (i : Fin 24) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_7 (i : Fin 24) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := read_check3
def fq_7 (i : Fin 24) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_8 (i : Fin 24) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := read_check4
def fq_8 (i : Fin 24) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_9_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_9 (i : Fin 24) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := read_check5
def fq_9 (i : Fin 24) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_10_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_10 (i : Fin 24) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := read_check6
def fq_10 (i : Fin 24) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_11 (i : Fin 24) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := read_check7
def fq_11 (i : Fin 24) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_12 (i : Fin 24) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := read_check8
def fq_12 (i : Fin 24) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_13_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_13 (i : Fin 24) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := read_check9
def fq_13 (i : Fin 24) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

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
#print axioms j_0_force_checked
#print axioms j_1_covers_refuted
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
end Cert_Root
