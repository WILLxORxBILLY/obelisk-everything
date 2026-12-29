import ForceDictionary
set_option autoImplicit false
namespace Cert_Star
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, false, false, true, false, false, false], [false, false, false, true, true, false, true], [false, false, false, true, false, true, true], [true, true, true, false, false, false, false], [false, true, false, false, false, false, false], [false, false, true, false, false, false, false], [false, true, true, false, false, false, false]]
def modelD (i j : Fin 7) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_P : Fin 7 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 7)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 7)))
theorem alg_P_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_P) = [false, false, false, false, true, false, true] := by decide

def alg_Q : Fin 7 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 7)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 7)))
theorem alg_Q_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_Q) = [false, false, false, false, false, true, true] := by decide

def alg_R : Fin 7 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 7)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 7)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 7))))
theorem alg_R_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R) = [false, false, false, false, false, false, false] := by decide

def case_probes : List (Fin 7 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 7)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 7)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 7)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 7)), (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 7)), (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 7)), (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 7))]

def read_p : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_P case_probes)

def read_q : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_Q case_probes)

def read_f : List Nat := (ObeliskDictionary.changeNatLists read_p read_q)

def read_even : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_R case_probes)

def fw_0_list : List Nat := [0, 0, 0, 0, 0, 0, 0]
def fw_0 (i : Fin 7) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_even
def fq_0 (i : Fin 7) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := [0, 0, 0, 0, 1, 0, 1]
def fw_1 (i : Fin 7) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := read_p
def fq_1 (i : Fin 7) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 4) := by decide

def fw_2_list : List Nat := [0, 0, 0, 0, 1, 0, 1]
def fw_2 (i : Fin 7) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := read_p
def fq_2 (i : Fin 7) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := [0, 0, 0, 0, 0, 1, 1]
def fw_3 (i : Fin 7) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := read_q
def fq_3 (i : Fin 7) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 5) := by decide

def fw_4_list : List Nat := [0, 0, 0, 0, 0, 1, 1]
def fw_4 (i : Fin 7) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := read_q
def fq_4 (i : Fin 7) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := [0, 0, 0, 0, 0, 0, 1]
def fw_5 (i : Fin 7) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := read_f
def fq_5 (i : Fin 7) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.forcedTrue 6) := by decide

def fw_6_list : List Nat := [0, 0, 0, 0, 0, 0, 1]
def fw_6 (i : Fin 7) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := read_f
def fq_6 (i : Fin 7) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_7_list : List Nat := (ObeliskDictionary.packJointReadings [read_p, read_q] 7)
def r_7 (i : Fin 7) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := read_f
def q_7 (i : Fin 7) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_proved : ObeliskUnified.Covers r_7 q_7 := (fibre_iff r_7 q_7).mp (checkFibre_sound rfl)

def r_8_list : List Nat := read_p
def r_8 (i : Fin 7) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := read_f
def q_8 (i : Fin 7) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_refuted : ¬ ObeliskUnified.Covers r_8 q_8 := fun h =>
  collision_refutes (x := (⟨4, by decide⟩ : Fin 7)) (y := (⟨6, by decide⟩ : Fin 7)) rfl (by decide) ((fibre_iff r_8 q_8).mpr h)

def r_9_list : List Nat := read_q
def r_9 (i : Fin 7) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := read_f
def q_9 (i : Fin 7) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_refuted : ¬ ObeliskUnified.Covers r_9 q_9 := fun h =>
  collision_refutes (x := (⟨5, by decide⟩ : Fin 7)) (y := (⟨6, by decide⟩ : Fin 7)) rfl (by decide) ((fibre_iff r_9 q_9).mpr h)

def fw_10_list : List Nat := [1, 1, 1, 1, 0, 1, 1]
def fw_10 (i : Fin 7) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_f read_p)
def fq_10 (i : Fin 7) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 1 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := [1, 1, 1, 1, 1, 0, 1]
def fw_11 (i : Fin 7) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_f read_q)
def fq_11 (i : Fin 7) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 1 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := [1, 1, 1, 1, 1, 1, 0]
def fw_12 (i : Fin 7) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := read_f
def fq_12 (i : Fin 7) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 1 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms modelD_valid
#print axioms alg_P_verified
#print axioms alg_Q_verified
#print axioms alg_R_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_covers_proved
#print axioms j_8_covers_refuted
#print axioms j_9_covers_refuted
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_force_checked
end Cert_Star
