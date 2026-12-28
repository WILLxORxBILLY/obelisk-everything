import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Roles
open ObeliskFundamental

def case_orientations : List ObeliskDictionary.LineVal := [⟨0, 1, by decide⟩, ⟨1, 0, by decide⟩, ⟨0, 2, by decide⟩]

def case_original : List ObeliskDictionary.LineVal := [⟨0, 1, by decide⟩, ⟨3, 1, by decide⟩]

def case_result : List ObeliskDictionary.LineVal := [⟨0, 2, by decide⟩, ⟨3, 2, by decide⟩]

def case_back : List ObeliskDictionary.LineVal := [⟨0, 1, by decide⟩, ⟨3, 1, by decide⟩]

def case_states : List ObeliskDictionary.LineVal := [⟨0, 1, by decide⟩, ⟨3, 1, by decide⟩, ⟨0, 2, by decide⟩, ⟨3, 2, by decide⟩]

def read_endpoints : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareLinePortCases 0 case_orientations), (ObeliskDictionary.compareLinePortCases 1 case_orientations), (ObeliskDictionary.compareLinePortCases 2 case_orientations), (ObeliskDictionary.compareLinePortCases 3 case_orientations)] 3)

def read_inputA : List Nat := (ObeliskDictionary.compareLinePortCases 0 case_original)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_inputA read_inputA)

def read_sufficient : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareLinePortCases 0 case_states), (ObeliskDictionary.compareLinePortCases 1 case_states)] 4)

def cp_0 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_0 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
def cr_0 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
theorem j_0_compose_checked : (ObeliskDictionary.mkLine 0 2).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_0 cr_0 * (Obelisk.ExteriorField.form ⟨cp_0, cq_0⟩ w * Obelisk.ExteriorField.form ⟨cq_0, cr_0⟩ w) = Obelisk.SharedPorts.cross ⟨cp_0, cq_0⟩ ⟨cq_0, cr_0⟩ w * Obelisk.ExteriorField.form ⟨cp_0, cr_0⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_0 cq_0 cr_0⟩

theorem j_1_compose_checked : (0 : Nat) ≠ 1 := by decide

def en_fns_2 : List (Nat → Bool) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_orientations s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).2)]
def tr_fns_2 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_orientations s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).1)]
def mach_2 : Machine (Fin 3) (Fin 1) where
  enabled s a := (en_fns_2.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_2.getD a.1 (fun x => x)) s.1) % 3, Nat.mod_lt _ (by decide)⟩
def rec_2_list : List Nat := read_endpoints
def rec_2 (i : Fin 3) : Nat := rec_2_list.getD i.1 0
def lab_2_list : List Nat := [0]
def lab_2 (i : Fin 1) : Nat := lab_2_list.getD i.1 0
theorem j_2_reuse_refuted : ¬ Reusable mach_2 rec_2 lab_2 :=
  reusable_not_of_witness ⟨0, by decide⟩ ⟨1, by decide⟩ ⟨0, by decide⟩ ⟨0, by decide⟩ rfl rfl rfl

def pr_3_list : List Nat := (ObeliskDictionary.packJointReadings [read_endpoints] 3)
def pr_3 (i : Fin 3) : Nat := pr_3_list.getD i.1 0
def pid_3 (i : Fin 3) : Nat := i.1
theorem j_3_perp_checked : ¬ ObeliskUnified.Covers pr_3 pid_3 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 3)) (y := (⟨1, by decide⟩ : Fin 3)) rfl (by decide) ((fibre_iff pr_3 pid_3).mpr h)

def cp_4 : Obelisk.ExteriorField.Port Int := ⟨1, -1⟩
def cq_4 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
def cr_4 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
theorem j_4_compose_checked : (ObeliskDictionary.mkLine 3 2).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_4 cr_4 * (Obelisk.ExteriorField.form ⟨cp_4, cq_4⟩ w * Obelisk.ExteriorField.form ⟨cq_4, cr_4⟩ w) = Obelisk.SharedPorts.cross ⟨cp_4, cq_4⟩ ⟨cq_4, cr_4⟩ w * Obelisk.ExteriorField.form ⟨cp_4, cr_4⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_4 cq_4 cr_4⟩

def cp_5 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_5 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
def cr_5 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
theorem j_5_compose_checked : (ObeliskDictionary.mkLine 0 1).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_5 cr_5 * (Obelisk.ExteriorField.form ⟨cp_5, cq_5⟩ w * Obelisk.ExteriorField.form ⟨cq_5, cr_5⟩ w) = Obelisk.SharedPorts.cross ⟨cp_5, cq_5⟩ ⟨cq_5, cr_5⟩ w * Obelisk.ExteriorField.form ⟨cp_5, cr_5⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_5 cq_5 cr_5⟩

