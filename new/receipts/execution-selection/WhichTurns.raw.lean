import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_WhichTurns
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_p : Fin 2 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true] := by decide

def case_live : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p]

def case_two : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))]

def read_ra : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_live)

def read_rb : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_live)

def read_rp : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_live)

def read_same : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_two)

def read_both : List Nat := (ObeliskDictionary.changeNatLists read_ra read_rb)

def read_left : List Nat := (ObeliskDictionary.otherNatLists read_rb read_both)

def read_right : List Nat := read_rb

def read_none : List Nat := (ObeliskDictionary.otherNatLists read_ra read_ra)

def read_hitLeft : List Nat := (ObeliskDictionary.otherNatLists read_ra (ObeliskDictionary.changeNatLists read_left (ObeliskDictionary.otherNatLists read_ra read_rb)))

def read_hitRight : List Nat := (ObeliskDictionary.otherNatLists read_ra (ObeliskDictionary.changeNatLists read_right (ObeliskDictionary.otherNatLists read_ra read_rb)))

def ccls_0_list : List Nat := (ObeliskDictionary.compileNerodeClasses 3 read_ra [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_live.getD s (fun (_ : Fin 2) => false)))))])
def ccls_0 (i : Fin 3) : Nat := ccls_0_list.getD i.1 0
def cview_0_list : List Nat := read_ra
def cview_0 (i : Fin 3) : Nat := cview_0_list.getD i.1 0
def en_fns_cm_0 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_0 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_live.getD s (fun (_ : Fin 2) => false)))))]
def mach_cm_0 : Machine (Fin 3) (Fin 1) where
  enabled s a := (en_fns_cm_0.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_0.getD a.1 (fun x => x)) s.1) % 3, Nat.mod_lt _ (by decide)⟩
def rec_cm_0_list : List Nat := (ObeliskDictionary.compileNerodeClasses 3 read_ra [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_live.getD s (fun (_ : Fin 2) => false)))))])
def rec_cm_0 (i : Fin 3) : Nat := rec_cm_0_list.getD i.1 0
def lab_cm_0_list : List Nat := [0]
def lab_cm_0 (i : Fin 1) : Nat := lab_cm_0_list.getD i.1 0
theorem j_0_compile_checked : ObeliskDictionary.countDistinctNat ccls_0_list = 2 ∧ ObeliskUnified.Covers ccls_0 cview_0 ∧ Reusable mach_cm_0 rec_cm_0 lab_cm_0 :=
  ⟨by decide, ⟨(fibre_iff ccls_0 cview_0).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def en_fns_1 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_1 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_live.getD s (fun (_ : Fin 2) => false)))))]
def mach_1 : Machine (Fin 3) (Fin 1) where
  enabled s a := (en_fns_1.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_1.getD a.1 (fun x => x)) s.1) % 3, Nat.mod_lt _ (by decide)⟩
def rec_1_list : List Nat := read_ra
def rec_1 (i : Fin 3) : Nat := rec_1_list.getD i.1 0
def lab_1_list : List Nat := [0]
def lab_1 (i : Fin 1) : Nat := lab_1_list.getD i.1 0
theorem j_1_reuse_proved : Reusable mach_1 rec_1 lab_1 := checkReusable_sound rfl

def ccls_2_list : List Nat := (ObeliskDictionary.compileNerodeClasses 3 read_ra [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_live.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (case_live.getD s (fun (_ : Fin 2) => false)))))])
def ccls_2 (i : Fin 3) : Nat := ccls_2_list.getD i.1 0
def cview_2_list : List Nat := read_ra
def cview_2 (i : Fin 3) : Nat := cview_2_list.getD i.1 0
def en_fns_cm_2 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_2 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_live.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (case_live.getD s (fun (_ : Fin 2) => false)))))]
def mach_cm_2 : Machine (Fin 3) (Fin 2) where
  enabled s a := (en_fns_cm_2.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_2.getD a.1 (fun x => x)) s.1) % 3, Nat.mod_lt _ (by decide)⟩
def rec_cm_2_list : List Nat := (ObeliskDictionary.compileNerodeClasses 3 read_ra [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_live.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (case_live.getD s (fun (_ : Fin 2) => false)))))])
def rec_cm_2 (i : Fin 3) : Nat := rec_cm_2_list.getD i.1 0
def lab_cm_2_list : List Nat := [0, 1]
def lab_cm_2 (i : Fin 2) : Nat := lab_cm_2_list.getD i.1 0
theorem j_2_compile_checked : ObeliskDictionary.countDistinctNat ccls_2_list = 3 ∧ ObeliskUnified.Covers ccls_2 cview_2 ∧ Reusable mach_cm_2 rec_cm_2 lab_cm_2 :=
  ⟨by decide, ⟨(fibre_iff ccls_2 cview_2).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def en_fns_3 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_3 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_live.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (case_live.getD s (fun (_ : Fin 2) => false)))))]
