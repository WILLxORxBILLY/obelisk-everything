import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Fibres
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_o : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_o_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_o) = [false, false] := by decide

def alg_p : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true] := by decide

def case_second : List (Fin 2 → Bool) := [alg_o, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p]

def case_summed : List (Fin 2 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_o), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_p)]

def case_made : List (Fin 2 → Bool) := [(ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_o), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_p)]

def case_positive : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p]

def case_back : List (Fin 2 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_p)]

def read_d : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_second)

def read_atA : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_summed)

def read_s : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_second)

def read_atY : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_s read_atA) (ObeliskDictionary.changeNatLists read_d (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_summed)))

def read_none : List Nat := (ObeliskDictionary.otherNatLists read_d read_d)

def read_signal : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_back)

def read_silent : List Nat := (ObeliskDictionary.otherNatLists read_signal read_signal)

def fw_0_list : List Nat := read_none
def fw_0 (i : Fin 4) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_d
def fq_0 (i : Fin 4) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.free 0 2) := by decide

def fw_1_list : List Nat := read_d
def fw_1 (i : Fin 4) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := read_atA
def fq_1 (i : Fin 4) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := read_d
def fw_2 (i : Fin 4) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := read_atY
def fq_2 (i : Fin 4) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := read_d
def fw_3 (i : Fin 4) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := read_atA
def fq_3 (i : Fin 4) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def fw_4_list : List Nat := read_d
def fw_4 (i : Fin 4) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := read_atY
def fq_4 (i : Fin 4) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def r_5_list : List Nat := read_d
def r_5 (i : Fin 4) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := (ObeliskDictionary.packJointReadings [read_atA, read_atY] 4)
def q_5 (i : Fin 4) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_proved : ObeliskUnified.Covers r_5 q_5 := (fibre_iff r_5 q_5).mp (checkFibre_sound rfl)

def r_6_list : List Nat := read_atA
def r_6 (i : Fin 4) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := read_d
def q_6 (i : Fin 4) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_proved : ObeliskUnified.Covers r_6 q_6 := (fibre_iff r_6 q_6).mp (checkFibre_sound rfl)

def r_7_list : List Nat := read_atY
def r_7 (i : Fin 4) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := read_d
def q_7 (i : Fin 4) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_proved : ObeliskUnified.Covers r_7 q_7 := (fibre_iff r_7 q_7).mp (checkFibre_sound rfl)

def r_8_list : List Nat := read_none
def r_8 (i : Fin 4) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := (ObeliskDictionary.packJointReadings [read_atA, read_atY] 4)
def q_8 (i : Fin 4) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_refuted : ¬ ObeliskUnified.Covers r_8 q_8 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨2, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_8 q_8).mpr h)

def fw_9_list : List Nat := read_none
def fw_9 (i : Fin 4) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_atA read_atY)
def fq_9 (i : Fin 4) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_10_list : List Nat := read_none
def fw_10 (i : Fin 4) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_atA (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_made))
def fq_10 (i : Fin 4) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := read_none
def fw_11 (i : Fin 4) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_d (ObeliskDictionary.changeNatLists read_atA read_atY))
def fq_11 (i : Fin 4) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := read_silent
def fw_12 (i : Fin 2) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := read_signal
def fq_12 (i : Fin 2) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_13_list : List Nat := read_silent
def fw_13 (i : Fin 2) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_positive)
def fq_13 (i : Fin 2) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

#print axioms modelD_valid
#print axioms alg_o_verified
#print axioms alg_p_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_covers_proved
#print axioms j_6_covers_proved
#print axioms j_7_covers_proved
#print axioms j_8_covers_refuted
#print axioms j_9_force_checked
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_force_checked
#print axioms j_13_force_checked
end Cert_Fibres
