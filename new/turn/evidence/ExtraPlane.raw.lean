import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_ExtraPlane
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_z : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z) = [false, false, false, false] := by decide

def alg_p : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true, false, false] := by decide

def alg_q : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_q_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_q) = [false, false, true, true] := by decide

def alg_ac : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_ac_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ac) = [false, true, false, true] := by decide

def alg_bc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_bc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bc) = [true, false, false, true] := by decide

def alg_pc : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_p (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_pc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pc) = [true, true, false, true] := by decide

def alg_ad : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_ad_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ad) = [false, true, true, false] := by decide

def alg_bd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_bd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bd) = [true, false, true, false] := by decide

def alg_pd : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_p (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_pd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pd) = [true, true, true, false] := by decide

def alg_aq : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_q)
theorem alg_aq_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_aq) = [false, true, true, true] := by decide

def alg_bq : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_q)
theorem alg_bq_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bq) = [true, false, true, true] := by decide

def alg_pq : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_p alg_q)
theorem alg_pq_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pq) = [true, true, true, true] := by decide

def alg_hz : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_z))
theorem alg_hz_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_hz) = [false, false, false, false] := by decide

def alg_ha : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))))
theorem alg_ha_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ha) = [false, true, false, false] := by decide

def alg_hb : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))))
theorem alg_hb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_hb) = [true, true, false, false] := by decide

def alg_hp : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_p))
theorem alg_hp_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_hp) = [true, false, false, false] := by decide

def alg_hc : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))))
theorem alg_hc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_hc) = [false, false, false, true] := by decide

def alg_hac : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_ac))
theorem alg_hac_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_hac) = [false, true, false, true] := by decide

def alg_hbc : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_bc))
theorem alg_hbc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_hbc) = [true, true, false, true] := by decide

def alg_hpc : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_pc))
theorem alg_hpc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_hpc) = [true, false, false, true] := by decide

def alg_hd : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))))
theorem alg_hd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_hd) = [false, false, true, true] := by decide

def alg_had : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_ad))
theorem alg_had_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_had) = [false, true, true, true] := by decide

def alg_hbd : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_bd))
theorem alg_hbd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_hbd) = [true, true, true, true] := by decide

def alg_hpd : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_pd))
theorem alg_hpd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_hpd) = [true, false, true, true] := by decide

def alg_hq : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_q))
theorem alg_hq_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_hq) = [false, false, true, false] := by decide

def alg_haq : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_aq))
theorem alg_haq_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_haq) = [false, true, true, false] := by decide

def alg_hbq : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_bq))
theorem alg_hbq_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_hbq) = [true, true, true, false] := by decide

def alg_hpq : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_pq))
theorem alg_hpq_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_hpq) = [true, false, true, false] := by decide

def case_all : List (Fin 4 → Bool) := [alg_z, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_p, (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), alg_ac, alg_bc, alg_pc, (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), alg_ad, alg_bd, alg_pd, alg_q, alg_aq, alg_bq, alg_pq]

def case_image : List (Fin 4 → Bool) := [alg_hz, alg_ha, alg_hb, alg_hp, alg_hc, alg_hac, alg_hbc, alg_hpc, alg_hd, alg_had, alg_hbd, alg_hpd, alg_hq, alg_haq, alg_hbq, alg_hpq]

def case_plane : List (Fin 4 → Bool) := [alg_hz, alg_ha, alg_hb, alg_hp]

def case_local : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_z), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_p)]

def case_along : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_bd)]

def case_extra : List (Fin 4 → Bool) := [alg_hd, alg_hbd]

def case_before : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))))]

def case_after : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_hc)]

def read_x : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_all)

def read_y : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_all)

def read_u : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_all)

def read_v : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_all)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_x read_x)

def read_t : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_local)

def read_none : List Nat := (ObeliskDictionary.otherNatLists read_t read_t)

def read_active : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_along)

def read_nil : List Nat := (ObeliskDictionary.otherNatLists read_active read_active)

def read_different : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_before) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_after))

