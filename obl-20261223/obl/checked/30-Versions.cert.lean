import ForceDictionary
set_option autoImplicit false
namespace Cert_Versions
open ObeliskFundamental

def r_0_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7]
def r_0 (i : Fin 8) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def q_0 (i : Fin 8) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_proved : ObeliskUnified.Covers r_0 q_0 := (fibre_iff r_0 q_0).mp (checkFibre_sound rfl)

def r_1_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7]
def r_1 (i : Fin 8) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def q_1 (i : Fin 8) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def r_2_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7]
def r_2 (i : Fin 8) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def q_2 (i : Fin 8) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

def r_3_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7]
def r_3 (i : Fin 8) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def q_3 (i : Fin 8) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_proved : ObeliskUnified.Covers r_3 q_3 := (fibre_iff r_3 q_3).mp (checkFibre_sound rfl)

def r_4_list : List Nat := [0, 1, 2, 3, 0, 1, 2, 3]
def r_4 (i : Fin 8) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def q_4 (i : Fin 8) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨4, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def r_5_list : List Nat := [0, 1, 2, 3, 0, 1, 2, 3]
def r_5 (i : Fin 8) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def q_5 (i : Fin 8) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨4, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def r_6_list : List Nat := [0, 1, 2, 3, 0, 1, 2, 3]
def r_6 (i : Fin 8) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def q_6 (i : Fin 8) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_refuted : ¬ ObeliskUnified.Covers r_6 q_6 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨4, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_6 q_6).mpr h)

def r_7_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def r_7 (i : Fin 8) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := [0, 0, 1, 1, 1, 1, 0, 0]
def q_7 (i : Fin 8) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_refuted : ¬ ObeliskUnified.Covers r_7 q_7 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨2, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_7 q_7).mpr h)

def r_8_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def r_8 (i : Fin 8) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := [0, 1, 0, 1, 1, 0, 1, 0]
def q_8 (i : Fin 8) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_refuted : ¬ ObeliskUnified.Covers r_8 q_8 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨1, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_8 q_8).mpr h)

def r_9_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def r_9 (i : Fin 8) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 1]
def q_9 (i : Fin 8) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_refuted : ¬ ObeliskUnified.Covers r_9 q_9 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨1, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_9 q_9).mpr h)

def r_10_list : List Nat := [0, 0, 1, 1, 1, 1, 0, 0]
def r_10 (i : Fin 8) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def q_10 (i : Fin 8) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_refuted : ¬ ObeliskUnified.Covers r_10 q_10 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨6, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_10 q_10).mpr h)

def r_11_list : List Nat := [0, 0, 1, 1, 1, 1, 0, 0]
def r_11 (i : Fin 8) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := [0, 1, 0, 1, 1, 0, 1, 0]
def q_11 (i : Fin 8) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_refuted : ¬ ObeliskUnified.Covers r_11 q_11 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨1, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_11 q_11).mpr h)

def r_12_list : List Nat := [0, 0, 1, 1, 1, 1, 0, 0]
def r_12 (i : Fin 8) : Nat := r_12_list.getD i.1 0
def q_12_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 1]
def q_12 (i : Fin 8) : Nat := q_12_list.getD i.1 0
theorem j_12_covers_refuted : ¬ ObeliskUnified.Covers r_12 q_12 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨1, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_12 q_12).mpr h)

def r_13_list : List Nat := [0, 1, 0, 1, 1, 0, 1, 0]
def r_13 (i : Fin 8) : Nat := r_13_list.getD i.1 0
def q_13_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def q_13 (i : Fin 8) : Nat := q_13_list.getD i.1 0
theorem j_13_covers_refuted : ¬ ObeliskUnified.Covers r_13 q_13 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨5, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_13 q_13).mpr h)

def r_14_list : List Nat := [0, 1, 0, 1, 1, 0, 1, 0]
def r_14 (i : Fin 8) : Nat := r_14_list.getD i.1 0
def q_14_list : List Nat := [0, 0, 1, 1, 1, 1, 0, 0]
def q_14 (i : Fin 8) : Nat := q_14_list.getD i.1 0
theorem j_14_covers_refuted : ¬ ObeliskUnified.Covers r_14 q_14 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨2, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_14 q_14).mpr h)

def r_15_list : List Nat := [0, 1, 0, 1, 1, 0, 1, 0]
def r_15 (i : Fin 8) : Nat := r_15_list.getD i.1 0
def q_15_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 1]
def q_15 (i : Fin 8) : Nat := q_15_list.getD i.1 0
theorem j_15_covers_refuted : ¬ ObeliskUnified.Covers r_15 q_15 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨2, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_15 q_15).mpr h)

def r_16_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 1]
def r_16 (i : Fin 8) : Nat := r_16_list.getD i.1 0
def q_16_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def q_16 (i : Fin 8) : Nat := q_16_list.getD i.1 0
theorem j_16_covers_refuted : ¬ ObeliskUnified.Covers r_16 q_16 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨5, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_16 q_16).mpr h)

