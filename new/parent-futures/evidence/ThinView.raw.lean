import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_ThinView
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_u : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_u_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_u) = [true, false, true, true] := by decide

def alg_v : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_v_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v) = [true, false, true, false] := by decide

def alg_zz : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_u alg_v)
theorem alg_zz_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_zz) = [false, false, false, true] := by decide

def alg_f : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_u alg_u)
theorem alg_f_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_f) = [false, false, false, false] := by decide

def alg_g : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_u alg_v)
theorem alg_g_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_g) = [false, false, false, true] := by decide

def alg_j : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_u alg_f)
theorem alg_j_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_j) = [false, false, false, false] := by decide

def alg_h : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_u alg_g)
theorem alg_h_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_h) = [true, false, true, false] := by decide

def alg_w : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_w_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_w) = [false, false, true, true] := by decide

def case_firsts : List (Fin 4 → Bool) := [alg_u, alg_f, alg_j]

def case_seconds : List (Fin 4 → Bool) := [alg_v, alg_g, alg_h]

def case_children : List (Fin 4 → Bool) := [alg_zz, (ObeliskDictionary.otherProfile alg_f alg_g), (ObeliskDictionary.otherProfile alg_j alg_h)]

def case_after : List (Fin 4 → Bool) := [(ObeliskDictionary.otherProfile alg_f alg_g), (ObeliskDictionary.otherProfile alg_j alg_h), (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD alg_u alg_j) (ObeliskDictionary.produceProfile modelD alg_u alg_h))]

def case_tail : List (Fin 4 → Bool) := [alg_g, alg_h]

def read_relation : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_firsts) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_seconds)) (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_firsts) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_seconds))) (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_firsts) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_seconds)) (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_firsts) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_seconds))))

def read_now : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_children), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_children), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_children), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_children)] 3)

def read_thin : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_w case_children)

def read_later : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_after)

def read_nilBit : List Nat := (ObeliskDictionary.otherNatLists read_relation read_relation)

def read_visible : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_w case_tail)

def read_extra : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_tail)

def fw_0_list : List Nat := read_nilBit
def fw_0 (i : Fin 3) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_thin
def fq_0 (i : Fin 3) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := read_thin
def fw_1 (i : Fin 3) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := read_relation
def fq_1 (i : Fin 3) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.free 1 0) := by decide

def r_2_list : List Nat := read_thin
def r_2 (i : Fin 3) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := read_relation
def q_2 (i : Fin 3) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 3)) (y := (⟨1, by decide⟩ : Fin 3)) rfl (by decide) ((fibre_iff r_2 q_2).mpr h)

def r_3_list : List Nat := read_now
def r_3 (i : Fin 3) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := read_relation
def q_3 (i : Fin 3) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_refuted : ¬ ObeliskUnified.Covers r_3 q_3 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 3)) (y := (⟨1, by decide⟩ : Fin 3)) rfl (by decide) ((fibre_iff r_3 q_3).mpr h)

def dreads_mat_4 : List (List Bool) := [[false, false, false, true], [false, false, false, true], [true, false, true, false]]
def dreads_4 (x : Fin 3) (r : Fin 4) : Bool := (dreads_mat_4.getD x.1 []).getD r.1 false
def dtgt_4_nat_list : List Nat := read_relation
def dtgt_4 (i : Fin 3) : Bool := (dtgt_4_nat_list.getD i.1 0) != 0
theorem j_4_derive_refuted : (∀ r : Fin 4, dreads_4 ⟨0, by decide⟩ r = dreads_4 ⟨1, by decide⟩ r) ∧ dtgt_4 ⟨0, by decide⟩ ≠ dtgt_4 ⟨1, by decide⟩ := by decide

def r_5_list : List Nat := read_now
def r_5 (i : Fin 3) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := read_later
def q_5 (i : Fin 3) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 3)) (y := (⟨1, by decide⟩ : Fin 3)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def r_6_list : List Nat := (ObeliskDictionary.packJointReadings [read_now, read_later] 3)
def r_6 (i : Fin 3) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := read_relation
def q_6 (i : Fin 3) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_proved : ObeliskUnified.Covers r_6 q_6 := (fibre_iff r_6 q_6).mp (checkFibre_sound rfl)

def dreads_cols_7 : List (List Nat) := [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_children), read_later, read_thin]
def dreads_7 (x : Fin 3) (r : Fin 3) : Bool := ((dreads_cols_7.getD r.1 []).getD x.1 0) != 0
def dtgt_7_nat_list : List Nat := read_relation
def dtgt_7 (i : Fin 3) : Bool := (dtgt_7_nat_list.getD i.1 0) != 0
def dform_7 : ObeliskDictionary.Formula 3 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3))))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3))))))))
theorem j_7_derive_proved : ∀ x : Fin 3, dform_7.eval (dreads_7 x) = dtgt_7 x := by decide

def fw_8_list : List Nat := (ObeliskDictionary.otherNatLists read_visible read_visible)
def fw_8 (i : Fin 2) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := read_visible
def fq_8 (i : Fin 2) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_9_list : List Nat := read_visible
def fw_9 (i : Fin 2) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := read_extra
def fq_9 (i : Fin 2) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 1 fq_9 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def r_10_list : List Nat := read_visible
def r_10 (i : Fin 2) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := read_extra
def q_10 (i : Fin 2) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_refuted : ¬ ObeliskUnified.Covers r_10 q_10 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_10 q_10).mpr h)

#print axioms modelD_valid
#print axioms alg_u_verified
#print axioms alg_v_verified
#print axioms alg_zz_verified
#print axioms alg_f_verified
#print axioms alg_g_verified
#print axioms alg_j_verified
#print axioms alg_h_verified
#print axioms alg_w_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_covers_refuted
#print axioms j_3_covers_refuted
#print axioms j_4_derive_refuted
#print axioms j_5_covers_refuted
#print axioms j_6_covers_proved
#print axioms j_7_derive_proved
#print axioms j_8_force_checked
#print axioms j_9_force_checked
#print axioms j_10_covers_refuted
end Cert_ThinView
