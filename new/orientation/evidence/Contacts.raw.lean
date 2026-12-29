import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Contacts
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_p : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true] := by decide

def alg_startA : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))))
theorem alg_startA_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_startA) = [true, false] := by decide

def alg_startB : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))))
theorem alg_startB_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_startB) = [true, true] := by decide

def case_actor : List (Fin 2 → Bool) := [alg_p, alg_p, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]

def case_target : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p, alg_p]

def case_output : List (Fin 2 → Bool) := [(ObeliskDictionary.produceProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.produceProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_p), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_p)]

def case_imageA : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))))]

def case_imageB : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))))]

def case_beforeA : List (Fin 2 → Bool) := [alg_startA, alg_startA, alg_startA, alg_startA]

def case_beforeB : List (Fin 2 → Bool) := [alg_startB, alg_startB, alg_startB, alg_startB]

def read_U : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_actor)

def read_V : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_actor)

def read_X : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_target)

def read_Y : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_target)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_U read_U)

def read_firstP : List Nat := (ObeliskDictionary.changeNatLists read_U read_V)

def read_secondP : List Nat := (ObeliskDictionary.changeNatLists read_X read_Y)

def read_leavesB : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_output)

def read_leavesA : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_output)

def read_flipped : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_beforeA) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_imageA))

def fw_0_list : List Nat := read_zero
def fw_0 (i : Fin 4) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_U read_Y) (ObeliskDictionary.changeNatLists read_V read_X))
def fq_0 (i : Fin 4) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := read_zero
def fw_1 (i : Fin 4) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_firstP read_secondP)
def fq_1 (i : Fin 4) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_2_list : List Nat := read_zero
def fw_2 (i : Fin 4) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_leavesB read_leavesA)
def fq_2 (i : Fin 4) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_3_list : List Nat := read_zero
def fw_3 (i : Fin 4) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_U read_X) read_leavesB)
def fq_3 (i : Fin 4) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := read_zero
def fw_4 (i : Fin 4) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_V read_Y) read_leavesA)
def fq_4 (i : Fin 4) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := read_zero
def fw_5 (i : Fin 4) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_beforeA) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_imageA))
def fq_5 (i : Fin 4) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := read_zero
def fw_6 (i : Fin 4) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_beforeB) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_imageB))
def fq_6 (i : Fin 4) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := read_zero
def fw_7 (i : Fin 4) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_flipped (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_beforeB) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_imageB)))
def fq_7 (i : Fin 4) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := read_zero
def fw_8 (i : Fin 4) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_flipped (ObeliskDictionary.otherNatLists read_firstP read_leavesB))
def fq_8 (i : Fin 4) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_9_list : List Nat := read_flipped
def fw_9 (i : Fin 4) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := read_firstP
def fq_9 (i : Fin 4) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.free 3 0) := by decide

def fw_10_list : List Nat := read_flipped
def fw_10 (i : Fin 4) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := read_leavesB
def fq_10 (i : Fin 4) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.free 3 0) := by decide

def fw_11_list : List Nat := read_firstP
def fw_11 (i : Fin 4) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := read_flipped
def fq_11 (i : Fin 4) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 1 fq_11 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_12_list : List Nat := read_firstP
def fw_12 (i : Fin 4) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := read_flipped
def fq_12 (i : Fin 4) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.free 3 2) := by decide

def fw_13_list : List Nat := (ObeliskDictionary.changeNatLists read_firstP read_leavesA)
def fw_13 (i : Fin 4) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := read_flipped
def fq_13 (i : Fin 4) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 1 fq_13 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_14_list : List Nat := (ObeliskDictionary.changeNatLists read_firstP read_leavesB)
def fw_14 (i : Fin 4) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := read_flipped
def fq_14 (i : Fin 4) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 1 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_15_list : List Nat := (ObeliskDictionary.changeNatLists read_secondP read_leavesA)
def fw_15 (i : Fin 4) : Nat := fw_15_list.getD i.1 0
def fq_15_nat_list : List Nat := read_flipped
def fq_15 (i : Fin 4) : Bool := (fq_15_nat_list.getD i.1 0) != 0
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 1 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 3) := by decide