def cp_6 : Obelisk.ExteriorField.Port Int := ⟨1, -1⟩
def cq_6 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
def cr_6 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
theorem j_6_compose_checked : (ObeliskDictionary.mkLine 3 1).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_6 cr_6 * (Obelisk.ExteriorField.form ⟨cp_6, cq_6⟩ w * Obelisk.ExteriorField.form ⟨cq_6, cr_6⟩ w) = Obelisk.SharedPorts.cross ⟨cp_6, cq_6⟩ ⟨cq_6, cr_6⟩ w * Obelisk.ExteriorField.form ⟨cp_6, cr_6⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_6 cq_6 cr_6⟩

def pr_7_list : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareLinePortCases 0 case_result)] 2)
def pr_7 (i : Fin 2) : Nat := pr_7_list.getD i.1 0
def pid_7 (i : Fin 2) : Nat := i.1
theorem j_7_perp_checked : ObeliskUnified.Covers pr_7 pid_7 := (fibre_iff pr_7 pid_7).mp (checkFibre_sound rfl)

def r_8_list : List Nat := (ObeliskDictionary.compareLinePortCases 0 case_result)
def r_8 (i : Fin 2) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := read_inputA
def q_8 (i : Fin 2) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_proved : ObeliskUnified.Covers r_8 q_8 := (fibre_iff r_8 q_8).mp (checkFibre_sound rfl)

def fw_9_list : List Nat := read_zero
def fw_9 (i : Fin 2) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareLinePortCases 0 case_result) read_inputA)
def fq_9 (i : Fin 2) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_10_list : List Nat := read_zero
def fw_10 (i : Fin 2) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareLinePortCases 0 case_back) read_inputA)
def fq_10 (i : Fin 2) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := read_zero
def fw_11 (i : Fin 2) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareLinePortCases 1 case_back) (ObeliskDictionary.compareLinePortCases 1 case_original))
def fq_11 (i : Fin 2) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := read_zero
def fw_12 (i : Fin 2) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareLinePortCases 2 case_back) (ObeliskDictionary.compareLinePortCases 2 case_original))
def fq_12 (i : Fin 2) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_13_list : List Nat := read_zero
def fw_13 (i : Fin 2) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareLinePortCases 3 case_back) (ObeliskDictionary.compareLinePortCases 3 case_original))
def fq_13 (i : Fin 2) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def en_fns_14 : List (Nat → Bool) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_states s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_states s (⟨2, 1, by decide⟩ : ObeliskDictionary.LineVal)).2)]
def tr_fns_14 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_states s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_states s (⟨2, 1, by decide⟩ : ObeliskDictionary.LineVal)).1)]
def mach_14 : Machine (Fin 4) (Fin 2) where
  enabled s a := (en_fns_14.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_14.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_14_list : List Nat := read_sufficient
def rec_14 (i : Fin 4) : Nat := rec_14_list.getD i.1 0
def lab_14_list : List Nat := [0, 1]
def lab_14 (i : Fin 2) : Nat := lab_14_list.getD i.1 0
theorem j_14_reuse_proved : Reusable mach_14 rec_14 lab_14 := checkReusable_sound rfl

def pr_15_list : List Nat := (ObeliskDictionary.packJointReadings [read_sufficient] 4)
def pr_15 (i : Fin 4) : Nat := pr_15_list.getD i.1 0
def pid_15 (i : Fin 4) : Nat := i.1
theorem j_15_perp_checked : ObeliskUnified.Covers pr_15 pid_15 := (fibre_iff pr_15 pid_15).mp (checkFibre_sound rfl)

def en_fns_16 : List (Nat → Bool) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_states s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_states s (⟨2, 1, by decide⟩ : ObeliskDictionary.LineVal)).2)]
def tr_fns_16 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_states s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_states s (⟨2, 1, by decide⟩ : ObeliskDictionary.LineVal)).1)]
def mach_16 : Machine (Fin 4) (Fin 2) where
  enabled s a := (en_fns_16.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_16.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_16_list : List Nat := (ObeliskDictionary.compareLinePortCases 0 case_states)
def rec_16 (i : Fin 4) : Nat := rec_16_list.getD i.1 0
def lab_16_list : List Nat := [0, 1]
def lab_16 (i : Fin 2) : Nat := lab_16_list.getD i.1 0
theorem j_16_reuse_refuted : ¬ Reusable mach_16 rec_16 lab_16 :=
  reusable_not_of_witness ⟨0, by decide⟩ ⟨2, by decide⟩ ⟨0, by decide⟩ ⟨0, by decide⟩ rfl rfl rfl

#print axioms j_0_compose_checked
#print axioms j_1_compose_checked
#print axioms j_2_reuse_refuted
#print axioms j_3_perp_checked
#print axioms j_4_compose_checked
#print axioms j_5_compose_checked
#print axioms j_6_compose_checked
#print axioms j_7_perp_checked
#print axioms j_8_covers_proved
#print axioms j_9_force_checked
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_force_checked
#print axioms j_13_force_checked
#print axioms j_14_reuse_proved
#print axioms j_15_perp_checked
#print axioms j_16_reuse_refuted
end Cert_Roles
