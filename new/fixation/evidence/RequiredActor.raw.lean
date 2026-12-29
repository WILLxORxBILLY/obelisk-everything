import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_RequiredActor
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_p : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true, false, false] := by decide

def alg_x : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_x_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x) = [true, false, true, false] := by decide

def alg_y : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_x (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_y_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_y) = [true, false, true, true] := by decide

def alg_o : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_o_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_o) = [false, false, false, false] := by decide

def alg_ac : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_ac_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ac) = [false, true, false, true] := by decide

def alg_ad : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_ad_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ad) = [false, true, true, false] := by decide

def alg_bc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_bc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bc) = [true, false, false, true] := by decide

def alg_cd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_cd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_cd) = [false, false, true, true] := by decide

def alg_pc : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_p (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_pc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pc) = [true, true, false, true] := by decide

def alg_pd : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_p (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_pd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pd) = [true, true, true, false] := by decide

def alg_acd : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_ac (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_acd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_acd) = [false, true, true, true] := by decide

def alg_pcd : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_p alg_cd)
theorem alg_pcd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pcd) = [true, true, true, true] := by decide

def case_partners : List (Fin 4 → Bool) := [alg_x, alg_y]

def case_byC : List (Fin 4 → Bool) := [(ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_x), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_y)]

def case_byP : List (Fin 4 → Bool) := [(ObeliskDictionary.produceProfile modelD alg_p alg_x), (ObeliskDictionary.produceProfile modelD alg_p alg_y)]

def case_actors : List (Fin 4 → Bool) := [alg_o, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), alg_p, alg_ac, alg_ad, alg_bc, alg_x, alg_cd, alg_pc, alg_pd, alg_acd, alg_y, alg_pcd]

def read_on : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_partners)

def read_seen : List Nat := (ObeliskDictionary.packJointReadings [read_on, (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_partners), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_partners)] 2)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_on read_on)

def read_label : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_partners)

def read_positiveX : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_x case_actors)

def read_positiveY : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_y case_actors)

def read_visibleP : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_actors)

def read_visibleB : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_actors)

def read_visibleC : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_actors)

def read_ab : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_visibleP read_visibleB) (ObeliskDictionary.changeNatLists read_visibleP read_visibleB))

def read_anySeen : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_ab read_visibleC) (ObeliskDictionary.changeNatLists read_ab read_visibleC))

def read_passes : List Nat := (ObeliskDictionary.otherNatLists read_positiveX (ObeliskDictionary.changeNatLists read_positiveX read_anySeen))

def fw_0_list : List Nat := read_zero
def fw_0 (i : Fin 2) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_on
def fq_0 (i : Fin 2) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := read_zero
def fw_1 (i : Fin 2) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_partners)
def fq_1 (i : Fin 2) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_2_list : List Nat := read_zero
def fw_2 (i : Fin 2) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_partners)
def fq_2 (i : Fin 2) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := read_zero
def fw_3 (i : Fin 2) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_byP)
def fq_3 (i : Fin 2) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_4_list : List Nat := read_zero
def fw_4 (i : Fin 2) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_byC)
def fq_4 (i : Fin 2) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := read_zero
def fw_5 (i : Fin 2) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_byC)
def fq_5 (i : Fin 2) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_6_list : List Nat := read_zero
def fw_6 (i : Fin 2) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_p case_byC)
def fq_6 (i : Fin 2) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_7_list : List Nat := read_zero
def fw_7 (i : Fin 2) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_label (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_byC))
def fq_7 (i : Fin 2) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_8_list : List Nat := read_zero
def fw_8 (i : Fin 2) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_label (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_byP))
def fq_8 (i : Fin 2) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_9_list : List Nat := read_seen
def r_9 (i : Fin 2) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := read_label
def q_9 (i : Fin 2) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_refuted : ¬ ObeliskUnified.Covers r_9 q_9 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_9 q_9).mpr h)

