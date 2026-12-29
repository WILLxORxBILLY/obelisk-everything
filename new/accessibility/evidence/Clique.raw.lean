import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Clique
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, true, true], [true, false, true, true], [true, true, false, true], [true, true, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_ab : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_ab_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ab) = [true, true, false, false] := by decide

def alg_ac : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_ac_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ac) = [true, false, true, false] := by decide

def alg_ad : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_ad_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ad) = [true, false, false, true] := by decide

def alg_bc : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_bc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bc) = [false, true, true, false] := by decide

def alg_bd : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_bd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bd) = [false, true, false, true] := by decide

def alg_cd : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_cd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_cd) = [false, false, true, true] := by decide

def alg_z : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_ab alg_cd)
theorem alg_z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z) = [true, true, true, true] := by decide

def alg_za : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_z (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_za_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_za) = [true, false, false, false] := by decide

def case_portList : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))]

def case_pool : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), alg_ab, alg_ac, alg_ad, alg_bc, alg_bd, alg_cd, alg_z, alg_za]

def case_live : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), alg_ab, alg_ac, alg_ad, alg_bc, alg_bd, alg_cd]

def read_hits : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_z case_portList)

def read_nilbit : List Nat := (ObeliskDictionary.otherNatLists read_hits read_hits)

def read_ra : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_pool)

def read_rb : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_pool)

def read_rc : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_pool)

def read_rd : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_pool)

def read_sum : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_ra read_rb) (ObeliskDictionary.otherNatLists read_rc read_rd))

def read_pairs : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_ra read_rb) (ObeliskDictionary.changeNatLists read_rc read_rd)) (ObeliskDictionary.changeNatLists (ObeliskDictionary.otherNatLists read_ra read_rb) (ObeliskDictionary.otherNatLists read_rc read_rd)))

def read_ca : List Nat := (ObeliskDictionary.otherNatLists read_ra read_sum)

def read_cb : List Nat := (ObeliskDictionary.otherNatLists read_rb read_sum)

def read_cc : List Nat := (ObeliskDictionary.otherNatLists read_rc read_sum)

def read_cD : List Nat := (ObeliskDictionary.otherNatLists read_rd read_sum)

def read_quad : List Nat := (ObeliskDictionary.otherNatLists read_sum (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_ca read_cb) (ObeliskDictionary.changeNatLists read_cc read_cD)) (ObeliskDictionary.changeNatLists (ObeliskDictionary.otherNatLists read_ca read_cb) (ObeliskDictionary.otherNatLists read_cc read_cD))))

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_ra read_ra)

def read_local : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_live)

def fw_0_list : List Nat := read_nilbit
def fw_0 (i : Fin 4) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_hits
def fq_0 (i : Fin 4) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := read_zero
def fw_1 (i : Fin 12) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_sum (ObeliskDictionary.compareProfileCases modelD alg_z case_pool))
def fq_1 (i : Fin 12) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := read_zero
def fw_2 (i : Fin 12) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := read_quad
def fq_2 (i : Fin 12) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.free 10 0) := by decide

def fw_3_list : List Nat := read_quad
def fw_3 (i : Fin 12) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := read_ra
def fq_3 (i : Fin 12) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 10) := by decide

def fw_4_list : List Nat := read_quad
def fw_4 (i : Fin 12) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := read_rb
def fq_4 (i : Fin 12) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.free 11 10) := by decide

def r_5_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_z case_pool)
def r_5 (i : Fin 12) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := read_quad
def q_5 (i : Fin 12) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 12)) (y := (⟨11, by decide⟩ : Fin 12)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def ccls_6_list : List Nat := (ObeliskDictionary.compileNerodeClasses 10 read_local [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_live.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_live.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_live.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_live.getD s (fun (_ : Fin 4) => false)))))])
def ccls_6 (i : Fin 10) : Nat := ccls_6_list.getD i.1 0
def cview_6_list : List Nat := read_local
def cview_6 (i : Fin 10) : Nat := cview_6_list.getD i.1 0
def en_fns_cm_6 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_6 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_live.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_live.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_live.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_live.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_6 : Machine (Fin 10) (Fin 4) where
  enabled s a := (en_fns_cm_6.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_6.getD a.1 (fun x => x)) s.1) % 10, Nat.mod_lt _ (by decide)⟩
def rec_cm_6_list : List Nat := (ObeliskDictionary.compileNerodeClasses 10 read_local [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_live.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (case_live.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_live.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_live (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (case_live.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_6 (i : Fin 10) : Nat := rec_cm_6_list.getD i.1 0
def lab_cm_6_list : List Nat := [0, 1, 2, 3]
def lab_cm_6 (i : Fin 4) : Nat := lab_cm_6_list.getD i.1 0
theorem j_6_compile_checked : ObeliskDictionary.countDistinctNat ccls_6_list = 10 ∧ ObeliskUnified.Covers ccls_6 cview_6 ∧ Reusable mach_cm_6 rec_cm_6 lab_cm_6 :=
  ⟨by decide, ⟨(fibre_iff ccls_6 cview_6).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

#print axioms modelD_valid
#print axioms alg_ab_verified
#print axioms alg_ac_verified
#print axioms alg_ad_verified
#print axioms alg_bc_verified
#print axioms alg_bd_verified
#print axioms alg_cd_verified
#print axioms alg_z_verified
#print axioms alg_za_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_covers_refuted
#print axioms j_6_compile_checked
end Cert_Clique
