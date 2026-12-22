import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_SingleProfile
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

def alg_pa : Fin 2 → Bool := (ObeliskDictionary.produceProfile modelD alg_a alg_a)
theorem alg_pa_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pa) = [false, false] := by decide

def alg_pb : Fin 2 → Bool := (ObeliskDictionary.produceProfile modelD alg_a alg_b)
theorem alg_pb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pb) = [true, true] := by decide

def alg_pc : Fin 2 → Bool := (ObeliskDictionary.produceProfile modelD alg_a alg_c)
theorem alg_pc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pc) = [true, false] := by decide

def alg_pz : Fin 2 → Bool := (ObeliskDictionary.produceProfile modelD alg_a alg_z)
theorem alg_pz_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pz) = [false, false] := by decide

def case_plane : List (Fin 2 → Bool) := [alg_z, alg_a, alg_b, alg_c]

def read_x : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_b case_plane)

def read_y : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_a case_plane)

def read_parity : List Nat := (ObeliskDictionary.otherNatLists read_x read_y)

def read_hit : List Nat := (ObeliskDictionary.changeNatLists read_x read_y)

def read_seen : List Nat := (ObeliskDictionary.otherNatLists read_parity read_hit)

def fw_0_list : List Nat := [1, 1, 1, 1]
def fw_0 (i : Fin 4) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, false]
def fq_0 (i : Fin 4) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_1_list : List Nat := [0, 0, 1, 2]
def r_1 (i : Fin 4) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := read_x
def q_1 (i : Fin 4) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨1, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

def fw_2_list : List Nat := [1, 1, 0, 1]
def fw_2 (i : Fin 4) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := read_x
def fq_2 (i : Fin 4) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_3_list : List Nat := [1, 1, 0, 1]
def fw_3 (i : Fin 4) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := read_x
def fq_3 (i : Fin 4) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 2) := by decide

def fw_4_list : List Nat := [1, 1, 0, 1]
def fw_4 (i : Fin 4) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := read_x
def fq_4 (i : Fin 4) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 2 fq_4 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 4, fw_4 i ≠ 2) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_4 2 fq_4).mp (by decide)⟩

def bw_5_0_list : List Bool := [false, true, false, true]
def bw_5_0 (i : Fin 4) : Bool := bw_5_0_list.getD i.1 false
def bw_5_1_list : List Bool := [false, false, true, true]
def bw_5_1 (i : Fin 4) : Bool := bw_5_1_list.getD i.1 false
def ftgt_5_list : List Bool := [true, true, false, true]
def ftgt_5 (i : Fin 4) : Bool := ftgt_5_list.getD i.1 false
inductive Bank_5 : (Fin 4 → Bool) → Prop where
  | w0 : Bank_5 bw_5_0
  | w1 : Bank_5 bw_5_1
def cancelS_5 : List (Fin 4) := [(⟨0, by decide⟩ : Fin 4), (⟨1, by decide⟩ : Fin 4), (⟨2, by decide⟩ : Fin 4), (⟨3, by decide⟩ : Fin 4)]
theorem j_5_build0_refuted : ¬ InAffine Bank_5 ftgt_5 := by
  apply cancellation_refutes_free_build cancelS_5 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def w_6_0_list : List Bool := [false, true, false, true]
def w_6_0 (i : Fin 4) : Bool := w_6_0_list.getD i.1 false
def w_6_1_list : List Bool := [false, false, true, true]
def w_6_1 (i : Fin 4) : Bool := w_6_1_list.getD i.1 false
def w_6_2 (x : Fin 4) : Bool := (xor true (w_6_1 x)) && (xor true (w_6_0 x))
def tgt_6_0_list : List Bool := [true, true, false, true]
def tgt_6_0 (i : Fin 4) : Bool := tgt_6_0_list.getD i.1 false
def out_6_0 (x : Fin 4) : Bool := (xor (xor false (w_6_0 x)) (w_6_2 x))
theorem j_6_build_target_0 : out_6_0 = tgt_6_0 := checkBoolEq_sound rfl

def tgt_6_1_list : List Bool := [true, false, false, false]
def tgt_6_1 (i : Fin 4) : Bool := tgt_6_1_list.getD i.1 false
def out_6_1 (x : Fin 4) : Bool := (xor false (w_6_2 x))
theorem j_6_build_target_1 : out_6_1 = tgt_6_1 := checkBoolEq_sound rfl

def w_7_0_list : List Bool := [false, true, false, true]
def w_7_0 (i : Fin 4) : Bool := w_7_0_list.getD i.1 false
def w_7_1_list : List Bool := [false, false, true, true]
def w_7_1 (i : Fin 4) : Bool := w_7_1_list.getD i.1 false
def tgt_7_0_list : List Bool := [true, true, false, false]
def tgt_7_0 (i : Fin 4) : Bool := tgt_7_0_list.getD i.1 false
def out_7_0 (x : Fin 4) : Bool := (xor true (w_7_1 x))
theorem j_7_build_target_0 : out_7_0 = tgt_7_0 := checkBoolEq_sound rfl

def tgt_7_1_list : List Bool := [true, false, true, false]
def tgt_7_1 (i : Fin 4) : Bool := tgt_7_1_list.getD i.1 false
def out_7_1 (x : Fin 4) : Bool := (xor true (w_7_0 x))
theorem j_7_build_target_1 : out_7_1 = tgt_7_1 := checkBoolEq_sound rfl

