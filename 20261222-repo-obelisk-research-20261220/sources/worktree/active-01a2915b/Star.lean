import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Fusion
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, true, true], [true, false, true, false], [true, true, false, false], [true, false, false, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_r : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))))
theorem alg_r_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r) = [false, false, false, true] := by decide

def alg_a : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_a_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a) = [true, true, false, true] := by decide

def alg_b : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_b_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b) = [true, false, true, true] := by decide

def alg_c : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_a alg_b)
theorem alg_c_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_c) = [false, true, true, false] := by decide

def alg_t : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_c)
theorem alg_t_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t) = [true, true, true, false] := by decide

def alg_s : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_t alg_r)
theorem alg_s_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_s) = [true, true, true, true] := by decide

def alg_edge : Bool := (ObeliskDictionary.pairD modelD alg_a alg_b)
theorem alg_edge_verified : alg_edge = true := by decide

def alg_hr : Bool := (ObeliskDictionary.pairD modelD alg_t alg_r)
theorem alg_hr_verified : alg_hr = true := by decide

def alg_sa : Bool := (ObeliskDictionary.pairD modelD alg_s alg_a)
theorem alg_sa_verified : alg_sa = false := by decide

def alg_sb : Bool := (ObeliskDictionary.pairD modelD alg_s alg_b)
theorem alg_sb_verified : alg_sb = false := by decide

def alg_ta : Bool := (ObeliskDictionary.pairD modelD alg_t alg_a)
theorem alg_ta_verified : alg_ta = false := by decide

def alg_tb : Bool := (ObeliskDictionary.pairD modelD alg_t alg_b)
theorem alg_tb_verified : alg_tb = false := by decide

def alg_rt : Bool := (ObeliskDictionary.pairD modelD alg_r alg_t)
theorem alg_rt_verified : alg_rt = true := by decide

def alg_rs : Bool := (ObeliskDictionary.pairD modelD alg_r alg_s)
theorem alg_rs_verified : alg_rs = true := by decide

def alg_wt : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_t)
theorem alg_wt_verified : alg_wt = false := by decide

def alg_ws : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_s)
theorem alg_ws_verified : alg_ws = true := by decide

def alg_zero : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_a alg_a)
theorem alg_zero_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_zero) = [false, false, false, false] := by decide

def alg_aa : Bool := (ObeliskDictionary.pairD modelD alg_a alg_a)
theorem alg_aa_verified : alg_aa = false := by decide

def alg_ac : Bool := (ObeliskDictionary.pairD modelD alg_a alg_c)
theorem alg_ac_verified : alg_ac = true := by decide

def alg_az : Bool := (ObeliskDictionary.pairD modelD alg_a alg_zero)
theorem alg_az_verified : alg_az = false := by decide

def alg_ab : Bool := (ObeliskDictionary.pairD modelD alg_a alg_b)
theorem alg_ab_verified : alg_ab = true := by decide

def alg_ba : Bool := (ObeliskDictionary.pairD modelD alg_b alg_a)
theorem alg_ba_verified : alg_ba = true := by decide

def alg_bc : Bool := (ObeliskDictionary.pairD modelD alg_b alg_c)
theorem alg_bc_verified : alg_bc = true := by decide

def alg_bz : Bool := (ObeliskDictionary.pairD modelD alg_b alg_zero)
theorem alg_bz_verified : alg_bz = false := by decide

def alg_bb : Bool := (ObeliskDictionary.pairD modelD alg_b alg_b)
theorem alg_bb_verified : alg_bb = false := by decide

def read_x : List Nat := (ObeliskDictionary.otherNatLists [(if alg_edge then 1 else 0), (if alg_edge then 1 else 0), (if alg_edge then 1 else 0), (if alg_edge then 1 else 0)] [(if alg_ba then 1 else 0), (if alg_bc then 1 else 0), (if alg_bz then 1 else 0), (if alg_bb then 1 else 0)])

def read_q : List Nat := (ObeliskDictionary.otherNatLists [(if alg_ba then 1 else 0), (if alg_bc then 1 else 0), (if alg_bz then 1 else 0), (if alg_bb then 1 else 0)] (ObeliskDictionary.changeNatLists [(if alg_aa then 1 else 0), (if alg_ac then 1 else 0), (if alg_az then 1 else 0), (if alg_ab then 1 else 0)] [(if alg_edge then 1 else 0), (if alg_edge then 1 else 0), (if alg_edge then 1 else 0), (if alg_edge then 1 else 0)]))

def read_rnew : List Nat := (ObeliskDictionary.otherNatLists [(if alg_aa then 1 else 0), (if alg_ac then 1 else 0), (if alg_az then 1 else 0), (if alg_ab then 1 else 0)] (ObeliskDictionary.changeNatLists read_q [(if alg_edge then 1 else 0), (if alg_edge then 1 else 0), (if alg_edge then 1 else 0), (if alg_edge then 1 else 0)]))

def read_z : List Nat := (ObeliskDictionary.otherNatLists [(if alg_edge then 1 else 0), (if alg_edge then 1 else 0), (if alg_edge then 1 else 0), (if alg_edge then 1 else 0)] read_q)

def read_before : List Nat := (ObeliskDictionary.packJointReadings [read_x, [(if alg_aa then 1 else 0), (if alg_ac then 1 else 0), (if alg_az then 1 else 0), (if alg_ab then 1 else 0)]] 4)

def read_after : List Nat := (ObeliskDictionary.packJointReadings [read_z, read_rnew] 4)

def r_0_list : List Nat := read_before
def r_0 (i : Fin 4) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := read_after
def q_0 (i : Fin 4) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_proved : ObeliskUnified.Covers r_0 q_0 := (fibre_iff r_0 q_0).mp (checkFibre_sound rfl)

def r_1_list : List Nat := read_after
def r_1 (i : Fin 4) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := read_before
def q_1 (i : Fin 4) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def r_2_list : List Nat := read_x
def r_2 (i : Fin 4) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := read_z
def q_2 (i : Fin 4) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨1, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_2 q_2).mpr h)

#print axioms modelD_valid
#print axioms alg_r_verified
#print axioms alg_a_verified
#print axioms alg_b_verified
#print axioms alg_c_verified
#print axioms alg_t_verified
#print axioms alg_s_verified
#print axioms alg_edge_verified
#print axioms alg_hr_verified
#print axioms alg_sa_verified
#print axioms alg_sb_verified
#print axioms alg_ta_verified
#print axioms alg_tb_verified
#print axioms alg_rt_verified
#print axioms alg_rs_verified
#print axioms alg_wt_verified
#print axioms alg_ws_verified
#print axioms alg_zero_verified
#print axioms alg_aa_verified
#print axioms alg_ac_verified
#print axioms alg_az_verified
#print axioms alg_ab_verified
#print axioms alg_ba_verified
#print axioms alg_bc_verified
#print axioms alg_bz_verified
#print axioms alg_bb_verified
#print axioms j_0_covers_proved
#print axioms j_1_covers_proved
#print axioms j_2_covers_refuted
end Cert_Fusion
