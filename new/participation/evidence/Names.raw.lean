import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Names
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_q : Fin 2 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_q_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_q) = [true, true] := by decide

def alg_r : Fin 2 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_r_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r) = [true, true] := by decide

def case_birth : List (Fin 2 → Bool) := [alg_q, alg_r]

def case_left : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]

def case_right : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))]

def case_first : List (Fin 2 → Bool) := [(ObeliskDictionary.produceProfile modelD alg_q (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.produceProfile modelD alg_r (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))]

def case_second : List (Fin 2 → Bool) := [(ObeliskDictionary.produceProfile modelD alg_q (ObeliskDictionary.produceProfile modelD alg_q (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))), (ObeliskDictionary.produceProfile modelD alg_r (ObeliskDictionary.produceProfile modelD alg_r (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))))]

def case_live : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]

def case_allPositive : List (Fin 2 → Bool) := [alg_q, alg_r, (ObeliskDictionary.produceProfile modelD alg_q (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_q), (ObeliskDictionary.produceProfile modelD alg_q (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_q)]

def case_front : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_q, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_q, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]

def case_back : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_q, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_q]

def read_namedSide : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_left)

def read_self : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_q case_birth)

def read_full : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_birth), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_birth)] 2)

def read_initial : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_right)

def read_local : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_q case_live)

def read_noQ : List Nat := (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD alg_q case_front) (ObeliskDictionary.compareProfileCases modelD alg_q case_back))

def read_on : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_q case_allPositive)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_on read_on)

def fw_0_list : List Nat := read_namedSide
def fw_0 (i : Fin 2) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_initial
def fq_0 (i : Fin 2) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := read_namedSide
def fw_1 (i : Fin 2) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := read_initial
def fq_1 (i : Fin 2) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_2_list : List Nat := read_self
def fw_2 (i : Fin 2) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_birth)
def fq_2 (i : Fin 2) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_3_list : List Nat := read_self
def fw_3 (i : Fin 2) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_birth)
def fq_3 (i : Fin 2) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def r_4_list : List Nat := read_full
def r_4 (i : Fin 2) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := read_namedSide
def q_4 (i : Fin 2) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def fw_5_list : List Nat := read_self
def fw_5 (i : Fin 2) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_first)
def fq_5 (i : Fin 2) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_6_list : List Nat := read_self
def fw_6 (i : Fin 2) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_first)
def fq_6 (i : Fin 2) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := read_self
def fw_7 (i : Fin 2) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_second)
def fq_7 (i : Fin 2) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := read_self
def fw_8 (i : Fin 2) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_second)
def fq_8 (i : Fin 2) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def r_9_list : List Nat := (ObeliskDictionary.packJointReadings [read_full, (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_first), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_second)] 2)
def r_9 (i : Fin 2) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := read_namedSide
def q_9 (i : Fin 2) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_refuted : ¬ ObeliskUnified.Covers r_9 q_9 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_9 q_9).mpr h)

def ccls_10_list : List Nat := (ObeliskDictionary.compileNerodeClasses 2 read_local [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.produceProfile modelD alg_q (case_live.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.produceProfile modelD alg_r (case_live.getD s (fun (_ : Fin 2) => false)))))])
def ccls_10 (i : Fin 2) : Nat := ccls_10_list.getD i.1 0
def cview_10_list : List Nat := read_local
def cview_10 (i : Fin 2) : Nat := cview_10_list.getD i.1 0
def en_fns_cm_10 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_10 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.produceProfile modelD alg_q (case_live.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.produceProfile modelD alg_r (case_live.getD s (fun (_ : Fin 2) => false)))))]
def mach_cm_10 : Machine (Fin 2) (Fin 2) where
  enabled s a := (en_fns_cm_10.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_10.getD a.1 (fun x => x)) s.1) % 2, Nat.mod_lt _ (by decide)⟩
