import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Admission
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_Z : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_Z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_Z) = [false, false] := by decide

def alg_F : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_F_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_F) = [true, true] := by decide

def alg_s : Bool := (ObeliskDictionary.pairD modelD alg_Z (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_s_verified : alg_s = false := by decide

def alg_t : Bool := (ObeliskDictionary.pairD modelD alg_Z (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_t_verified : alg_t = false := by decide

def alg_u : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_Z)
theorem alg_u_verified : alg_u = false := by decide

def alg_v : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_v_verified : alg_v = true := by decide

def alg_w : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_F)
theorem alg_w_verified : alg_w = true := by decide

def read_anySide : List Nat := (ObeliskDictionary.otherNatLists [(if alg_s then 1 else 0), (if alg_u then 1 else 0), (if alg_v then 1 else 0), (if alg_v then 1 else 0)] [(if alg_t then 1 else 0), (if alg_v then 1 else 0), (if alg_u then 1 else 0), (if alg_w then 1 else 0)])

def read_joint : List Nat := (ObeliskDictionary.changeNatLists [(if alg_s then 1 else 0), (if alg_u then 1 else 0), (if alg_v then 1 else 0), (if alg_v then 1 else 0)] [(if alg_t then 1 else 0), (if alg_v then 1 else 0), (if alg_u then 1 else 0), (if alg_w then 1 else 0)])

def read_onlyR : List Nat := (ObeliskDictionary.otherNatLists [(if alg_t then 1 else 0), (if alg_v then 1 else 0), (if alg_u then 1 else 0), (if alg_w then 1 else 0)] read_joint)

def read_onlyL : List Nat := (ObeliskDictionary.otherNatLists [(if alg_s then 1 else 0), (if alg_u then 1 else 0), (if alg_v then 1 else 0), (if alg_v then 1 else 0)] read_joint)

def read_old : List Nat := (ObeliskDictionary.packJointReadings [[(if alg_s then 1 else 0), (if alg_u then 1 else 0), (if alg_v then 1 else 0), (if alg_v then 1 else 0)], [(if alg_t then 1 else 0), (if alg_v then 1 else 0), (if alg_u then 1 else 0), (if alg_w then 1 else 0)]] 4)

def read_pOdd : List Nat := (ObeliskDictionary.otherNatLists [(if alg_u then 1 else 0), (if alg_v then 1 else 0)] [(if alg_v then 1 else 0), (if alg_u then 1 else 0)])

def read_pOnlyR : List Nat := (ObeliskDictionary.otherNatLists [(if alg_v then 1 else 0), (if alg_u then 1 else 0)] (ObeliskDictionary.changeNatLists [(if alg_u then 1 else 0), (if alg_v then 1 else 0)] [(if alg_v then 1 else 0), (if alg_u then 1 else 0)]))

def read_defect : List Nat := (ObeliskDictionary.otherNatLists [(if alg_s then 1 else 0), (if alg_v then 1 else 0)] [(if alg_v then 1 else 0), (if alg_v then 1 else 0)])

def fw_0_list : List Nat := read_anySide
def fw_0 (i : Fin 4) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_onlyR
def fq_0 (i : Fin 4) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := read_onlyR
def fw_1 (i : Fin 4) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := read_anySide
def fq_1 (i : Fin 4) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_2_list : List Nat := read_anySide
def fw_2 (i : Fin 4) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := read_onlyR
def fq_2 (i : Fin 4) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.free 2 1) := by decide

def fw_3_list : List Nat := read_anySide
def fw_3 (i : Fin 4) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := read_onlyR
def fq_3 (i : Fin 4) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 2 fq_3 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 4, fw_3 i ≠ 2) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_3 2 fq_3).mp (by decide)⟩

