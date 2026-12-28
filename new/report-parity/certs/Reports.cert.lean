import ForceDictionary
set_option autoImplicit false
namespace Cert_Reports
open ObeliskFundamental

def fw_0_list : List Nat := [0, 0, 0]
def fw_0 (i : Fin 3) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [true, true, true]
def fq_0 (i : Fin 3) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def pr_1_list : List Nat := [0, 1, 2]
def pr_1 (i : Fin 3) : Nat := pr_1_list.getD i.1 0
def pid_1 (i : Fin 3) : Nat := i.1
theorem j_1_perp_checked : ObeliskUnified.Covers pr_1 pid_1 := (fibre_iff pr_1 pid_1).mp (checkFibre_sound rfl)

def pr_2_list : List Nat := [0, 1, 1]
def pr_2 (i : Fin 3) : Nat := pr_2_list.getD i.1 0
def pid_2 (i : Fin 3) : Nat := i.1
theorem j_2_perp_checked : ¬ ObeliskUnified.Covers pr_2 pid_2 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 3)) (y := (⟨2, by decide⟩ : Fin 3)) rfl (by decide) ((fibre_iff pr_2 pid_2).mpr h)

def pr_3_list : List Nat := [0, 1, 0]
def pr_3 (i : Fin 3) : Nat := pr_3_list.getD i.1 0
def pid_3 (i : Fin 3) : Nat := i.1
theorem j_3_perp_checked : ¬ ObeliskUnified.Covers pr_3 pid_3 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 3)) (y := (⟨2, by decide⟩ : Fin 3)) rfl (by decide) ((fibre_iff pr_3 pid_3).mpr h)

def pr_4_list : List Nat := [0, 0, 1]
def pr_4 (i : Fin 3) : Nat := pr_4_list.getD i.1 0
def pid_4 (i : Fin 3) : Nat := i.1
theorem j_4_perp_checked : ¬ ObeliskUnified.Covers pr_4 pid_4 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 3)) (y := (⟨1, by decide⟩ : Fin 3)) rfl (by decide) ((fibre_iff pr_4 pid_4).mpr h)

def r_5_list : List Nat := [0, 1, 2]
def r_5 (i : Fin 3) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := [1, 0, 1]
def q_5 (i : Fin 3) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_proved : ObeliskUnified.Covers r_5 q_5 := (fibre_iff r_5 q_5).mp (checkFibre_sound rfl)

def r_6_list : List Nat := [0, 1, 2]
def r_6 (i : Fin 3) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := [0, 1, 1]
def q_6 (i : Fin 3) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_proved : ObeliskUnified.Covers r_6 q_6 := (fibre_iff r_6 q_6).mp (checkFibre_sound rfl)

#print axioms j_0_force_checked
#print axioms j_1_perp_checked
#print axioms j_2_perp_checked
#print axioms j_3_perp_checked
#print axioms j_4_perp_checked
#print axioms j_5_covers_proved
#print axioms j_6_covers_proved
end Cert_Reports
