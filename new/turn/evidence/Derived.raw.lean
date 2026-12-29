import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Derived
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

def alg_mz : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_z (ObeliskDictionary.produceProfile modelD alg_z (ObeliskDictionary.produceProfile modelD alg_z (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))))
theorem alg_mz_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_mz) = [false, false, false, false] := by decide

def alg_ma : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))))
theorem alg_ma_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ma) = [false, true, false, false] := by decide

def alg_mb : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))))
theorem alg_mb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_mb) = [true, true, false, false] := by decide

def alg_mp : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_p (ObeliskDictionary.produceProfile modelD alg_p (ObeliskDictionary.produceProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))))
theorem alg_mp_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_mp) = [true, false, false, false] := by decide

def alg_mc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))))
theorem alg_mc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_mc) = [false, false, false, true] := by decide

def alg_mac : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_ac (ObeliskDictionary.produceProfile modelD alg_ac (ObeliskDictionary.produceProfile modelD alg_ac (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))))
theorem alg_mac_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_mac) = [false, true, false, true] := by decide

def alg_mbc : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_bc (ObeliskDictionary.produceProfile modelD alg_bc (ObeliskDictionary.produceProfile modelD alg_bc (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))))
theorem alg_mbc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_mbc) = [true, true, false, true] := by decide

def alg_mpc : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_pc (ObeliskDictionary.produceProfile modelD alg_pc (ObeliskDictionary.produceProfile modelD alg_pc (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))))
theorem alg_mpc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_mpc) = [true, false, false, true] := by decide

def alg_md : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))))
theorem alg_md_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_md) = [false, false, true, false] := by decide

def alg_mad : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_ad (ObeliskDictionary.produceProfile modelD alg_ad (ObeliskDictionary.produceProfile modelD alg_ad (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))))
theorem alg_mad_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_mad) = [false, true, true, false] := by decide

def alg_mbd : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_bd (ObeliskDictionary.produceProfile modelD alg_bd (ObeliskDictionary.produceProfile modelD alg_bd (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))))
theorem alg_mbd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_mbd) = [true, true, true, false] := by decide

def alg_mpd : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_pd (ObeliskDictionary.produceProfile modelD alg_pd (ObeliskDictionary.produceProfile modelD alg_pd (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))))
theorem alg_mpd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_mpd) = [true, false, true, false] := by decide

def alg_mq : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_q (ObeliskDictionary.produceProfile modelD alg_q (ObeliskDictionary.produceProfile modelD alg_q (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))))
theorem alg_mq_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_mq) = [false, false, true, true] := by decide

def alg_maq : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_aq (ObeliskDictionary.produceProfile modelD alg_aq (ObeliskDictionary.produceProfile modelD alg_aq (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))))
theorem alg_maq_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_maq) = [false, true, true, true] := by decide

def alg_mbq : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_bq (ObeliskDictionary.produceProfile modelD alg_bq (ObeliskDictionary.produceProfile modelD alg_bq (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))))
theorem alg_mbq_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_mbq) = [true, true, true, true] := by decide

def alg_mpq : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_pq (ObeliskDictionary.produceProfile modelD alg_pq (ObeliskDictionary.produceProfile modelD alg_pq (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))))
theorem alg_mpq_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_mpq) = [true, false, true, true] := by decide

def case_origin : List (Fin 4 → Bool) := [alg_z, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_p, (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), alg_ac, alg_bc, alg_pc, (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), alg_ad, alg_bd, alg_pd, alg_q, alg_aq, alg_bq, alg_pq]

def case_derived : List (Fin 4 → Bool) := [alg_mz, alg_ma, alg_mb, alg_mp, alg_mc, alg_mac, alg_mbc, alg_mpc, alg_md, alg_mad, alg_mbd, alg_mpd, alg_mq, alg_maq, alg_mbq, alg_mpq]

def case_complement : List (Fin 4 → Bool) := [(ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_mz), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_ma), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_mb), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_mp), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_mc), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_mac), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_mbc), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_mpc), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_md), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_mad), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_mbd), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_mpd), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_mq), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_maq), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_mbq), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_mpq)]

def read_x : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_origin)

def read_y : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_origin)

def read_u : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_origin)

def read_v : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_origin)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_x read_x)

def read_dx : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_derived)

def read_dy : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_derived)

def read_du : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_derived)

def read_dv : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_derived)

def read_cx : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_complement)

def read_cy : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_complement)

def read_cu : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_complement)

def read_cv : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_complement)

