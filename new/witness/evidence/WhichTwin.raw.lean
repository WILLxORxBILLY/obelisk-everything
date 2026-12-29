import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_WhichTwin
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_p : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true, false, false] := by decide

def alg_t : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_p (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_t_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t) = [true, true, false, true] := by decide

def alg_x : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_p)
theorem alg_x_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x) = [false, true, false, false] := by decide

def alg_mid : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_p alg_x)
theorem alg_mid_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_mid) = [true, false, false, false] := by decide

def alg_q : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_t alg_mid)
theorem alg_q_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_q) = [false, true, false, true] := by decide

def alg_gap : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_x alg_q)
theorem alg_gap_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_gap) = [false, false, false, true] := by decide

def alg_da : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_da_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_da) = [false, true, true, false] := by decide

def alg_db : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_db_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_db) = [true, false, true, false] := by decide

def alg_dp : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_p)
theorem alg_dp_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dp) = [true, true, true, false] := by decide

def alg_dc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_dc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dc) = [false, false, true, true] := by decide

def alg_dca : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_dc (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_dca_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dca) = [false, true, true, true] := by decide

def alg_dcb : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_dc (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_dcb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dcb) = [true, false, true, true] := by decide

def alg_dcp : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_dc alg_p)
theorem alg_dcp_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dcp) = [true, true, true, true] := by decide

def case_partner : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), alg_db, alg_da, alg_dp, alg_dc, alg_dcb, alg_dca, alg_dcp]

def case_forward : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_q (ObeliskDictionary.turnProfile modelD alg_x (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_q (ObeliskDictionary.turnProfile modelD alg_x alg_db)), (ObeliskDictionary.turnProfile modelD alg_q (ObeliskDictionary.turnProfile modelD alg_x alg_da)), (ObeliskDictionary.turnProfile modelD alg_q (ObeliskDictionary.turnProfile modelD alg_x alg_dp)), (ObeliskDictionary.turnProfile modelD alg_q (ObeliskDictionary.turnProfile modelD alg_x alg_dc)), (ObeliskDictionary.turnProfile modelD alg_q (ObeliskDictionary.turnProfile modelD alg_x alg_dcb)), (ObeliskDictionary.turnProfile modelD alg_q (ObeliskDictionary.turnProfile modelD alg_x alg_dca)), (ObeliskDictionary.turnProfile modelD alg_q (ObeliskDictionary.turnProfile modelD alg_x alg_dcp))]

def case_backward : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_x (ObeliskDictionary.turnProfile modelD alg_q (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_x (ObeliskDictionary.turnProfile modelD alg_q alg_db)), (ObeliskDictionary.turnProfile modelD alg_x (ObeliskDictionary.turnProfile modelD alg_q alg_da)), (ObeliskDictionary.turnProfile modelD alg_x (ObeliskDictionary.turnProfile modelD alg_q alg_dp)), (ObeliskDictionary.turnProfile modelD alg_x (ObeliskDictionary.turnProfile modelD alg_q alg_dc)), (ObeliskDictionary.turnProfile modelD alg_x (ObeliskDictionary.turnProfile modelD alg_q alg_dcb)), (ObeliskDictionary.turnProfile modelD alg_x (ObeliskDictionary.turnProfile modelD alg_q alg_dca)), (ObeliskDictionary.turnProfile modelD alg_x (ObeliskDictionary.turnProfile modelD alg_q alg_dcp))]

def case_expected : List (Fin 4 → Bool) := [(ObeliskDictionary.produceProfile modelD alg_q (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), (ObeliskDictionary.produceProfile modelD alg_x alg_db), (ObeliskDictionary.produceProfile modelD alg_q alg_da), (ObeliskDictionary.produceProfile modelD alg_x alg_dp), (ObeliskDictionary.produceProfile modelD alg_q alg_dc), (ObeliskDictionary.produceProfile modelD alg_x alg_dcb), (ObeliskDictionary.produceProfile modelD alg_q alg_dca), (ObeliskDictionary.produceProfile modelD alg_x alg_dcp)]

def case_lost : List (Fin 4 → Bool) := [(ObeliskDictionary.produceProfile modelD alg_q (ObeliskDictionary.produceProfile modelD alg_x (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.produceProfile modelD alg_q (ObeliskDictionary.produceProfile modelD alg_x alg_db)), (ObeliskDictionary.produceProfile modelD alg_q (ObeliskDictionary.produceProfile modelD alg_x alg_da)), (ObeliskDictionary.produceProfile modelD alg_q (ObeliskDictionary.produceProfile modelD alg_x alg_dp)), (ObeliskDictionary.produceProfile modelD alg_q (ObeliskDictionary.produceProfile modelD alg_x alg_dc)), (ObeliskDictionary.produceProfile modelD alg_q (ObeliskDictionary.produceProfile modelD alg_x alg_dcb)), (ObeliskDictionary.produceProfile modelD alg_q (ObeliskDictionary.produceProfile modelD alg_x alg_dca)), (ObeliskDictionary.produceProfile modelD alg_q (ObeliskDictionary.produceProfile modelD alg_x alg_dcp))]

def read_g : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_gap case_partner)

def read_l : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_x case_partner)

def read_r : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_q case_partner)

