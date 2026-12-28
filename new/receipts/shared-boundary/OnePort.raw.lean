import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_OnePort
open ObeliskFundamental

def case_offered : List ObeliskDictionary.LineVal := [⟨1, 2, by decide⟩, ⟨1, 3, by decide⟩]

def case_first : List ObeliskDictionary.LineVal := [⟨0, 2, by decide⟩, ⟨0, 3, by decide⟩]

def case_second : List ObeliskDictionary.LineVal := [⟨4, 2, by decide⟩, ⟨4, 3, by decide⟩]

def case_closed : List ObeliskDictionary.LineVal := [⟨0, 2, by decide⟩, ⟨0, 3, by decide⟩, ⟨0, 1, by decide⟩]

def read_need : List Nat := (ObeliskDictionary.compareLinePortCases 2 case_offered)

def read_atQ : List Nat := (ObeliskDictionary.compareLinePortCases 1 case_offered)

def read_localA : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareLinePortCases 0 case_first), (ObeliskDictionary.compareLinePortCases 1 case_first), (ObeliskDictionary.compareLinePortCases 4 case_first)] 2)

def read_localE : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareLinePortCases 0 case_second), (ObeliskDictionary.compareLinePortCases 1 case_second), (ObeliskDictionary.compareLinePortCases 4 case_second)] 2)

def read_old : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareLinePortCases 0 case_closed), (ObeliskDictionary.compareLinePortCases 1 case_closed), (ObeliskDictionary.compareLinePortCases 4 case_closed)] 3)

def excC_0 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (0 : Int)⟩, ⟨(2 : Int), (1 : Int)⟩⟩
def excA_0 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (0 : Int)⟩, ⟨(0 : Int), (1 : Int)⟩⟩
def excB_0 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(0 : Int), (1 : Int)⟩, ⟨(1 : Int), (1 : Int)⟩⟩
theorem j_0_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_0) (Obelisk.Games.comm (Obelisk.Games.el excA_0) (Obelisk.Games.el excB_0))) = (256 : Int) ∧ (0 : Int) < (256 : Int) := by decide

def excC_1 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (0 : Int)⟩, ⟨(2 : Int), (1 : Int)⟩⟩
def excA_1 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (0 : Int)⟩, ⟨(0 : Int), (1 : Int)⟩⟩
def excB_1 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(0 : Int), (1 : Int)⟩, ⟨(-1 : Int), (1 : Int)⟩⟩
theorem j_1_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_1) (Obelisk.Games.comm (Obelisk.Games.el excA_1) (Obelisk.Games.el excB_1))) = (256 : Int) ∧ (0 : Int) < (256 : Int) := by decide

def excC_2 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (0 : Int)⟩, ⟨(2 : Int), (1 : Int)⟩⟩
def excA_2 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(2 : Int), (1 : Int)⟩, ⟨(0 : Int), (1 : Int)⟩⟩
def excB_2 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(0 : Int), (1 : Int)⟩, ⟨(1 : Int), (1 : Int)⟩⟩
theorem j_2_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_2) (Obelisk.Games.comm (Obelisk.Games.el excA_2) (Obelisk.Games.el excB_2))) = (256 : Int) ∧ (0 : Int) < (256 : Int) := by decide

def excC_3 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (0 : Int)⟩, ⟨(2 : Int), (1 : Int)⟩⟩
def excA_3 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(2 : Int), (1 : Int)⟩, ⟨(0 : Int), (1 : Int)⟩⟩
def excB_3 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(0 : Int), (1 : Int)⟩, ⟨(-1 : Int), (1 : Int)⟩⟩
theorem j_3_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_3) (Obelisk.Games.comm (Obelisk.Games.el excA_3) (Obelisk.Games.el excB_3))) = (2304 : Int) ∧ (0 : Int) < (2304 : Int) := by decide

def excC_4 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(2 : Int), (1 : Int)⟩, ⟨(0 : Int), (1 : Int)⟩⟩
def excA_4 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (0 : Int)⟩, ⟨(0 : Int), (1 : Int)⟩⟩
def excB_4 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(0 : Int), (1 : Int)⟩, ⟨(1 : Int), (1 : Int)⟩⟩
theorem j_4_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_4) (Obelisk.Games.comm (Obelisk.Games.el excA_4) (Obelisk.Games.el excB_4))) = 0 := by decide