def pr_0_list : List Nat := (ObeliskDictionary.packJointReadings [read_x, read_y, read_u, read_v] 16)
def pr_0 (i : Fin 16) : Nat := pr_0_list.getD i.1 0
def pid_0 (i : Fin 16) : Nat := i.1
theorem j_0_perp_checked : ObeliskUnified.Covers pr_0 pid_0 := (fibre_iff pr_0 pid_0).mp (checkFibre_sound rfl)

def fw_1_list : List Nat := read_zero
def fw_1 (i : Fin 16) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_dx read_x)
def fq_1 (i : Fin 16) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := read_zero
def fw_2 (i : Fin 16) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_dy (ObeliskDictionary.otherNatLists read_y read_x))
def fq_2 (i : Fin 16) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := read_zero
def fw_3 (i : Fin 16) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_du read_u)
def fq_3 (i : Fin 16) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := read_zero
def fw_4 (i : Fin 16) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_dv read_v)
def fq_4 (i : Fin 16) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_5_list : List Nat := (ObeliskDictionary.packJointReadings [read_dx, read_dy, read_du, read_dv] 16)
def r_5 (i : Fin 16) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := (ObeliskDictionary.packJointReadings [read_x, read_y, read_u, read_v] 16)
def q_5 (i : Fin 16) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_proved : ObeliskUnified.Covers r_5 q_5 := (fibre_iff r_5 q_5).mp (checkFibre_sound rfl)

def fw_6_list : List Nat := read_x
def fw_6 (i : Fin 16) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_y read_dy)
def fq_6 (i : Fin 16) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 1 fq_6 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def fw_7_list : List Nat := read_x
def fw_7 (i : Fin 16) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_y read_dy)
def fq_7 (i : Fin 16) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := read_zero
def fw_8 (i : Fin 16) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_mz case_derived) (ObeliskDictionary.compareProfileCases modelD alg_z case_origin))
def fq_8 (i : Fin 16) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_9_list : List Nat := read_zero
def fw_9 (i : Fin 16) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_ma case_derived) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_origin))
def fq_9 (i : Fin 16) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_10_list : List Nat := read_zero
def fw_10 (i : Fin 16) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_mb case_derived) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_origin))
def fq_10 (i : Fin 16) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := read_zero
def fw_11 (i : Fin 16) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_mp case_derived) (ObeliskDictionary.compareProfileCases modelD alg_p case_origin))
def fq_11 (i : Fin 16) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := read_zero
def fw_12 (i : Fin 16) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_mc case_derived) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_origin))
def fq_12 (i : Fin 16) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_13_list : List Nat := read_zero
def fw_13 (i : Fin 16) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_mac case_derived) (ObeliskDictionary.compareProfileCases modelD alg_ac case_origin))
def fq_13 (i : Fin 16) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_14_list : List Nat := read_zero
def fw_14 (i : Fin 16) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_mbc case_derived) (ObeliskDictionary.compareProfileCases modelD alg_bc case_origin))
def fq_14 (i : Fin 16) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_15_list : List Nat := read_zero
def fw_15 (i : Fin 16) : Nat := fw_15_list.getD i.1 0
def fq_15_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_mpc case_derived) (ObeliskDictionary.compareProfileCases modelD alg_pc case_origin))
def fq_15 (i : Fin 16) : Bool := (fq_15_nat_list.getD i.1 0) != 0
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_16_list : List Nat := read_zero
def fw_16 (i : Fin 16) : Nat := fw_16_list.getD i.1 0
def fq_16_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_md case_derived) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_origin))
def fq_16 (i : Fin 16) : Bool := (fq_16_nat_list.getD i.1 0) != 0
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_17_list : List Nat := read_zero
def fw_17 (i : Fin 16) : Nat := fw_17_list.getD i.1 0
def fq_17_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_mad case_derived) (ObeliskDictionary.compareProfileCases modelD alg_ad case_origin))
def fq_17 (i : Fin 16) : Bool := (fq_17_nat_list.getD i.1 0) != 0
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 0 fq_17 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_18_list : List Nat := read_zero
def fw_18 (i : Fin 16) : Nat := fw_18_list.getD i.1 0
def fq_18_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_mbd case_derived) (ObeliskDictionary.compareProfileCases modelD alg_bd case_origin))
def fq_18 (i : Fin 16) : Bool := (fq_18_nat_list.getD i.1 0) != 0
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 0 fq_18 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_19_list : List Nat := read_zero
def fw_19 (i : Fin 16) : Nat := fw_19_list.getD i.1 0
def fq_19_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_mpd case_derived) (ObeliskDictionary.compareProfileCases modelD alg_pd case_origin))
def fq_19 (i : Fin 16) : Bool := (fq_19_nat_list.getD i.1 0) != 0
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 0 fq_19 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_20_list : List Nat := read_zero
def fw_20 (i : Fin 16) : Nat := fw_20_list.getD i.1 0
def fq_20_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_mq case_derived) (ObeliskDictionary.compareProfileCases modelD alg_q case_origin))
def fq_20 (i : Fin 16) : Bool := (fq_20_nat_list.getD i.1 0) != 0
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 0 fq_20 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_21_list : List Nat := read_zero
def fw_21 (i : Fin 16) : Nat := fw_21_list.getD i.1 0
def fq_21_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_maq case_derived) (ObeliskDictionary.compareProfileCases modelD alg_aq case_origin))
def fq_21 (i : Fin 16) : Bool := (fq_21_nat_list.getD i.1 0) != 0
theorem j_21_force_checked : ObeliskDictionary.evalForce fw_21 0 fq_21 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_22_list : List Nat := read_zero
def fw_22 (i : Fin 16) : Nat := fw_22_list.getD i.1 0
def fq_22_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_mbq case_derived) (ObeliskDictionary.compareProfileCases modelD alg_bq case_origin))
def fq_22 (i : Fin 16) : Bool := (fq_22_nat_list.getD i.1 0) != 0
theorem j_22_force_checked : ObeliskDictionary.evalForce fw_22 0 fq_22 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_23_list : List Nat := read_zero
def fw_23 (i : Fin 16) : Nat := fw_23_list.getD i.1 0
def fq_23_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_mpq case_derived) (ObeliskDictionary.compareProfileCases modelD alg_pq case_origin))
def fq_23 (i : Fin 16) : Bool := (fq_23_nat_list.getD i.1 0) != 0
theorem j_23_force_checked : ObeliskDictionary.evalForce fw_23 0 fq_23 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_24_list : List Nat := (ObeliskDictionary.packJointReadings [read_cx, read_cy, read_cu, read_cv] 16)
def r_24 (i : Fin 16) : Nat := r_24_list.getD i.1 0
def q_24_list : List Nat := (ObeliskDictionary.packJointReadings [read_x, read_y, read_u, read_v] 16)
def q_24 (i : Fin 16) : Nat := q_24_list.getD i.1 0
theorem j_24_covers_proved : ObeliskUnified.Covers r_24 q_24 := (fibre_iff r_24 q_24).mp (checkFibre_sound rfl)