def epanel_7_list : List Nat := [3, 1, 2, 0]
def epanel_7 (i : Fin 4) : Nat := epanel_7_list.getD i.1 0
def etgt_7_list : List Nat := [1, 1, 0, 1]
def etgt_7 (i : Fin 4) : Nat := etgt_7_list.getD i.1 0
theorem j_7_encode_covers : ObeliskUnified.Covers epanel_7 etgt_7 := (fibre_iff epanel_7 etgt_7).mp (checkFibre_sound rfl)

def w_8_0_list : List Bool := [false, true, false, true]
def w_8_0 (i : Fin 4) : Bool := w_8_0_list.getD i.1 false
def w_8_1_list : List Bool := [false, false, true, true]
def w_8_1 (i : Fin 4) : Bool := w_8_1_list.getD i.1 false
def w_8_2 (x : Fin 4) : Bool := (xor true (w_8_1 x)) && (xor true (w_8_0 x))
def tgt_8_0_list : List Bool := [false, false, true, false]
def tgt_8_0 (i : Fin 4) : Bool := tgt_8_0_list.getD i.1 false
def out_8_0 (x : Fin 4) : Bool := (xor (xor true (w_8_0 x)) (w_8_2 x))
theorem j_8_build_target_0 : out_8_0 = tgt_8_0 := checkBoolEq_sound rfl

def epanel_8_list : List Nat := [0, 0, 1, 0]
def epanel_8 (i : Fin 4) : Nat := epanel_8_list.getD i.1 0
def etgt_8_list : List Nat := [1, 1, 0, 1]
def etgt_8 (i : Fin 4) : Nat := etgt_8_list.getD i.1 0
theorem j_8_encode_covers : ObeliskUnified.Covers epanel_8 etgt_8 := (fibre_iff epanel_8 etgt_8).mp (checkFibre_sound rfl)

def dreads_mat_9 : List (List Bool) := [[true, false, true], [true, false, false], [false, true, false], [true, true, false]]
def dreads_9 (x : Fin 4) (r : Fin 3) : Bool := (dreads_mat_9.getD x.1 []).getD r.1 false
def dtgt_9_nat_list : List Nat := read_x
def dtgt_9 (i : Fin 4) : Bool := (dtgt_9_nat_list.getD i.1 0) != 0
def dform_9 : ObeliskDictionary.Formula 3 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3))) (ObeliskDictionary.Formula.bit false))))
theorem j_9_derive_proved : ∀ x : Fin 4, dform_9.eval (dreads_9 x) = dtgt_9 x := by decide

def pr_10_list : List Nat := (ObeliskDictionary.packJointReadings [read_x, read_y] 4)
def pr_10 (i : Fin 4) : Nat := pr_10_list.getD i.1 0
def pid_10 (i : Fin 4) : Nat := i.1
theorem j_10_perp_checked : ObeliskUnified.Covers pr_10 pid_10 := (fibre_iff pr_10 pid_10).mp (checkFibre_sound rfl)

def cq_11_0_list : List Bool := [false, true, false, true]
def cq_11_0 (i : Fin 4) : Bool := cq_11_0_list.getD i.1 false
def cq_11_1_list : List Bool := [false, false, true, true]
def cq_11_1 (i : Fin 4) : Bool := cq_11_1_list.getD i.1 false
def csub_11 : List (Fin 4) := [(⟨0, by decide⟩ : Fin 4), (⟨1, by decide⟩ : Fin 4), (⟨2, by decide⟩ : Fin 4), (⟨3, by decide⟩ : Fin 4)]
theorem j_11_cancel_checked : (2 ≤ csub_11.length ∧ csub_11.length % 2 = 0) ∧ cancels csub_11 cq_11_0 = false ∧ cancels csub_11 cq_11_1 = false := by decide

def cq_12_0_list : List Bool := [false, true, false, true]
def cq_12_0 (i : Fin 4) : Bool := cq_12_0_list.getD i.1 false
def cq_12_1_list : List Bool := [false, false, true, true]
def cq_12_1 (i : Fin 4) : Bool := cq_12_1_list.getD i.1 false
def cq_12_2_list : List Bool := [true, true, false, true]
def cq_12_2 (i : Fin 4) : Bool := cq_12_2_list.getD i.1 false
def csub_12 : List (Fin 4) := [(⟨0, by decide⟩ : Fin 4), (⟨1, by decide⟩ : Fin 4), (⟨2, by decide⟩ : Fin 4), (⟨3, by decide⟩ : Fin 4)]
theorem j_12_cancel_checked : ¬ ((2 ≤ csub_12.length ∧ csub_12.length % 2 = 0) ∧ cancels csub_12 cq_12_0 = false ∧ cancels csub_12 cq_12_1 = false ∧ cancels csub_12 cq_12_2 = false) := by decide

#print axioms modelD_valid
#print axioms alg_z_verified
#print axioms alg_a_verified
#print axioms alg_b_verified
#print axioms alg_c_verified
#print axioms alg_pa_verified
#print axioms alg_pb_verified
#print axioms alg_pc_verified
#print axioms alg_pz_verified
#print axioms j_0_force_checked
#print axioms j_1_covers_refuted
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_build0_refuted
#print axioms j_6_build_target_0
#print axioms j_6_build_target_1
#print axioms j_7_build_target_0
#print axioms j_7_build_target_1
#print axioms j_7_encode_covers
#print axioms j_8_build_target_0
#print axioms j_8_encode_covers
#print axioms j_9_derive_proved
#print axioms j_10_perp_checked
#print axioms j_11_cancel_checked
#print axioms j_12_cancel_checked
end Cert_SingleProfile
