import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Path
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false, false, false], [true, false, true, false, false, false], [false, true, false, true, false, false], [false, false, true, false, true, false], [false, false, false, true, false, true], [false, false, false, false, true, false]]
def modelD (i j : Fin 6) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_ab : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)))
theorem alg_ab_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ab) = [true, true, true, false, false, false] := by decide

def alg_bc : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))
theorem alg_bc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bc) = [true, true, true, true, false, false] := by decide

def alg_cd : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)))
theorem alg_cd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_cd) = [false, true, true, true, true, false] := by decide

def alg_de : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)))
theorem alg_de_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_de) = [false, false, true, true, true, true] := by decide

def alg_abc : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_ab (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))
theorem alg_abc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_abc) = [true, false, true, true, false, false] := by decide

def alg_bcd : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_bc (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)))
theorem alg_bcd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bcd) = [true, true, false, true, true, false] := by decide

def alg_cde : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_cd (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)))
theorem alg_cde_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_cde) = [false, true, true, false, true, true] := by decide

def alg_abcd : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_abc (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)))
theorem alg_abcd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_abcd) = [true, false, false, true, true, false] := by decide

def alg_bcde : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_bcd (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)))
theorem alg_bcde_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bcde) = [true, true, false, false, true, true] := by decide

def alg_abcde : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD alg_abcd (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)))
theorem alg_abcde_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_abcde) = [true, false, false, false, true, true] := by decide

def alg_bornA : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) alg_ab)
theorem alg_bornA_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bornA) = [false, true, false, false, false, false] := by decide

def alg_mid : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) alg_bc)
theorem alg_mid_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_mid) = [false, true, false, true, false, false] := by decide

def alg_bornE : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) alg_de)
theorem alg_bornE_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bornE) = [false, false, false, true, false, true] := by decide

def alg_r : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_bornA (ObeliskDictionary.otherProfile alg_mid alg_bornE))
theorem alg_r_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r) = [false, false, false, false, false, true] := by decide

def case_pairs : List (Fin 6 → Bool) := [alg_bornA, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)), alg_mid, (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)), alg_bornE, alg_ab, alg_bc, alg_cd, alg_de, alg_abc, alg_bcd, alg_cde, alg_abcd, alg_bcde, alg_abcde]

def case_rTest : List (Fin 6 → Bool) := [alg_r, (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))))]

def case_oneMore : List (Fin 6 → Bool) := [alg_bornA, (ObeliskDictionary.otherProfile alg_mid alg_bornE)]

def case_bits : List (Fin 6 → Bool) := [alg_ab, alg_bc]

def case_lastPair : List (Fin 6 → Bool) := [alg_de, alg_de]

def read_inside : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) case_pairs), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) case_pairs), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) case_pairs), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) case_pairs), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_pairs)] 15)

def read_outside : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) case_pairs)

def read_silent : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_r case_pairs)

def read_q : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) case_rTest)

def read_same : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) case_oneMore), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) case_oneMore), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) case_oneMore), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) case_oneMore), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) case_oneMore)] 2)

def read_ext : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) case_oneMore)

def read_parent : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) case_bits)

