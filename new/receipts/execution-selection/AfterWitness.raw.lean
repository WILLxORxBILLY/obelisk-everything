import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_AfterWitness
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_p : Fin 2 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true] := by decide

def alg_zero : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_zero_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_zero) = [false, false] := by decide

def case_who : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]

def case_first : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))]

def case_now : List (Fin 2 → Bool) := [alg_p, alg_p]

def case_after : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_p), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_p)]

def case_made : List (Fin 2 → Bool) := [(ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_p), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_p)]

def case_later : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_p)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_p))]

def case_backwards : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_p), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_p)]

def case_outputs : List (Fin 2 → Bool) := [(ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_p), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_p)]

def case_inputPos : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_p]

def case_outputPos : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_p), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_p)]

def case_silent : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))]

def read_same : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_zero case_who)

def read_side : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_who)

def read_before : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_now), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_now), (ObeliskDictionary.compareProfileCases modelD alg_p case_now)] 2)

def read_pos : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_who)

def read_ra : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_after)

def read_rb : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_after)

def read_rp : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_after)

def read_unmarked : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_zero case_outputs)

def read_was : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_inputPos)

def read_nowP : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_outputPos)

def fw_0_list : List Nat := read_same
def fw_0 (i : Fin 2) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_side
def fq_0 (i : Fin 2) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_1_list : List Nat := read_same
def fw_1 (i : Fin 2) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_first)
def fq_1 (i : Fin 2) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_2_list : List Nat := read_same
def fw_2 (i : Fin 2) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_first)
def fq_2 (i : Fin 2) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def r_3_list : List Nat := read_same
def r_3 (i : Fin 2) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_first), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_first)] 2)
def q_3 (i : Fin 2) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_proved : ObeliskUnified.Covers r_3 q_3 := (fibre_iff r_3 q_3).mp (checkFibre_sound rfl)

def fw_4_list : List Nat := read_same
def fw_4 (i : Fin 2) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := read_pos
def fq_4 (i : Fin 2) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def r_5_list : List Nat := read_same
def r_5 (i : Fin 2) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := read_before
def q_5 (i : Fin 2) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_proved : ObeliskUnified.Covers r_5 q_5 := (fibre_iff r_5 q_5).mp (checkFibre_sound rfl)

def r_6_list : List Nat := (ObeliskDictionary.packJointReadings [read_before, read_pos] 2)
def r_6 (i : Fin 2) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := read_side
def q_6 (i : Fin 2) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_refuted : ¬ ObeliskUnified.Covers r_6 q_6 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_6 q_6).mpr h)

def r_7_list : List Nat := (ObeliskDictionary.packJointReadings [read_before, read_pos] 2)
def r_7 (i : Fin 2) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := read_ra
def q_7 (i : Fin 2) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_refuted : ¬ ObeliskUnified.Covers r_7 q_7 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_7 q_7).mpr h)

def r_8_list : List Nat := (ObeliskDictionary.packJointReadings [read_before, read_pos] 2)
def r_8 (i : Fin 2) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := read_rb
def q_8 (i : Fin 2) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_refuted : ¬ ObeliskUnified.Covers r_8 q_8 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_8 q_8).mpr h)

def fw_9_list : List Nat := read_pos
def fw_9 (i : Fin 2) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := read_ra
def fq_9 (i : Fin 2) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 1 fq_9 = (ObeliskDictionary.ForceVal.free 1 0) := by decide

def fw_10_list : List Nat := read_pos
def fw_10 (i : Fin 2) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := read_rb
def fq_10 (i : Fin 2) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 1 fq_10 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_11_list : List Nat := read_pos
def fw_11 (i : Fin 2) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := read_rp
def fq_11 (i : Fin 2) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 1 fq_11 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_12_list : List Nat := read_same
def fw_12 (i : Fin 2) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_ra (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_made))
def fq_12 (i : Fin 2) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_13_list : List Nat := read_same
def fw_13 (i : Fin 2) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_rb (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_made))
def fq_13 (i : Fin 2) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_14_list : List Nat := (ObeliskDictionary.packJointReadings [read_before, read_side] 2)
def r_14 (i : Fin 2) : Nat := r_14_list.getD i.1 0
def q_14_list : List Nat := (ObeliskDictionary.packJointReadings [read_ra, read_rb, read_rp] 2)
def q_14 (i : Fin 2) : Nat := q_14_list.getD i.1 0
theorem j_14_covers_proved : ObeliskUnified.Covers r_14 q_14 := (fibre_iff r_14 q_14).mp (checkFibre_sound rfl)

def r_15_list : List Nat := read_ra
def r_15 (i : Fin 2) : Nat := r_15_list.getD i.1 0
def q_15_list : List Nat := read_side
def q_15 (i : Fin 2) : Nat := q_15_list.getD i.1 0
theorem j_15_covers_proved : ObeliskUnified.Covers r_15 q_15 := (fibre_iff r_15 q_15).mp (checkFibre_sound rfl)

