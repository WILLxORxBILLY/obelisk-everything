import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Continuing
open ObeliskFundamental

def case_start : List ObeliskDictionary.LineVal := [⟨0, 1, by decide⟩, ⟨0, 2, by decide⟩, ⟨0, 3, by decide⟩]

def case_forward : List ObeliskDictionary.LineVal := [⟨0, 2, by decide⟩, ⟨0, 3, by decide⟩, ⟨0, 1, by decide⟩]

def case_reverse : List ObeliskDictionary.LineVal := [⟨0, 3, by decide⟩, ⟨0, 1, by decide⟩, ⟨0, 2, by decide⟩]

def case_cbb : List ObeliskDictionary.LineVal := [⟨0, 2, by decide⟩, ⟨0, 1, by decide⟩, ⟨0, 1, by decide⟩]

def case_cbc : List ObeliskDictionary.LineVal := [⟨0, 2, by decide⟩, ⟨0, 1, by decide⟩, ⟨0, 2, by decide⟩]

def case_cdc : List ObeliskDictionary.LineVal := [⟨0, 2, by decide⟩, ⟨0, 3, by decide⟩, ⟨0, 2, by decide⟩]

def case_dbb : List ObeliskDictionary.LineVal := [⟨0, 3, by decide⟩, ⟨0, 1, by decide⟩, ⟨0, 1, by decide⟩]

def case_ddb : List ObeliskDictionary.LineVal := [⟨0, 3, by decide⟩, ⟨0, 3, by decide⟩, ⟨0, 1, by decide⟩]

def case_ddc : List ObeliskDictionary.LineVal := [⟨0, 3, by decide⟩, ⟨0, 3, by decide⟩, ⟨0, 2, by decide⟩]

def read_u : List Nat := (ObeliskDictionary.compareLinePortCases 1 case_start)

def read_v : List Nat := (ObeliskDictionary.compareLinePortCases 2 case_start)

def read_w : List Nat := (ObeliskDictionary.compareLinePortCases 3 case_start)

def read_fb : List Nat := (ObeliskDictionary.compareLinePortCases 1 case_forward)

def read_fc : List Nat := (ObeliskDictionary.compareLinePortCases 2 case_forward)

def read_rb : List Nat := (ObeliskDictionary.compareLinePortCases 1 case_reverse)

def read_rc : List Nat := (ObeliskDictionary.compareLinePortCases 2 case_reverse)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_u read_u)

def cp_0 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_0 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
def cr_0 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
theorem j_0_compose_checked : (ObeliskDictionary.mkLine 0 2).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_0 cr_0 * (Obelisk.ExteriorField.form ⟨cp_0, cq_0⟩ w * Obelisk.ExteriorField.form ⟨cq_0, cr_0⟩ w) = Obelisk.SharedPorts.cross ⟨cp_0, cq_0⟩ ⟨cq_0, cr_0⟩ w * Obelisk.ExteriorField.form ⟨cp_0, cr_0⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_0 cq_0 cr_0⟩

def cp_1 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_1 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
def cr_1 : Obelisk.ExteriorField.Port Int := ⟨1, -1⟩
theorem j_1_compose_checked : (ObeliskDictionary.mkLine 0 3).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_1 cr_1 * (Obelisk.ExteriorField.form ⟨cp_1, cq_1⟩ w * Obelisk.ExteriorField.form ⟨cq_1, cr_1⟩ w) = Obelisk.SharedPorts.cross ⟨cp_1, cq_1⟩ ⟨cq_1, cr_1⟩ w * Obelisk.ExteriorField.form ⟨cp_1, cr_1⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_1 cq_1 cr_1⟩

def cp_2 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_2 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
def cr_2 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
theorem j_2_compose_checked : (ObeliskDictionary.mkLine 0 1).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_2 cr_2 * (Obelisk.ExteriorField.form ⟨cp_2, cq_2⟩ w * Obelisk.ExteriorField.form ⟨cq_2, cr_2⟩ w) = Obelisk.SharedPorts.cross ⟨cp_2, cq_2⟩ ⟨cq_2, cr_2⟩ w * Obelisk.ExteriorField.form ⟨cp_2, cr_2⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_2 cq_2 cr_2⟩

def cp_3 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_3 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
def cr_3 : Obelisk.ExteriorField.Port Int := ⟨1, -1⟩
theorem j_3_compose_checked : (ObeliskDictionary.mkLine 0 3).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_3 cr_3 * (Obelisk.ExteriorField.form ⟨cp_3, cq_3⟩ w * Obelisk.ExteriorField.form ⟨cq_3, cr_3⟩ w) = Obelisk.SharedPorts.cross ⟨cp_3, cq_3⟩ ⟨cq_3, cr_3⟩ w * Obelisk.ExteriorField.form ⟨cp_3, cr_3⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_3 cq_3 cr_3⟩