def mach_3 : Machine (Fin 3) (Fin 2) where
  enabled s a := (en_fns_3.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_3.getD a.1 (fun x => x)) s.1) % 3, Nat.mod_lt _ (by decide)⟩
def rec_3_list : List Nat := read_ra
def rec_3 (i : Fin 3) : Nat := rec_3_list.getD i.1 0
def lab_3_list : List Nat := [0, 1]
def lab_3 (i : Fin 2) : Nat := lab_3_list.getD i.1 0
theorem j_3_reuse_refuted : ¬ Reusable mach_3 rec_3 lab_3 :=
  reusable_not_of_witness ⟨1, by decide⟩ ⟨2, by decide⟩ ⟨1, by decide⟩ ⟨1, by decide⟩ rfl rfl rfl

def ccls_4_list : List Nat := (ObeliskDictionary.compileNerodeClasses 3 read_ra [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (case_live.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_live.getD s (fun (_ : Fin 2) => false)))))])
def ccls_4 (i : Fin 3) : Nat := ccls_4_list.getD i.1 0
def cview_4_list : List Nat := read_ra
def cview_4 (i : Fin 3) : Nat := cview_4_list.getD i.1 0
def en_fns_cm_4 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_4 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (case_live.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_live.getD s (fun (_ : Fin 2) => false)))))]
def mach_cm_4 : Machine (Fin 3) (Fin 2) where
  enabled s a := (en_fns_cm_4.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_4.getD a.1 (fun x => x)) s.1) % 3, Nat.mod_lt _ (by decide)⟩
def rec_cm_4_list : List Nat := (ObeliskDictionary.compileNerodeClasses 3 read_ra [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (case_live.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_live.getD s (fun (_ : Fin 2) => false)))))])
def rec_cm_4 (i : Fin 3) : Nat := rec_cm_4_list.getD i.1 0
def lab_cm_4_list : List Nat := [0, 1]
def lab_cm_4 (i : Fin 2) : Nat := lab_cm_4_list.getD i.1 0
theorem j_4_compile_checked : ObeliskDictionary.countDistinctNat ccls_4_list = 3 ∧ ObeliskUnified.Covers ccls_4 cview_4 ∧ Reusable mach_cm_4 rec_cm_4 lab_cm_4 :=
  ⟨by decide, ⟨(fibre_iff ccls_4 cview_4).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def en_fns_5 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_5 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_live.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (case_live.getD s (fun (_ : Fin 2) => false)))))]
def mach_5 : Machine (Fin 3) (Fin 2) where
  enabled s a := (en_fns_5.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_5.getD a.1 (fun x => x)) s.1) % 3, Nat.mod_lt _ (by decide)⟩
def rec_5_list : List Nat := (ObeliskDictionary.packJointReadings [read_ra, read_rb] 3)
def rec_5 (i : Fin 3) : Nat := rec_5_list.getD i.1 0
def lab_5_list : List Nat := [0, 1]
def lab_5 (i : Fin 2) : Nat := lab_5_list.getD i.1 0
theorem j_5_reuse_proved : Reusable mach_5 rec_5 lab_5 := checkReusable_sound rfl

def en_fns_6 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_6 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (case_live.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_live.getD s (fun (_ : Fin 2) => false)))))]
def mach_6 : Machine (Fin 3) (Fin 2) where
  enabled s a := (en_fns_6.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_6.getD a.1 (fun x => x)) s.1) % 3, Nat.mod_lt _ (by decide)⟩
def rec_6_list : List Nat := (ObeliskDictionary.packJointReadings [read_ra, read_rb] 3)
def rec_6 (i : Fin 3) : Nat := rec_6_list.getD i.1 0
def lab_6_list : List Nat := [0, 1]
def lab_6 (i : Fin 2) : Nat := lab_6_list.getD i.1 0
theorem j_6_reuse_proved : Reusable mach_6 rec_6 lab_6 := checkReusable_sound rfl

def en_fns_7 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_7 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_live.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (case_live.getD s (fun (_ : Fin 2) => false)))))]
def mach_7 : Machine (Fin 3) (Fin 2) where
  enabled s a := (en_fns_7.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_7.getD a.1 (fun x => x)) s.1) % 3, Nat.mod_lt _ (by decide)⟩
def rec_7_list : List Nat := read_rp
def rec_7 (i : Fin 3) : Nat := rec_7_list.getD i.1 0
def lab_7_list : List Nat := [0, 1]
def lab_7 (i : Fin 2) : Nat := lab_7_list.getD i.1 0
theorem j_7_reuse_refuted : ¬ Reusable mach_7 rec_7 lab_7 :=
  reusable_not_of_witness ⟨0, by decide⟩ ⟨1, by decide⟩ ⟨0, by decide⟩ ⟨0, by decide⟩ rfl rfl rfl