def r_17_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 1]
def r_17 (i : Fin 8) : Nat := r_17_list.getD i.1 0
def q_17_list : List Nat := [0, 0, 1, 1, 1, 1, 0, 0]
def q_17 (i : Fin 8) : Nat := q_17_list.getD i.1 0
theorem j_17_covers_refuted : ¬ ObeliskUnified.Covers r_17 q_17 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨3, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_17 q_17).mpr h)

def r_18_list : List Nat := [0, 1, 1, 0, 1, 0, 0, 1]
def r_18 (i : Fin 8) : Nat := r_18_list.getD i.1 0
def q_18_list : List Nat := [0, 1, 0, 1, 1, 0, 1, 0]
def q_18 (i : Fin 8) : Nat := q_18_list.getD i.1 0
theorem j_18_covers_refuted : ¬ ObeliskUnified.Covers r_18 q_18 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨3, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_18 q_18).mpr h)

def r_19_list : List Nat := [0, 0, 1, 1, 2, 2, 3, 3]
def r_19 (i : Fin 8) : Nat := r_19_list.getD i.1 0
def q_19_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def q_19 (i : Fin 8) : Nat := q_19_list.getD i.1 0
theorem j_19_covers_proved : ObeliskUnified.Covers r_19 q_19 := (fibre_iff r_19 q_19).mp (checkFibre_sound rfl)

def r_20_list : List Nat := [0, 0, 1, 1, 2, 2, 3, 3]
def r_20 (i : Fin 8) : Nat := r_20_list.getD i.1 0
def q_20_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def q_20 (i : Fin 8) : Nat := q_20_list.getD i.1 0
theorem j_20_covers_proved : ObeliskUnified.Covers r_20 q_20 := (fibre_iff r_20 q_20).mp (checkFibre_sound rfl)

def r_21_list : List Nat := [0, 1, 2, 3, 1, 0, 3, 2]
def r_21 (i : Fin 8) : Nat := r_21_list.getD i.1 0
def q_21_list : List Nat := [0, 1, 0, 1, 1, 0, 1, 0]
def q_21 (i : Fin 8) : Nat := q_21_list.getD i.1 0
theorem j_21_covers_proved : ObeliskUnified.Covers r_21 q_21 := (fibre_iff r_21 q_21).mp (checkFibre_sound rfl)

def r_22_list : List Nat := [0, 1, 2, 3, 1, 0, 3, 2]
def r_22 (i : Fin 8) : Nat := r_22_list.getD i.1 0
def q_22_list : List Nat := [0, 1, 0, 1, 1, 0, 1, 0]
def q_22 (i : Fin 8) : Nat := q_22_list.getD i.1 0
theorem j_22_covers_proved : ObeliskUnified.Covers r_22 q_22 := (fibre_iff r_22 q_22).mp (checkFibre_sound rfl)

def r_23_list : List Nat := [0, 0, 1, 1, 2, 2, 3, 3]
def r_23 (i : Fin 8) : Nat := r_23_list.getD i.1 0
def q_23_list : List Nat := [0, 1, 0, 1, 1, 0, 1, 0]
def q_23 (i : Fin 8) : Nat := q_23_list.getD i.1 0
theorem j_23_covers_refuted : ¬ ObeliskUnified.Covers r_23 q_23 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨1, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_23 q_23).mpr h)

def r_24_list : List Nat := [0, 1, 2, 3, 1, 0, 3, 2]
def r_24 (i : Fin 8) : Nat := r_24_list.getD i.1 0
def q_24_list : List Nat := [0, 0, 0, 0, 1, 1, 1, 1]
def q_24 (i : Fin 8) : Nat := q_24_list.getD i.1 0
theorem j_24_covers_refuted : ¬ ObeliskUnified.Covers r_24 q_24 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨5, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_24 q_24).mpr h)

#print axioms j_0_covers_proved
#print axioms j_1_covers_proved
#print axioms j_2_covers_proved
#print axioms j_3_covers_proved
#print axioms j_4_covers_refuted
#print axioms j_5_covers_refuted
#print axioms j_6_covers_refuted
#print axioms j_7_covers_refuted
#print axioms j_8_covers_refuted
#print axioms j_9_covers_refuted
#print axioms j_10_covers_refuted
#print axioms j_11_covers_refuted
#print axioms j_12_covers_refuted
#print axioms j_13_covers_refuted
#print axioms j_14_covers_refuted
#print axioms j_15_covers_refuted
#print axioms j_16_covers_refuted
#print axioms j_17_covers_refuted
#print axioms j_18_covers_refuted
#print axioms j_19_covers_proved
#print axioms j_20_covers_proved
#print axioms j_21_covers_proved
#print axioms j_22_covers_proved
#print axioms j_23_covers_refuted
#print axioms j_24_covers_refuted
end Cert_Versions
