import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Promotion
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_z : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z) = [false, false] := by decide

def alg_a : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_z)
theorem alg_a_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a) = [false, true] := by decide

def alg_b : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_z)
theorem alg_b_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b) = [true, false] := by decide

def alg_c : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_b alg_a)
theorem alg_c_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_c) = [true, true] := by decide

def alg_delta : Fin 2 → Bool := (ObeliskDictionary.otherProfile alg_c (ObeliskDictionary.otherProfile alg_a alg_b))
theorem alg_delta_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_delta) = [false, false] := by decide

def alg_u : Bool := (ObeliskDictionary.pairD modelD alg_c alg_c)
theorem alg_u_verified : alg_u = false := by decide

def alg_v : Bool := (ObeliskDictionary.pairD modelD alg_c alg_b)
theorem alg_v_verified : alg_v = true := by decide

def alg_diffz : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_c alg_z) (ObeliskDictionary.turnProfile modelD alg_b (ObeliskDictionary.turnProfile modelD alg_a (ObeliskDictionary.turnProfile modelD alg_b alg_z))))
theorem alg_diffz_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_diffz) = [false, false] := by decide

def alg_diffa : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_c alg_a) (ObeliskDictionary.turnProfile modelD alg_b (ObeliskDictionary.turnProfile modelD alg_a (ObeliskDictionary.turnProfile modelD alg_b alg_a))))
theorem alg_diffa_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_diffa) = [false, false] := by decide

def alg_diffb : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_c alg_b) (ObeliskDictionary.turnProfile modelD alg_b (ObeliskDictionary.turnProfile modelD alg_a (ObeliskDictionary.turnProfile modelD alg_b alg_b))))
theorem alg_diffb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_diffb) = [false, false] := by decide

def alg_diffc : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_c alg_c) (ObeliskDictionary.turnProfile modelD alg_b (ObeliskDictionary.turnProfile modelD alg_a (ObeliskDictionary.turnProfile modelD alg_b alg_c))))
theorem alg_diffc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_diffc) = [false, false] := by decide

def r_0_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_z)
def r_0 (i : Fin 2) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_delta)
def q_0 (i : Fin 2) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_proved : ObeliskUnified.Covers r_0 q_0 := (fibre_iff r_0 q_0).mp (checkFibre_sound rfl)

def fw_1_list : List Nat := [(if alg_u then 1 else 0), (if alg_u then 1 else 0)]
def fw_1 (i : Fin 2) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := [(if alg_u then 1 else 0), (if alg_v then 1 else 0)]
def fq_1 (i : Fin 2) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def r_2_list : List Nat := [(if alg_u then 1 else 0), (if alg_u then 1 else 0)]
def r_2 (i : Fin 2) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [(if alg_u then 1 else 0), (if alg_v then 1 else 0)]
def q_2 (i : Fin 2) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_2 q_2).mpr h)

def dreads_cols_3 : List (List Nat) := [[(if alg_u then 1 else 0), (if alg_v then 1 else 0)]]
def dreads_3 (x : Fin 2) (r : Fin 1) : Bool := ((dreads_cols_3.getD r.1 []).getD x.1 0) != 0
def dtgt_3_nat_list : List Nat := [(if alg_u then 1 else 0), (if alg_v then 1 else 0)]
def dtgt_3 (i : Fin 2) : Bool := (dtgt_3_nat_list.getD i.1 0) != 0
def dform_3 : ObeliskDictionary.Formula 1 := (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 1))
theorem j_3_derive_proved : ∀ x : Fin 2, dform_3.eval (dreads_3 x) = dtgt_3 x := by decide

def fw_4_list : List Nat := [(if alg_u then 1 else 0), (if alg_v then 1 else 0)]
def fw_4 (i : Fin 2) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := [(if alg_u then 1 else 0), (if alg_v then 1 else 0)]
def fq_4 (i : Fin 2) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := [(if alg_u then 1 else 0), (if alg_v then 1 else 0)]
def fw_5 (i : Fin 2) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := [(if alg_u then 1 else 0), (if alg_v then 1 else 0)]
def fq_5 (i : Fin 2) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def r_6_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_z)
def r_6 (i : Fin 2) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_diffz)
def q_6 (i : Fin 2) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_proved : ObeliskUnified.Covers r_6 q_6 := (fibre_iff r_6 q_6).mp (checkFibre_sound rfl)