def ccls_8_list : List Nat := (ObeliskDictionary.compileNerodeClasses 3 read_rp [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_live.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (case_live.getD s (fun (_ : Fin 2) => false)))))])
def ccls_8 (i : Fin 3) : Nat := ccls_8_list.getD i.1 0
def cview_8_list : List Nat := read_rp
def cview_8 (i : Fin 3) : Nat := cview_8_list.getD i.1 0
def en_fns_cm_8 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_8 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_live.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (case_live.getD s (fun (_ : Fin 2) => false)))))]
def mach_cm_8 : Machine (Fin 3) (Fin 2) where
  enabled s a := (en_fns_cm_8.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_8.getD a.1 (fun x => x)) s.1) % 3, Nat.mod_lt _ (by decide)⟩
def rec_cm_8_list : List Nat := (ObeliskDictionary.compileNerodeClasses 3 read_rp [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_live.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (case_live.getD s (fun (_ : Fin 2) => false)))))])
def rec_cm_8 (i : Fin 3) : Nat := rec_cm_8_list.getD i.1 0
def lab_cm_8_list : List Nat := [0, 1]
def lab_cm_8 (i : Fin 2) : Nat := lab_cm_8_list.getD i.1 0
theorem j_8_compile_checked : ObeliskDictionary.countDistinctNat ccls_8_list = 3 ∧ ObeliskUnified.Covers ccls_8 cview_8 ∧ Reusable mach_cm_8 rec_cm_8 lab_cm_8 :=
  ⟨by decide, ⟨(fibre_iff ccls_8 cview_8).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def fw_9_list : List Nat := read_same
def fw_9 (i : Fin 2) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_two)
def fq_9 (i : Fin 2) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.free 1 0) := by decide

def fw_10_list : List Nat := read_none
def fw_10 (i : Fin 3) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := read_hitLeft
def fq_10 (i : Fin 3) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_11_list : List Nat := read_none
def fw_11 (i : Fin 3) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := read_hitRight
def fq_11 (i : Fin 3) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_12_list : List Nat := read_ra
def fw_12 (i : Fin 3) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := read_left
def fq_12 (i : Fin 3) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_13_list : List Nat := read_ra
def fw_13 (i : Fin 3) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := read_right
def fq_13 (i : Fin 3) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_14_list : List Nat := read_rb
def fw_14 (i : Fin 3) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := read_left
def fq_14 (i : Fin 3) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_15_list : List Nat := read_rb
def fw_15 (i : Fin 3) : Nat := fw_15_list.getD i.1 0
def fq_15_nat_list : List Nat := read_right
def fq_15 (i : Fin 3) : Bool := (fq_15_nat_list.getD i.1 0) != 0
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_16_list : List Nat := read_both
def fw_16 (i : Fin 3) : Nat := fw_16_list.getD i.1 0
def fq_16_nat_list : List Nat := read_left
def fq_16 (i : Fin 3) : Bool := (fq_16_nat_list.getD i.1 0) != 0
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 1 fq_16 = (ObeliskDictionary.ForceVal.forcedFalse 2) := by decide

def fw_17_list : List Nat := read_both
def fw_17 (i : Fin 3) : Nat := fw_17_list.getD i.1 0
def fq_17_nat_list : List Nat := read_right
def fq_17 (i : Fin 3) : Bool := (fq_17_nat_list.getD i.1 0) != 0
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 1 fq_17 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def r_18_list : List Nat := (ObeliskDictionary.packJointReadings [read_ra, read_rb] 3)
def r_18 (i : Fin 3) : Nat := r_18_list.getD i.1 0
def q_18_list : List Nat := read_left
def q_18 (i : Fin 3) : Nat := q_18_list.getD i.1 0
theorem j_18_covers_proved : ObeliskUnified.Covers r_18 q_18 := (fibre_iff r_18 q_18).mp (checkFibre_sound rfl)

def r_19_list : List Nat := (ObeliskDictionary.packJointReadings [read_ra, read_rb] 3)
def r_19 (i : Fin 3) : Nat := r_19_list.getD i.1 0
def q_19_list : List Nat := read_right
def q_19 (i : Fin 3) : Nat := q_19_list.getD i.1 0
theorem j_19_covers_proved : ObeliskUnified.Covers r_19 q_19 := (fibre_iff r_19 q_19).mp (checkFibre_sound rfl)

#print axioms modelD_valid
#print axioms alg_p_verified
#print axioms j_0_compile_checked
#print axioms j_1_reuse_proved
#print axioms j_2_compile_checked
#print axioms j_3_reuse_refuted
#print axioms j_4_compile_checked
#print axioms j_5_reuse_proved
#print axioms j_6_reuse_proved
#print axioms j_7_reuse_refuted
#print axioms j_8_compile_checked
#print axioms j_9_force_checked
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_force_checked
#print axioms j_13_force_checked
#print axioms j_14_force_checked
#print axioms j_15_force_checked
#print axioms j_16_force_checked
#print axioms j_17_force_checked
#print axioms j_18_covers_proved
#print axioms j_19_covers_proved
end Cert_WhichTurns