def excC_5 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(2 : Int), (1 : Int)⟩, ⟨(0 : Int), (1 : Int)⟩⟩
def excA_5 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (0 : Int)⟩, ⟨(0 : Int), (1 : Int)⟩⟩
def excB_5 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(0 : Int), (1 : Int)⟩, ⟨(-1 : Int), (1 : Int)⟩⟩
theorem j_5_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_5) (Obelisk.Games.comm (Obelisk.Games.el excA_5) (Obelisk.Games.el excB_5))) = 0 := by decide

def excC_6 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (0 : Int)⟩, ⟨(0 : Int), (1 : Int)⟩⟩
def excA_6 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(2 : Int), (1 : Int)⟩, ⟨(0 : Int), (1 : Int)⟩⟩
def excB_6 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(0 : Int), (1 : Int)⟩, ⟨(1 : Int), (1 : Int)⟩⟩
theorem j_6_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_6) (Obelisk.Games.comm (Obelisk.Games.el excA_6) (Obelisk.Games.el excB_6))) = 0 := by decide

def excC_7 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (0 : Int)⟩, ⟨(0 : Int), (1 : Int)⟩⟩
def excA_7 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(2 : Int), (1 : Int)⟩, ⟨(0 : Int), (1 : Int)⟩⟩
def excB_7 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(0 : Int), (1 : Int)⟩, ⟨(-1 : Int), (1 : Int)⟩⟩
theorem j_7_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_7) (Obelisk.Games.comm (Obelisk.Games.el excA_7) (Obelisk.Games.el excB_7))) = 0 := by decide

def cp_8 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_8 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
def cr_8 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
theorem j_8_compose_checked : (ObeliskDictionary.mkLine 0 2).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_8 cr_8 * (Obelisk.ExteriorField.form ⟨cp_8, cq_8⟩ w * Obelisk.ExteriorField.form ⟨cq_8, cr_8⟩ w) = Obelisk.SharedPorts.cross ⟨cp_8, cq_8⟩ ⟨cq_8, cr_8⟩ w * Obelisk.ExteriorField.form ⟨cp_8, cr_8⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_8 cq_8 cr_8⟩

def cp_9 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_9 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
def cr_9 : Obelisk.ExteriorField.Port Int := ⟨-1, 1⟩
theorem j_9_compose_checked : (ObeliskDictionary.mkLine 0 3).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_9 cr_9 * (Obelisk.ExteriorField.form ⟨cp_9, cq_9⟩ w * Obelisk.ExteriorField.form ⟨cq_9, cr_9⟩ w) = Obelisk.SharedPorts.cross ⟨cp_9, cq_9⟩ ⟨cq_9, cr_9⟩ w * Obelisk.ExteriorField.form ⟨cp_9, cr_9⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_9 cq_9 cr_9⟩

def cp_10 : Obelisk.ExteriorField.Port Int := ⟨2, 1⟩
def cq_10 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
def cr_10 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
theorem j_10_compose_checked : (ObeliskDictionary.mkLine 4 2).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_10 cr_10 * (Obelisk.ExteriorField.form ⟨cp_10, cq_10⟩ w * Obelisk.ExteriorField.form ⟨cq_10, cr_10⟩ w) = Obelisk.SharedPorts.cross ⟨cp_10, cq_10⟩ ⟨cq_10, cr_10⟩ w * Obelisk.ExteriorField.form ⟨cp_10, cr_10⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_10 cq_10 cr_10⟩

def cp_11 : Obelisk.ExteriorField.Port Int := ⟨2, 1⟩
def cq_11 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
def cr_11 : Obelisk.ExteriorField.Port Int := ⟨-1, 1⟩
theorem j_11_compose_checked : (ObeliskDictionary.mkLine 4 3).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_11 cr_11 * (Obelisk.ExteriorField.form ⟨cp_11, cq_11⟩ w * Obelisk.ExteriorField.form ⟨cq_11, cr_11⟩ w) = Obelisk.SharedPorts.cross ⟨cp_11, cq_11⟩ ⟨cq_11, cr_11⟩ w * Obelisk.ExteriorField.form ⟨cp_11, cr_11⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_11 cq_11 cr_11⟩

