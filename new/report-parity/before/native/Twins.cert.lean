import ForceDictionary
set_option autoImplicit false
namespace Cert_Twins
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false], [true, false, true], [false, true, false]]
def modelD (i j : Fin 3) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_I : Fin 3 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 3)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 3)))
theorem alg_I_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_I) = [false, false, false] := by decide

def alg_R : Fin 3 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 3)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 3)))
theorem alg_R_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R) = [false, false, false] := by decide

def alg_blocked : Fin 3 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 3)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 3)))
theorem alg_blocked_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_blocked) = [false, false, false] := by decide

def alg_AB : Fin 3 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 3)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 3)))
theorem alg_AB_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_AB) = [true, true, true] := by decide

def alg_BC : Fin 3 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 3)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 3)))
theorem alg_BC_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_BC) = [true, true, true] := by decide

def alg_ABC : Fin 3 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 3)) alg_BC)
theorem alg_ABC_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ABC) = [true, false, true] := by decide

def alg_BA : Fin 3 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 3)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 3)))
theorem alg_BA_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_BA) = [true, true, true] := by decide

def case_cube : List (Fin 3 → Bool) := [alg_I, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 3)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 3)), alg_AB, (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 3)), alg_R, alg_BC, alg_ABC]

def case_bank : List (Fin 3 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 3)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 3)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 3)), alg_ABC, alg_AB, alg_BC]

def case_cTags : List (Fin 3 → Bool) := [alg_I, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 3)), alg_I, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 3)), alg_I, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 3))]

def case_madeTags : List (Fin 3 → Bool) := [alg_I, alg_I, alg_I, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 3)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 3)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 3))]

def case_orders : List (Fin 3 → Bool) := [alg_AB, alg_BA]

def read_silent : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_R case_cube)

def read_a : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 3)) case_bank)

def read_b : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 3)) case_bank)

def read_c : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 3)) case_bank)

def read_zero : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_I case_bank)

def read_cParity : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 3)) case_cTags)

def read_made : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 3)) case_madeTags)

def fw_0_list : List Nat := [1, 1, 0, 1]
def fw_0 (i : Fin 4) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [true, true, false, true]
def fq_0 (i : Fin 4) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := [1, 1, 0, 1]
def fw_1 (i : Fin 4) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [true, true, false, true]
def fq_1 (i : Fin 4) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 2) := by decide

def fw_2_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0]
def fw_2 (i : Fin 8) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := read_silent
def fq_2 (i : Fin 8) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := read_zero
def fw_3 (i : Fin 6) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_a read_c)
def fq_3 (i : Fin 6) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := read_zero
def fw_4 (i : Fin 6) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_AB case_bank) (ObeliskDictionary.otherNatLists read_a read_b))
def fq_4 (i : Fin 6) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := read_zero
def fw_5 (i : Fin 6) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_BC case_bank) (ObeliskDictionary.otherNatLists read_b read_c))
def fq_5 (i : Fin 6) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := read_zero
def fw_6 (i : Fin 6) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_ABC case_bank) read_b)
def fq_6 (i : Fin 6) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def pr_7_list : List Nat := (ObeliskDictionary.packJointReadings [read_a, read_b, read_c] 6)
def pr_7 (i : Fin 6) : Nat := pr_7_list.getD i.1 0
def pid_7 (i : Fin 6) : Nat := i.1
theorem j_7_perp_checked : ¬ ObeliskUnified.Covers pr_7 pid_7 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 6)) (y := (⟨1, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff pr_7 pid_7).mpr h)

def pr_8_list : List Nat := (ObeliskDictionary.packJointReadings [read_a, read_b, read_c, read_cParity] 6)
def pr_8 (i : Fin 6) : Nat := pr_8_list.getD i.1 0
def pid_8 (i : Fin 6) : Nat := i.1
theorem j_8_perp_checked : ObeliskUnified.Covers pr_8 pid_8 := (fibre_iff pr_8 pid_8).mp (checkFibre_sound rfl)

def r_9_list : List Nat := (ObeliskDictionary.packJointReadings [read_a, read_b, read_c] 6)
def r_9 (i : Fin 6) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := read_cParity
def q_9 (i : Fin 6) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_refuted : ¬ ObeliskUnified.Covers r_9 q_9 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 6)) (y := (⟨1, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_9 q_9).mpr h)

def r_10_list : List Nat := (ObeliskDictionary.packJointReadings [read_a, read_b, read_c] 6)
def r_10 (i : Fin 6) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := read_made
def q_10 (i : Fin 6) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_refuted : ¬ ObeliskUnified.Covers r_10 q_10 := fun h =>
  collision_refutes (x := (⟨2, by decide⟩ : Fin 6)) (y := (⟨3, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_10 q_10).mpr h)

def r_11_list : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 3)) case_orders), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 3)) case_orders), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 3)) case_orders)] 2)
def r_11 (i : Fin 2) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := [0, 1]
def q_11 (i : Fin 2) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_refuted : ¬ ObeliskUnified.Covers r_11 q_11 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_11 q_11).mpr h)

#print axioms modelD_valid
#print axioms alg_I_verified
#print axioms alg_R_verified
#print axioms alg_blocked_verified
#print axioms alg_AB_verified
#print axioms alg_BC_verified
#print axioms alg_ABC_verified
#print axioms alg_BA_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_perp_checked
#print axioms j_8_perp_checked
#print axioms j_9_covers_refuted
#print axioms j_10_covers_refuted
#print axioms j_11_covers_refuted
end Cert_Twins