def cp_4 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_4 : Obelisk.ExteriorField.Port Int := ⟨1, -1⟩
def cr_4 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
theorem j_4_compose_checked : (ObeliskDictionary.mkLine 0 1).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_4 cr_4 * (Obelisk.ExteriorField.form ⟨cp_4, cq_4⟩ w * Obelisk.ExteriorField.form ⟨cq_4, cr_4⟩ w) = Obelisk.SharedPorts.cross ⟨cp_4, cq_4⟩ ⟨cq_4, cr_4⟩ w * Obelisk.ExteriorField.form ⟨cp_4, cr_4⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_4 cq_4 cr_4⟩

def cp_5 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_5 : Obelisk.ExteriorField.Port Int := ⟨1, -1⟩
def cr_5 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
theorem j_5_compose_checked : (ObeliskDictionary.mkLine 0 2).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_5 cr_5 * (Obelisk.ExteriorField.form ⟨cp_5, cq_5⟩ w * Obelisk.ExteriorField.form ⟨cq_5, cr_5⟩ w) = Obelisk.SharedPorts.cross ⟨cp_5, cq_5⟩ ⟨cq_5, cr_5⟩ w * Obelisk.ExteriorField.form ⟨cp_5, cr_5⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_5 cq_5 cr_5⟩

def pr_6_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_v] 3)
def pr_6 (i : Fin 3) : Nat := pr_6_list.getD i.1 0
def pid_6 (i : Fin 3) : Nat := i.1
theorem j_6_perp_checked : ObeliskUnified.Covers pr_6 pid_6 := (fibre_iff pr_6 pid_6).mp (checkFibre_sound rfl)

def en_fns_7 : List (Nat → Bool) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨1, 3, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨2, 1, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨2, 3, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨3, 1, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨3, 2, by decide⟩ : ObeliskDictionary.LineVal)).2)]
def tr_fns_7 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨1, 3, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨2, 1, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨2, 3, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨3, 1, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨3, 2, by decide⟩ : ObeliskDictionary.LineVal)).1)]
def mach_7 : Machine (Fin 3) (Fin 6) where
  enabled s a := (en_fns_7.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_7.getD a.1 (fun x => x)) s.1) % 3, Nat.mod_lt _ (by decide)⟩
def rec_7_list : List Nat := (ObeliskDictionary.packJointReadings [read_u, read_v] 3)
def rec_7 (i : Fin 3) : Nat := rec_7_list.getD i.1 0
def lab_7_list : List Nat := [0, 1, 2, 3, 4, 5]
def lab_7 (i : Fin 6) : Nat := lab_7_list.getD i.1 0
theorem j_7_reuse_proved : Reusable mach_7 rec_7 lab_7 := checkReusable_sound rfl

def pr_8_list : List Nat := (ObeliskDictionary.packJointReadings [read_fb, read_fc] 3)
def pr_8 (i : Fin 3) : Nat := pr_8_list.getD i.1 0
def pid_8 (i : Fin 3) : Nat := i.1
theorem j_8_perp_checked : ObeliskUnified.Covers pr_8 pid_8 := (fibre_iff pr_8 pid_8).mp (checkFibre_sound rfl)

def pr_9_list : List Nat := (ObeliskDictionary.packJointReadings [read_rb, read_rc] 3)
def pr_9 (i : Fin 3) : Nat := pr_9_list.getD i.1 0
def pid_9 (i : Fin 3) : Nat := i.1
theorem j_9_perp_checked : ObeliskUnified.Covers pr_9 pid_9 := (fibre_iff pr_9 pid_9).mp (checkFibre_sound rfl)

def r_10_list : List Nat := (ObeliskDictionary.packJointReadings [read_fb, read_fc] 3)
def r_10 (i : Fin 3) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := read_u
def q_10 (i : Fin 3) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_proved : ObeliskUnified.Covers r_10 q_10 := (fibre_iff r_10 q_10).mp (checkFibre_sound rfl)

def r_11_list : List Nat := (ObeliskDictionary.packJointReadings [read_fb, read_fc] 3)
def r_11 (i : Fin 3) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := read_v
def q_11 (i : Fin 3) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_proved : ObeliskUnified.Covers r_11 q_11 := (fibre_iff r_11 q_11).mp (checkFibre_sound rfl)

def r_12_list : List Nat := (ObeliskDictionary.packJointReadings [read_rb, read_rc] 3)
def r_12 (i : Fin 3) : Nat := r_12_list.getD i.1 0
def q_12_list : List Nat := read_u
def q_12 (i : Fin 3) : Nat := q_12_list.getD i.1 0
theorem j_12_covers_proved : ObeliskUnified.Covers r_12 q_12 := (fibre_iff r_12 q_12).mp (checkFibre_sound rfl)

def r_13_list : List Nat := (ObeliskDictionary.packJointReadings [read_rb, read_rc] 3)
def r_13 (i : Fin 3) : Nat := r_13_list.getD i.1 0
def q_13_list : List Nat := read_v
def q_13 (i : Fin 3) : Nat := q_13_list.getD i.1 0
theorem j_13_covers_proved : ObeliskUnified.Covers r_13 q_13 := (fibre_iff r_13 q_13).mp (checkFibre_sound rfl)

