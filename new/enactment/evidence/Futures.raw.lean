import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Futures
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_zz : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_zz_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_zz) = [false, false, false, false] := by decide

def alg_ab : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_ab_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ab) = [true, true, false, false] := by decide

def alg_ac : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_ac_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ac) = [false, true, false, true] := by decide

def alg_bc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_bc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bc) = [true, false, false, true] := by decide

def alg_abc : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_ab (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_abc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_abc) = [true, true, false, true] := by decide

def alg_ad : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_ad_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ad) = [false, true, true, false] := by decide

def alg_bd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_bd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bd) = [true, false, true, false] := by decide

def alg_abd : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_ab (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_abd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_abd) = [true, true, true, false] := by decide

def alg_cd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_cd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_cd) = [false, false, true, true] := by decide

def alg_acd : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_ac (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_acd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_acd) = [false, true, true, true] := by decide

def alg_bcd : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_bc (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_bcd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bcd) = [true, false, true, true] := by decide

def alg_abcd : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_abc (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_abcd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_abcd) = [true, true, true, true] := by decide

def alg_dcOne : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_dcOne_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dcOne) = [false, false, true, true] := by decide

def alg_dcTwo : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))))
theorem alg_dcTwo_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dcTwo) = [false, true, true, true] := by decide

def case_inputs : List (Fin 4 → Bool) := [alg_zz, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_ab, (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), alg_ac, alg_bc, alg_abc, (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), alg_ad, alg_bd, alg_abd, alg_cd, alg_acd, alg_bcd, alg_abcd]

def case_single : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_zz), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ab), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ac), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_bc), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_abc), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ad), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_bd), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_abd), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_cd), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_acd), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_bcd), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_abcd)]

def case_doublet : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_zz)), (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_ab)), (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_ac)), (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_bc)), (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_abc)), (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_ad)), (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_bd)), (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_abd)), (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_cd)), (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_acd)), (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_bcd)), (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_abcd))]

def case_heads : List (Fin 4 → Bool) := [alg_dcOne, alg_dcTwo]

def case_tail : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_bc alg_dcOne), (ObeliskDictionary.turnProfile modelD alg_bc alg_dcTwo)]

def read_u : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_inputs)

def read_v : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_inputs)

def read_j : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_inputs)

def read_k : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_inputs)

def read_nilBit : List Nat := (ObeliskDictionary.otherNatLists read_j read_j)

def read_first : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_u (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_single)) (ObeliskDictionary.changeNatLists read_v (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_single))) (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_j (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_single)) (ObeliskDictionary.changeNatLists read_k (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_single))))

def read_second : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_u (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_doublet)) (ObeliskDictionary.changeNatLists read_v (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_doublet))) (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_j (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_doublet)) (ObeliskDictionary.changeNatLists read_k (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_doublet))))

def read_differ : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_single) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_doublet))

def read_atD : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_heads)

def read_appended : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_tail)

def fw_0_list : List Nat := read_nilBit
def fw_0 (i : Fin 16) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_first read_j)
def fq_0 (i : Fin 16) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := read_nilBit
def fw_1 (i : Fin 16) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_second read_j)
def fq_1 (i : Fin 16) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := read_nilBit
def fw_2 (i : Fin 16) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_single) read_v)
def fq_2 (i : Fin 16) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := read_nilBit
def fw_3 (i : Fin 16) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_doublet) (ObeliskDictionary.otherNatLists read_v read_j))
def fq_3 (i : Fin 16) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := read_nilBit
def fw_4 (i : Fin 16) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_differ read_u)
def fq_4 (i : Fin 16) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_5_list : List Nat := (ObeliskDictionary.packJointReadings [read_j, read_first, read_second] 16)
def r_5 (i : Fin 16) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := read_differ
def q_5 (i : Fin 16) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨2, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def fw_6_list : List Nat := (ObeliskDictionary.otherNatLists read_atD read_atD)
def fw_6 (i : Fin 2) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := read_atD
def fq_6 (i : Fin 2) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def r_7_list : List Nat := read_atD
def r_7 (i : Fin 2) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := read_appended
def q_7 (i : Fin 2) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_refuted : ¬ ObeliskUnified.Covers r_7 q_7 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_7 q_7).mpr h)

def r_8_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_heads)
def r_8 (i : Fin 2) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := read_appended
def q_8 (i : Fin 2) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_proved : ObeliskUnified.Covers r_8 q_8 := (fibre_iff r_8 q_8).mp (checkFibre_sound rfl)

