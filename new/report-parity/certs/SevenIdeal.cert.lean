import ForceDictionary
set_option autoImplicit false
namespace Cert_SevenIdeal
open ObeliskFundamental

def pr_0_list : List Nat := [0, 1, 2, 3, 4, 5, 6]
def pr_0 (i : Fin 7) : Nat := pr_0_list.getD i.1 0
def pid_0 (i : Fin 7) : Nat := i.1
theorem j_0_perp_checked : ObeliskUnified.Covers pr_0 pid_0 := (fibre_iff pr_0 pid_0).mp (checkFibre_sound rfl)

def r_1_list : List Nat := [0, 1, 2, 3, 2, 1, 0]
def r_1 (i : Fin 7) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 1, 2, 3, 4, 5, 6]
def q_1 (i : Fin 7) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 7)) (y := (⟨6, by decide⟩ : Fin 7)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

def r_2_list : List Nat := [0, 1, 2, 3, 4, 5, 6]
def r_2 (i : Fin 7) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [0, 1, 2, 3, 4, 5, 6]
def q_2 (i : Fin 7) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

def pr_3_list : List Nat := [0, 1, 2, 3, 4, 5, 6]
def pr_3 (i : Fin 7) : Nat := pr_3_list.getD i.1 0
def pid_3 (i : Fin 7) : Nat := i.1
theorem j_3_perp_checked : ObeliskUnified.Covers pr_3 pid_3 := (fibre_iff pr_3 pid_3).mp (checkFibre_sound rfl)

#print axioms j_0_perp_checked
#print axioms j_1_covers_refuted
#print axioms j_2_covers_proved
#print axioms j_3_perp_checked
end Cert_SevenIdeal
