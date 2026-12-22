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

def read_hidden : List Nat := (ObeliskDictionary.packJointReadings [[(if alg_rt then 1 else 0), (if alg_rs then 1 else 0)], [(if alg_ta then 1 else 0), (if alg_sa then 1 else 0)], [(if alg_tb then 1 else 0), (if alg_sb then 1 else 0)]] 2)

def r_0_list : List Nat := read_hidden
def r_0 (i : Fin 2) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 1]
def q_0 (i : Fin 2) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_0 q_0).mpr h)

def r_1_list : List Nat := [(if alg_wt then 1 else 0), (if alg_ws then 1 else 0)]
def r_1 (i : Fin 2) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 1]
def q_1 (i : Fin 2) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def r_2_list : List Nat := [0, 1]
def r_2 (i : Fin 2) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [(if alg_wt then 1 else 0), (if alg_ws then 1 else 0)]
def q_2 (i : Fin 2) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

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
#print axioms j_0_covers_refuted
#print axioms j_1_covers_proved
#print axioms j_2_covers_proved
end Cert_Fusion