def fw_14_list : List Nat := read_zero
def fw_14 (i : Fin 3) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_fb read_w)
def fq_14 (i : Fin 3) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_15_list : List Nat := read_zero
def fw_15 (i : Fin 3) : Nat := fw_15_list.getD i.1 0
def fq_15_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_fc read_u)
def fq_15 (i : Fin 3) : Bool := (fq_15_nat_list.getD i.1 0) != 0
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_16_list : List Nat := read_zero
def fw_16 (i : Fin 3) : Nat := fw_16_list.getD i.1 0
def fq_16_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_rb read_v)
def fq_16 (i : Fin 3) : Bool := (fq_16_nat_list.getD i.1 0) != 0
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_17_list : List Nat := read_zero
def fw_17 (i : Fin 3) : Nat := fw_17_list.getD i.1 0
def fq_17_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_rc read_w)
def fq_17 (i : Fin 3) : Bool := (fq_17_nat_list.getD i.1 0) != 0
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 0 fq_17 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def pr_18_list : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareLinePortCases 1 case_cbb), (ObeliskDictionary.compareLinePortCases 2 case_cbb)] 3)
def pr_18 (i : Fin 3) : Nat := pr_18_list.getD i.1 0
def pid_18 (i : Fin 3) : Nat := i.1
theorem j_18_perp_checked : ¬ ObeliskUnified.Covers pr_18 pid_18 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 3)) (y := (⟨2, by decide⟩ : Fin 3)) rfl (by decide) ((fibre_iff pr_18 pid_18).mpr h)

def pr_19_list : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareLinePortCases 1 case_cbc), (ObeliskDictionary.compareLinePortCases 2 case_cbc)] 3)
def pr_19 (i : Fin 3) : Nat := pr_19_list.getD i.1 0
def pid_19 (i : Fin 3) : Nat := i.1
theorem j_19_perp_checked : ¬ ObeliskUnified.Covers pr_19 pid_19 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 3)) (y := (⟨2, by decide⟩ : Fin 3)) rfl (by decide) ((fibre_iff pr_19 pid_19).mpr h)

def pr_20_list : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareLinePortCases 1 case_cdc), (ObeliskDictionary.compareLinePortCases 2 case_cdc)] 3)
def pr_20 (i : Fin 3) : Nat := pr_20_list.getD i.1 0
def pid_20 (i : Fin 3) : Nat := i.1
theorem j_20_perp_checked : ¬ ObeliskUnified.Covers pr_20 pid_20 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 3)) (y := (⟨2, by decide⟩ : Fin 3)) rfl (by decide) ((fibre_iff pr_20 pid_20).mpr h)

def pr_21_list : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareLinePortCases 1 case_dbb), (ObeliskDictionary.compareLinePortCases 2 case_dbb)] 3)
def pr_21 (i : Fin 3) : Nat := pr_21_list.getD i.1 0
def pid_21 (i : Fin 3) : Nat := i.1
theorem j_21_perp_checked : ¬ ObeliskUnified.Covers pr_21 pid_21 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 3)) (y := (⟨2, by decide⟩ : Fin 3)) rfl (by decide) ((fibre_iff pr_21 pid_21).mpr h)

def pr_22_list : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareLinePortCases 1 case_ddb), (ObeliskDictionary.compareLinePortCases 2 case_ddb)] 3)
def pr_22 (i : Fin 3) : Nat := pr_22_list.getD i.1 0
def pid_22 (i : Fin 3) : Nat := i.1
theorem j_22_perp_checked : ¬ ObeliskUnified.Covers pr_22 pid_22 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 3)) (y := (⟨1, by decide⟩ : Fin 3)) rfl (by decide) ((fibre_iff pr_22 pid_22).mpr h)

def pr_23_list : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareLinePortCases 1 case_ddc), (ObeliskDictionary.compareLinePortCases 2 case_ddc)] 3)
def pr_23 (i : Fin 3) : Nat := pr_23_list.getD i.1 0
def pid_23 (i : Fin 3) : Nat := i.1
theorem j_23_perp_checked : ¬ ObeliskUnified.Covers pr_23 pid_23 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 3)) (y := (⟨1, by decide⟩ : Fin 3)) rfl (by decide) ((fibre_iff pr_23 pid_23).mpr h)

#print axioms j_0_compose_checked
#print axioms j_1_compose_checked
#print axioms j_2_compose_checked
#print axioms j_3_compose_checked
#print axioms j_4_compose_checked
#print axioms j_5_compose_checked
#print axioms j_6_perp_checked
#print axioms j_7_reuse_proved
#print axioms j_8_perp_checked
#print axioms j_9_perp_checked
#print axioms j_10_covers_proved
#print axioms j_11_covers_proved
#print axioms j_12_covers_proved
#print axioms j_13_covers_proved
#print axioms j_14_force_checked
#print axioms j_15_force_checked
#print axioms j_16_force_checked
#print axioms j_17_force_checked
#print axioms j_18_perp_checked
#print axioms j_19_perp_checked
#print axioms j_20_perp_checked
#print axioms j_21_perp_checked
#print axioms j_22_perp_checked
#print axioms j_23_perp_checked
end Cert_Continuing