def fw_0_list : List Nat := (ObeliskDictionary.otherNatLists read_silent read_silent)
def fw_0 (i : Fin 15) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_silent
def fq_0 (i : Fin 15) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_1_list : List Nat := read_inside
def r_1 (i : Fin 15) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := read_outside
def q_1 (i : Fin 15) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def ccls_2_list : List Nat := (ObeliskDictionary.compileNerodeClasses 15 read_inside [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pairs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (case_pairs.getD s (fun (_ : Fin 6) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pairs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (case_pairs.getD s (fun (_ : Fin 6) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pairs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (case_pairs.getD s (fun (_ : Fin 6) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pairs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (case_pairs.getD s (fun (_ : Fin 6) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pairs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (case_pairs.getD s (fun (_ : Fin 6) => false)))))])
def ccls_2 (i : Fin 15) : Nat := ccls_2_list.getD i.1 0
def cview_2_list : List Nat := read_inside
def cview_2 (i : Fin 15) : Nat := cview_2_list.getD i.1 0
def en_fns_cm_2 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_2 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pairs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (case_pairs.getD s (fun (_ : Fin 6) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pairs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (case_pairs.getD s (fun (_ : Fin 6) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pairs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (case_pairs.getD s (fun (_ : Fin 6) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pairs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (case_pairs.getD s (fun (_ : Fin 6) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pairs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (case_pairs.getD s (fun (_ : Fin 6) => false)))))]
def mach_cm_2 : Machine (Fin 15) (Fin 5) where
  enabled s a := (en_fns_cm_2.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_2.getD a.1 (fun x => x)) s.1) % 15, Nat.mod_lt _ (by decide)⟩
def rec_cm_2_list : List Nat := (ObeliskDictionary.compileNerodeClasses 15 read_inside [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pairs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (case_pairs.getD s (fun (_ : Fin 6) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pairs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (case_pairs.getD s (fun (_ : Fin 6) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pairs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (case_pairs.getD s (fun (_ : Fin 6) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pairs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (case_pairs.getD s (fun (_ : Fin 6) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pairs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (case_pairs.getD s (fun (_ : Fin 6) => false)))))])
def rec_cm_2 (i : Fin 15) : Nat := rec_cm_2_list.getD i.1 0
def lab_cm_2_list : List Nat := [0, 1, 2, 3, 4]
def lab_cm_2 (i : Fin 5) : Nat := lab_cm_2_list.getD i.1 0
theorem j_2_compile_checked : ObeliskDictionary.countDistinctNat ccls_2_list = 15 ∧ ObeliskUnified.Covers ccls_2 cview_2 ∧ Reusable mach_cm_2 rec_cm_2 lab_cm_2 :=
  ⟨by decide, ⟨(fibre_iff ccls_2 cview_2).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def en_fns_3 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_3 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pairs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (case_pairs.getD s (fun (_ : Fin 6) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pairs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (case_pairs.getD s (fun (_ : Fin 6) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pairs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (case_pairs.getD s (fun (_ : Fin 6) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pairs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (case_pairs.getD s (fun (_ : Fin 6) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_pairs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) (case_pairs.getD s (fun (_ : Fin 6) => false)))))]
def mach_3 : Machine (Fin 15) (Fin 5) where
  enabled s a := (en_fns_3.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_3.getD a.1 (fun x => x)) s.1) % 15, Nat.mod_lt _ (by decide)⟩
def rec_3_list : List Nat := read_inside
def rec_3 (i : Fin 15) : Nat := rec_3_list.getD i.1 0
def lab_3_list : List Nat := [0, 1, 2, 3, 4]
def lab_3 (i : Fin 5) : Nat := lab_3_list.getD i.1 0
theorem j_3_reuse_proved : Reusable mach_3 rec_3 lab_3 := checkReusable_sound rfl

def fw_4_list : List Nat := (ObeliskDictionary.otherNatLists read_q read_q)
def fw_4 (i : Fin 2) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := read_q
def fq_4 (i : Fin 2) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def r_5_list : List Nat := read_same
def r_5 (i : Fin 2) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := read_ext
def q_5 (i : Fin 2) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def fw_6_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) case_oneMore)
def fw_6 (i : Fin 2) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := read_ext
def fq_6 (i : Fin 2) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 1 fq_6 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_7_list : List Nat := (ObeliskDictionary.otherNatLists read_parent read_parent)
def fw_7 (i : Fin 2) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := read_parent
def fq_7 (i : Fin 2) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_8_list : List Nat := (ObeliskDictionary.otherNatLists read_parent read_parent)
def fw_8 (i : Fin 2) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) case_lastPair)
def fq_8 (i : Fin 2) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

#print axioms modelD_valid
#print axioms alg_ab_verified
#print axioms alg_bc_verified
#print axioms alg_cd_verified
#print axioms alg_de_verified
#print axioms alg_abc_verified
#print axioms alg_bcd_verified
#print axioms alg_cde_verified
#print axioms alg_abcd_verified
#print axioms alg_bcde_verified
#print axioms alg_abcde_verified
#print axioms alg_bornA_verified
#print axioms alg_mid_verified
#print axioms alg_bornE_verified
#print axioms alg_r_verified
#print axioms j_0_force_checked
#print axioms j_1_covers_proved
#print axioms j_2_compile_checked
#print axioms j_3_reuse_proved
#print axioms j_4_force_checked
#print axioms j_5_covers_refuted
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_force_checked
end Cert_Path