def r_4_list : List Nat := read_anySide
def r_4 (i : Fin 4) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := read_onlyR
def q_4 (i : Fin 4) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 4)) (y := (⟨2, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def r_5_list : List Nat := read_old
def r_5 (i : Fin 4) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := read_onlyR
def q_5 (i : Fin 4) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_proved : ObeliskUnified.Covers r_5 q_5 := (fibre_iff r_5 q_5).mp (checkFibre_sound rfl)

def dreads_cols_6 : List (List Nat) := [read_anySide]
def dreads_6 (x : Fin 4) (r : Fin 1) : Bool := ((dreads_cols_6.getD r.1 []).getD x.1 0) != 0
def dtgt_6_nat_list : List Nat := read_onlyR
def dtgt_6 (i : Fin 4) : Bool := (dtgt_6_nat_list.getD i.1 0) != 0
theorem j_6_derive_refuted : (∀ r : Fin 1, dreads_6 ⟨1, by decide⟩ r = dreads_6 ⟨2, by decide⟩ r) ∧ dtgt_6 ⟨1, by decide⟩ ≠ dtgt_6 ⟨2, by decide⟩ := by decide

def dreads_cols_7 : List (List Nat) := [read_anySide, [(if alg_s then 1 else 0), (if alg_u then 1 else 0), (if alg_v then 1 else 0), (if alg_v then 1 else 0)]]
def dreads_7 (x : Fin 4) (r : Fin 2) : Bool := ((dreads_cols_7.getD r.1 []).getD x.1 0) != 0
def dtgt_7_nat_list : List Nat := read_onlyR
def dtgt_7 (i : Fin 4) : Bool := (dtgt_7_nat_list.getD i.1 0) != 0
def dform_7 : ObeliskDictionary.Formula 2 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.Formula.bit false))))
theorem j_7_derive_proved : ∀ x : Fin 4, dform_7.eval (dreads_7 x) = dtgt_7 x := by decide

def cq_8_0_list : List Bool := [false, false, true, true]
def cq_8_0 (i : Fin 4) : Bool := cq_8_0_list.getD i.1 false
def cq_8_1_list : List Bool := [false, true, false, true]
def cq_8_1 (i : Fin 4) : Bool := cq_8_1_list.getD i.1 false
def cq_8_2_list : List Bool := [false, true, true, false]
def cq_8_2 (i : Fin 4) : Bool := cq_8_2_list.getD i.1 false
def csub_8 : List (Fin 4) := [(⟨0, by decide⟩ : Fin 4), (⟨1, by decide⟩ : Fin 4), (⟨2, by decide⟩ : Fin 4), (⟨3, by decide⟩ : Fin 4)]
theorem j_8_cancel_checked : (2 ≤ csub_8.length ∧ csub_8.length % 2 = 0) ∧ cancels csub_8 cq_8_0 = false ∧ cancels csub_8 cq_8_1 = false ∧ cancels csub_8 cq_8_2 = false := by decide

def cq_9_0_list : List Bool := [false, false, true, true]
def cq_9_0 (i : Fin 4) : Bool := cq_9_0_list.getD i.1 false
def cq_9_1_list : List Bool := [false, true, false, true]
def cq_9_1 (i : Fin 4) : Bool := cq_9_1_list.getD i.1 false
def cq_9_2_list : List Bool := [false, true, false, false]
def cq_9_2 (i : Fin 4) : Bool := cq_9_2_list.getD i.1 false
def csub_9 : List (Fin 4) := [(⟨0, by decide⟩ : Fin 4), (⟨1, by decide⟩ : Fin 4), (⟨2, by decide⟩ : Fin 4), (⟨3, by decide⟩ : Fin 4)]
theorem j_9_cancel_checked : ¬ ((2 ≤ csub_9.length ∧ csub_9.length % 2 = 0) ∧ cancels csub_9 cq_9_0 = false ∧ cancels csub_9 cq_9_1 = false ∧ cancels csub_9 cq_9_2 = false) := by decide

def w_10_0_list : List Bool := [false, false, true, true]
def w_10_0 (i : Fin 4) : Bool := w_10_0_list.getD i.1 false
def w_10_1_list : List Bool := [false, true, false, true]
def w_10_1 (i : Fin 4) : Bool := w_10_1_list.getD i.1 false
def tgt_10_0_list : List Bool := [false, true, true, false]
def tgt_10_0 (i : Fin 4) : Bool := tgt_10_0_list.getD i.1 false
def out_10_0 (x : Fin 4) : Bool := (xor (xor false (w_10_0 x)) (w_10_1 x))
theorem j_10_build_target_0 : out_10_0 = tgt_10_0 := checkBoolEq_sound rfl

def bw_11_0_list : List Bool := [false, false, true, true]
def bw_11_0 (i : Fin 4) : Bool := bw_11_0_list.getD i.1 false
def bw_11_1_list : List Bool := [false, true, false, true]
def bw_11_1 (i : Fin 4) : Bool := bw_11_1_list.getD i.1 false
def ftgt_11_list : List Bool := [false, true, false, false]
def ftgt_11 (i : Fin 4) : Bool := ftgt_11_list.getD i.1 false
inductive Bank_11 : (Fin 4 → Bool) → Prop where
  | w0 : Bank_11 bw_11_0
  | w1 : Bank_11 bw_11_1
