import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Marked
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_p : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true, false, false] := by decide

def alg_ad : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_ad_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ad) = [false, true, true, false] := by decide

def alg_bd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_bd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bd) = [true, false, true, false] := by decide

def alg_pd : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_p (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_pd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pd) = [true, true, true, false] := by decide

def alg_ac : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_ac_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ac) = [false, true, false, true] := by decide

def alg_bc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_bc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bc) = [true, false, false, true] := by decide

def alg_pc : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_p (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_pc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pc) = [true, true, false, true] := by decide

def alg_dc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_dc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dc) = [false, false, true, true] := by decide

def alg_adc : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_ad (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_adc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_adc) = [false, true, true, true] := by decide

def alg_bdc : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_bd (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_bdc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bdc) = [true, false, true, true] := by decide

def alg_pdc : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_pd (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_pdc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pdc) = [true, true, true, true] := by decide

def case_first : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_p, (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), alg_ad, alg_bd, alg_pd]

def case_second : List (Fin 4 → Bool) := [alg_ac, alg_bc, alg_pc, alg_dc, alg_adc, alg_bdc, alg_pdc]

def case_sums : List (Fin 4 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_ac), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_bc), (ObeliskDictionary.otherProfile alg_p alg_pc), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_dc), (ObeliskDictionary.otherProfile alg_ad alg_adc), (ObeliskDictionary.otherProfile alg_bd alg_bdc), (ObeliskDictionary.otherProfile alg_pd alg_pdc)]

def case_nextFirst : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_p), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ad), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_bd), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_pd)]

def case_nextSecond : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ac), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_bc), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_pc), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_dc), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_adc), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_bdc), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_pdc)]

def case_again : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_p)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ad)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_bd)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_pd))]

def case_good : List (Fin 4 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.otherProfile alg_p (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.otherProfile alg_ad (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.otherProfile alg_bd (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.otherProfile alg_pd (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))]

def case_bad : List (Fin 4 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), (ObeliskDictionary.otherProfile alg_p (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), (ObeliskDictionary.otherProfile alg_ad (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), (ObeliskDictionary.otherProfile alg_bd (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), (ObeliskDictionary.otherProfile alg_pd (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))]

def read_e : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_first) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_second)) (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_first) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_second))) (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_first) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_second)) (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_first) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_second))))

def read_asOne : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_first) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_nextFirst)) (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_first) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_nextFirst))) (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_first) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_nextFirst)) (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_first) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_nextFirst))))

def read_asTwo : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_second) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_nextSecond)) (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_second) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_nextSecond))) (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_second) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_nextSecond)) (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_second) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_nextSecond))))

def read_nextBit : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_nextFirst) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_again)) (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_nextFirst) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_again))) (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_nextFirst) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_again)) (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_nextFirst) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_again))))

def read_carried : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_nextFirst) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_nextSecond)) (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_nextFirst) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_nextSecond))) (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_nextFirst) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_nextSecond)) (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_nextFirst) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_nextSecond))))

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_e read_e)

def read_label : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_sums), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_sums), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_sums), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_sums)] 7)

def fw_0_list : List Nat := read_zero
def fw_0 (i : Fin 7) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_e
def fq_0 (i : Fin 7) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.free 0 3) := by decide

def r_1_list : List Nat := read_label
def r_1 (i : Fin 7) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := read_e
def q_1 (i : Fin 7) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 7)) (y := (⟨3, by decide⟩ : Fin 7)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

def dreads_mat_2 : List (List Bool) := [[false, false, false, true], [false, false, false, true], [false, false, false, true], [false, false, false, true], [false, false, false, true], [false, false, false, true], [false, false, false, true]]
def dreads_2 (x : Fin 7) (r : Fin 4) : Bool := (dreads_mat_2.getD x.1 []).getD r.1 false
def dtgt_2_nat_list : List Nat := read_e
def dtgt_2 (i : Fin 7) : Bool := (dtgt_2_nat_list.getD i.1 0) != 0
theorem j_2_derive_refuted : (∀ r : Fin 4, dreads_2 ⟨0, by decide⟩ r = dreads_2 ⟨3, by decide⟩ r) ∧ dtgt_2 ⟨0, by decide⟩ ≠ dtgt_2 ⟨3, by decide⟩ := by decide

def fw_3_list : List Nat := read_zero
def fw_3 (i : Fin 7) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_e read_asOne)
def fq_3 (i : Fin 7) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := read_zero
def fw_4 (i : Fin 7) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_e read_asTwo)
def fq_4 (i : Fin 7) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := read_zero
def fw_5 (i : Fin 7) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_e read_nextBit)
def fq_5 (i : Fin 7) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := read_zero
def fw_6 (i : Fin 7) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_e read_carried)
def fq_6 (i : Fin 7) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_7_list : List Nat := read_asOne
def r_7 (i : Fin 7) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := read_e
def q_7 (i : Fin 7) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_proved : ObeliskUnified.Covers r_7 q_7 := (fibre_iff r_7 q_7).mp (checkFibre_sound rfl)

def dreads_cols_8 : List (List Nat) := [read_asTwo]
def dreads_8 (x : Fin 7) (r : Fin 1) : Bool := ((dreads_cols_8.getD r.1 []).getD x.1 0) != 0
def dtgt_8_nat_list : List Nat := read_e
def dtgt_8 (i : Fin 7) : Bool := (dtgt_8_nat_list.getD i.1 0) != 0
def dform_8 : ObeliskDictionary.Formula 1 := (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 1))
theorem j_8_derive_proved : ∀ x : Fin 7, dform_8.eval (dreads_8 x) = dtgt_8 x := by decide

def fw_9_list : List Nat := read_asOne
def fw_9 (i : Fin 7) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := read_e
def fq_9 (i : Fin 7) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 1 fq_9 = (ObeliskDictionary.ForceVal.forcedTrue 3) := by decide

def fw_10_list : List Nat := read_asOne
def fw_10 (i : Fin 7) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := read_e
def fq_10 (i : Fin 7) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := read_zero
def fw_11 (i : Fin 7) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_good) read_e)
def fq_11 (i : Fin 7) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := read_zero
def fw_12 (i : Fin 7) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_bad) read_e)
def fq_12 (i : Fin 7) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

#print axioms modelD_valid
#print axioms alg_p_verified
#print axioms alg_ad_verified
#print axioms alg_bd_verified
#print axioms alg_pd_verified
#print axioms alg_ac_verified
#print axioms alg_bc_verified
#print axioms alg_pc_verified
#print axioms alg_dc_verified
#print axioms alg_adc_verified
#print axioms alg_bdc_verified
#print axioms alg_pdc_verified
#print axioms j_0_force_checked
#print axioms j_1_covers_refuted
#print axioms j_2_derive_refuted
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_covers_proved
#print axioms j_8_derive_proved
#print axioms j_9_force_checked
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_force_checked
end Cert_Marked