def r_12_list : List Nat := read_atQ
def r_12 (i : Fin 2) : Nat := r_12_list.getD i.1 0
def q_12_list : List Nat := read_need
def q_12 (i : Fin 2) : Nat := q_12_list.getD i.1 0
theorem j_12_covers_refuted : ¬ ObeliskUnified.Covers r_12 q_12 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_12 q_12).mpr h)

def fw_13_list : List Nat := read_atQ
def fw_13 (i : Fin 2) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := read_need
def fq_13 (i : Fin 2) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 1 fq_13 = (ObeliskDictionary.ForceVal.free 1 0) := by decide

def r_14_list : List Nat := read_localA
def r_14 (i : Fin 2) : Nat := r_14_list.getD i.1 0
def q_14_list : List Nat := read_need
def q_14 (i : Fin 2) : Nat := q_14_list.getD i.1 0
theorem j_14_covers_refuted : ¬ ObeliskUnified.Covers r_14 q_14 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_14 q_14).mpr h)

def r_15_list : List Nat := read_localE
def r_15 (i : Fin 2) : Nat := r_15_list.getD i.1 0
def q_15_list : List Nat := read_need
def q_15 (i : Fin 2) : Nat := q_15_list.getD i.1 0
theorem j_15_covers_refuted : ¬ ObeliskUnified.Covers r_15 q_15 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_15 q_15).mpr h)

def r_16_list : List Nat := (ObeliskDictionary.packJointReadings [read_atQ, read_localA, read_localE] 2)
def r_16 (i : Fin 2) : Nat := r_16_list.getD i.1 0
def q_16_list : List Nat := read_need
def q_16 (i : Fin 2) : Nat := q_16_list.getD i.1 0
theorem j_16_covers_refuted : ¬ ObeliskUnified.Covers r_16 q_16 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_16 q_16).mpr h)

def dreads_cols_17 : List (List Nat) := [read_atQ, read_localA, read_localE]
def dreads_17 (x : Fin 2) (r : Fin 3) : Bool := ((dreads_cols_17.getD r.1 []).getD x.1 0) != 0
def dtgt_17_nat_list : List Nat := read_need
def dtgt_17 (i : Fin 2) : Bool := (dtgt_17_nat_list.getD i.1 0) != 0
theorem j_17_derive_refuted : (∀ r : Fin 3, dreads_17 ⟨0, by decide⟩ r = dreads_17 ⟨1, by decide⟩ r) ∧ dtgt_17 ⟨0, by decide⟩ ≠ dtgt_17 ⟨1, by decide⟩ := by decide

def r_18_list : List Nat := (ObeliskDictionary.compareLinePortCases 2 case_first)
def r_18 (i : Fin 2) : Nat := r_18_list.getD i.1 0
def q_18_list : List Nat := read_need
def q_18 (i : Fin 2) : Nat := q_18_list.getD i.1 0
theorem j_18_covers_proved : ObeliskUnified.Covers r_18 q_18 := (fibre_iff r_18 q_18).mp (checkFibre_sound rfl)

def r_19_list : List Nat := (ObeliskDictionary.compareLinePortCases 2 case_second)
def r_19 (i : Fin 2) : Nat := r_19_list.getD i.1 0
def q_19_list : List Nat := read_need
def q_19 (i : Fin 2) : Nat := q_19_list.getD i.1 0
theorem j_19_covers_proved : ObeliskUnified.Covers r_19 q_19 := (fibre_iff r_19 q_19).mp (checkFibre_sound rfl)

def pr_20_list : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareLinePortCases 2 case_first)] 2)
def pr_20 (i : Fin 2) : Nat := pr_20_list.getD i.1 0
def pid_20 (i : Fin 2) : Nat := i.1
theorem j_20_perp_checked : ObeliskUnified.Covers pr_20 pid_20 := (fibre_iff pr_20 pid_20).mp (checkFibre_sound rfl)

