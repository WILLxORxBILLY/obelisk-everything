import ForceDictionary
set_option autoImplicit false
namespace Cert_Keep
open ObeliskFundamental

def r_0_list : List Nat := [0, 1, 2, 3, 0, 1, 2, 3]
def r_0 (i : Fin 8) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def q_0 (i : Fin 8) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨4, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_0 q_0).mpr h)

def r_1_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7]
def r_1 (i : Fin 8) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def q_1 (i : Fin 8) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def r_2_list : List Nat := [0, 1, 2, 3, 2, 3, 0, 1]
def r_2 (i : Fin 8) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def q_2 (i : Fin 8) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨6, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_2 q_2).mpr h)

def r_3_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7]
def r_3 (i : Fin 8) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def q_3 (i : Fin 8) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_proved : ObeliskUnified.Covers r_3 q_3 := (fibre_iff r_3 q_3).mp (checkFibre_sound rfl)

def r_4_list : List Nat := [0, 1, 2, 3, 1, 0, 3, 2]
def r_4 (i : Fin 8) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def q_4 (i : Fin 8) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨5, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def r_5_list : List Nat := [0, 1, 1, 0, 2, 3, 3, 2]
def r_5 (i : Fin 8) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def q_5 (i : Fin 8) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_proved : ObeliskUnified.Covers r_5 q_5 := (fibre_iff r_5 q_5).mp (checkFibre_sound rfl)

def r_6_list : List Nat := [0, 1, 2, 3, 3, 2, 1, 0]
def r_6 (i : Fin 8) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def q_6 (i : Fin 8) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_refuted : ¬ ObeliskUnified.Covers r_6 q_6 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨7, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_6 q_6).mpr h)

def r_7_list : List Nat := [0, 1, 2, 3, 3, 2, 1, 0]
def r_7 (i : Fin 8) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def q_7 (i : Fin 8) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_refuted : ¬ ObeliskUnified.Covers r_7 q_7 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨7, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_7 q_7).mpr h)

def r_8_list : List Nat := [0, 1, 0, 1, 2, 3, 2, 3]
def r_8 (i : Fin 8) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def q_8 (i : Fin 8) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_proved : ObeliskUnified.Covers r_8 q_8 := (fibre_iff r_8 q_8).mp (checkFibre_sound rfl)

def r_9_list : List Nat := [0, 1, 2, 3, 1, 0, 3, 2]
def r_9 (i : Fin 8) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def q_9 (i : Fin 8) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_refuted : ¬ ObeliskUnified.Covers r_9 q_9 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨5, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_9 q_9).mpr h)

def r_10_list : List Nat := [0, 1, 2, 3, 0, 1, 2, 3]
def r_10 (i : Fin 8) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def q_10 (i : Fin 8) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_refuted : ¬ ObeliskUnified.Covers r_10 q_10 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨4, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_10 q_10).mpr h)

def r_11_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def r_11 (i : Fin 8) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def q_11 (i : Fin 8) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_proved : ObeliskUnified.Covers r_11 q_11 := (fibre_iff r_11 q_11).mp (checkFibre_sound rfl)

def fw_12_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def fw_12 (i : Fin 8) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [false, false, true, true, false, false, true, true]
def fq_12 (i : Fin 8) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.free 0 2) := by decide

def fw_13_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def fw_13 (i : Fin 8) : Nat := fw_13_list.getD i.1 0
def fq_13_list : List Bool := [false, true, false, true, false, true, false, true]
def fq_13 (i : Fin 8) : Bool := fq_13_list.getD i.1 false
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

#print axioms j_0_covers_refuted
#print axioms j_1_covers_proved
#print axioms j_2_covers_refuted
#print axioms j_3_covers_proved
#print axioms j_4_covers_refuted
#print axioms j_5_covers_proved
#print axioms j_6_covers_refuted
#print axioms j_7_covers_refuted
#print axioms j_8_covers_proved
#print axioms j_9_covers_refuted
#print axioms j_10_covers_refuted
#print axioms j_11_covers_proved
#print axioms j_12_force_checked
#print axioms j_13_force_checked
end Cert_Keep