def r_7_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_z)
def r_7 (i : Fin 2) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_diffa)
def q_7 (i : Fin 2) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_proved : ObeliskUnified.Covers r_7 q_7 := (fibre_iff r_7 q_7).mp (checkFibre_sound rfl)

def r_8_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_z)
def r_8 (i : Fin 2) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_diffb)
def q_8 (i : Fin 2) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_proved : ObeliskUnified.Covers r_8 q_8 := (fibre_iff r_8 q_8).mp (checkFibre_sound rfl)

def r_9_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_z)
def r_9 (i : Fin 2) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := (ObeliskDictionary.profileToNatList modelD alg_diffc)
def q_9 (i : Fin 2) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_proved : ObeliskUnified.Covers r_9 q_9 := (fibre_iff r_9 q_9).mp (checkFibre_sound rfl)

def fw_10_list : List Nat := [(if alg_u then 1 else 0), (if alg_u then 1 else 0)]
def fw_10 (i : Fin 2) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := [(if alg_u then 1 else 0), (if alg_v then 1 else 0)]
def fq_10 (i : Fin 2) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_11_list : List Nat := [(if alg_u then 1 else 0), (if alg_v then 1 else 0)]
def fw_11 (i : Fin 2) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := [(if alg_u then 1 else 0), (if alg_v then 1 else 0)]
def fq_11 (i : Fin 2) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 1 fq_11 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_12_list : List Nat := [(if alg_u then 1 else 0), (if alg_v then 1 else 0)]
def fw_12 (i : Fin 2) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := [(if alg_u then 1 else 0), (if alg_v then 1 else 0)]
def fq_12 (i : Fin 2) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def bw_13_0_list : List Bool := [false, false, true, true]
def bw_13_0 (i : Fin 4) : Bool := bw_13_0_list.getD i.1 false
def bw_13_1_list : List Bool := [false, true, false, true]
def bw_13_1 (i : Fin 4) : Bool := bw_13_1_list.getD i.1 false
def ftgt_13_list : List Bool := [false, true, true, true]
def ftgt_13 (i : Fin 4) : Bool := ftgt_13_list.getD i.1 false
inductive Bank_13 : (Fin 4 → Bool) → Prop where
  | w0 : Bank_13 bw_13_0
  | w1 : Bank_13 bw_13_1
def cancelS_13 : List (Fin 4) := [(⟨0, by decide⟩ : Fin 4), (⟨1, by decide⟩ : Fin 4), (⟨2, by decide⟩ : Fin 4), (⟨3, by decide⟩ : Fin 4)]
theorem j_13_build0_refuted : ¬ InAffine Bank_13 ftgt_13 := by
  apply cancellation_refutes_free_build cancelS_13 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def w_14_0_list : List Bool := [false, false, true, true]
def w_14_0 (i : Fin 4) : Bool := w_14_0_list.getD i.1 false
def w_14_1_list : List Bool := [false, true, false, true]
def w_14_1 (i : Fin 4) : Bool := w_14_1_list.getD i.1 false
def w_14_2 (x : Fin 4) : Bool := (xor true (w_14_0 x)) && (xor true (w_14_1 x))
def tgt_14_0_list : List Bool := [false, true, true, true]
def tgt_14_0 (i : Fin 4) : Bool := tgt_14_0_list.getD i.1 false
def out_14_0 (x : Fin 4) : Bool := (xor true (w_14_2 x))
theorem j_14_build_target_0 : out_14_0 = tgt_14_0 := checkBoolEq_sound rfl

#print axioms modelD_valid
#print axioms alg_z_verified
#print axioms alg_a_verified
#print axioms alg_b_verified
#print axioms alg_c_verified
#print axioms alg_delta_verified
#print axioms alg_u_verified
#print axioms alg_v_verified
#print axioms alg_diffz_verified
#print axioms alg_diffa_verified
#print axioms alg_diffb_verified
#print axioms alg_diffc_verified
#print axioms j_0_covers_proved
#print axioms j_1_force_checked
#print axioms j_2_covers_refuted
#print axioms j_3_derive_proved
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_covers_proved
#print axioms j_7_covers_proved
#print axioms j_8_covers_proved
#print axioms j_9_covers_proved
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_force_checked
#print axioms j_13_build0_refuted
#print axioms j_14_build_target_0
end Cert_Promotion
