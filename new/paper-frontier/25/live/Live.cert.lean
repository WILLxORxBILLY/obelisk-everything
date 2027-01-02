import ForceDictionary
set_option autoImplicit false
namespace Cert_Contact
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, false, false, false, false, true, false, false, true, false, false], [false, false, false, false, false, false, true, false, false, true, false], [false, false, false, false, false, false, false, true, false, false, true], [false, false, false, false, false, false, false, false, true, true, false], [false, false, false, false, false, false, false, false, false, true, false], [true, false, false, false, false, false, false, false, false, false, true], [false, true, false, false, false, false, false, false, false, false, false], [false, false, true, false, false, false, false, false, false, false, true], [true, false, false, true, false, false, false, false, false, false, false], [false, true, false, true, true, false, false, false, false, false, false], [false, false, true, false, false, true, false, true, false, false, false]]
def modelD (i j : Fin 11) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_bond : Fin 11 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 11)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 11)))
theorem alg_bond_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bond) = [true, false, false, false, false, true, false, false, true, false, true] := by decide

def case_live : List (Fin 11 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 11)), (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 11)), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 11)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 11))) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 11))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 11)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 11))) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 11))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 11)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 11))) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 11))) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 11))) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 11))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 11)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 11))) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 11))) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 11))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 11))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 11)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 11))) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 11))) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 11))) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 11))) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 11))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 11))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 11)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 11))) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 11))) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 11))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 11))) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 11))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 11)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 11))) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 11))) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 11))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 11))) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 11))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 11))) (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 11))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 11)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 11))) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 11))) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 11))) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 11))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 11))) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 11))), (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 11)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 11))) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 11))) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 11))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 11))) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 11))) (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 11))) (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 11)))]

def fw_0_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_0 (i : Fin 11) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD alg_bond case_live) (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 11)) case_live) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 11)) case_live)))
def fq_0 (i : Fin 11) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_1 (i : Fin 11) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false]
def fq_1 (i : Fin 11) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_2 (i : Fin 11) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false]
def fq_2 (i : Fin 11) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_3 (i : Fin 11) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false]
def fq_3 (i : Fin 11) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_4 (i : Fin 11) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false]
def fq_4 (i : Fin 11) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_5 (i : Fin 11) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false]
def fq_5 (i : Fin 11) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_6 (i : Fin 11) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false]
def fq_6 (i : Fin 11) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_7 (i : Fin 11) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false]
def fq_7 (i : Fin 11) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_8 (i : Fin 11) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false]
def fq_8 (i : Fin 11) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_9_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_9 (i : Fin 11) : Nat := fw_9_list.getD i.1 0
def fq_9_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false]
def fq_9 (i : Fin 11) : Bool := fq_9_list.getD i.1 false
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_10_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_10 (i : Fin 11) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false]
def fq_10 (i : Fin 11) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_11 (i : Fin 11) : Nat := fw_11_list.getD i.1 0
def fq_11_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false]
def fq_11 (i : Fin 11) : Bool := fq_11_list.getD i.1 false
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_12 (i : Fin 11) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false]
def fq_12 (i : Fin 11) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_13_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_13 (i : Fin 11) : Nat := fw_13_list.getD i.1 0
def fq_13_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false]
def fq_13 (i : Fin 11) : Bool := fq_13_list.getD i.1 false
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_14_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_14 (i : Fin 11) : Nat := fw_14_list.getD i.1 0
def fq_14_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false]
def fq_14 (i : Fin 11) : Bool := fq_14_list.getD i.1 false
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def dreads_mat_15 : List (List Bool) := [[false, true], [false, false], [false, true], [false, false], [false, true], [false, false], [false, true], [true, false], [true, false], [true, true], [false, false]]
def dreads_15 (x : Fin 11) (r : Fin 2) : Bool := (dreads_mat_15.getD x.1 []).getD r.1 false
def dtgt_15_list : List Bool := [true, false, true, false, true, false, true, true, true, false, false]
def dtgt_15 (i : Fin 11) : Bool := dtgt_15_list.getD i.1 false
def dform_15 : ObeliskDictionary.Formula 2 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit true) (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2))) (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2)))))
theorem j_15_derive_proved : ∀ x : Fin 11, dform_15.eval (dreads_15 x) = dtgt_15 x := by decide

def dreads_mat_16 : List (List Bool) := [[false], [false], [false], [false], [false], [false], [false], [true], [true], [true], [false]]
def dreads_16 (x : Fin 11) (r : Fin 1) : Bool := (dreads_mat_16.getD x.1 []).getD r.1 false
def dtgt_16_list : List Bool := [true, false, true, false, true, false, true, true, true, false, false]
def dtgt_16 (i : Fin 11) : Bool := dtgt_16_list.getD i.1 false
theorem j_16_derive_refuted : (∀ r : Fin 1, dreads_16 ⟨0, by decide⟩ r = dreads_16 ⟨1, by decide⟩ r) ∧ dtgt_16 ⟨0, by decide⟩ ≠ dtgt_16 ⟨1, by decide⟩ := by decide

def dreads_mat_17 : List (List Bool) := [[true], [false], [true], [false], [true], [false], [true], [true], [true], [false], [false]]
def dreads_17 (x : Fin 11) (r : Fin 1) : Bool := (dreads_mat_17.getD x.1 []).getD r.1 false
def dtgt_17_list : List Bool := [false, false, false, false, false, false, false, true, true, true, false]
def dtgt_17 (i : Fin 11) : Bool := dtgt_17_list.getD i.1 false
theorem j_17_derive_refuted : (∀ r : Fin 1, dreads_17 ⟨0, by decide⟩ r = dreads_17 ⟨7, by decide⟩ r) ∧ dtgt_17 ⟨0, by decide⟩ ≠ dtgt_17 ⟨7, by decide⟩ := by decide

#print axioms modelD_valid
#print axioms alg_bond_verified
#print axioms j_0_force_checked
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
#print axioms j_15_derive_proved
#print axioms j_16_derive_refuted
#print axioms j_17_derive_refuted
end Cert_Contact
