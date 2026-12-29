import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Lifts
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false, false, false], [true, false, false, false, false, false], [false, false, false, true, false, false], [false, false, true, false, false, false], [false, false, false, false, false, true], [false, false, false, false, true, false]]
def modelD (i j : Fin 6) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_p : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true, false, false, false, false] := by decide

def alg_pc : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_p (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))
theorem alg_pc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pc) = [true, true, false, true, false, false] := by decide

def alg_pe : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_p (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)))
theorem alg_pe_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pe) = [true, true, false, false, false, true] := by decide

def alg_b0 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) alg_p)
theorem alg_b0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b0) = [true, false, false, false, false, false] := by decide

def alg_bc : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) alg_pc)
theorem alg_bc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bc) = [true, false, false, true, false, false] := by decide

def alg_be : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) alg_pe)
theorem alg_be_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_be) = [true, false, false, false, false, true] := by decide

def alg_z : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) alg_b0)
theorem alg_z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z) = [false, false, false, false, false, false] := by decide

def alg_g : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) alg_bc)
theorem alg_g_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_g) = [false, false, false, true, false, false] := by decide

def alg_h : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) alg_be)
theorem alg_h_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_h) = [false, false, false, false, false, true] := by decide

def case_t : List (Fin 6 → Bool) := [alg_p, alg_p, alg_pc, alg_pc, alg_pc]

def case_u : List (Fin 6 → Bool) := [alg_p, alg_pc, alg_p, alg_pc, alg_pe]

def case_oneGap : List (Fin 6 → Bool) := [alg_z, alg_z, alg_g, alg_g, alg_g]

def case_twoGap : List (Fin 6 → Bool) := [alg_z, alg_g, alg_z, alg_g, alg_h]

def case_sumGap : List (Fin 6 → Bool) := [alg_z, alg_g, alg_g, alg_z, (ObeliskDictionary.otherProfile alg_g alg_h)]

def read_first : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) case_t)

def read_second : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) case_u)

def read_prior : List Nat := (ObeliskDictionary.packJointReadings [read_first, read_second, (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) case_t), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) case_u), (ObeliskDictionary.compareProfileCases modelD alg_p case_t), (ObeliskDictionary.compareProfileCases modelD alg_pc case_u), (ObeliskDictionary.compareProfileCases modelD alg_pe case_u)] 5)

def read_ja : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) case_oneGap)

def read_jb : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) case_twoGap)

def read_kb : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) case_twoGap)

def read_joint : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) case_sumGap)

def read_revealOne : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) case_oneGap)

def read_revealTwo : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_jb read_kb) (ObeliskDictionary.changeNatLists read_jb read_kb))

def read_revealSum : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_joint read_kb) (ObeliskDictionary.changeNatLists read_joint read_kb))

def read_bothFree : List Nat := (ObeliskDictionary.changeNatLists read_ja read_kb)

def read_noBit : List Nat := (ObeliskDictionary.otherNatLists read_first read_first)

def fw_0_list : List Nat := read_noBit
def fw_0 (i : Fin 5) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_first
def fq_0 (i : Fin 5) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := read_noBit
def fw_1 (i : Fin 5) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := read_second
def fq_1 (i : Fin 5) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_2_list : List Nat := read_noBit
def fw_2 (i : Fin 5) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_pc case_u)
def fq_2 (i : Fin 5) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := read_noBit
def fw_3 (i : Fin 5) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_pe case_t)
def fq_3 (i : Fin 5) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_4_list : List Nat := read_prior
def r_4 (i : Fin 5) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := read_revealOne
def q_4 (i : Fin 5) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 5)) (y := (⟨2, by decide⟩ : Fin 5)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def r_5_list : List Nat := read_prior
def r_5 (i : Fin 5) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := read_revealTwo
def q_5 (i : Fin 5) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 5)) (y := (⟨1, by decide⟩ : Fin 5)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def r_6_list : List Nat := read_prior
def r_6 (i : Fin 5) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := read_revealSum
def q_6 (i : Fin 5) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_refuted : ¬ ObeliskUnified.Covers r_6 q_6 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 5)) (y := (⟨1, by decide⟩ : Fin 5)) rfl (by decide) ((fibre_iff r_6 q_6).mpr h)

