import ForceDictionary
set_option autoImplicit false
namespace Cert_Makers
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_z : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z) = [true, true, false, false] := by decide

def alg_nx : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_nx_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_nx) = [false, true, false, true] := by decide

def alg_ny : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_ny_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ny) = [true, false, false, true] := by decide

def alg_nz : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_z (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_nz_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_nz) = [true, true, false, true] := by decide

def case_lefts : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), alg_nx, alg_nx, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_ny, alg_ny, alg_z, alg_z, alg_nz, alg_nz, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_ny, alg_ny, alg_z, alg_z, alg_nz, alg_nz, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), alg_nx, alg_nx]

def case_rights : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_ny, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_ny, alg_z, alg_nz, alg_z, alg_nz, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), alg_nx, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), alg_nx, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), alg_nx, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), alg_nx, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_ny, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_ny, alg_z, alg_nz, alg_z, alg_nz]

def read_a : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_lefts)

def read_b : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_lefts)

def read_e : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_lefts)

def read_c : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_rights)

def read_d : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_rights)

def read_f : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_rights)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_a read_a)

def read_active : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_a read_d) (ObeliskDictionary.changeNatLists read_b read_c))

def read_u : List Nat := (ObeliskDictionary.otherNatLists read_a read_c)

def read_v : List Nat := (ObeliskDictionary.otherNatLists read_b read_d)

def read_ef : List Nat := (ObeliskDictionary.otherNatLists read_e read_f)

def read_tBias : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_b read_c) (ObeliskDictionary.changeNatLists read_b read_d))

def read_qBias : List Nat := (ObeliskDictionary.otherNatLists read_tBias (ObeliskDictionary.changeNatLists read_a read_c))

def read_qOut : List Nat := (ObeliskDictionary.otherNatLists read_ef read_qBias)

def read_tOut : List Nat := (ObeliskDictionary.otherNatLists read_ef read_tBias)

def read_tReverse : List Nat := (ObeliskDictionary.otherNatLists read_ef (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_d read_a) (ObeliskDictionary.changeNatLists read_d read_b)))

def read_qReverse : List Nat := (ObeliskDictionary.otherNatLists read_tReverse (ObeliskDictionary.changeNatLists read_c read_a))

def read_backA : List Nat := (ObeliskDictionary.otherNatLists read_c read_u)

def read_backB : List Nat := (ObeliskDictionary.otherNatLists read_d read_v)

def read_tSecond : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_d read_u) (ObeliskDictionary.changeNatLists read_d read_v))

def read_qSecond : List Nat := (ObeliskDictionary.otherNatLists read_tSecond (ObeliskDictionary.changeNatLists read_c read_u))

def read_qBack : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_f read_qOut) read_qSecond)

def read_tBack : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_f read_tOut) read_tSecond)

def read_qError : List Nat := (ObeliskDictionary.otherNatLists read_qBack read_e)

def read_tError : List Nat := (ObeliskDictionary.otherNatLists read_tBack read_e)

def fw_0_list : List Nat := read_zero
def fw_0 (i : Fin 24) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_active
def fq_0 (i : Fin 24) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def pr_1_list : List Nat := (ObeliskDictionary.packJointReadings [read_a, read_b, read_e, read_c, read_d, read_f] 24)
def pr_1 (i : Fin 24) : Nat := pr_1_list.getD i.1 0
def pid_1 (i : Fin 24) : Nat := i.1
theorem j_1_perp_checked : ObeliskUnified.Covers pr_1 pid_1 := (fibre_iff pr_1 pid_1).mp (checkFibre_sound rfl)

def fw_2_list : List Nat := read_zero
def fw_2 (i : Fin 24) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_qOut read_qReverse)
def fq_2 (i : Fin 24) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_3_list : List Nat := read_zero
def fw_3 (i : Fin 24) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_tOut read_tReverse)
def fq_3 (i : Fin 24) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def r_4_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_v, read_qOut, read_c, read_d, read_f] 24)
def r_4 (i : Fin 24) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := (ObeliskDictionary.packJointReadings [read_a, read_b, read_e] 24)
def q_4 (i : Fin 24) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_proved : ObeliskUnified.Covers r_4 q_4 := (fibre_iff r_4 q_4).mp (checkFibre_sound rfl)

def r_5_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_v, read_qOut, read_a, read_b, read_e] 24)
def r_5 (i : Fin 24) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := (ObeliskDictionary.packJointReadings [read_c, read_d, read_f] 24)
def q_5 (i : Fin 24) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_proved : ObeliskUnified.Covers r_5 q_5 := (fibre_iff r_5 q_5).mp (checkFibre_sound rfl)

