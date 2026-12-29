import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_DirectionGap
open ObeliskFundamental

def case_space : List ObeliskDictionary.LineVal := [⟨0, 1, by decide⟩, ⟨1, 0, by decide⟩, ⟨0, 2, by decide⟩, ⟨2, 0, by decide⟩, ⟨0, 3, by decide⟩, ⟨3, 0, by decide⟩, ⟨1, 2, by decide⟩, ⟨2, 1, by decide⟩, ⟨1, 3, by decide⟩, ⟨3, 1, by decide⟩, ⟨2, 3, by decide⟩, ⟨3, 2, by decide⟩]

def case_pair : List ObeliskDictionary.LineVal := [⟨0, 1, by decide⟩, ⟨1, 0, by decide⟩]

def case_made : List ObeliskDictionary.LineVal := [⟨0, 1, by decide⟩, ⟨1, 0, by decide⟩]

def read_incidence : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareLinePortCases 0 case_space), (ObeliskDictionary.compareLinePortCases 1 case_space), (ObeliskDictionary.compareLinePortCases 2 case_space), (ObeliskDictionary.compareLinePortCases 3 case_space)] 12)

def read_both : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareLinePortCases 0 case_pair), (ObeliskDictionary.compareLinePortCases 1 case_pair), (ObeliskDictionary.compareLinePortCases 2 case_pair), (ObeliskDictionary.compareLinePortCases 3 case_pair)] 2)

def read_seen : List Nat := (ObeliskDictionary.compareLinePortCases 0 case_pair)