def ccls_9_list : List Nat := (ObeliskDictionary.compileNerodeClasses 16 read_k [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_inputs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_inputs.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_inputs (ObeliskDictionary.turnProfile modelD alg_ac (case_inputs.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_inputs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_inputs.getD s (fun (_ : Fin 4) => false)))))])
def ccls_9 (i : Fin 16) : Nat := ccls_9_list.getD i.1 0
def cview_9_list : List Nat := read_k
def cview_9 (i : Fin 16) : Nat := cview_9_list.getD i.1 0
def en_fns_cm_9 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_9 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_inputs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_inputs.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_inputs (ObeliskDictionary.turnProfile modelD alg_ac (case_inputs.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_inputs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_inputs.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_9 : Machine (Fin 16) (Fin 3) where
  enabled s a := (en_fns_cm_9.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_9.getD a.1 (fun x => x)) s.1) % 16, Nat.mod_lt _ (by decide)⟩
def rec_cm_9_list : List Nat := (ObeliskDictionary.compileNerodeClasses 16 read_k [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_inputs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_inputs.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_inputs (ObeliskDictionary.turnProfile modelD alg_ac (case_inputs.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_inputs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_inputs.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_9 (i : Fin 16) : Nat := rec_cm_9_list.getD i.1 0
def lab_cm_9_list : List Nat := [0, 1, 2]
def lab_cm_9 (i : Fin 3) : Nat := lab_cm_9_list.getD i.1 0
theorem j_9_compile_checked : ObeliskDictionary.countDistinctNat ccls_9_list = 8 ∧ ObeliskUnified.Covers ccls_9 cview_9 ∧ Reusable mach_cm_9 rec_cm_9 lab_cm_9 :=
  ⟨by decide, ⟨(fibre_iff ccls_9 cview_9).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def ccls_10_list : List Nat := (ObeliskDictionary.compileNerodeClasses 16 read_k [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_inputs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_inputs.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_inputs (ObeliskDictionary.turnProfile modelD alg_ac (case_inputs.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_inputs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_inputs.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_inputs (ObeliskDictionary.turnProfile modelD alg_bc (case_inputs.getD s (fun (_ : Fin 4) => false)))))])
def ccls_10 (i : Fin 16) : Nat := ccls_10_list.getD i.1 0
def cview_10_list : List Nat := read_k
def cview_10 (i : Fin 16) : Nat := cview_10_list.getD i.1 0
def en_fns_cm_10 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_10 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_inputs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_inputs.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_inputs (ObeliskDictionary.turnProfile modelD alg_ac (case_inputs.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_inputs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_inputs.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_inputs (ObeliskDictionary.turnProfile modelD alg_bc (case_inputs.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_10 : Machine (Fin 16) (Fin 4) where
  enabled s a := (en_fns_cm_10.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_10.getD a.1 (fun x => x)) s.1) % 16, Nat.mod_lt _ (by decide)⟩
def rec_cm_10_list : List Nat := (ObeliskDictionary.compileNerodeClasses 16 read_k [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_inputs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_inputs.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_inputs (ObeliskDictionary.turnProfile modelD alg_ac (case_inputs.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_inputs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_inputs.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_inputs (ObeliskDictionary.turnProfile modelD alg_bc (case_inputs.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_10 (i : Fin 16) : Nat := rec_cm_10_list.getD i.1 0
def lab_cm_10_list : List Nat := [0, 1, 2, 3]
def lab_cm_10 (i : Fin 4) : Nat := lab_cm_10_list.getD i.1 0
theorem j_10_compile_checked : ObeliskDictionary.countDistinctNat ccls_10_list = 16 ∧ ObeliskUnified.Covers ccls_10 cview_10 ∧ Reusable mach_cm_10 rec_cm_10 lab_cm_10 :=
  ⟨by decide, ⟨(fibre_iff ccls_10 cview_10).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def en_fns_11 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_11 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_inputs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_inputs.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_inputs (ObeliskDictionary.turnProfile modelD alg_ac (case_inputs.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_inputs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_inputs.getD s (fun (_ : Fin 4) => false)))))]
def mach_11 : Machine (Fin 16) (Fin 3) where
  enabled s a := (en_fns_11.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_11.getD a.1 (fun x => x)) s.1) % 16, Nat.mod_lt _ (by decide)⟩
def rec_11_list : List Nat := read_k
def rec_11 (i : Fin 16) : Nat := rec_11_list.getD i.1 0
def lab_11_list : List Nat := [0, 1, 2]
def lab_11 (i : Fin 3) : Nat := lab_11_list.getD i.1 0
theorem j_11_reuse_refuted : ¬ Reusable mach_11 rec_11 lab_11 :=
  reusable_not_of_witness ⟨0, by decide⟩ ⟨2, by decide⟩ ⟨1, by decide⟩ ⟨1, by decide⟩ rfl rfl rfl

def en_fns_12 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_12 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_inputs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_inputs.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_inputs (ObeliskDictionary.turnProfile modelD alg_ac (case_inputs.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_inputs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_inputs.getD s (fun (_ : Fin 4) => false)))))]
def mach_12 : Machine (Fin 16) (Fin 3) where
  enabled s a := (en_fns_12.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_12.getD a.1 (fun x => x)) s.1) % 16, Nat.mod_lt _ (by decide)⟩
def rec_12_list : List Nat := (ObeliskDictionary.packJointReadings [read_k, read_j, read_u] 16)
def rec_12 (i : Fin 16) : Nat := rec_12_list.getD i.1 0
def lab_12_list : List Nat := [0, 1, 2]
def lab_12 (i : Fin 3) : Nat := lab_12_list.getD i.1 0
theorem j_12_reuse_proved : Reusable mach_12 rec_12 lab_12 := checkReusable_sound rfl

def en_fns_13 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_13 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_inputs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_inputs.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_inputs (ObeliskDictionary.turnProfile modelD alg_ac (case_inputs.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_inputs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_inputs.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_inputs (ObeliskDictionary.turnProfile modelD alg_bc (case_inputs.getD s (fun (_ : Fin 4) => false)))))]
def mach_13 : Machine (Fin 16) (Fin 4) where
  enabled s a := (en_fns_13.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_13.getD a.1 (fun x => x)) s.1) % 16, Nat.mod_lt _ (by decide)⟩
def rec_13_list : List Nat := (ObeliskDictionary.packJointReadings [read_k, read_j, read_u] 16)
def rec_13 (i : Fin 16) : Nat := rec_13_list.getD i.1 0
def lab_13_list : List Nat := [0, 1, 2, 3]
def lab_13 (i : Fin 4) : Nat := lab_13_list.getD i.1 0
theorem j_13_reuse_refuted : ¬ Reusable mach_13 rec_13 lab_13 :=
  reusable_not_of_witness ⟨0, by decide⟩ ⟨1, by decide⟩ ⟨3, by decide⟩ ⟨3, by decide⟩ rfl rfl rfl

def en_fns_14 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_14 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_inputs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_inputs.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_inputs (ObeliskDictionary.turnProfile modelD alg_ac (case_inputs.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_inputs (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_inputs.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_inputs (ObeliskDictionary.turnProfile modelD alg_bc (case_inputs.getD s (fun (_ : Fin 4) => false)))))]
def mach_14 : Machine (Fin 16) (Fin 4) where
  enabled s a := (en_fns_14.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_14.getD a.1 (fun x => x)) s.1) % 16, Nat.mod_lt _ (by decide)⟩
def rec_14_list : List Nat := (ObeliskDictionary.packJointReadings [read_k, read_j, read_u, read_v] 16)
def rec_14 (i : Fin 16) : Nat := rec_14_list.getD i.1 0
def lab_14_list : List Nat := [0, 1, 2, 3]
def lab_14 (i : Fin 4) : Nat := lab_14_list.getD i.1 0
theorem j_14_reuse_proved : Reusable mach_14 rec_14 lab_14 := checkReusable_sound rfl

#print axioms modelD_valid
#print axioms alg_zz_verified
#print axioms alg_ab_verified
#print axioms alg_ac_verified
#print axioms alg_bc_verified
#print axioms alg_abc_verified
#print axioms alg_ad_verified
#print axioms alg_bd_verified
#print axioms alg_abd_verified
#print axioms alg_cd_verified
#print axioms alg_acd_verified
#print axioms alg_bcd_verified
#print axioms alg_abcd_verified
#print axioms alg_dcOne_verified
#print axioms alg_dcTwo_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_covers_refuted
#print axioms j_6_force_checked
#print axioms j_7_covers_refuted
#print axioms j_8_covers_proved
#print axioms j_9_compile_checked
#print axioms j_10_compile_checked
#print axioms j_11_reuse_refuted
#print axioms j_12_reuse_proved
#print axioms j_13_reuse_refuted
#print axioms j_14_reuse_proved
end Cert_Futures