def r_16_list : List Nat := read_rp
def r_16 (i : Fin 2) : Nat := r_16_list.getD i.1 0
def q_16_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_later)
def q_16 (i : Fin 2) : Nat := q_16_list.getD i.1 0
theorem j_16_covers_refuted : ¬ ObeliskUnified.Covers r_16 q_16 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_16 q_16).mpr h)

def fw_17_list : List Nat := read_rp
def fw_17 (i : Fin 2) : Nat := fw_17_list.getD i.1 0
def fq_17_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_later)
def fq_17 (i : Fin 2) : Bool := (fq_17_nat_list.getD i.1 0) != 0
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 1 fq_17 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_18_list : List Nat := read_same
def fw_18 (i : Fin 2) : Nat := fw_18_list.getD i.1 0
def fq_18_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_backwards)
def fq_18 (i : Fin 2) : Bool := (fq_18_nat_list.getD i.1 0) != 0
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 0 fq_18 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_19_list : List Nat := read_unmarked
def fw_19 (i : Fin 3) : Nat := fw_19_list.getD i.1 0
def fq_19_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_outputs)
def fq_19 (i : Fin 3) : Bool := (fq_19_nat_list.getD i.1 0) != 0
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 0 fq_19 = (ObeliskDictionary.ForceVal.free 2 0) := by decide

def fw_20_list : List Nat := read_unmarked
def fw_20 (i : Fin 3) : Nat := fw_20_list.getD i.1 0
def fq_20_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_outputs)
def fq_20 (i : Fin 3) : Bool := (fq_20_nat_list.getD i.1 0) != 0
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 0 fq_20 = (ObeliskDictionary.ForceVal.free 1 0) := by decide

def fw_21_list : List Nat := read_unmarked
def fw_21 (i : Fin 3) : Nat := fw_21_list.getD i.1 0
def fq_21_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_outputs)
def fq_21 (i : Fin 3) : Bool := (fq_21_nat_list.getD i.1 0) != 0
theorem j_21_force_checked : ObeliskDictionary.evalForce fw_21 0 fq_21 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def pr_22_list : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_outputs), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_outputs)] 3)
def pr_22 (i : Fin 3) : Nat := pr_22_list.getD i.1 0
def pid_22 (i : Fin 3) : Nat := i.1
theorem j_22_perp_checked : ObeliskUnified.Covers pr_22 pid_22 := (fibre_iff pr_22 pid_22).mp (checkFibre_sound rfl)

def fw_23_list : List Nat := read_was
def fw_23 (i : Fin 4) : Nat := fw_23_list.getD i.1 0
def fq_23_nat_list : List Nat := read_nowP
def fq_23 (i : Fin 4) : Bool := (fq_23_nat_list.getD i.1 0) != 0
theorem j_23_force_checked : ObeliskDictionary.evalForce fw_23 0 fq_23 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_24_list : List Nat := read_was
def fw_24 (i : Fin 4) : Nat := fw_24_list.getD i.1 0
def fq_24_nat_list : List Nat := read_nowP
def fq_24 (i : Fin 4) : Bool := (fq_24_nat_list.getD i.1 0) != 0
theorem j_24_force_checked : ObeliskDictionary.evalForce fw_24 1 fq_24 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_25_list : List Nat := read_was
def r_25 (i : Fin 4) : Nat := r_25_list.getD i.1 0
def q_25_list : List Nat := read_nowP
def q_25 (i : Fin 4) : Nat := q_25_list.getD i.1 0
theorem j_25_covers_proved : ObeliskUnified.Covers r_25 q_25 := (fibre_iff r_25 q_25).mp (checkFibre_sound rfl)

def fw_26_list : List Nat := read_same
def fw_26 (i : Fin 2) : Nat := fw_26_list.getD i.1 0
def fq_26_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_silent)
def fq_26 (i : Fin 2) : Bool := (fq_26_nat_list.getD i.1 0) != 0
theorem j_26_force_checked : ObeliskDictionary.evalForce fw_26 0 fq_26 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

#print axioms modelD_valid
#print axioms alg_p_verified
#print axioms alg_zero_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_covers_proved
#print axioms j_4_force_checked
#print axioms j_5_covers_proved
#print axioms j_6_covers_refuted
#print axioms j_7_covers_refuted
#print axioms j_8_covers_refuted
#print axioms j_9_force_checked
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_force_checked
#print axioms j_13_force_checked
#print axioms j_14_covers_proved
#print axioms j_15_covers_proved
#print axioms j_16_covers_refuted
#print axioms j_17_force_checked
#print axioms j_18_force_checked
#print axioms j_19_force_checked
#print axioms j_20_force_checked
#print axioms j_21_force_checked
#print axioms j_22_perp_checked
#print axioms j_23_force_checked
#print axioms j_24_force_checked
#print axioms j_25_covers_proved
#print axioms j_26_force_checked
end Cert_AfterWitness
