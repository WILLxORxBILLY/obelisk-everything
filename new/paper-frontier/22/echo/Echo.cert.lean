import ForceDictionary
set_option autoImplicit false
namespace Cert_Repeat
open ObeliskFundamental

def alg_originX : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_originX_verified : ObeliskDictionary.SignedWord.eqWord alg_originX (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_axisJ : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_axisJ_verified : ObeliskDictionary.SignedWord.eqWord alg_axisJ (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_back : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.inv alg_axisJ)
theorem alg_back_verified : ObeliskDictionary.SignedWord.eqWord alg_back (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_second : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_axisJ alg_originX)
theorem alg_second_verified : ObeliskDictionary.SignedWord.eqWord alg_second (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_negative : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_axisJ alg_second)
theorem alg_negative_verified : ObeliskDictionary.SignedWord.eqWord alg_negative (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_flipped : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_axisJ alg_originX) alg_back)
theorem alg_flipped_verified : ObeliskDictionary.SignedWord.eqWord alg_flipped (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_partner : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_axisJ alg_second) alg_back)
theorem alg_partner_verified : ObeliskDictionary.SignedWord.eqWord alg_partner (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_once : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_axisJ alg_flipped)
theorem alg_once_verified : ObeliskDictionary.SignedWord.eqWord alg_once (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_twice : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_axisJ alg_once)
theorem alg_twice_verified : ObeliskDictionary.SignedWord.eqWord alg_twice (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_restored : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_axisJ alg_twice) alg_back)
theorem alg_restored_verified : ObeliskDictionary.SignedWord.eqWord alg_restored (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_evenpair : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_axisJ alg_flipped) alg_back)
theorem alg_evenpair_verified : ObeliskDictionary.SignedWord.eqWord alg_evenpair (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def fw_0_list : List Nat := [0, 0, 0, 0]
def fw_0 (i : Fin 4) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, false]
def fq_0 (i : Fin 4) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := [0, 0, 0, 0]
def fw_1 (i : Fin 4) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [true, true, true, true]
def fq_1 (i : Fin 4) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_2_list : List Nat := [0, 0, 0, 0]
def fw_2 (i : Fin 4) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false, true, true]
def fq_2 (i : Fin 4) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.free 0 2) := by decide

def dreads_mat_3 : List (List Bool) := [[false], [false], [true], [true]]
def dreads_3 (x : Fin 4) (r : Fin 1) : Bool := (dreads_mat_3.getD x.1 []).getD r.1 false
def dtgt_3_list : List Bool := [false, false, true, true]
def dtgt_3 (i : Fin 4) : Bool := dtgt_3_list.getD i.1 false
def dform_3 : ObeliskDictionary.Formula 1 := (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 1))
theorem j_3_derive_proved : ∀ x : Fin 4, dform_3.eval (dreads_3 x) = dtgt_3 x := by decide

def dreads_mat_4 : List (List Bool) := [[true], [true], [false], [false]]
def dreads_4 (x : Fin 4) (r : Fin 1) : Bool := (dreads_mat_4.getD x.1 []).getD r.1 false
def dtgt_4_list : List Bool := [false, false, true, true]
def dtgt_4 (i : Fin 4) : Bool := dtgt_4_list.getD i.1 false
def dform_4 : ObeliskDictionary.Formula 1 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 1)))
theorem j_4_derive_proved : ∀ x : Fin 4, dform_4.eval (dreads_4 x) = dtgt_4 x := by decide

def dreads_mat_5 : List (List Bool) := [[false], [true], [true], [false]]
def dreads_5 (x : Fin 4) (r : Fin 1) : Bool := (dreads_mat_5.getD x.1 []).getD r.1 false
def dtgt_5_list : List Bool := [false, false, true, true]
def dtgt_5 (i : Fin 4) : Bool := dtgt_5_list.getD i.1 false
theorem j_5_derive_refuted : (∀ r : Fin 1, dreads_5 ⟨0, by decide⟩ r = dreads_5 ⟨3, by decide⟩ r) ∧ dtgt_5 ⟨0, by decide⟩ ≠ dtgt_5 ⟨3, by decide⟩ := by decide

def dreads_mat_6 : List (List Bool) := [[false, false], [true, true], [true, false], [false, true]]
def dreads_6 (x : Fin 4) (r : Fin 2) : Bool := (dreads_mat_6.getD x.1 []).getD r.1 false
def dtgt_6_list : List Bool := [false, false, true, true]
def dtgt_6 (i : Fin 4) : Bool := dtgt_6_list.getD i.1 false
def dform_6 : ObeliskDictionary.Formula 2 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2)))))
theorem j_6_derive_proved : ∀ x : Fin 4, dform_6.eval (dreads_6 x) = dtgt_6 x := by decide

def fw_7_list : List Nat := [0]
def fw_7 (i : Fin 1) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [true]
def fq_7 (i : Fin 1) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_8_list : List Nat := [0]
def fw_8 (i : Fin 1) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [false]
def fq_8 (i : Fin 1) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_9_list : List Nat := [0]
def fw_9 (i : Fin 1) : Nat := fw_9_list.getD i.1 0
def fq_9_list : List Bool := [false]
def fq_9 (i : Fin 1) : Bool := fq_9_list.getD i.1 false
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_10_list : List Nat := [0]
def fw_10 (i : Fin 1) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [true]
def fq_10 (i : Fin 1) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

#print axioms alg_originX_verified
#print axioms alg_axisJ_verified
#print axioms alg_back_verified
#print axioms alg_second_verified
#print axioms alg_negative_verified
#print axioms alg_flipped_verified
#print axioms alg_partner_verified
#print axioms alg_once_verified
#print axioms alg_twice_verified
#print axioms alg_restored_verified
#print axioms alg_evenpair_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_derive_proved
#print axioms j_4_derive_proved
#print axioms j_5_derive_refuted
#print axioms j_6_derive_proved
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_force_checked
#print axioms j_10_force_checked
end Cert_Repeat
