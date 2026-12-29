import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Triangle
open ObeliskFundamental

def case_two : List ObeliskDictionary.LineVal := [⟨0, 1, by decide⟩, ⟨0, 2, by decide⟩]

def case_visited : List ObeliskDictionary.LineVal := [⟨0, 1, by decide⟩, ⟨0, 2, by decide⟩, ⟨0, 1, by decide⟩]

def read_anchor : List Nat := (ObeliskDictionary.compareLinePortCases 0 case_two)

def read_which : List Nat := (ObeliskDictionary.compareLinePortCases 1 case_two)

def read_onQ : List Nat := (ObeliskDictionary.compareLinePortCases 1 case_visited)

def read_onA : List Nat := (ObeliskDictionary.compareLinePortCases 0 case_visited)

def read_onC : List Nat := (ObeliskDictionary.compareLinePortCases 2 case_visited)

def en_fns_0 : List (Nat → Bool) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_two s (⟨0, 1, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_two s (⟨1, 0, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_two s (⟨0, 2, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_two s (⟨2, 0, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_two s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_two s (⟨2, 1, by decide⟩ : ObeliskDictionary.LineVal)).2)]
def tr_fns_0 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_two s (⟨0, 1, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_two s (⟨1, 0, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_two s (⟨0, 2, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_two s (⟨2, 0, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_two s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_two s (⟨2, 1, by decide⟩ : ObeliskDictionary.LineVal)).1)]
def mach_0 : Machine (Fin 2) (Fin 6) where
  enabled s a := (en_fns_0.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_0.getD a.1 (fun x => x)) s.1) % 2, Nat.mod_lt _ (by decide)⟩
def rec_0_list : List Nat := read_which
def rec_0 (i : Fin 2) : Nat := rec_0_list.getD i.1 0
def lab_0_list : List Nat := [0, 1, 2, 3, 4, 5]
def lab_0 (i : Fin 6) : Nat := lab_0_list.getD i.1 0
theorem j_0_reuse_proved : Reusable mach_0 rec_0 lab_0 := checkReusable_sound rfl

def en_fns_1 : List (Nat → Bool) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_two s (⟨0, 1, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_two s (⟨1, 0, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_two s (⟨0, 2, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_two s (⟨2, 0, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_two s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_two s (⟨2, 1, by decide⟩ : ObeliskDictionary.LineVal)).2)]
def tr_fns_1 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_two s (⟨0, 1, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_two s (⟨1, 0, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_two s (⟨0, 2, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_two s (⟨2, 0, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_two s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_two s (⟨2, 1, by decide⟩ : ObeliskDictionary.LineVal)).1)]
def mach_1 : Machine (Fin 2) (Fin 6) where
  enabled s a := (en_fns_1.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_1.getD a.1 (fun x => x)) s.1) % 2, Nat.mod_lt _ (by decide)⟩
def rec_1_list : List Nat := read_anchor
def rec_1 (i : Fin 2) : Nat := rec_1_list.getD i.1 0
def lab_1_list : List Nat := [0, 1, 2, 3, 4, 5]
def lab_1 (i : Fin 6) : Nat := lab_1_list.getD i.1 0
theorem j_1_reuse_refuted : ¬ Reusable mach_1 rec_1 lab_1 :=
  reusable_not_of_witness ⟨0, by decide⟩ ⟨1, by decide⟩ ⟨4, by decide⟩ ⟨4, by decide⟩ rfl rfl rfl

theorem j_2_compose_checked : (1 : Nat) ≠ 0 := by decide

theorem j_3_compose_checked : (ObeliskDictionary.mkLine 0 0).isSome = false := by decide

theorem j_4_compose_checked : (1 : Nat) ≠ 0 := by decide

theorem j_5_compose_checked : (1 : Nat) ≠ 2 := by decide

def cp_6 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_6 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
def cr_6 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
theorem j_6_compose_checked : (ObeliskDictionary.mkLine 0 2).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_6 cr_6 * (Obelisk.ExteriorField.form ⟨cp_6, cq_6⟩ w * Obelisk.ExteriorField.form ⟨cq_6, cr_6⟩ w) = Obelisk.SharedPorts.cross ⟨cp_6, cq_6⟩ ⟨cq_6, cr_6⟩ w * Obelisk.ExteriorField.form ⟨cp_6, cr_6⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_6 cq_6 cr_6⟩

theorem j_7_compose_checked : (1 : Nat) ≠ 2 := by decide

theorem j_8_compose_checked : (2 : Nat) ≠ 0 := by decide

theorem j_9_compose_checked : (2 : Nat) ≠ 1 := by decide

theorem j_10_compose_checked : (2 : Nat) ≠ 0 := by decide

theorem j_11_compose_checked : (ObeliskDictionary.mkLine 0 0).isSome = false := by decide

theorem j_12_compose_checked : (2 : Nat) ≠ 1 := by decide

def cp_13 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_13 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
def cr_13 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
theorem j_13_compose_checked : (ObeliskDictionary.mkLine 0 1).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_13 cr_13 * (Obelisk.ExteriorField.form ⟨cp_13, cq_13⟩ w * Obelisk.ExteriorField.form ⟨cq_13, cr_13⟩ w) = Obelisk.SharedPorts.cross ⟨cp_13, cq_13⟩ ⟨cq_13, cr_13⟩ w * Obelisk.ExteriorField.form ⟨cp_13, cr_13⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_13 cq_13 cr_13⟩

def fw_14_list : List Nat := read_onA
def fw_14 (i : Fin 3) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := read_onQ
def fq_14 (i : Fin 3) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 1 fq_14 = (ObeliskDictionary.ForceVal.free 1 0) := by decide

def r_15_list : List Nat := read_onQ
def r_15 (i : Fin 3) : Nat := r_15_list.getD i.1 0
def q_15_list : List Nat := read_onC
def q_15 (i : Fin 3) : Nat := q_15_list.getD i.1 0
theorem j_15_covers_proved : ObeliskUnified.Covers r_15 q_15 := (fibre_iff r_15 q_15).mp (checkFibre_sound rfl)

def r_16_list : List Nat := read_onA
def r_16 (i : Fin 3) : Nat := r_16_list.getD i.1 0
def q_16_list : List Nat := read_onC
def q_16 (i : Fin 3) : Nat := q_16_list.getD i.1 0
theorem j_16_covers_refuted : ¬ ObeliskUnified.Covers r_16 q_16 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 3)) (y := (⟨1, by decide⟩ : Fin 3)) rfl (by decide) ((fibre_iff r_16 q_16).mpr h)

#print axioms j_0_reuse_proved
#print axioms j_1_reuse_refuted
#print axioms j_2_compose_checked
#print axioms j_3_compose_checked
#print axioms j_4_compose_checked
#print axioms j_5_compose_checked
#print axioms j_6_compose_checked
#print axioms j_7_compose_checked
#print axioms j_8_compose_checked
#print axioms j_9_compose_checked
#print axioms j_10_compose_checked
#print axioms j_11_compose_checked
#print axioms j_12_compose_checked
#print axioms j_13_compose_checked
#print axioms j_14_force_checked
#print axioms j_15_covers_proved
#print axioms j_16_covers_refuted
end Cert_Triangle
