import ForceDictionary
set_option autoImplicit false
namespace Cert_After
open ObeliskFundamental

def case_lines : List ObeliskDictionary.LineVal := [⟨0, 2, by decide⟩, ⟨1, 2, by decide⟩, ⟨3, 2, by decide⟩, ⟨0, 3, by decide⟩, ⟨1, 3, by decide⟩, ⟨4, 5, by decide⟩, ⟨6, 4, by decide⟩, ⟨6, 5, by decide⟩]

def case_both_ways : List ObeliskDictionary.LineVal := [⟨0, 5, by decide⟩, ⟨0, 5, by decide⟩]

def read_at_c : List Nat := (ObeliskDictionary.compareLinePortCases 2 case_lines)

def read_at_s : List Nat := (ObeliskDictionary.compareLinePortCases 3 case_lines)

def read_meeting : List Nat := (ObeliskDictionary.packJointReadings [read_at_c, read_at_s] 8)

def read_inside_e : List Nat := (ObeliskDictionary.compareLinePortCases 4 case_lines)

def read_inside_g : List Nat := (ObeliskDictionary.compareLinePortCases 6 case_lines)

def en_fns_0 : List (Nat → Bool) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨2, 3, by decide⟩ : ObeliskDictionary.LineVal)).2)]
def tr_fns_0 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨2, 3, by decide⟩ : ObeliskDictionary.LineVal)).1)]
def mach_0 : Machine (Fin 8) (Fin 1) where
  enabled s a := (en_fns_0.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_0.getD a.1 (fun x => x)) s.1) % 8, Nat.mod_lt _ (by decide)⟩
def rec_0_list : List Nat := read_meeting
def rec_0 (i : Fin 8) : Nat := rec_0_list.getD i.1 0
def lab_0_list : List Nat := [0]
def lab_0 (i : Fin 1) : Nat := lab_0_list.getD i.1 0
theorem j_0_reuse_proved : Reusable mach_0 rec_0 lab_0 := checkReusable_sound rfl

def r_1_list : List Nat := read_meeting
def r_1 (i : Fin 8) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := read_inside_e
def q_1 (i : Fin 8) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨5, by decide⟩ : Fin 8)) (y := (⟨7, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

def r_2_list : List Nat := read_meeting
def r_2 (i : Fin 8) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := read_inside_g
def q_2 (i : Fin 8) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨5, by decide⟩ : Fin 8)) (y := (⟨6, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_2 q_2).mpr h)

def fw_3_list : List Nat := read_at_c
def fw_3 (i : Fin 8) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := read_inside_g
def fq_3 (i : Fin 8) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.free 3 6) := by decide

def en_fns_4 : List (Nat → Bool) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨2, 3, by decide⟩ : ObeliskDictionary.LineVal)).2)]
def tr_fns_4 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨2, 3, by decide⟩ : ObeliskDictionary.LineVal)).1)]
def mach_4 : Machine (Fin 8) (Fin 1) where
  enabled s a := (en_fns_4.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_4.getD a.1 (fun x => x)) s.1) % 8, Nat.mod_lt _ (by decide)⟩
def rec_4_list : List Nat := read_at_c
def rec_4 (i : Fin 8) : Nat := rec_4_list.getD i.1 0
def lab_4_list : List Nat := [0]
def lab_4 (i : Fin 1) : Nat := lab_4_list.getD i.1 0
theorem j_4_reuse_refuted : ¬ Reusable mach_4 rec_4 lab_4 :=
  reusable_not_of_witness ⟨0, by decide⟩ ⟨2, by decide⟩ ⟨0, by decide⟩ ⟨0, by decide⟩ rfl rfl rfl

theorem j_5_compose_checked : (2 : Nat) ≠ 4 := by decide

theorem j_6_compose_checked : (2 : Nat) ≠ 5 := by decide

def cp_7 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_7 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
def cr_7 : Obelisk.ExteriorField.Port Int := ⟨2, 1⟩
theorem j_7_compose_checked : (ObeliskDictionary.mkLine 0 4).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_7 cr_7 * (Obelisk.ExteriorField.form ⟨cp_7, cq_7⟩ w * Obelisk.ExteriorField.form ⟨cq_7, cr_7⟩ w) = Obelisk.SharedPorts.cross ⟨cp_7, cq_7⟩ ⟨cq_7, cr_7⟩ w * Obelisk.ExteriorField.form ⟨cp_7, cr_7⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_7 cq_7 cr_7⟩

def cp_8 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_8 : Obelisk.ExteriorField.Port Int := ⟨2, 1⟩
def cr_8 : Obelisk.ExteriorField.Port Int := ⟨3, 1⟩
theorem j_8_compose_checked : (ObeliskDictionary.mkLine 0 5).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_8 cr_8 * (Obelisk.ExteriorField.form ⟨cp_8, cq_8⟩ w * Obelisk.ExteriorField.form ⟨cq_8, cr_8⟩ w) = Obelisk.SharedPorts.cross ⟨cp_8, cq_8⟩ ⟨cq_8, cr_8⟩ w * Obelisk.ExteriorField.form ⟨cp_8, cr_8⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_8 cq_8 cr_8⟩

def fw_9_list : List Nat := [0, 0]
def fw_9 (i : Fin 2) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := (ObeliskDictionary.compareLinePortCases 0 case_both_ways)
def fq_9 (i : Fin 2) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_10_list : List Nat := [0, 0]
def fw_10 (i : Fin 2) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := (ObeliskDictionary.compareLinePortCases 5 case_both_ways)
def fq_10 (i : Fin 2) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_11_list : List Nat := [0, 0]
def fw_11 (i : Fin 2) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := (ObeliskDictionary.compareLinePortCases 2 case_both_ways)
def fq_11 (i : Fin 2) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := [0, 0]
def fw_12 (i : Fin 2) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := (ObeliskDictionary.compareLinePortCases 4 case_both_ways)
def fq_12 (i : Fin 2) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms j_0_reuse_proved
#print axioms j_1_covers_refuted
#print axioms j_2_covers_refuted
#print axioms j_3_force_checked
#print axioms j_4_reuse_refuted
#print axioms j_5_compose_checked
#print axioms j_6_compose_checked
#print axioms j_7_compose_checked
#print axioms j_8_compose_checked
#print axioms j_9_force_checked
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_force_checked
end Cert_After
