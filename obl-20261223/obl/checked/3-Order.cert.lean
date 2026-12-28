import ForceDictionary
set_option autoImplicit false
namespace Cert_Order
open ObeliskFundamental

def alg_x : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_x_verified : ObeliskDictionary.SignedWord.eqWord alg_x (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_z : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_z_verified : ObeliskDictionary.SignedWord.eqWord alg_z (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_xz : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_x alg_z)
theorem alg_xz_verified : ObeliskDictionary.SignedWord.eqWord alg_xz (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_zx : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_z alg_x)
theorem alg_zx_verified : ObeliskDictionary.SignedWord.eqWord alg_zx (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def r_0_list : List Nat := [0, 1, 2, 3, 1, 0, 3, 2, 2, 3, 0, 1, 3, 2, 1, 0]
def r_0 (i : Fin 16) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 0, 0, 0, 0, 0, 1, 1, 0, 1, 0, 1, 0, 1, 1, 0]
def q_0 (i : Fin 16) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 16)) (y := (⟨11, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_0 q_0).mpr h)

def og_gens_1 : List Nat := [65535, 65280, 61680, 52428, 43690]
def og_aff_1 (c : Nat) : Nat := (List.range 5).foldl (fun acc i => if c.testBit i then acc ^^^ (og_gens_1.getD i 0) else acc) 0
def og_in_ext_1 (g t : Nat) : Bool := (List.range 32).any (fun c => let base := og_aff_1 c; base == t || (base ^^^ g) == t)
def og_one_gate_feasible_1 : Bool := (List.range 32).any (fun a => (List.range (a + 1)).any (fun b => let g := (og_aff_1 a) &&& (og_aff_1 b); ([27328] : List Nat).all (fun t => og_in_ext_1 g t)))
theorem j_1_build1_refuted : og_one_gate_feasible_1 = false := by decide

def w_2_0_list : List Bool := [false, false, false, false, false, false, false, false, true, true, true, true, true, true, true, true]
def w_2_0 (i : Fin 16) : Bool := w_2_0_list.getD i.1 false
def w_2_1_list : List Bool := [false, false, false, false, true, true, true, true, false, false, false, false, true, true, true, true]
def w_2_1 (i : Fin 16) : Bool := w_2_1_list.getD i.1 false
def w_2_2_list : List Bool := [false, false, true, true, false, false, true, true, false, false, true, true, false, false, true, true]
def w_2_2 (i : Fin 16) : Bool := w_2_2_list.getD i.1 false
def w_2_3_list : List Bool := [false, true, false, true, false, true, false, true, false, true, false, true, false, true, false, true]
def w_2_3 (i : Fin 16) : Bool := w_2_3_list.getD i.1 false
def w_2_4 (x : Fin 16) : Bool := (xor true (w_2_0 x)) && (xor true (w_2_3 x))
def w_2_5 (x : Fin 16) : Bool := (xor true (w_2_1 x)) && (xor true (w_2_2 x))
def tgt_2_0_list : List Bool := [false, false, false, false, false, false, true, true, false, true, false, true, false, true, true, false]
def tgt_2_0 (i : Fin 16) : Bool := tgt_2_0_list.getD i.1 false
def out_2_0 (x : Fin 16) : Bool := (xor (xor (xor (xor (xor (xor false (w_2_0 x)) (w_2_1 x)) (w_2_2 x)) (w_2_3 x)) (w_2_4 x)) (w_2_5 x))
theorem j_2_build_target_0 : out_2_0 = tgt_2_0 := checkBoolEq_sound rfl

def fw_3_list : List Nat := [1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1]
def fw_3 (i : Fin 16) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, false, false, false, false, false, true, true, false, true, false, true, false, true, true, false]
def fq_3 (i : Fin 16) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3]
def fw_4 (i : Fin 16) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true]
def fq_4 (i : Fin 16) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 3 fq_4 = (ObeliskDictionary.ForceVal.forcedTrue 12) := by decide

def fw_5_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3]
def fw_5 (i : Fin 16) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true]
def fq_5 (i : Fin 16) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 4) := by decide

def fw_6_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3]
def fw_6 (i : Fin 16) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true]
def fq_6 (i : Fin 16) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 2 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 8) := by decide

def fw_7_list : List Nat := [0, 1]
def fw_7 (i : Fin 2) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [false, true]
def fq_7 (i : Fin 2) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := [0, 1]
def fw_8 (i : Fin 2) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [false, true]
def fq_8 (i : Fin 2) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 1 fq_8 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_9_list : List Nat := [0, 0, 1]
def fw_9 (i : Fin 3) : Nat := fw_9_list.getD i.1 0
def fq_9_list : List Bool := [false, false, true]
def fq_9 (i : Fin 3) : Bool := fq_9_list.getD i.1 false
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 1 fq_9 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def fw_10_list : List Nat := [0, 0, 1]
def fw_10 (i : Fin 3) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [false, false, true]
def fq_10 (i : Fin 3) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms alg_x_verified
#print axioms alg_z_verified
#print axioms alg_xz_verified
#print axioms alg_zx_verified
#print axioms j_0_covers_refuted
#print axioms j_1_build1_refuted
#print axioms j_2_build_target_0
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_force_checked
#print axioms j_10_force_checked
end Cert_Order