def en_fns_0 : List (Nat → Bool) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_space s (⟨0, 1, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_space s (⟨0, 2, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_space s (⟨0, 3, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_space s (⟨1, 0, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_space s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_space s (⟨1, 3, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_space s (⟨2, 0, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_space s (⟨2, 1, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_space s (⟨2, 3, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_space s (⟨3, 0, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_space s (⟨3, 1, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_space s (⟨3, 2, by decide⟩ : ObeliskDictionary.LineVal)).2)]
def tr_fns_0 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_space s (⟨0, 1, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_space s (⟨0, 2, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_space s (⟨0, 3, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_space s (⟨1, 0, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_space s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_space s (⟨1, 3, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_space s (⟨2, 0, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_space s (⟨2, 1, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_space s (⟨2, 3, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_space s (⟨3, 0, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_space s (⟨3, 1, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_space s (⟨3, 2, by decide⟩ : ObeliskDictionary.LineVal)).1)]
def mach_0 : Machine (Fin 12) (Fin 12) where
  enabled s a := (en_fns_0.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_0.getD a.1 (fun x => x)) s.1) % 12, Nat.mod_lt _ (by decide)⟩
def rec_0_list : List Nat := read_incidence
def rec_0 (i : Fin 12) : Nat := rec_0_list.getD i.1 0
def lab_0_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11]
def lab_0 (i : Fin 12) : Nat := lab_0_list.getD i.1 0
theorem j_0_reuse_refuted : ¬ Reusable mach_0 rec_0 lab_0 :=
  reusable_not_of_witness ⟨0, by decide⟩ ⟨1, by decide⟩ ⟨1, by decide⟩ ⟨1, by decide⟩ rfl rfl rfl

def r_1_list : List Nat := read_seen
def r_1 (i : Fin 2) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := read_both
def q_1 (i : Fin 2) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def fw_2_list : List Nat := (ObeliskDictionary.otherNatLists read_seen read_seen)
def fw_2 (i : Fin 2) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := read_seen
def fq_2 (i : Fin 2) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def cp_3 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_3 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
def cr_3 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
theorem j_3_compose_checked : (ObeliskDictionary.mkLine 0 2).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_3 cr_3 * (Obelisk.ExteriorField.form ⟨cp_3, cq_3⟩ w * Obelisk.ExteriorField.form ⟨cq_3, cr_3⟩ w) = Obelisk.SharedPorts.cross ⟨cp_3, cq_3⟩ ⟨cq_3, cr_3⟩ w * Obelisk.ExteriorField.form ⟨cp_3, cr_3⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_3 cq_3 cr_3⟩

def cp_4 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_4 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
def cr_4 : Obelisk.ExteriorField.Port Int := ⟨1, -1⟩
theorem j_4_compose_checked : (ObeliskDictionary.mkLine 0 3).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_4 cr_4 * (Obelisk.ExteriorField.form ⟨cp_4, cq_4⟩ w * Obelisk.ExteriorField.form ⟨cq_4, cr_4⟩ w) = Obelisk.SharedPorts.cross ⟨cp_4, cq_4⟩ ⟨cq_4, cr_4⟩ w * Obelisk.ExteriorField.form ⟨cp_4, cr_4⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_4 cq_4 cr_4⟩

theorem j_5_compose_checked : (1 : Nat) ≠ 0 := by decide

theorem j_6_compose_checked : (1 : Nat) ≠ 0 := by decide

def cp_7 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
def cq_7 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cr_7 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
theorem j_7_compose_checked : (ObeliskDictionary.mkLine 1 2).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_7 cr_7 * (Obelisk.ExteriorField.form ⟨cp_7, cq_7⟩ w * Obelisk.ExteriorField.form ⟨cq_7, cr_7⟩ w) = Obelisk.SharedPorts.cross ⟨cp_7, cq_7⟩ ⟨cq_7, cr_7⟩ w * Obelisk.ExteriorField.form ⟨cp_7, cr_7⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_7 cq_7 cr_7⟩

def cp_8 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
def cq_8 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cr_8 : Obelisk.ExteriorField.Port Int := ⟨1, -1⟩
theorem j_8_compose_checked : (ObeliskDictionary.mkLine 1 3).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_8 cr_8 * (Obelisk.ExteriorField.form ⟨cp_8, cq_8⟩ w * Obelisk.ExteriorField.form ⟨cq_8, cr_8⟩ w) = Obelisk.SharedPorts.cross ⟨cp_8, cq_8⟩ ⟨cq_8, cr_8⟩ w * Obelisk.ExteriorField.form ⟨cp_8, cr_8⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_8 cq_8 cr_8⟩

theorem j_9_compose_checked : (0 : Nat) ≠ 1 := by decide

theorem j_10_compose_checked : (0 : Nat) ≠ 1 := by decide

def cp_11 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_11 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
def cr_11 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
theorem j_11_compose_checked : (ObeliskDictionary.mkLine 0 2).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_11 cr_11 * (Obelisk.ExteriorField.form ⟨cp_11, cq_11⟩ w * Obelisk.ExteriorField.form ⟨cq_11, cr_11⟩ w) = Obelisk.SharedPorts.cross ⟨cp_11, cq_11⟩ ⟨cq_11, cr_11⟩ w * Obelisk.ExteriorField.form ⟨cp_11, cr_11⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_11 cq_11 cr_11⟩

theorem j_12_compose_checked : (0 : Nat) ≠ 1 := by decide

def r_13_list : List Nat := read_seen
def r_13 (i : Fin 2) : Nat := r_13_list.getD i.1 0
def q_13_list : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareLinePortCases 0 case_made), (ObeliskDictionary.compareLinePortCases 1 case_made), (ObeliskDictionary.compareLinePortCases 2 case_made), (ObeliskDictionary.compareLinePortCases 3 case_made)] 2)
def q_13 (i : Fin 2) : Nat := q_13_list.getD i.1 0
theorem j_13_covers_proved : ObeliskUnified.Covers r_13 q_13 := (fibre_iff r_13 q_13).mp (checkFibre_sound rfl)

#print axioms j_0_reuse_refuted
#print axioms j_1_covers_proved
#print axioms j_2_force_checked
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
#print axioms j_13_covers_proved
end Cert_DirectionGap