def r_7_list : List Nat := read_prior
def r_7 (i : Fin 5) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := read_bothFree
def q_7 (i : Fin 5) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_refuted : ¬ ObeliskUnified.Covers r_7 q_7 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 5)) (y := (⟨4, by decide⟩ : Fin 5)) rfl (by decide) ((fibre_iff r_7 q_7).mpr h)

def fw_8_list : List Nat := read_first
def fw_8 (i : Fin 5) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := read_bothFree
def fq_8 (i : Fin 5) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 1 fq_8 = (ObeliskDictionary.ForceVal.free 0 4) := by decide

def fw_9_list : List Nat := read_revealOne
def fw_9 (i : Fin 5) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := read_bothFree
def fq_9 (i : Fin 5) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_10_list : List Nat := read_revealTwo
def fw_10 (i : Fin 5) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := read_bothFree
def fq_10 (i : Fin 5) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := read_revealSum
def fw_11 (i : Fin 5) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := read_bothFree
def fq_11 (i : Fin 5) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := read_bothFree
def fw_12 (i : Fin 5) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := read_revealSum
def fq_12 (i : Fin 5) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 1 fq_12 = (ObeliskDictionary.ForceVal.forcedTrue 4) := by decide

def r_13_list : List Nat := (ObeliskDictionary.packJointReadings [read_revealOne, read_revealTwo] 5)
def r_13 (i : Fin 5) : Nat := r_13_list.getD i.1 0
def q_13_list : List Nat := read_revealSum
def q_13 (i : Fin 5) : Nat := q_13_list.getD i.1 0
theorem j_13_covers_refuted : ¬ ObeliskUnified.Covers r_13 q_13 := fun h =>
  collision_refutes (x := (⟨3, by decide⟩ : Fin 5)) (y := (⟨4, by decide⟩ : Fin 5)) rfl (by decide) ((fibre_iff r_13 q_13).mpr h)

def r_14_list : List Nat := (ObeliskDictionary.packJointReadings [read_revealOne, read_revealTwo, read_revealSum] 5)
def r_14 (i : Fin 5) : Nat := r_14_list.getD i.1 0
def q_14_list : List Nat := read_bothFree
def q_14 (i : Fin 5) : Nat := q_14_list.getD i.1 0
theorem j_14_covers_proved : ObeliskUnified.Covers r_14 q_14 := (fibre_iff r_14 q_14).mp (checkFibre_sound rfl)

def dreads_cols_15 : List (List Nat) := [read_revealOne, read_revealTwo, read_revealSum]
def dreads_15 (x : Fin 5) (r : Fin 3) : Bool := ((dreads_cols_15.getD r.1 []).getD x.1 0) != 0
def dtgt_15_nat_list : List Nat := read_bothFree
def dtgt_15 (i : Fin 5) : Bool := (dtgt_15_nat_list.getD i.1 0) != 0
def dform_15 : ObeliskDictionary.Formula 3 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.bit false)))) (ObeliskDictionary.Formula.bit false))))
theorem j_15_derive_proved : ∀ x : Fin 5, dform_15.eval (dreads_15 x) = dtgt_15 x := by decide

def fw_16_list : List Nat := read_noBit
def fw_16 (i : Fin 5) : Nat := fw_16_list.getD i.1 0
def fq_16_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) case_sumGap) read_kb)
def fq_16 (i : Fin 5) : Bool := (fq_16_nat_list.getD i.1 0) != 0
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_17_list : List Nat := read_noBit
def fw_17 (i : Fin 5) : Nat := fw_17_list.getD i.1 0
def fq_17_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_joint (ObeliskDictionary.otherNatLists read_ja read_jb))
def fq_17 (i : Fin 5) : Bool := (fq_17_nat_list.getD i.1 0) != 0
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 0 fq_17 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms modelD_valid
#print axioms alg_p_verified
#print axioms alg_pc_verified
#print axioms alg_pe_verified
#print axioms alg_b0_verified
#print axioms alg_bc_verified
#print axioms alg_be_verified
#print axioms alg_z_verified
#print axioms alg_g_verified
#print axioms alg_h_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_covers_refuted
#print axioms j_5_covers_refuted
#print axioms j_6_covers_refuted
#print axioms j_7_covers_refuted
#print axioms j_8_force_checked
#print axioms j_9_force_checked
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_force_checked
#print axioms j_13_covers_refuted
#print axioms j_14_covers_proved
#print axioms j_15_derive_proved
#print axioms j_16_force_checked
#print axioms j_17_force_checked
end Cert_Lifts