def cancelS_11 : List (Fin 4) := [(⟨0, by decide⟩ : Fin 4), (⟨1, by decide⟩ : Fin 4), (⟨2, by decide⟩ : Fin 4), (⟨3, by decide⟩ : Fin 4)]
theorem j_11_build0_refuted : ¬ InAffine Bank_11 ftgt_11 := by
  apply cancellation_refutes_free_build cancelS_11 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def w_12_0_list : List Bool := [false, false, true, true]
def w_12_0 (i : Fin 4) : Bool := w_12_0_list.getD i.1 false
def w_12_1_list : List Bool := [false, true, false, true]
def w_12_1 (i : Fin 4) : Bool := w_12_1_list.getD i.1 false
def w_12_2 (x : Fin 4) : Bool := (xor true (w_12_0 x)) && (xor true (w_12_1 x))
def tgt_12_0_list : List Bool := [false, true, false, false]
def tgt_12_0 (i : Fin 4) : Bool := tgt_12_0_list.getD i.1 false
def out_12_0 (x : Fin 4) : Bool := (xor (xor true (w_12_0 x)) (w_12_2 x))
theorem j_12_build_target_0 : out_12_0 = tgt_12_0 := checkBoolEq_sound rfl

def tgt_12_1_list : List Bool := [false, false, true, false]
def tgt_12_1 (i : Fin 4) : Bool := tgt_12_1_list.getD i.1 false
def out_12_1 (x : Fin 4) : Bool := (xor (xor true (w_12_1 x)) (w_12_2 x))
theorem j_12_build_target_1 : out_12_1 = tgt_12_1 := checkBoolEq_sound rfl

def tgt_12_2_list : List Bool := [false, true, true, false]
def tgt_12_2 (i : Fin 4) : Bool := tgt_12_2_list.getD i.1 false
def out_12_2 (x : Fin 4) : Bool := (xor (xor false (w_12_0 x)) (w_12_1 x))
theorem j_12_build_target_2 : out_12_2 = tgt_12_2 := checkBoolEq_sound rfl

def og_gens_13 : List Nat := [15, 12, 10]
def og_aff_13 (c : Nat) : Nat := (List.range 3).foldl (fun acc i => if c.testBit i then acc ^^^ (og_gens_13.getD i 0) else acc) 0
def og_in_ext_13 (g t : Nat) : Bool := (List.range 8).any (fun c => let base := og_aff_13 c; base == t || (base ^^^ g) == t)
def og_one_gate_feasible_13 : Bool := (List.range 8).any (fun a => (List.range (a + 1)).any (fun b => let g := (og_aff_13 a) &&& (og_aff_13 b); ([2] : List Nat).all (fun t => og_in_ext_13 g t)))
theorem j_13_encode_w1_b1_refuted : og_one_gate_feasible_13 = false := by decide

def w_14_0_list : List Bool := [false, false, true, true]
def w_14_0 (i : Fin 4) : Bool := w_14_0_list.getD i.1 false
def w_14_1_list : List Bool := [false, true, false, true]
def w_14_1 (i : Fin 4) : Bool := w_14_1_list.getD i.1 false
def w_14_2 (x : Fin 4) : Bool := (xor true (w_14_0 x)) && (xor true (w_14_1 x))
def tgt_14_0_list : List Bool := [false, true, false, false]
def tgt_14_0 (i : Fin 4) : Bool := tgt_14_0_list.getD i.1 false
def out_14_0 (x : Fin 4) : Bool := (xor (xor true (w_14_0 x)) (w_14_2 x))
theorem j_14_build_target_0 : out_14_0 = tgt_14_0 := checkBoolEq_sound rfl

def epanel_14_list : List Nat := [0, 1, 0, 0]
def epanel_14 (i : Fin 4) : Nat := epanel_14_list.getD i.1 0
def etgt_14_list : List Nat := [0, 1, 0, 0]
def etgt_14 (i : Fin 4) : Nat := etgt_14_list.getD i.1 0
theorem j_14_encode_covers : ObeliskUnified.Covers epanel_14 etgt_14 := (fibre_iff epanel_14 etgt_14).mp (checkFibre_sound rfl)

def w_15_0_list : List Bool := [false, false, true, true]
def w_15_0 (i : Fin 4) : Bool := w_15_0_list.getD i.1 false
def w_15_1_list : List Bool := [false, true, false, true]
def w_15_1 (i : Fin 4) : Bool := w_15_1_list.getD i.1 false
def tgt_15_0_list : List Bool := [true, true, false, false]
def tgt_15_0 (i : Fin 4) : Bool := tgt_15_0_list.getD i.1 false
def out_15_0 (x : Fin 4) : Bool := (xor true (w_15_0 x))
theorem j_15_build_target_0 : out_15_0 = tgt_15_0 := checkBoolEq_sound rfl

