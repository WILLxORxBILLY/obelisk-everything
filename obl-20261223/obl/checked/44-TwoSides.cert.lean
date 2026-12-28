import ForceDictionary
set_option autoImplicit false
namespace Cert_TwoSides
open ObeliskFundamental

def alg_j : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_j_verified : ObeliskDictionary.SignedWord.eqWord alg_j (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_y : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.Y] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_y_verified : ObeliskDictionary.SignedWord.eqWord alg_y (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_yy : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.Y, ObeliskDictionary.WordToken.Y] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_yy_verified : ObeliskDictionary.SignedWord.eqWord alg_yy (⟨fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def r_0_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 37, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53]
def r_0 (i : Fin 55) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [2, 1, 1, 2, 5, 1, 1, 1, 2, 2, 0, 0, 1, 4, 0, 0, 0, 1, 1, 0, 1, 4, 0, 0, 0, 1, 1, 2, 5, 1, 1, 1, 2, 2, 8, 4, 4, 4, 5, 5, 0, 0, 0, 1, 1, 0, 0, 1, 1, 0, 1, 1, 2, 2, 2]
def q_0 (i : Fin 55) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨37, by decide⟩ : Fin 55)) (y := (⟨41, by decide⟩ : Fin 55)) rfl (by decide) ((fibre_iff r_0 q_0).mpr h)

def r_1_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 37, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53]
def r_1 (i : Fin 55) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [4, 4, 4, 4, 6, 2, 2, 6, 4, 4, 4, 4, 4, 6, 2, 2, 6, 4, 4, 4, 4, 6, 2, 2, 6, 4, 4, 4, 6, 2, 2, 6, 4, 4, 8, 4, 4, 8, 6, 6, 0, 0, 4, 2, 2, 0, 4, 2, 2, 8, 6, 6, 4, 4, 4]
def q_1 (i : Fin 55) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨37, by decide⟩ : Fin 55)) (y := (⟨41, by decide⟩ : Fin 55)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

def r_2_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54]
def r_2 (i : Fin 55) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 8, 9, 10, 2, 11, 12, 13, 14, 15, 15, 16, 17, 18, 19, 20, 21, 22, 22, 23, 24, 25, 26, 27, 28, 28, 29, 30, 31, 32, 33, 33, 34, 35, 36, 37, 37, 38, 39, 40, 40, 41, 42, 42, 43, 43, 43]
def q_2 (i : Fin 55) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

def fw_3_list : List Nat := [0, 1]
def fw_3 (i : Fin 2) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [true, false]
def fq_3 (i : Fin 2) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_4_list : List Nat := [0, 1]
def fw_4 (i : Fin 2) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [true, false]
def fq_4 (i : Fin 2) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_5_list : List Nat := [0, 1]
def fw_5 (i : Fin 2) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [true, false]
def fq_5 (i : Fin 2) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_6_list : List Nat := [0, 1]
def fw_6 (i : Fin 2) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [true, false]
def fq_6 (i : Fin 2) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 1 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

#print axioms alg_j_verified
#print axioms alg_y_verified
#print axioms alg_yy_verified
#print axioms j_0_covers_refuted
#print axioms j_1_covers_refuted
#print axioms j_2_covers_proved
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
end Cert_TwoSides
