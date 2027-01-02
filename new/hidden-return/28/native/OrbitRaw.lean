import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Orbit
open ObeliskFundamental

def r_0_list : List Nat := [7560, 6720, 7560, 8640, 7560, 8640, 9450, 8640]
def r_0 (i : Fin 8) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1]
def q_0 (i : Fin 8) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_proved : ObeliskUnified.Covers r_0 q_0 := (fibre_iff r_0 q_0).mp (checkFibre_sound rfl)

def r_1_list : List Nat := [7560, 6720, 7560, 8640, 7560, 8640, 9450, 8640]
def r_1 (i : Fin 8) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7]
def q_1 (i : Fin 8) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨2, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

def r_2_list : List Nat := [0, 0, 1, 1, 1, 1, 0, 0]
def r_2 (i : Fin 8) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [1, 1, 0, 0, 0, 0, 0, 0]
def q_2 (i : Fin 8) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨6, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_2 q_2).mpr h)

def r_3_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7]
def r_3 (i : Fin 8) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [7560, 6720, 7560, 8640, 7560, 8640, 9450, 8640]
def q_3 (i : Fin 8) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_proved : ObeliskUnified.Covers r_3 q_3 := (fibre_iff r_3 q_3).mp (checkFibre_sound rfl)

def r_4_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7]
def r_4 (i : Fin 8) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7]
def q_4 (i : Fin 8) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_proved : ObeliskUnified.Covers r_4 q_4 := (fibre_iff r_4 q_4).mp (checkFibre_sound rfl)

def dreads_mat_5 : List (List Bool) := [[true, true, false], [true, true, true], [true, false, false], [true, false, true], [false, true, false], [false, true, true], [false, false, false], [false, false, true]]
def dreads_5 (x : Fin 8) (r : Fin 3) : Bool := (dreads_mat_5.getD x.1 []).getD r.1 false
def dtgt_5_list : List Bool := [true, true, false, false, false, false, false, false]
def dtgt_5 (i : Fin 8) : Bool := dtgt_5_list.getD i.1 false
def dform_5 : ObeliskDictionary.Formula 3 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.bit false))))
theorem j_5_derive_proved : ∀ x : Fin 8, dform_5.eval (dreads_5 x) = dtgt_5 x := by decide

def fw_6_list : List Nat := [0, 0, 1, 1, 1, 1, 0, 0]
def fw_6 (i : Fin 8) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [true, true, false, false, false, false, false, false]
def fq_6 (i : Fin 8) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.free 6 0) := by decide

def fw_7_list : List Nat := [0, 0, 1, 1, 1, 1, 0, 0]
def fw_7 (i : Fin 8) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [true, true, false, false, false, false, false, false]
def fq_7 (i : Fin 8) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 2) := by decide

def fw_8_list : List Nat := [0, 1, 0, 1, 0, 1, 0, 1]
def fw_8 (i : Fin 8) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [true, true, true, true, false, false, false, false]
def fq_8 (i : Fin 8) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 1 fq_8 = (ObeliskDictionary.ForceVal.free 5 1) := by decide

#print axioms j_0_covers_proved
#print axioms j_1_covers_refuted
#print axioms j_2_covers_refuted
#print axioms j_3_covers_proved
#print axioms j_4_covers_proved
#print axioms j_5_derive_proved
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_force_checked
end Cert_Orbit