def tgt_15_1_list : List Bool := [true, false, true, false]
def tgt_15_1 (i : Fin 4) : Bool := tgt_15_1_list.getD i.1 false
def out_15_1 (x : Fin 4) : Bool := (xor true (w_15_1 x))
theorem j_15_build_target_1 : out_15_1 = tgt_15_1 := checkBoolEq_sound rfl

def epanel_15_list : List Nat := [3, 1, 2, 0]
def epanel_15 (i : Fin 4) : Nat := epanel_15_list.getD i.1 0
def etgt_15_list : List Nat := [0, 1, 0, 0]
def etgt_15 (i : Fin 4) : Nat := etgt_15_list.getD i.1 0
theorem j_15_encode_covers : ObeliskUnified.Covers epanel_15 etgt_15 := (fibre_iff epanel_15 etgt_15).mp (checkFibre_sound rfl)

def w_16_0_list : List Bool := [false, true]
def w_16_0 (i : Fin 2) : Bool := w_16_0_list.getD i.1 false
def w_16_1_list : List Bool := [true, false]
def w_16_1 (i : Fin 2) : Bool := w_16_1_list.getD i.1 false
def tgt_16_0_list : List Bool := [true, false]
def tgt_16_0 (i : Fin 2) : Bool := tgt_16_0_list.getD i.1 false
def out_16_0 (x : Fin 2) : Bool := (xor true (w_16_0 x))
theorem j_16_build_target_0 : out_16_0 = tgt_16_0 := checkBoolEq_sound rfl

def r_17_list : List Nat := read_pOdd
def r_17 (i : Fin 2) : Nat := r_17_list.getD i.1 0
def q_17_list : List Nat := read_pOnlyR
def q_17 (i : Fin 2) : Nat := q_17_list.getD i.1 0
theorem j_17_covers_refuted : ¬ ObeliskUnified.Covers r_17 q_17 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_17 q_17).mpr h)

def fw_18_list : List Nat := [(if alg_u then 1 else 0), (if alg_u then 1 else 0)]
def fw_18 (i : Fin 2) : Nat := fw_18_list.getD i.1 0
def fq_18_nat_list : List Nat := [(if alg_s then 1 else 0), (if alg_v then 1 else 0)]
def fq_18 (i : Fin 2) : Bool := (fq_18_nat_list.getD i.1 0) != 0
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 0 fq_18 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_19_list : List Nat := read_defect
def fw_19 (i : Fin 2) : Nat := fw_19_list.getD i.1 0
def fq_19_nat_list : List Nat := [(if alg_s then 1 else 0), (if alg_v then 1 else 0)]
def fq_19 (i : Fin 2) : Bool := (fq_19_nat_list.getD i.1 0) != 0
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 0 fq_19 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_20_list : List Nat := read_defect
def fw_20 (i : Fin 2) : Nat := fw_20_list.getD i.1 0
def fq_20_nat_list : List Nat := [(if alg_s then 1 else 0), (if alg_v then 1 else 0)]
def fq_20 (i : Fin 2) : Bool := (fq_20_nat_list.getD i.1 0) != 0
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 1 fq_20 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms modelD_valid
#print axioms alg_Z_verified
#print axioms alg_F_verified
#print axioms alg_s_verified
#print axioms alg_t_verified
#print axioms alg_u_verified
#print axioms alg_v_verified
#print axioms alg_w_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_covers_refuted
#print axioms j_5_covers_proved
#print axioms j_6_derive_refuted
#print axioms j_7_derive_proved
#print axioms j_8_cancel_checked
#print axioms j_9_cancel_checked
#print axioms j_10_build_target_0
#print axioms j_11_build0_refuted
#print axioms j_12_build_target_0
#print axioms j_12_build_target_1
#print axioms j_12_build_target_2
#print axioms j_13_encode_w1_b1_refuted
#print axioms j_14_build_target_0
#print axioms j_14_encode_covers
#print axioms j_15_build_target_0
#print axioms j_15_build_target_1
#print axioms j_15_encode_covers
#print axioms j_16_build_target_0
#print axioms j_17_covers_refuted
#print axioms j_18_force_checked
#print axioms j_19_force_checked
#print axioms j_20_force_checked
end Cert_Admission
