import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Separate
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_o : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_o_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_o) = [false, false, false, false] := by decide

def alg_ab : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_ab_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ab) = [true, true, false, false] := by decide

def alg_cd : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_cd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_cd) = [false, false, true, true] := by decide

def alg_x : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_x_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x) = [false, true, false, true] := by decide

def case_bank : List (Fin 4 → Bool) := [alg_o, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_ab, (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), alg_cd]

def case_mixed : List (Fin 4 → Bool) := [alg_x, (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_x))]

def case_outA : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))))]

def case_outB : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))))]

def case_outC : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))))]

def case_outD : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))))]

def case_inA : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))]

def case_inB : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))]

def case_inC : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))]

def case_inD : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))]

def read_local : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_bank), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_bank), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_bank), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_bank)] 7)

def read_gate : List Nat := (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_bank) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_bank))

def read_quiet : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_o case_inA)

def ccls_0_list : List Nat := (ObeliskDictionary.compileNerodeClasses 7 read_local [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_bank (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_bank.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_bank (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_bank.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_bank (ObeliskDictionary.produceProfile modelD alg_ab (case_bank.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_bank (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_bank.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_bank (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_bank.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_bank (ObeliskDictionary.produceProfile modelD alg_cd (case_bank.getD s (fun (_ : Fin 4) => false)))))])
def ccls_0 (i : Fin 7) : Nat := ccls_0_list.getD i.1 0
def cview_0_list : List Nat := read_local
def cview_0 (i : Fin 7) : Nat := cview_0_list.getD i.1 0
def en_fns_cm_0 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_0 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_bank (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_bank.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_bank (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_bank.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_bank (ObeliskDictionary.produceProfile modelD alg_ab (case_bank.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_bank (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_bank.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_bank (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_bank.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_bank (ObeliskDictionary.produceProfile modelD alg_cd (case_bank.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_0 : Machine (Fin 7) (Fin 6) where
  enabled s a := (en_fns_cm_0.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_0.getD a.1 (fun x => x)) s.1) % 7, Nat.mod_lt _ (by decide)⟩
def rec_cm_0_list : List Nat := (ObeliskDictionary.compileNerodeClasses 7 read_local [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_bank (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_bank.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_bank (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_bank.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_bank (ObeliskDictionary.produceProfile modelD alg_ab (case_bank.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_bank (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_bank.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_bank (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_bank.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_bank (ObeliskDictionary.produceProfile modelD alg_cd (case_bank.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_0 (i : Fin 7) : Nat := rec_cm_0_list.getD i.1 0
def lab_cm_0_list : List Nat := [0, 1, 2, 3, 4, 5]
def lab_cm_0 (i : Fin 6) : Nat := lab_cm_0_list.getD i.1 0
theorem j_0_compile_checked : ObeliskDictionary.countDistinctNat ccls_0_list = 7 ∧ ObeliskUnified.Covers ccls_0 cview_0 ∧ Reusable mach_cm_0 rec_cm_0 lab_cm_0 :=
  ⟨by decide, ⟨(fibre_iff ccls_0 cview_0).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def en_fns_1 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_1 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_bank (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_bank.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_bank (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_bank.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_bank (ObeliskDictionary.turnProfile modelD alg_ab (case_bank.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_bank (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_bank.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_bank (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_bank.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_bank (ObeliskDictionary.turnProfile modelD alg_cd (case_bank.getD s (fun (_ : Fin 4) => false)))))]
def mach_1 : Machine (Fin 7) (Fin 6) where
  enabled s a := (en_fns_1.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_1.getD a.1 (fun x => x)) s.1) % 7, Nat.mod_lt _ (by decide)⟩
def rec_1_list : List Nat := read_local
def rec_1 (i : Fin 7) : Nat := rec_1_list.getD i.1 0
def lab_1_list : List Nat := [0, 1, 2, 3, 4, 5]
def lab_1 (i : Fin 6) : Nat := lab_1_list.getD i.1 0
theorem j_1_reuse_proved : Reusable mach_1 rec_1 lab_1 := checkReusable_sound rfl

def fw_2_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_o case_bank)
def fw_2 (i : Fin 7) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := read_gate
def fq_2 (i : Fin 7) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_o case_mixed)
def fw_3 (i : Fin 2) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_mixed) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_mixed))
def fq_3 (i : Fin 2) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_4_list : List Nat := read_quiet
def fw_4 (i : Fin 1) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_outA) (ObeliskDictionary.compareProfileCases modelD alg_x case_inA))
def fq_4 (i : Fin 1) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := read_quiet
def fw_5 (i : Fin 1) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_outB) (ObeliskDictionary.compareProfileCases modelD alg_x case_inB))
def fq_5 (i : Fin 1) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := read_quiet
def fw_6 (i : Fin 1) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_outC) (ObeliskDictionary.compareProfileCases modelD alg_x case_inC))
def fq_6 (i : Fin 1) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := read_quiet
def fw_7 (i : Fin 1) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_outD) (ObeliskDictionary.compareProfileCases modelD alg_x case_inD))
def fq_7 (i : Fin 1) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms modelD_valid
#print axioms alg_o_verified
#print axioms alg_ab_verified
#print axioms alg_cd_verified
#print axioms alg_x_verified
#print axioms j_0_compile_checked
#print axioms j_1_reuse_proved
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
end Cert_Separate