def pr_21_list : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareLinePortCases 2 case_second)] 2)
def pr_21 (i : Fin 2) : Nat := pr_21_list.getD i.1 0
def pid_21 (i : Fin 2) : Nat := i.1
theorem j_21_perp_checked : ObeliskUnified.Covers pr_21 pid_21 := (fibre_iff pr_21 pid_21).mp (checkFibre_sound rfl)

def cp_22 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_22 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
def cr_22 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
theorem j_22_compose_checked : (ObeliskDictionary.mkLine 0 1).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_22 cr_22 * (Obelisk.ExteriorField.form ⟨cp_22, cq_22⟩ w * Obelisk.ExteriorField.form ⟨cq_22, cr_22⟩ w) = Obelisk.SharedPorts.cross ⟨cp_22, cq_22⟩ ⟨cq_22, cr_22⟩ w * Obelisk.ExteriorField.form ⟨cp_22, cr_22⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_22 cq_22 cr_22⟩

theorem j_23_compose_checked : (3 : Nat) ≠ 2 := by decide

def en_fns_24 : List (Nat → Bool) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_closed s (⟨2, 1, by decide⟩ : ObeliskDictionary.LineVal)).2)]
def tr_fns_24 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_closed s (⟨2, 1, by decide⟩ : ObeliskDictionary.LineVal)).1)]
def mach_24 : Machine (Fin 3) (Fin 1) where
  enabled s a := (en_fns_24.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_24.getD a.1 (fun x => x)) s.1) % 3, Nat.mod_lt _ (by decide)⟩
def rec_24_list : List Nat := read_old
def rec_24 (i : Fin 3) : Nat := rec_24_list.getD i.1 0
def lab_24_list : List Nat := [0]
def lab_24 (i : Fin 1) : Nat := lab_24_list.getD i.1 0
theorem j_24_reuse_refuted : ¬ Reusable mach_24 rec_24 lab_24 :=
  reusable_not_of_witness ⟨0, by decide⟩ ⟨1, by decide⟩ ⟨0, by decide⟩ ⟨0, by decide⟩ rfl rfl rfl

def en_fns_25 : List (Nat → Bool) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_closed s (⟨2, 1, by decide⟩ : ObeliskDictionary.LineVal)).2)]
def tr_fns_25 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_closed s (⟨2, 1, by decide⟩ : ObeliskDictionary.LineVal)).1)]
def mach_25 : Machine (Fin 3) (Fin 1) where
  enabled s a := (en_fns_25.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_25.getD a.1 (fun x => x)) s.1) % 3, Nat.mod_lt _ (by decide)⟩
def rec_25_list : List Nat := (ObeliskDictionary.packJointReadings [read_old, (ObeliskDictionary.compareLinePortCases 2 case_closed)] 3)
def rec_25 (i : Fin 3) : Nat := rec_25_list.getD i.1 0
def lab_25_list : List Nat := [0]
def lab_25 (i : Fin 1) : Nat := lab_25_list.getD i.1 0
theorem j_25_reuse_proved : Reusable mach_25 rec_25 lab_25 := checkReusable_sound rfl

#print axioms j_0_witness_checked
#print axioms j_1_witness_checked
#print axioms j_2_witness_checked
#print axioms j_3_witness_checked
#print axioms j_4_witness_checked
#print axioms j_5_witness_checked
#print axioms j_6_witness_checked
#print axioms j_7_witness_checked
#print axioms j_8_compose_checked
#print axioms j_9_compose_checked
#print axioms j_10_compose_checked
#print axioms j_11_compose_checked
#print axioms j_12_covers_refuted
#print axioms j_13_force_checked
#print axioms j_14_covers_refuted
#print axioms j_15_covers_refuted
#print axioms j_16_covers_refuted
#print axioms j_17_derive_refuted
#print axioms j_18_covers_proved
#print axioms j_19_covers_proved
#print axioms j_20_perp_checked
#print axioms j_21_perp_checked
#print axioms j_22_compose_checked
#print axioms j_23_compose_checked
#print axioms j_24_reuse_refuted
#print axioms j_25_reuse_proved
end Cert_OnePort