def read_nilBit : List Nat := (ObeliskDictionary.otherNatLists read_g read_g)

def read_fa : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_forward)

def read_fb : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_forward)

def read_fc : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_forward)

def read_fd : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_forward)

def fw_0_list : List Nat := read_nilBit
def fw_0 (i : Fin 8) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_g
def fq_0 (i : Fin 8) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := read_g
def fw_1 (i : Fin 8) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := read_l
def fq_1 (i : Fin 8) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_2_list : List Nat := read_g
def fw_2 (i : Fin 8) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := read_r
def fq_2 (i : Fin 8) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.free 1 0) := by decide

def fw_3_list : List Nat := read_g
def fw_3 (i : Fin 8) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_l read_r)
def fq_3 (i : Fin 8) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_4_list : List Nat := read_g
def fw_4 (i : Fin 8) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := (ObeliskDictionary.changeNatLists read_l read_r)
def fq_4 (i : Fin 8) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_5_list : List Nat := read_g
def r_5 (i : Fin 8) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := read_l
def q_5 (i : Fin 8) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨1, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def r_6_list : List Nat := read_g
def r_6 (i : Fin 8) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := read_r
def q_6 (i : Fin 8) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_refuted : ¬ ObeliskUnified.Covers r_6 q_6 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨1, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_6 q_6).mpr h)

def r_7_list : List Nat := (ObeliskDictionary.packJointReadings [read_g, read_l] 8)
def r_7 (i : Fin 8) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := read_r
def q_7 (i : Fin 8) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_proved : ObeliskUnified.Covers r_7 q_7 := (fibre_iff r_7 q_7).mp (checkFibre_sound rfl)

def dreads_cols_8 : List (List Nat) := [read_g, read_l]
def dreads_8 (x : Fin 8) (r : Fin 2) : Bool := ((dreads_cols_8.getD r.1 []).getD x.1 0) != 0
def dtgt_8_nat_list : List Nat := read_r
def dtgt_8 (i : Fin 8) : Bool := (dtgt_8_nat_list.getD i.1 0) != 0
def dform_8 : ObeliskDictionary.Formula 2 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.Formula.bit false))))
theorem j_8_derive_proved : ∀ x : Fin 8, dform_8.eval (dreads_8 x) = dtgt_8 x := by decide

def fw_9_list : List Nat := read_g
def fw_9 (i : Fin 8) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_fa (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_expected))
def fq_9 (i : Fin 8) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 1 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_10_list : List Nat := read_g
def fw_10 (i : Fin 8) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_fb (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_expected))
def fq_10 (i : Fin 8) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 1 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := read_g
def fw_11 (i : Fin 8) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_fc (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_expected))
def fq_11 (i : Fin 8) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 1 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := read_g
def fw_12 (i : Fin 8) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_fd (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_expected))
def fq_12 (i : Fin 8) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 1 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_13_list : List Nat := read_g
def fw_13 (i : Fin 8) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_fa (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_backward))
def fq_13 (i : Fin 8) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 1 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_14_list : List Nat := read_g
def fw_14 (i : Fin 8) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_fb (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_backward))
def fq_14 (i : Fin 8) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 1 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_15_list : List Nat := read_g
def fw_15 (i : Fin 8) : Nat := fw_15_list.getD i.1 0
def fq_15_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_fc (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_backward))
def fq_15 (i : Fin 8) : Bool := (fq_15_nat_list.getD i.1 0) != 0
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 1 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_16_list : List Nat := read_g
def fw_16 (i : Fin 8) : Nat := fw_16_list.getD i.1 0
def fq_16_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_fd (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_backward))
def fq_16 (i : Fin 8) : Bool := (fq_16_nat_list.getD i.1 0) != 0
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 1 fq_16 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_17_list : List Nat := read_g
def fw_17 (i : Fin 8) : Nat := fw_17_list.getD i.1 0
def fq_17_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_gap case_lost)
def fq_17 (i : Fin 8) : Bool := (fq_17_nat_list.getD i.1 0) != 0
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 1 fq_17 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_18_list : List Nat := read_g
def fw_18 (i : Fin 8) : Nat := fw_18_list.getD i.1 0
def fq_18_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_gap case_forward)
def fq_18 (i : Fin 8) : Bool := (fq_18_nat_list.getD i.1 0) != 0
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 1 fq_18 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def en_fns_19 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_19 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_partner (ObeliskDictionary.turnProfile modelD alg_x (case_partner.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_partner (ObeliskDictionary.turnProfile modelD alg_q (case_partner.getD s (fun (_ : Fin 4) => false)))))]
def mach_19 : Machine (Fin 8) (Fin 2) where
  enabled s a := (en_fns_19.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_19.getD a.1 (fun x => x)) s.1) % 8, Nat.mod_lt _ (by decide)⟩