def fw_16_list : List Nat := (ObeliskDictionary.changeNatLists read_secondP read_leavesB)
def fw_16 (i : Fin 4) : Nat := fw_16_list.getD i.1 0
def fq_16_nat_list : List Nat := read_flipped
def fq_16 (i : Fin 4) : Bool := (fq_16_nat_list.getD i.1 0) != 0
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 1 fq_16 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def pr_17_list : List Nat := (ObeliskDictionary.packJointReadings [read_firstP, read_flipped] 4)
def pr_17 (i : Fin 4) : Nat := pr_17_list.getD i.1 0
def pid_17 (i : Fin 4) : Nat := i.1
theorem j_17_perp_checked : ObeliskUnified.Covers pr_17 pid_17 := (fibre_iff pr_17 pid_17).mp (checkFibre_sound rfl)

def r_18_list : List Nat := (ObeliskDictionary.packJointReadings [read_firstP, read_flipped] 4)
def r_18 (i : Fin 4) : Nat := r_18_list.getD i.1 0
def q_18_list : List Nat := (ObeliskDictionary.packJointReadings [read_U, read_V, read_X, read_Y] 4)
def q_18 (i : Fin 4) : Nat := q_18_list.getD i.1 0
theorem j_18_covers_proved : ObeliskUnified.Covers r_18 q_18 := (fibre_iff r_18 q_18).mp (checkFibre_sound rfl)

def r_19_list : List Nat := (ObeliskDictionary.packJointReadings [read_leavesB, read_flipped] 4)
def r_19 (i : Fin 4) : Nat := r_19_list.getD i.1 0
def q_19_list : List Nat := (ObeliskDictionary.packJointReadings [read_U, read_V, read_X, read_Y] 4)
def q_19 (i : Fin 4) : Nat := q_19_list.getD i.1 0
theorem j_19_covers_proved : ObeliskUnified.Covers r_19 q_19 := (fibre_iff r_19 q_19).mp (checkFibre_sound rfl)

def r_20_list : List Nat := read_flipped
def r_20 (i : Fin 4) : Nat := r_20_list.getD i.1 0
def q_20_list : List Nat := (ObeliskDictionary.packJointReadings [read_U, read_V, read_X, read_Y] 4)
def q_20 (i : Fin 4) : Nat := q_20_list.getD i.1 0
theorem j_20_covers_refuted : ¬ ObeliskUnified.Covers r_20 q_20 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨3, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_20 q_20).mpr h)

def r_21_list : List Nat := read_firstP
def r_21 (i : Fin 4) : Nat := r_21_list.getD i.1 0
def q_21_list : List Nat := (ObeliskDictionary.packJointReadings [read_U, read_V, read_X, read_Y] 4)
def q_21 (i : Fin 4) : Nat := q_21_list.getD i.1 0
theorem j_21_covers_refuted : ¬ ObeliskUnified.Covers r_21 q_21 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨1, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_21 q_21).mpr h)

def r_22_list : List Nat := read_leavesB
def r_22 (i : Fin 4) : Nat := r_22_list.getD i.1 0
def q_22_list : List Nat := (ObeliskDictionary.packJointReadings [read_U, read_V, read_X, read_Y] 4)
def q_22 (i : Fin 4) : Nat := q_22_list.getD i.1 0
theorem j_22_covers_refuted : ¬ ObeliskUnified.Covers r_22 q_22 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨2, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_22 q_22).mpr h)

#print axioms modelD_valid
#print axioms alg_p_verified
#print axioms alg_startA_verified
#print axioms alg_startB_verified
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
#print axioms j_17_perp_checked
#print axioms j_18_covers_proved
#print axioms j_19_covers_proved
#print axioms j_20_covers_refuted
#print axioms j_21_covers_refuted
#print axioms j_22_covers_refuted
end Cert_Contacts