def pr_0_list : List Nat := (ObeliskDictionary.packJointReadings [read_x, read_y, read_u, read_v] 16)
def pr_0 (i : Fin 16) : Nat := pr_0_list.getD i.1 0
def pid_0 (i : Fin 16) : Nat := i.1
theorem j_0_perp_checked : ObeliskUnified.Covers pr_0 pid_0 := (fibre_iff pr_0 pid_0).mp (checkFibre_sound rfl)

def fw_1_list : List Nat := read_zero
def fw_1 (i : Fin 16) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_hz case_image) (ObeliskDictionary.compareProfileCases modelD alg_z case_all))
def fq_1 (i : Fin 16) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := read_zero
def fw_2 (i : Fin 16) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_ha case_image) read_x)
def fq_2 (i : Fin 16) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := read_zero
def fw_3 (i : Fin 16) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_hb case_image) read_y)
def fq_3 (i : Fin 16) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := read_zero
def fw_4 (i : Fin 16) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_hp case_image) (ObeliskDictionary.compareProfileCases modelD alg_p case_all))
def fq_4 (i : Fin 16) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := read_zero
def fw_5 (i : Fin 16) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_hc case_image) read_u)
def fq_5 (i : Fin 16) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := read_zero
def fw_6 (i : Fin 16) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_hac case_image) (ObeliskDictionary.compareProfileCases modelD alg_ac case_all))
def fq_6 (i : Fin 16) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := read_zero
def fw_7 (i : Fin 16) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_hbc case_image) (ObeliskDictionary.compareProfileCases modelD alg_bc case_all))
def fq_7 (i : Fin 16) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := read_zero
def fw_8 (i : Fin 16) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_hpc case_image) (ObeliskDictionary.compareProfileCases modelD alg_pc case_all))
def fq_8 (i : Fin 16) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_9_list : List Nat := read_zero
def fw_9 (i : Fin 16) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_hd case_image) read_v)
def fq_9 (i : Fin 16) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_10_list : List Nat := read_zero
def fw_10 (i : Fin 16) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_had case_image) (ObeliskDictionary.compareProfileCases modelD alg_ad case_all))
def fq_10 (i : Fin 16) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := read_zero
def fw_11 (i : Fin 16) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_hbd case_image) (ObeliskDictionary.compareProfileCases modelD alg_bd case_all))
def fq_11 (i : Fin 16) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := read_zero
def fw_12 (i : Fin 16) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_hpd case_image) (ObeliskDictionary.compareProfileCases modelD alg_pd case_all))
def fq_12 (i : Fin 16) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_13_list : List Nat := read_zero
def fw_13 (i : Fin 16) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_hq case_image) (ObeliskDictionary.compareProfileCases modelD alg_q case_all))
def fq_13 (i : Fin 16) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_14_list : List Nat := read_zero
def fw_14 (i : Fin 16) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_haq case_image) (ObeliskDictionary.compareProfileCases modelD alg_aq case_all))
def fq_14 (i : Fin 16) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_15_list : List Nat := read_zero
def fw_15 (i : Fin 16) : Nat := fw_15_list.getD i.1 0
def fq_15_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_hbq case_image) (ObeliskDictionary.compareProfileCases modelD alg_bq case_all))
def fq_15 (i : Fin 16) : Bool := (fq_15_nat_list.getD i.1 0) != 0
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_16_list : List Nat := read_zero
def fw_16 (i : Fin 16) : Nat := fw_16_list.getD i.1 0
def fq_16_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_hpq case_image) (ObeliskDictionary.compareProfileCases modelD alg_pq case_all))
def fq_16 (i : Fin 16) : Bool := (fq_16_nat_list.getD i.1 0) != 0
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_17_list : List Nat := read_none
def fw_17 (i : Fin 4) : Nat := fw_17_list.getD i.1 0
def fq_17_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_plane) read_t)
def fq_17 (i : Fin 4) : Bool := (fq_17_nat_list.getD i.1 0) != 0
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 0 fq_17 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_18_list : List Nat := read_none
def fw_18 (i : Fin 4) : Nat := fw_18_list.getD i.1 0
def fq_18_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_plane) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_local))
def fq_18 (i : Fin 4) : Bool := (fq_18_nat_list.getD i.1 0) != 0
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 0 fq_18 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_19_list : List Nat := read_none
def fw_19 (i : Fin 4) : Nat := fw_19_list.getD i.1 0
def fq_19_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_plane) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_local))
def fq_19 (i : Fin 4) : Bool := (fq_19_nat_list.getD i.1 0) != 0
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 0 fq_19 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_20_list : List Nat := read_none
def fw_20 (i : Fin 4) : Nat := fw_20_list.getD i.1 0
def fq_20_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_plane) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_local))
def fq_20 (i : Fin 4) : Bool := (fq_20_nat_list.getD i.1 0) != 0
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 0 fq_20 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_21_list : List Nat := read_nil
def fw_21 (i : Fin 2) : Nat := fw_21_list.getD i.1 0
def fq_21_nat_list : List Nat := read_active
def fq_21 (i : Fin 2) : Bool := (fq_21_nat_list.getD i.1 0) != 0
theorem j_21_force_checked : ObeliskDictionary.evalForce fw_21 0 fq_21 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_22_list : List Nat := read_nil
def fw_22 (i : Fin 2) : Nat := fw_22_list.getD i.1 0
def fq_22_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_extra) read_active)
def fq_22 (i : Fin 2) : Bool := (fq_22_nat_list.getD i.1 0) != 0
theorem j_22_force_checked : ObeliskDictionary.evalForce fw_22 0 fq_22 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_23_list : List Nat := read_nil
def fw_23 (i : Fin 2) : Nat := fw_23_list.getD i.1 0
def fq_23_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_along) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_extra))
def fq_23 (i : Fin 2) : Bool := (fq_23_nat_list.getD i.1 0) != 0
theorem j_23_force_checked : ObeliskDictionary.evalForce fw_23 0 fq_23 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_24_list : List Nat := read_active
def fw_24 (i : Fin 2) : Nat := fw_24_list.getD i.1 0
def fq_24_nat_list : List Nat := read_different
def fq_24 (i : Fin 2) : Bool := (fq_24_nat_list.getD i.1 0) != 0
theorem j_24_force_checked : ObeliskDictionary.evalForce fw_24 0 fq_24 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_25_list : List Nat := read_active
def fw_25 (i : Fin 2) : Nat := fw_25_list.getD i.1 0
def fq_25_nat_list : List Nat := read_different
def fq_25 (i : Fin 2) : Bool := (fq_25_nat_list.getD i.1 0) != 0
theorem j_25_force_checked : ObeliskDictionary.evalForce fw_25 1 fq_25 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

