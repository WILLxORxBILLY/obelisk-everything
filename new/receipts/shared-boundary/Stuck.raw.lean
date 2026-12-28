import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Stuck
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_ac : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_ac_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ac) = [false, true, false, true] := by decide

def alg_s : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_s_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_s) = [true, false, true, false] := by decide

def alg_t : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_s alg_ac)
theorem alg_t_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t) = [true, true, true, true] := by decide

def case_starts : List (Fin 4 → Bool) := [alg_ac, (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))]

def case_once : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_s alg_ac), (ObeliskDictionary.turnProfile modelD alg_s (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))]

def case_twice : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_s (ObeliskDictionary.turnProfile modelD alg_s alg_ac)), (ObeliskDictionary.turnProfile modelD alg_s (ObeliskDictionary.turnProfile modelD alg_s (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))))]

def case_changed : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_t (ObeliskDictionary.turnProfile modelD alg_s alg_ac)), (ObeliskDictionary.turnProfile modelD alg_t (ObeliskDictionary.turnProfile modelD alg_s (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))))]

def read_u : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_starts)

def read_q : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_starts)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_u read_u)

def fw_0_list : List Nat := read_zero
def fw_0 (i : Fin 2) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_u
def fq_0 (i : Fin 2) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := read_u
def fw_1 (i : Fin 2) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := read_q
def fq_1 (i : Fin 2) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_2_list : List Nat := read_zero
def fw_2 (i : Fin 2) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_s case_starts)
def fq_2 (i : Fin 2) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def ccls_3_list : List Nat := (ObeliskDictionary.compileNerodeClasses 2 read_u [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_starts (ObeliskDictionary.turnProfile modelD alg_s (case_starts.getD s (fun (_ : Fin 4) => false)))))])
def ccls_3 (i : Fin 2) : Nat := ccls_3_list.getD i.1 0
def cview_3_list : List Nat := read_u
def cview_3 (i : Fin 2) : Nat := cview_3_list.getD i.1 0
def en_fns_cm_3 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_3 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_starts (ObeliskDictionary.turnProfile modelD alg_s (case_starts.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_3 : Machine (Fin 2) (Fin 1) where
  enabled s a := (en_fns_cm_3.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_3.getD a.1 (fun x => x)) s.1) % 2, Nat.mod_lt _ (by decide)⟩
def rec_cm_3_list : List Nat := (ObeliskDictionary.compileNerodeClasses 2 read_u [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_starts (ObeliskDictionary.turnProfile modelD alg_s (case_starts.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_3 (i : Fin 2) : Nat := rec_cm_3_list.getD i.1 0
def lab_cm_3_list : List Nat := [0]
def lab_cm_3 (i : Fin 1) : Nat := lab_cm_3_list.getD i.1 0
theorem j_3_compile_checked : ObeliskDictionary.countDistinctNat ccls_3_list = 1 ∧ ObeliskUnified.Covers ccls_3 cview_3 ∧ Reusable mach_cm_3 rec_cm_3 lab_cm_3 :=
  ⟨by decide, ⟨(fibre_iff ccls_3 cview_3).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def r_4_list : List Nat := (ObeliskDictionary.compileNerodeClasses 2 read_u [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_starts (ObeliskDictionary.turnProfile modelD alg_s (case_starts.getD s (fun (_ : Fin 4) => false)))))])
def r_4 (i : Fin 2) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := read_q
def q_4 (i : Fin 2) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def r_5_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_once), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_twice)] 2)
def r_5 (i : Fin 2) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := read_q
def q_5 (i : Fin 2) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def r_6_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_changed)
def r_6 (i : Fin 2) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := read_q
def q_6 (i : Fin 2) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_proved : ObeliskUnified.Covers r_6 q_6 := (fibre_iff r_6 q_6).mp (checkFibre_sound rfl)

def fw_7_list : List Nat := read_zero
def fw_7 (i : Fin 2) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_changed) read_q)
def fq_7 (i : Fin 2) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms modelD_valid
#print axioms alg_ac_verified
#print axioms alg_s_verified
#print axioms alg_t_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_compile_checked
#print axioms j_4_covers_refuted
#print axioms j_5_covers_refuted
#print axioms j_6_covers_proved
#print axioms j_7_force_checked
end Cert_Stuck