def rec_19_list : List Nat := read_g
def rec_19 (i : Fin 8) : Nat := rec_19_list.getD i.1 0
def lab_19_list : List Nat := [0, 1]
def lab_19 (i : Fin 2) : Nat := lab_19_list.getD i.1 0
theorem j_19_reuse_proved : Reusable mach_19 rec_19 lab_19 := checkReusable_sound rfl

def ccls_20_list : List Nat := (ObeliskDictionary.compileNerodeClasses 8 read_g [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_partner (ObeliskDictionary.turnProfile modelD alg_x (case_partner.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_partner (ObeliskDictionary.turnProfile modelD alg_q (case_partner.getD s (fun (_ : Fin 4) => false)))))])
def ccls_20 (i : Fin 8) : Nat := ccls_20_list.getD i.1 0
def cview_20_list : List Nat := read_g
def cview_20 (i : Fin 8) : Nat := cview_20_list.getD i.1 0
def en_fns_cm_20 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_20 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_partner (ObeliskDictionary.turnProfile modelD alg_x (case_partner.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_partner (ObeliskDictionary.turnProfile modelD alg_q (case_partner.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_20 : Machine (Fin 8) (Fin 2) where
  enabled s a := (en_fns_cm_20.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_20.getD a.1 (fun x => x)) s.1) % 8, Nat.mod_lt _ (by decide)⟩
def rec_cm_20_list : List Nat := (ObeliskDictionary.compileNerodeClasses 8 read_g [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_partner (ObeliskDictionary.turnProfile modelD alg_x (case_partner.getD s (fun (_ : Fin 4) => false))))), (fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_partner (ObeliskDictionary.turnProfile modelD alg_q (case_partner.getD s (fun (_ : Fin 4) => false)))))])
def rec_cm_20 (i : Fin 8) : Nat := rec_cm_20_list.getD i.1 0
def lab_cm_20_list : List Nat := [0, 1]
def lab_cm_20 (i : Fin 2) : Nat := lab_cm_20_list.getD i.1 0
theorem j_20_compile_checked : ObeliskDictionary.countDistinctNat ccls_20_list = 1 ∧ ObeliskUnified.Covers ccls_20 cview_20 ∧ Reusable mach_cm_20 rec_cm_20 lab_cm_20 :=
  ⟨by decide, ⟨(fibre_iff ccls_20 cview_20).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

#print axioms modelD_valid
#print axioms alg_p_verified
#print axioms alg_t_verified
#print axioms alg_x_verified
#print axioms alg_mid_verified
#print axioms alg_q_verified
#print axioms alg_gap_verified
#print axioms alg_da_verified
#print axioms alg_db_verified
#print axioms alg_dp_verified
#print axioms alg_dc_verified
#print axioms alg_dca_verified
#print axioms alg_dcb_verified
#print axioms alg_dcp_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_covers_refuted
#print axioms j_6_covers_refuted
#print axioms j_7_covers_proved
#print axioms j_8_derive_proved
#print axioms j_9_force_checked
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_force_checked
#print axioms j_13_force_checked
#print axioms j_14_force_checked
#print axioms j_15_force_checked
#print axioms j_16_force_checked
#print axioms j_17_force_checked
#print axioms j_18_force_checked
#print axioms j_19_reuse_proved
#print axioms j_20_compile_checked
end Cert_WhichTwin