def fw_25_list : List Nat := read_x
def fw_25 (i : Fin 16) : Nat := fw_25_list.getD i.1 0
def fq_25_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_cy read_y)
def fq_25 (i : Fin 16) : Bool := (fq_25_nat_list.getD i.1 0) != 0
theorem j_25_force_checked : ObeliskDictionary.evalForce fw_25 1 fq_25 = (ObeliskDictionary.ForceVal.forcedFalse 2) := by decide

def fw_26_list : List Nat := read_x
def fw_26 (i : Fin 16) : Nat := fw_26_list.getD i.1 0
def fq_26_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_cy read_y)
def fq_26 (i : Fin 16) : Bool := (fq_26_nat_list.getD i.1 0) != 0
theorem j_26_force_checked : ObeliskDictionary.evalForce fw_26 0 fq_26 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_27_list : List Nat := read_zero
def fw_27 (i : Fin 16) : Nat := fw_27_list.getD i.1 0
def fq_27_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_mz) case_complement) (ObeliskDictionary.compareProfileCases modelD alg_z case_origin))
def fq_27 (i : Fin 16) : Bool := (fq_27_nat_list.getD i.1 0) != 0
theorem j_27_force_checked : ObeliskDictionary.evalForce fw_27 0 fq_27 = (ObeliskDictionary.ForceVal.free 0 2) := by decide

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
#print axioms alg_mz_verified
#print axioms alg_ma_verified
#print axioms alg_mb_verified
#print axioms alg_mp_verified
#print axioms alg_mc_verified
#print axioms alg_mac_verified
#print axioms alg_mbc_verified
#print axioms alg_mpc_verified
#print axioms alg_md_verified
#print axioms alg_mad_verified
#print axioms alg_mbd_verified
#print axioms alg_mpd_verified
#print axioms alg_mq_verified
#print axioms alg_maq_verified
#print axioms alg_mbq_verified
#print axioms alg_mpq_verified
#print axioms j_0_perp_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_covers_proved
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
#print axioms j_24_covers_proved
#print axioms j_25_force_checked
#print axioms j_26_force_checked
#print axioms j_27_force_checked
end Cert_Derived
