import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Compound
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_u : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_u_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_u) = [false, true, false, true] := by decide

def alg_v : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_v_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v) = [true, false, false, true] := by decide

def alg_p : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_u alg_v)
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true, false, false] := by decide

def case_factors : List (Fin 4 → Bool) := [alg_u, alg_v]

def case_checks : List (Fin 4 → Bool) := [alg_p, alg_p]

def case_next : List (Fin 4 → Bool) := [(ObeliskDictionary.produceProfile modelD alg_p alg_u), (ObeliskDictionary.produceProfile modelD alg_p alg_v)]

def case_actors : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))]

def case_fromU : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_u), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_u), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_u), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_u)]

def case_fromV : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_v), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_v), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_v), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_v)]

def read_seen : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_factors)

def read_mark : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_u case_factors)

def read_z : List Nat := (ObeliskDictionary.otherNatLists read_seen read_seen)

def read_hitU : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_u case_actors)

def read_hitV : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_v case_actors)

def read_hitP : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_actors)

def read_afterU : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_fromU)

def read_afterV : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_fromV)

def read_diff : List Nat := (ObeliskDictionary.otherNatLists read_afterU read_afterV)

def fw_0_list : List Nat := read_z
def fw_0 (i : Fin 2) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_seen
def fq_0 (i : Fin 2) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := read_z
def fw_1 (i : Fin 2) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_u case_factors) (ObeliskDictionary.compareProfileCases modelD alg_v case_factors))
def fq_1 (i : Fin 2) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_2_list : List Nat := read_z
def fw_2 (i : Fin 2) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_mark read_seen)
def fq_2 (i : Fin 2) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.free 1 0) := by decide

def fw_3_list : List Nat := read_z
def fw_3 (i : Fin 2) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_checks) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_checks))
def fq_3 (i : Fin 2) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_4_list : List Nat := read_z
def fw_4 (i : Fin 2) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_checks) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_checks))
def fq_4 (i : Fin 2) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_5_list : List Nat := read_seen
def fw_5 (i : Fin 2) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_u case_next)
def fq_5 (i : Fin 2) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.free 1 0) := by decide

def fw_6_list : List Nat := read_seen
def fw_6 (i : Fin 2) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_u case_next) read_mark)
def fq_6 (i : Fin 2) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 1 fq_6 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def ccls_7_list : List Nat := (ObeliskDictionary.compileNerodeClasses 2 read_seen [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_factors (ObeliskDictionary.turnProfile modelD alg_p (case_factors.getD s (fun (_ : Fin 4) => false)))))])
def ccls_7 (i : Fin 2) : Nat := ccls_7_list.getD i.1 0
def cview_7_list : List Nat := read_seen
def cview_7 (i : Fin 2) : Nat := cview_7_list.getD i.1 0
def en_fns_cm_7 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_7 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_factors (ObeliskDictionary.turnProfile modelD alg_p (case_factors.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_7 : Machine (Fin 2) (Fin 1) where
  enabled s a := (en_fns_cm_7.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_7.getD a.1 (fun x => x)) s.1) % 2, Nat.mod_lt _ (by decide)⟩
def rec_cm_7_list : List Nat := (ObeliskDictionary.compileNerodeClasses 2 read_seen [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_factors (ObeliskDictionary.turnProfile modelD alg_p (case_factors.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_7 (i : Fin 2) : Nat := rec_cm_7_list.getD i.1 0
def lab_cm_7_list : List Nat := [0]
def lab_cm_7 (i : Fin 1) : Nat := lab_cm_7_list.getD i.1 0
theorem j_7_compile_checked : ObeliskDictionary.countDistinctNat ccls_7_list = 1 ∧ ObeliskUnified.Covers ccls_7 cview_7 ∧ Reusable mach_cm_7 rec_cm_7 lab_cm_7 :=
  ⟨by decide, ⟨(fibre_iff ccls_7 cview_7).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def pr_8_list : List Nat := (ObeliskDictionary.packJointReadings [read_hitU, read_hitV] 4)
def pr_8 (i : Fin 4) : Nat := pr_8_list.getD i.1 0
def pid_8 (i : Fin 4) : Nat := i.1
theorem j_8_perp_checked : ObeliskUnified.Covers pr_8 pid_8 := (fibre_iff pr_8 pid_8).mp (checkFibre_sound rfl)

def fw_9_list : List Nat := read_hitP
def fw_9 (i : Fin 4) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_hitU read_hitV)
def fq_9 (i : Fin 4) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_10_list : List Nat := read_hitP
def fw_10 (i : Fin 4) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_hitU read_hitV)
def fq_10 (i : Fin 4) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 1 fq_10 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def fw_11_list : List Nat := read_hitP
def fw_11 (i : Fin 4) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := read_diff
def fq_11 (i : Fin 4) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := read_hitP
def fw_12 (i : Fin 4) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := read_diff
def fq_12 (i : Fin 4) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 1 fq_12 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def fw_13_list : List Nat := (ObeliskDictionary.changeNatLists read_hitU read_hitV)
def fw_13 (i : Fin 4) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := read_diff
def fq_13 (i : Fin 4) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 1 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_14_list : List Nat := read_diff
def fw_14 (i : Fin 4) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := (ObeliskDictionary.changeNatLists read_hitU read_hitV)
def fq_14 (i : Fin 4) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 1 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 2) := by decide

def fw_15_list : List Nat := read_diff
def fw_15 (i : Fin 4) : Nat := fw_15_list.getD i.1 0
def fq_15_nat_list : List Nat := read_hitU
def fq_15 (i : Fin 4) : Bool := (fq_15_nat_list.getD i.1 0) != 0
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 1 fq_15 = (ObeliskDictionary.ForceVal.free 2 3) := by decide

def fw_16_list : List Nat := read_diff
def fw_16 (i : Fin 4) : Nat := fw_16_list.getD i.1 0
def fq_16_nat_list : List Nat := read_hitV
def fq_16 (i : Fin 4) : Bool := (fq_16_nat_list.getD i.1 0) != 0
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 1 fq_16 = (ObeliskDictionary.ForceVal.free 3 2) := by decide

#print axioms modelD_valid
#print axioms alg_u_verified
#print axioms alg_v_verified
#print axioms alg_p_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_compile_checked
#print axioms j_8_perp_checked
#print axioms j_9_force_checked
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_force_checked
#print axioms j_13_force_checked
#print axioms j_14_force_checked
#print axioms j_15_force_checked
#print axioms j_16_force_checked
end Cert_Compound