#print axioms modelD_valid
#print axioms alg_z_verified
#print axioms alg_p_verified
#print axioms alg_q_verified
#print axioms alg_ac_verified
#print axioms alg_bc_verified
#print axioms alg_pc_verified
#print axioms alg_ad_verified
#print axioms alg_bd_verified
#print axioms alg_pd_verified
#print axioms alg_aq_verified
#print axioms alg_bq_verified
#print axioms alg_pq_verified
#print axioms alg_hz_verified
#print axioms alg_ha_verified
#print axioms alg_hb_verified
#print axioms alg_hp_verified
#print axioms alg_hc_verified
#print axioms alg_hac_verified
#print axioms alg_hbc_verified
#print axioms alg_hpc_verified
#print axioms alg_hd_verified
#print axioms alg_had_verified
#print axioms alg_hbd_verified
#print axioms alg_hpd_verified
#print axioms alg_hq_verified
#print axioms alg_haq_verified
#print axioms alg_hbq_verified
#print axioms alg_hpq_verified
#print axioms j_0_perp_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_force_checked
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
#print axioms j_19_force_checked
#print axioms j_20_force_checked
#print axioms j_21_force_checked
#print axioms j_22_force_checked
#print axioms j_23_force_checked
#print axioms j_24_force_checked
#print axioms j_25_force_checked
end Cert_ExtraPlane
