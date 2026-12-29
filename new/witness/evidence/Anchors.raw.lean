import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Anchors
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, true, true, false], [true, false, true, true, false], [true, true, false, false, false], [true, true, false, false, true], [false, false, false, true, false]]
def modelD (i j : Fin 5) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_p : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true, false, false, false] := by decide

def alg_x : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) alg_p)
theorem alg_x_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x) = [false, true, true, true, false] := by decide

def alg_mid : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) alg_x)
theorem alg_mid_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_mid) = [true, false, true, true, false] := by decide

def alg_q : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) alg_mid)
theorem alg_q_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_q) = [false, true, true, true, true] := by decide

def alg_r : Fin 5 → Bool := (ObeliskDictionary.otherProfile alg_x alg_q)
theorem alg_r_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r) = [false, false, false, false, true] := by decide

def alg_s : Fin 5 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)))
theorem alg_s_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_s) = [false, false, false, false, true] := by decide

def alg_miss : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD alg_x alg_q)
theorem alg_miss_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_miss) = [false, false, false, false, false] := by decide

def alg_tw : Fin 5 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)) alg_r)
theorem alg_tw_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_tw) = [false, false, false, true, true] := by decide

def alg_born : Fin 5 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)) alg_tw)
theorem alg_born_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_born) = [false, false, false, false, true] := by decide

def case_marks : List (Fin 5 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)), alg_p, alg_x, alg_mid, alg_q, alg_r, alg_s, alg_miss]

def case_h1 : List (Fin 5 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5))]

def case_h2 : List (Fin 5 → Bool) := [alg_p, alg_p]

def case_h3 : List (Fin 5 → Bool) := [alg_x, alg_x]

def case_h4 : List (Fin 5 → Bool) := [alg_mid, alg_mid]

def case_test : List (Fin 5 → Bool) := [alg_miss, alg_r, alg_s, alg_born]

def case_restored : List (Fin 5 → Bool) := [alg_r, alg_s, alg_born]

def case_exits : List (Fin 5 → Bool) := [(ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)), alg_tw]

def read_quiet : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_r case_marks)

def read_check : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_s case_marks)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_quiet read_quiet)

def read_nilBit : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) case_h3) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) case_h3))

def read_ext : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)) case_test)

def read_loc : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) case_test), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) case_test), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) case_test), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) case_test)] 4)

def read_hit : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_r case_exits)

def read_orient : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)) case_exits)

def read_old : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) case_exits), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) case_exits), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) case_exits), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) case_exits), read_hit] 2)

def fw_0_list : List Nat := read_zero
def fw_0 (i : Fin 11) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_quiet
def fq_0 (i : Fin 11) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := read_zero
def fw_1 (i : Fin 11) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := read_check
def fq_1 (i : Fin 11) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := read_nilBit
def fw_2 (i : Fin 2) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) case_h1)
def fq_2 (i : Fin 2) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_3_list : List Nat := read_nilBit
def fw_3 (i : Fin 2) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 5)) case_h2)
def fq_3 (i : Fin 2) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_4_list : List Nat := read_nilBit
def fw_4 (i : Fin 2) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) case_h3)
def fq_4 (i : Fin 2) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_5_list : List Nat := read_nilBit
def fw_5 (i : Fin 2) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 5)) case_h4)
def fq_5 (i : Fin 2) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def r_6_list : List Nat := read_loc
def r_6 (i : Fin 4) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := read_ext
def q_6 (i : Fin 4) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_refuted : ¬ ObeliskUnified.Covers r_6 q_6 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨1, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_6 q_6).mpr h)

def fw_7_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 5)) case_test)
def fw_7 (i : Fin 4) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := read_ext
def fq_7 (i : Fin 4) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_8_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 5)) case_restored)
def fw_8 (i : Fin 3) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 5)) case_restored)
def fq_8 (i : Fin 3) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_9_list : List Nat := (ObeliskDictionary.otherNatLists read_hit read_hit)
def fw_9 (i : Fin 2) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := read_hit
def fq_9 (i : Fin 2) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def r_10_list : List Nat := read_old
def r_10 (i : Fin 2) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := read_orient
def q_10 (i : Fin 2) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_refuted : ¬ ObeliskUnified.Covers r_10 q_10 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_10 q_10).mpr h)

def fw_11_list : List Nat := read_hit
def fw_11 (i : Fin 2) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := read_orient
def fq_11 (i : Fin 2) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 1 fq_11 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def ccls_12_list : List Nat := (ObeliskDictionary.compileNerodeClasses 2 read_old [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_exits (ObeliskDictionary.produceProfile modelD alg_r (case_exits.getD s (fun (_ : Fin 5) => false)))))])
def ccls_12 (i : Fin 2) : Nat := ccls_12_list.getD i.1 0
def cview_12_list : List Nat := read_old
def cview_12 (i : Fin 2) : Nat := cview_12_list.getD i.1 0
def en_fns_cm_12 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_12 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_exits (ObeliskDictionary.produceProfile modelD alg_r (case_exits.getD s (fun (_ : Fin 5) => false)))))]
def mach_cm_12 : Machine (Fin 2) (Fin 1) where
  enabled s a := (en_fns_cm_12.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_12.getD a.1 (fun x => x)) s.1) % 2, Nat.mod_lt _ (by decide)⟩
def rec_cm_12_list : List Nat := (ObeliskDictionary.compileNerodeClasses 2 read_old [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_exits (ObeliskDictionary.produceProfile modelD alg_r (case_exits.getD s (fun (_ : Fin 5) => false)))))])
def rec_cm_12 (i : Fin 2) : Nat := rec_cm_12_list.getD i.1 0
def lab_cm_12_list : List Nat := [0]
def lab_cm_12 (i : Fin 1) : Nat := lab_cm_12_list.getD i.1 0
theorem j_12_compile_checked : ObeliskDictionary.countDistinctNat ccls_12_list = 1 ∧ ObeliskUnified.Covers ccls_12 cview_12 ∧ Reusable mach_cm_12 rec_cm_12 lab_cm_12 :=
  ⟨by decide, ⟨(fibre_iff ccls_12 cview_12).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def en_fns_13 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_13 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_exits (ObeliskDictionary.produceProfile modelD alg_r (case_exits.getD s (fun (_ : Fin 5) => false)))))]
def mach_13 : Machine (Fin 2) (Fin 1) where
  enabled s a := (en_fns_13.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_13.getD a.1 (fun x => x)) s.1) % 2, Nat.mod_lt _ (by decide)⟩
def rec_13_list : List Nat := read_old
def rec_13 (i : Fin 2) : Nat := rec_13_list.getD i.1 0
def lab_13_list : List Nat := [0]
def lab_13 (i : Fin 1) : Nat := lab_13_list.getD i.1 0
theorem j_13_reuse_proved : Reusable mach_13 rec_13 lab_13 := checkReusable_sound rfl

#print axioms modelD_valid
#print axioms alg_p_verified
#print axioms alg_x_verified
#print axioms alg_mid_verified
#print axioms alg_q_verified
#print axioms alg_r_verified
#print axioms alg_s_verified
#print axioms alg_miss_verified
#print axioms alg_tw_verified
#print axioms alg_born_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_covers_refuted
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_force_checked
#print axioms j_10_covers_refuted
#print axioms j_11_force_checked
#print axioms j_12_compile_checked
#print axioms j_13_reuse_proved
end Cert_Anchors