def ccls_10_list : List Nat := (ObeliskDictionary.compileNerodeClasses 2 read_seen [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_partners (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_partners.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_partners (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_partners.getD s (fun (_ : Fin 4) => false)))))])
def ccls_10 (i : Fin 2) : Nat := ccls_10_list.getD i.1 0
def cview_10_list : List Nat := read_seen
def cview_10 (i : Fin 2) : Nat := cview_10_list.getD i.1 0
def en_fns_cm_10 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_10 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_partners (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_partners.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_partners (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_partners.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_10 : Machine (Fin 2) (Fin 2) where
  enabled s a := (en_fns_cm_10.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_10.getD a.1 (fun x => x)) s.1) % 2, Nat.mod_lt _ (by decide)⟩
def rec_cm_10_list : List Nat := (ObeliskDictionary.compileNerodeClasses 2 read_seen [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_partners (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_partners.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_partners (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_partners.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_10 (i : Fin 2) : Nat := rec_cm_10_list.getD i.1 0
def lab_cm_10_list : List Nat := [0, 1]
def lab_cm_10 (i : Fin 2) : Nat := lab_cm_10_list.getD i.1 0
theorem j_10_compile_checked : ObeliskDictionary.countDistinctNat ccls_10_list = 1 ∧ ObeliskUnified.Covers ccls_10 cview_10 ∧ Reusable mach_cm_10 rec_cm_10 lab_cm_10 :=
  ⟨by decide, ⟨(fibre_iff ccls_10 cview_10).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def ccls_11_list : List Nat := (ObeliskDictionary.compileNerodeClasses 2 read_label [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_partners (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_partners.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_partners (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_partners.getD s (fun (_ : Fin 4) => false)))))])
def ccls_11 (i : Fin 2) : Nat := ccls_11_list.getD i.1 0
def cview_11_list : List Nat := read_label
def cview_11 (i : Fin 2) : Nat := cview_11_list.getD i.1 0
def en_fns_cm_11 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_11 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_partners (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_partners.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_partners (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_partners.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_11 : Machine (Fin 2) (Fin 2) where
  enabled s a := (en_fns_cm_11.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_11.getD a.1 (fun x => x)) s.1) % 2, Nat.mod_lt _ (by decide)⟩
def rec_cm_11_list : List Nat := (ObeliskDictionary.compileNerodeClasses 2 read_label [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_partners (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_partners.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_partners (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (case_partners.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_11 (i : Fin 2) : Nat := rec_cm_11_list.getD i.1 0
def lab_cm_11_list : List Nat := [0, 1]
def lab_cm_11 (i : Fin 2) : Nat := lab_cm_11_list.getD i.1 0
theorem j_11_compile_checked : ObeliskDictionary.countDistinctNat ccls_11_list = 2 ∧ ObeliskUnified.Covers ccls_11 cview_11 ∧ Reusable mach_cm_11 rec_cm_11 lab_cm_11 :=
  ⟨by decide, ⟨(fibre_iff ccls_11 cview_11).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def fw_12_list : List Nat := read_passes
def fw_12 (i : Fin 16) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := read_positiveY
def fq_12 (i : Fin 16) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 1 fq_12 = (ObeliskDictionary.ForceVal.forcedTrue 3) := by decide

def fw_13_list : List Nat := read_passes
def fw_13 (i : Fin 16) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := read_visibleP
def fq_13 (i : Fin 16) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 1 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 3) := by decide

def fw_14_list : List Nat := read_passes
def fw_14 (i : Fin 16) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := read_visibleB
def fq_14 (i : Fin 16) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 1 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 3) := by decide

def fw_15_list : List Nat := read_passes
def fw_15 (i : Fin 16) : Nat := fw_15_list.getD i.1 0
def fq_15_nat_list : List Nat := read_visibleC
def fq_15 (i : Fin 16) : Bool := (fq_15_nat_list.getD i.1 0) != 0
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 1 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 3) := by decide

def fw_16_list : List Nat := read_passes
def fw_16 (i : Fin 16) : Nat := fw_16_list.getD i.1 0
def fq_16_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_actors)
def fq_16 (i : Fin 16) : Bool := (fq_16_nat_list.getD i.1 0) != 0
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 1 fq_16 = (ObeliskDictionary.ForceVal.forcedTrue 3) := by decide

def fw_17_list : List Nat := read_anySeen
def fw_17 (i : Fin 16) : Nat := fw_17_list.getD i.1 0
def fq_17_nat_list : List Nat := read_positiveX
def fq_17 (i : Fin 16) : Bool := (fq_17_nat_list.getD i.1 0) != 0
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 0 fq_17 = (ObeliskDictionary.ForceVal.free 0 3) := by decide

#print axioms modelD_valid
#print axioms alg_p_verified
#print axioms alg_x_verified
#print axioms alg_y_verified
#print axioms alg_o_verified
#print axioms alg_ac_verified
#print axioms alg_ad_verified
#print axioms alg_bc_verified
#print axioms alg_cd_verified
#print axioms alg_pc_verified
#print axioms alg_pd_verified
#print axioms alg_acd_verified
#print axioms alg_pcd_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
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
#print axioms j_17_force_checked
end Cert_RequiredActor
