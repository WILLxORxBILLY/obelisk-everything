import ForceDictionary
set_option autoImplicit false
namespace Cert_Four
open ObeliskFundamental

def pr_0_list : List Nat := [0, 1, 1, 0]
def pr_0 (i : Fin 4) : Nat := pr_0_list.getD i.1 0
def pid_0 (i : Fin 4) : Nat := i.1
theorem j_0_perp_checked : ¬ ObeliskUnified.Covers pr_0 pid_0 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨3, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff pr_0 pid_0).mpr h)

def fw_1_list : List Nat := [0, 1, 1, 0]
def fw_1 (i : Fin 4) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, false, false, true]
def fq_1 (i : Fin 4) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.free 0 3) := by decide

def fw_2_list : List Nat := [0, 1, 1, 0]
def fw_2 (i : Fin 4) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false, false, true]
def fq_2 (i : Fin 4) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def r_3_list : List Nat := [0, 0, 1, 1]
def r_3 (i : Fin 4) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [0, 0, 0, 1]
def q_3 (i : Fin 4) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_refuted : ¬ ObeliskUnified.Covers r_3 q_3 := fun h =>
  collision_refutes (x := (⟨2, by decide⟩ : Fin 4)) (y := (⟨3, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_3 q_3).mpr h)

def r_4_list : List Nat := [0, 1, 0, 1]
def r_4 (i : Fin 4) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [0, 0, 0, 1]
def q_4 (i : Fin 4) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 4)) (y := (⟨3, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def r_5_list : List Nat := [0, 1, 1, 0]
def r_5 (i : Fin 4) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := [0, 0, 0, 1]
def q_5 (i : Fin 4) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨3, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def r_6_list : List Nat := [0, 1, 2, 3]
def r_6 (i : Fin 4) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := [0, 0, 0, 1]
def q_6 (i : Fin 4) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_proved : ObeliskUnified.Covers r_6 q_6 := (fibre_iff r_6 q_6).mp (checkFibre_sound rfl)

def bw_7_0_list : List Bool := [false, false, true, true]
def bw_7_0 (i : Fin 4) : Bool := bw_7_0_list.getD i.1 false
def bw_7_1_list : List Bool := [false, true, false, true]
def bw_7_1 (i : Fin 4) : Bool := bw_7_1_list.getD i.1 false
def ftgt_7_list : List Bool := [false, false, false, true]
def ftgt_7 (i : Fin 4) : Bool := ftgt_7_list.getD i.1 false
inductive Bank_7 : (Fin 4 → Bool) → Prop where
  | w0 : Bank_7 bw_7_0
  | w1 : Bank_7 bw_7_1
def cancelS_7 : List (Fin 4) := [(⟨0, by decide⟩ : Fin 4), (⟨1, by decide⟩ : Fin 4), (⟨2, by decide⟩ : Fin 4), (⟨3, by decide⟩ : Fin 4)]
theorem j_7_build0_refuted : ¬ InAffine Bank_7 ftgt_7 := by
  apply cancellation_refutes_free_build cancelS_7 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def w_8_0_list : List Bool := [false, false, true, true]
def w_8_0 (i : Fin 4) : Bool := w_8_0_list.getD i.1 false
def w_8_1_list : List Bool := [false, true, false, true]
def w_8_1 (i : Fin 4) : Bool := w_8_1_list.getD i.1 false
def tgt_8_0_list : List Bool := [true, true, false, false]
def tgt_8_0 (i : Fin 4) : Bool := tgt_8_0_list.getD i.1 false
def out_8_0 (x : Fin 4) : Bool := (xor true (w_8_0 x))
theorem j_8_build_target_0 : out_8_0 = tgt_8_0 := checkBoolEq_sound rfl

def tgt_8_1_list : List Bool := [true, false, true, false]
def tgt_8_1 (i : Fin 4) : Bool := tgt_8_1_list.getD i.1 false
def out_8_1 (x : Fin 4) : Bool := (xor true (w_8_1 x))
theorem j_8_build_target_1 : out_8_1 = tgt_8_1 := checkBoolEq_sound rfl

def epanel_8_list : List Nat := [3, 1, 2, 0]
def epanel_8 (i : Fin 4) : Nat := epanel_8_list.getD i.1 0
def etgt_8_list : List Nat := [0, 0, 0, 1]
def etgt_8 (i : Fin 4) : Nat := etgt_8_list.getD i.1 0
theorem j_8_encode_covers : ObeliskUnified.Covers epanel_8 etgt_8 := (fibre_iff epanel_8 etgt_8).mp (checkFibre_sound rfl)

def w_9_0_list : List Bool := [false, false, true, true]
def w_9_0 (i : Fin 4) : Bool := w_9_0_list.getD i.1 false
def w_9_1_list : List Bool := [false, true, false, true]
def w_9_1 (i : Fin 4) : Bool := w_9_1_list.getD i.1 false
def w_9_2 (x : Fin 4) : Bool := (xor true (w_9_0 x)) && (xor true (w_9_1 x))
def tgt_9_0_list : List Bool := [true, true, true, false]
def tgt_9_0 (i : Fin 4) : Bool := tgt_9_0_list.getD i.1 false
def out_9_0 (x : Fin 4) : Bool := (xor (xor (xor false (w_9_0 x)) (w_9_1 x)) (w_9_2 x))
theorem j_9_build_target_0 : out_9_0 = tgt_9_0 := checkBoolEq_sound rfl

def epanel_9_list : List Nat := [1, 1, 1, 0]
def epanel_9 (i : Fin 4) : Nat := epanel_9_list.getD i.1 0
def etgt_9_list : List Nat := [0, 0, 0, 1]
def etgt_9 (i : Fin 4) : Nat := etgt_9_list.getD i.1 0
theorem j_9_encode_covers : ObeliskUnified.Covers epanel_9 etgt_9 := (fibre_iff epanel_9 etgt_9).mp (checkFibre_sound rfl)

#print axioms j_0_perp_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_covers_refuted
#print axioms j_4_covers_refuted
#print axioms j_5_covers_refuted
#print axioms j_6_covers_proved
#print axioms j_7_build0_refuted
#print axioms j_8_build_target_0
#print axioms j_8_build_target_1
#print axioms j_8_encode_covers
#print axioms j_9_build_target_0
#print axioms j_9_encode_covers
end Cert_Four
