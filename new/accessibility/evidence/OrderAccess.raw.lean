import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_OrderAccess
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, true, true, false, false], [true, false, false, true, false, true], [true, false, false, true, false, false], [true, true, true, false, true, false], [false, false, false, true, false, false], [false, true, false, false, false, false]]
def modelD (i j : Fin 6) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_cg : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)))
theorem alg_cg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_cg) = [false, true, true, true, true, true] := by decide

def alg_dg : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)))
theorem alg_dg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dg) = [false, true, true, true, true, false] := by decide

def alg_l : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_cg (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))
theorem alg_l_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_l) = [true, true, true, false, true, true] := by decide

def alg_h : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_dg (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)))
theorem alg_h_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_h) = [true, true, true, false, true, true] := by decide

def alg_xd : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))
theorem alg_xd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xd) = [true, true, true, false, false, false] := by decide

def alg_xc : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)))
theorem alg_xc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xc) = [true, true, true, false, false, true] := by decide

def alg_xdc : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_xd (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)))
theorem alg_xdc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xdc) = [false, true, true, true, false, true] := by decide

def alg_xcd : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_xc (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))
theorem alg_xcd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xcd) = [false, true, true, true, false, true] := by decide

def alg_left : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_xdc (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)))
theorem alg_left_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_left) = [true, false, false, true, true, true] := by decide

def alg_right : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_xcd (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)))
theorem alg_right_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_right) = [true, false, false, true, true, true] := by decide

def case_top : List (Fin 6 → Bool) := [alg_l, alg_h]

def case_joined : List (Fin 6 → Bool) := [alg_cg, alg_dg]

def case_fore : List (Fin 6 → Bool) := [(ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6))]

def case_later : List (Fin 6 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))]

def case_firstOut : List (Fin 6 → Bool) := [alg_xd, alg_xc]

def case_nextOut : List (Fin 6 → Bool) := [alg_xdc, alg_xcd]

def case_ans : List (Fin 6 → Bool) := [alg_left, alg_right]

def case_check : List (Fin 6 → Bool) := [alg_left, alg_right, (ObeliskDictionary.turnProfile modelD alg_l (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6))), (ObeliskDictionary.turnProfile modelD alg_h (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)))]

def read_full : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) case_top), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) case_top), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) case_top), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) case_top), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_top), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) case_top)] 2)

def read_mid : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) case_firstOut), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) case_firstOut), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) case_firstOut), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) case_firstOut), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_firstOut), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) case_firstOut)] 2)

def read_end : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) case_ans), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) case_ans), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) case_ans), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) case_ans), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_ans), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) case_ans)] 2)

def read_initial : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) case_top)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_initial read_initial)

def read_firstC : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) case_fore)

def read_same : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) case_check), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) case_check), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) case_check), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) case_check), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_check), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) case_check)] 4)

def read_rBit : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_check)

def r_0_list : List Nat := read_zero
def r_0 (i : Fin 2) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := read_full
def q_0 (i : Fin 2) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_proved : ObeliskUnified.Covers r_0 q_0 := (fibre_iff r_0 q_0).mp (checkFibre_sound rfl)

def fw_1_list : List Nat := read_zero
def fw_1 (i : Fin 2) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := read_initial
def fq_1 (i : Fin 2) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_2_list : List Nat := read_initial
def fw_2 (i : Fin 2) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) case_joined)
def fq_2 (i : Fin 2) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := read_initial
def fw_3 (i : Fin 2) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) case_fore)
def fq_3 (i : Fin 2) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_4_list : List Nat := read_initial
def fw_4 (i : Fin 2) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) case_firstOut)
def fq_4 (i : Fin 2) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_5_list : List Nat := read_initial
def fw_5 (i : Fin 2) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) case_firstOut)
def fq_5 (i : Fin 2) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_6_list : List Nat := read_initial
def fw_6 (i : Fin 2) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) case_firstOut)
def fq_6 (i : Fin 2) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 1 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := read_initial
def fw_7 (i : Fin 2) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) case_nextOut)
def fq_7 (i : Fin 2) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def r_8_list : List Nat := read_zero
def r_8 (i : Fin 2) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := read_end
def q_8 (i : Fin 2) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_proved : ObeliskUnified.Covers r_8 q_8 := (fibre_iff r_8 q_8).mp (checkFibre_sound rfl)

def fw_9_list : List Nat := read_initial
def fw_9 (i : Fin 2) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_ans)
def fq_9 (i : Fin 2) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 1 fq_9 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_10_list : List Nat := read_initial
def fw_10 (i : Fin 2) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := read_firstC
def fq_10 (i : Fin 2) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 1 fq_10 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def r_11_list : List Nat := (ObeliskDictionary.packJointReadings [read_full, read_end] 2)
def r_11 (i : Fin 2) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := read_firstC
def q_11 (i : Fin 2) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_refuted : ¬ ObeliskUnified.Covers r_11 q_11 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_11 q_11).mpr h)

def r_12_list : List Nat := read_mid
def r_12 (i : Fin 2) : Nat := r_12_list.getD i.1 0
def q_12_list : List Nat := read_firstC
def q_12 (i : Fin 2) : Nat := q_12_list.getD i.1 0
theorem j_12_covers_proved : ObeliskUnified.Covers r_12 q_12 := (fibre_iff r_12 q_12).mp (checkFibre_sound rfl)

def fw_13_list : List Nat := read_zero
def fw_13 (i : Fin 2) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_firstC (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) case_firstOut))
def fq_13 (i : Fin 2) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_14_list : List Nat := (ObeliskDictionary.otherNatLists read_rBit read_rBit)
def r_14 (i : Fin 4) : Nat := r_14_list.getD i.1 0
def q_14_list : List Nat := read_same
def q_14 (i : Fin 4) : Nat := q_14_list.getD i.1 0
theorem j_14_covers_proved : ObeliskUnified.Covers r_14 q_14 := (fibre_iff r_14 q_14).mp (checkFibre_sound rfl)

#print axioms modelD_valid
#print axioms alg_cg_verified
#print axioms alg_dg_verified
#print axioms alg_l_verified
#print axioms alg_h_verified
#print axioms alg_xd_verified
#print axioms alg_xc_verified
#print axioms alg_xdc_verified
#print axioms alg_xcd_verified
#print axioms alg_left_verified
#print axioms alg_right_verified
#print axioms j_0_covers_proved
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_covers_proved
#print axioms j_9_force_checked
#print axioms j_10_force_checked
#print axioms j_11_covers_refuted
#print axioms j_12_covers_proved
#print axioms j_13_force_checked
#print axioms j_14_covers_proved
end Cert_OrderAccess