def r_6_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_v, read_tOut, read_c, read_d, read_f] 24)
def r_6 (i : Fin 24) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := (ObeliskDictionary.packJointReadings [read_a, read_b, read_e] 24)
def q_6 (i : Fin 24) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_proved : ObeliskUnified.Covers r_6 q_6 := (fibre_iff r_6 q_6).mp (checkFibre_sound rfl)

def r_7_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_v, read_tOut, read_a, read_b, read_e] 24)
def r_7 (i : Fin 24) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := (ObeliskDictionary.packJointReadings [read_c, read_d, read_f] 24)
def q_7 (i : Fin 24) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_proved : ObeliskUnified.Covers r_7 q_7 := (fibre_iff r_7 q_7).mp (checkFibre_sound rfl)

def r_8_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_v, read_qOut] 24)
def r_8 (i : Fin 24) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := (ObeliskDictionary.packJointReadings [read_a, read_b, read_e] 24)
def q_8 (i : Fin 24) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_refuted : ¬ ObeliskUnified.Covers r_8 q_8 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 24)) (y := (⟨3, by decide⟩ : Fin 24)) rfl (by decide) ((fibre_iff r_8 q_8).mpr h)

def r_9_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_v, read_tOut] 24)
def r_9 (i : Fin 24) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := (ObeliskDictionary.packJointReadings [read_a, read_b, read_e] 24)
def q_9 (i : Fin 24) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_refuted : ¬ ObeliskUnified.Covers r_9 q_9 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 24)) (y := (⟨3, by decide⟩ : Fin 24)) rfl (by decide) ((fibre_iff r_9 q_9).mpr h)

def r_10_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_v, read_qOut] 24)
def r_10 (i : Fin 24) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := read_qBias
def q_10 (i : Fin 24) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_refuted : ¬ ObeliskUnified.Covers r_10 q_10 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 24)) (y := (⟨13, by decide⟩ : Fin 24)) rfl (by decide) ((fibre_iff r_10 q_10).mpr h)

def r_11_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_v, read_tOut] 24)
def r_11 (i : Fin 24) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := read_qBias
def q_11 (i : Fin 24) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_refuted : ¬ ObeliskUnified.Covers r_11 q_11 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 24)) (y := (⟨13, by decide⟩ : Fin 24)) rfl (by decide) ((fibre_iff r_11 q_11).mpr h)

def fw_12_list : List Nat := read_zero
def fw_12 (i : Fin 24) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_backA read_a)
def fq_12 (i : Fin 24) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_13_list : List Nat := read_zero
def fw_13 (i : Fin 24) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_backB read_b)
def fq_13 (i : Fin 24) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_14_list : List Nat := read_zero
def fw_14 (i : Fin 24) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := read_qError
def fq_14 (i : Fin 24) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_15_list : List Nat := read_zero
def fw_15 (i : Fin 24) : Nat := fw_15_list.getD i.1 0
def fq_15_nat_list : List Nat := read_tError
def fq_15 (i : Fin 24) : Bool := (fq_15_nat_list.getD i.1 0) != 0
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.free 0 4) := by decide

def fw_16_list : List Nat := read_c
def fw_16 (i : Fin 24) : Nat := fw_16_list.getD i.1 0
def fq_16_nat_list : List Nat := read_tError
def fq_16 (i : Fin 24) : Bool := (fq_16_nat_list.getD i.1 0) != 0
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_17_list : List Nat := read_c
def fw_17 (i : Fin 24) : Nat := fw_17_list.getD i.1 0
def fq_17_nat_list : List Nat := read_tError
def fq_17 (i : Fin 24) : Bool := (fq_17_nat_list.getD i.1 0) != 0
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 1 fq_17 = (ObeliskDictionary.ForceVal.forcedTrue 4) := by decide

def fw_18_list : List Nat := read_zero
def fw_18 (i : Fin 24) : Nat := fw_18_list.getD i.1 0
def fq_18_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_tBack read_c) read_e)
def fq_18 (i : Fin 24) : Bool := (fq_18_nat_list.getD i.1 0) != 0
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 0 fq_18 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms modelD_valid
#print axioms alg_z_verified
#print axioms alg_nx_verified
#print axioms alg_ny_verified
#print axioms alg_nz_verified
#print axioms j_0_force_checked
#print axioms j_1_perp_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_covers_proved
#print axioms j_5_covers_proved
#print axioms j_6_covers_proved
#print axioms j_7_covers_proved
#print axioms j_8_covers_refuted
#print axioms j_9_covers_refuted
#print axioms j_10_covers_refuted
#print axioms j_11_covers_refuted
#print axioms j_12_force_checked
#print axioms j_13_force_checked
#print axioms j_14_force_checked
#print axioms j_15_force_checked
#print axioms j_16_force_checked
#print axioms j_17_force_checked
#print axioms j_18_force_checked
end Cert_Makers