def rec_cm_10_list : List Nat := (ObeliskDictionary.compileNerodeClasses 2 read_local [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.produceProfile modelD alg_q (case_live.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.produceProfile modelD alg_r (case_live.getD s (fun (_ : Fin 2) => false)))))])
def rec_cm_10 (i : Fin 2) : Nat := rec_cm_10_list.getD i.1 0
def lab_cm_10_list : List Nat := [0, 1]
def lab_cm_10 (i : Fin 2) : Nat := lab_cm_10_list.getD i.1 0
theorem j_10_compile_checked : ObeliskDictionary.countDistinctNat ccls_10_list = 1 ∧ ObeliskUnified.Covers ccls_10 cview_10 ∧ Reusable mach_cm_10 rec_cm_10 lab_cm_10 :=
  ⟨by decide, ⟨(fibre_iff ccls_10 cview_10).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def ccls_11_list : List Nat := (ObeliskDictionary.compileNerodeClasses 2 (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_live) [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.produceProfile modelD alg_q (case_live.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.produceProfile modelD alg_r (case_live.getD s (fun (_ : Fin 2) => false)))))])
def ccls_11 (i : Fin 2) : Nat := ccls_11_list.getD i.1 0
def cview_11_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_live)
def cview_11 (i : Fin 2) : Nat := cview_11_list.getD i.1 0
def en_fns_cm_11 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_11 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.produceProfile modelD alg_q (case_live.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.produceProfile modelD alg_r (case_live.getD s (fun (_ : Fin 2) => false)))))]
def mach_cm_11 : Machine (Fin 2) (Fin 2) where
  enabled s a := (en_fns_cm_11.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_11.getD a.1 (fun x => x)) s.1) % 2, Nat.mod_lt _ (by decide)⟩
def rec_cm_11_list : List Nat := (ObeliskDictionary.compileNerodeClasses 2 (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_live) [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.produceProfile modelD alg_q (case_live.getD s (fun (_ : Fin 2) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.produceProfile modelD alg_r (case_live.getD s (fun (_ : Fin 2) => false)))))])
def rec_cm_11 (i : Fin 2) : Nat := rec_cm_11_list.getD i.1 0
def lab_cm_11_list : List Nat := [0, 1]
def lab_cm_11 (i : Fin 2) : Nat := lab_cm_11_list.getD i.1 0
theorem j_11_compile_checked : ObeliskDictionary.countDistinctNat ccls_11_list = 2 ∧ ObeliskUnified.Covers ccls_11 cview_11 ∧ Reusable mach_cm_11 rec_cm_11 lab_cm_11 :=
  ⟨by decide, ⟨(fibre_iff ccls_11 cview_11).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def fw_12_list : List Nat := read_noQ
def fw_12 (i : Fin 6) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := read_on
def fq_12 (i : Fin 6) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 1 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_13_list : List Nat := read_noQ
def fw_13 (i : Fin 6) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := read_on
def fq_13 (i : Fin 6) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def fw_14_list : List Nat := read_zero
def fw_14 (i : Fin 6) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_noQ read_on)
def fq_14 (i : Fin 6) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_15_list : List Nat := read_noQ
def fw_15 (i : Fin 6) : Nat := fw_15_list.getD i.1 0
def fq_15_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_allPositive)
def fq_15 (i : Fin 6) : Bool := (fq_15_nat_list.getD i.1 0) != 0
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 1 fq_15 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_16_list : List Nat := read_noQ
def fw_16 (i : Fin 6) : Nat := fw_16_list.getD i.1 0
def fq_16_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_allPositive)
def fq_16 (i : Fin 6) : Bool := (fq_16_nat_list.getD i.1 0) != 0
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 1 fq_16 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

#print axioms modelD_valid
#print axioms alg_q_verified
#print axioms alg_r_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_covers_refuted
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_covers_refuted
#print axioms j_10_compile_checked
#print axioms j_11_compile_checked
#print axioms j_12_force_checked
#print axioms j_13_force_checked
#print axioms j_14_force_checked
#print axioms j_15_force_checked
#print axioms j_16_force_checked
end Cert_Names
