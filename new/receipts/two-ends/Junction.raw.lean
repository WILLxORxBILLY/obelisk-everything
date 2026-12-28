import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Junction
open ObeliskFundamental

def case_leftLegs : List ObeliskDictionary.LineVal := [⟨0, 1, by decide⟩, ⟨0, 3, by decide⟩]

def case_rightLegs : List ObeliskDictionary.LineVal := [⟨1, 2, by decide⟩, ⟨3, 2, by decide⟩]

def case_outside : List ObeliskDictionary.LineVal := [⟨0, 2, by decide⟩, ⟨0, 2, by decide⟩]

def case_alwaysB : List ObeliskDictionary.LineVal := [⟨0, 1, by decide⟩, ⟨0, 1, by decide⟩]

def case_alwaysD : List ObeliskDictionary.LineVal := [⟨0, 3, by decide⟩, ⟨0, 3, by decide⟩]

def case_restore : List ObeliskDictionary.LineVal := [⟨0, 1, by decide⟩, ⟨0, 3, by decide⟩]

def case_exchange : List ObeliskDictionary.LineVal := [⟨0, 3, by decide⟩, ⟨0, 1, by decide⟩]

def read_jointB : List Nat := (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareLinePortCases 1 case_leftLegs) (ObeliskDictionary.compareLinePortCases 1 case_rightLegs))

def read_allEnds : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareLinePortCases 0 case_outside), (ObeliskDictionary.compareLinePortCases 1 case_outside), (ObeliskDictionary.compareLinePortCases 2 case_outside), (ObeliskDictionary.compareLinePortCases 3 case_outside)] 2)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_jointB read_jointB)

def cp_0 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_0 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
def cr_0 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
theorem j_0_compose_checked : (ObeliskDictionary.mkLine 0 2).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_0 cr_0 * (Obelisk.ExteriorField.form ⟨cp_0, cq_0⟩ w * Obelisk.ExteriorField.form ⟨cq_0, cr_0⟩ w) = Obelisk.SharedPorts.cross ⟨cp_0, cq_0⟩ ⟨cq_0, cr_0⟩ w * Obelisk.ExteriorField.form ⟨cp_0, cr_0⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_0 cq_0 cr_0⟩

def cp_1 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_1 : Obelisk.ExteriorField.Port Int := ⟨1, -1⟩
def cr_1 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
theorem j_1_compose_checked : (ObeliskDictionary.mkLine 0 2).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_1 cr_1 * (Obelisk.ExteriorField.form ⟨cp_1, cq_1⟩ w * Obelisk.ExteriorField.form ⟨cq_1, cr_1⟩ w) = Obelisk.SharedPorts.cross ⟨cp_1, cq_1⟩ ⟨cq_1, cr_1⟩ w * Obelisk.ExteriorField.form ⟨cp_1, cr_1⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_1 cq_1 cr_1⟩

theorem j_2_compose_checked : (1 : Nat) ≠ 3 := by decide

theorem j_3_compose_checked : (3 : Nat) ≠ 1 := by decide

theorem j_4_compose_checked : (ObeliskDictionary.mkLine 1 1).isSome = false := by decide

def excC_5 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (0 : Int)⟩, ⟨(0 : Int), (1 : Int)⟩⟩
def excA_5 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (0 : Int)⟩, ⟨(0 : Int), (1 : Int)⟩⟩
def excB_5 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(0 : Int), (1 : Int)⟩, ⟨(1 : Int), (1 : Int)⟩⟩
theorem j_5_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_5) (Obelisk.Games.comm (Obelisk.Games.el excA_5) (Obelisk.Games.el excB_5))) = 0 := by decide

def excC_6 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (0 : Int)⟩, ⟨(0 : Int), (1 : Int)⟩⟩
def excA_6 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (0 : Int)⟩, ⟨(1 : Int), (-1 : Int)⟩⟩
def excB_6 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (-1 : Int)⟩, ⟨(1 : Int), (1 : Int)⟩⟩
theorem j_6_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_6) (Obelisk.Games.comm (Obelisk.Games.el excA_6) (Obelisk.Games.el excB_6))) = (64 : Int) ∧ (0 : Int) < (64 : Int) := by decide

def excC_7 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (1 : Int)⟩, ⟨(1 : Int), (-1 : Int)⟩⟩
def excA_7 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (0 : Int)⟩, ⟨(0 : Int), (1 : Int)⟩⟩
def excB_7 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(0 : Int), (1 : Int)⟩, ⟨(1 : Int), (1 : Int)⟩⟩
theorem j_7_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_7) (Obelisk.Games.comm (Obelisk.Games.el excA_7) (Obelisk.Games.el excB_7))) = (64 : Int) ∧ (0 : Int) < (64 : Int) := by decide

def excC_8 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (1 : Int)⟩, ⟨(1 : Int), (-1 : Int)⟩⟩
def excA_8 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (0 : Int)⟩, ⟨(1 : Int), (-1 : Int)⟩⟩
def excB_8 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (-1 : Int)⟩, ⟨(1 : Int), (1 : Int)⟩⟩
theorem j_8_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_8) (Obelisk.Games.comm (Obelisk.Games.el excA_8) (Obelisk.Games.el excB_8))) = 0 := by decide

def r_9_list : List Nat := read_allEnds
def r_9 (i : Fin 2) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := read_jointB
def q_9 (i : Fin 2) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_refuted : ¬ ObeliskUnified.Covers r_9 q_9 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_9 q_9).mpr h)

def dreads_mat_10 : List (List Bool) := [[true, false, true, false], [true, false, true, false]]
def dreads_10 (x : Fin 2) (r : Fin 4) : Bool := (dreads_mat_10.getD x.1 []).getD r.1 false
def dtgt_10_nat_list : List Nat := read_jointB
def dtgt_10 (i : Fin 2) : Bool := (dtgt_10_nat_list.getD i.1 0) != 0
theorem j_10_derive_refuted : (∀ r : Fin 4, dreads_10 ⟨0, by decide⟩ r = dreads_10 ⟨1, by decide⟩ r) ∧ dtgt_10 ⟨0, by decide⟩ ≠ dtgt_10 ⟨1, by decide⟩ := by decide

def fw_11_list : List Nat := (ObeliskDictionary.compareLinePortCases 0 case_outside)
def fw_11 (i : Fin 2) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := read_jointB
def fq_11 (i : Fin 2) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 1 fq_11 = (ObeliskDictionary.ForceVal.free 1 0) := by decide

def r_12_list : List Nat := (ObeliskDictionary.compareLinePortCases 1 case_leftLegs)
def r_12 (i : Fin 2) : Nat := r_12_list.getD i.1 0
def q_12_list : List Nat := read_jointB
def q_12 (i : Fin 2) : Nat := q_12_list.getD i.1 0
theorem j_12_covers_proved : ObeliskUnified.Covers r_12 q_12 := (fibre_iff r_12 q_12).mp (checkFibre_sound rfl)

def r_13_list : List Nat := (ObeliskDictionary.compareLinePortCases 3 case_rightLegs)
def r_13 (i : Fin 2) : Nat := r_13_list.getD i.1 0
def q_13_list : List Nat := read_jointB
def q_13 (i : Fin 2) : Nat := q_13_list.getD i.1 0
theorem j_13_covers_proved : ObeliskUnified.Covers r_13 q_13 := (fibre_iff r_13 q_13).mp (checkFibre_sound rfl)

def pr_14_list : List Nat := (ObeliskDictionary.packJointReadings [read_jointB] 2)
def pr_14 (i : Fin 2) : Nat := pr_14_list.getD i.1 0
def pid_14 (i : Fin 2) : Nat := i.1
theorem j_14_perp_checked : ObeliskUnified.Covers pr_14 pid_14 := (fibre_iff pr_14 pid_14).mp (checkFibre_sound rfl)

def cp_15 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_15 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
def cr_15 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
theorem j_15_compose_checked : (ObeliskDictionary.mkLine 0 1).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_15 cr_15 * (Obelisk.ExteriorField.form ⟨cp_15, cq_15⟩ w * Obelisk.ExteriorField.form ⟨cq_15, cr_15⟩ w) = Obelisk.SharedPorts.cross ⟨cp_15, cq_15⟩ ⟨cq_15, cr_15⟩ w * Obelisk.ExteriorField.form ⟨cp_15, cr_15⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_15 cq_15 cr_15⟩

def cp_16 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_16 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
def cr_16 : Obelisk.ExteriorField.Port Int := ⟨1, -1⟩
theorem j_16_compose_checked : (ObeliskDictionary.mkLine 0 3).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_16 cr_16 * (Obelisk.ExteriorField.form ⟨cp_16, cq_16⟩ w * Obelisk.ExteriorField.form ⟨cq_16, cr_16⟩ w) = Obelisk.SharedPorts.cross ⟨cp_16, cq_16⟩ ⟨cq_16, cr_16⟩ w * Obelisk.ExteriorField.form ⟨cp_16, cr_16⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_16 cq_16 cr_16⟩

def cp_17 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_17 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
def cr_17 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
theorem j_17_compose_checked : (ObeliskDictionary.mkLine 0 1).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_17 cr_17 * (Obelisk.ExteriorField.form ⟨cp_17, cq_17⟩ w * Obelisk.ExteriorField.form ⟨cq_17, cr_17⟩ w) = Obelisk.SharedPorts.cross ⟨cp_17, cq_17⟩ ⟨cq_17, cr_17⟩ w * Obelisk.ExteriorField.form ⟨cp_17, cr_17⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_17 cq_17 cr_17⟩

def cp_18 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_18 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
def cr_18 : Obelisk.ExteriorField.Port Int := ⟨1, -1⟩
theorem j_18_compose_checked : (ObeliskDictionary.mkLine 0 3).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_18 cr_18 * (Obelisk.ExteriorField.form ⟨cp_18, cq_18⟩ w * Obelisk.ExteriorField.form ⟨cq_18, cr_18⟩ w) = Obelisk.SharedPorts.cross ⟨cp_18, cq_18⟩ ⟨cq_18, cr_18⟩ w * Obelisk.ExteriorField.form ⟨cp_18, cr_18⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_18 cq_18 cr_18⟩

def r_19_list : List Nat := (ObeliskDictionary.compareLinePortCases 1 case_alwaysB)
def r_19 (i : Fin 2) : Nat := r_19_list.getD i.1 0
def q_19_list : List Nat := read_jointB
def q_19 (i : Fin 2) : Nat := q_19_list.getD i.1 0
theorem j_19_covers_refuted : ¬ ObeliskUnified.Covers r_19 q_19 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_19 q_19).mpr h)

def r_20_list : List Nat := (ObeliskDictionary.compareLinePortCases 1 case_alwaysD)
def r_20 (i : Fin 2) : Nat := r_20_list.getD i.1 0
def q_20_list : List Nat := read_jointB
def q_20 (i : Fin 2) : Nat := q_20_list.getD i.1 0
theorem j_20_covers_refuted : ¬ ObeliskUnified.Covers r_20 q_20 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_20 q_20).mpr h)

def r_21_list : List Nat := (ObeliskDictionary.compareLinePortCases 1 case_restore)
def r_21 (i : Fin 2) : Nat := r_21_list.getD i.1 0
def q_21_list : List Nat := read_jointB
def q_21 (i : Fin 2) : Nat := q_21_list.getD i.1 0
theorem j_21_covers_proved : ObeliskUnified.Covers r_21 q_21 := (fibre_iff r_21 q_21).mp (checkFibre_sound rfl)

def r_22_list : List Nat := (ObeliskDictionary.compareLinePortCases 1 case_exchange)
def r_22 (i : Fin 2) : Nat := r_22_list.getD i.1 0
def q_22_list : List Nat := read_jointB
def q_22 (i : Fin 2) : Nat := q_22_list.getD i.1 0
theorem j_22_covers_proved : ObeliskUnified.Covers r_22 q_22 := (fibre_iff r_22 q_22).mp (checkFibre_sound rfl)

def fw_23_list : List Nat := read_zero
def fw_23 (i : Fin 2) : Nat := fw_23_list.getD i.1 0
def fq_23_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareLinePortCases 1 case_restore) read_jointB)
def fq_23 (i : Fin 2) : Bool := (fq_23_nat_list.getD i.1 0) != 0
theorem j_23_force_checked : ObeliskDictionary.evalForce fw_23 0 fq_23 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_24_list : List Nat := read_zero
def fw_24 (i : Fin 2) : Nat := fw_24_list.getD i.1 0
def fq_24_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareLinePortCases 1 case_exchange) read_jointB)
def fq_24 (i : Fin 2) : Bool := (fq_24_nat_list.getD i.1 0) != 0
theorem j_24_force_checked : ObeliskDictionary.evalForce fw_24 0 fq_24 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

#print axioms j_0_compose_checked
#print axioms j_1_compose_checked
#print axioms j_2_compose_checked
#print axioms j_3_compose_checked
#print axioms j_4_compose_checked
#print axioms j_5_witness_checked
#print axioms j_6_witness_checked
#print axioms j_7_witness_checked
#print axioms j_8_witness_checked
#print axioms j_9_covers_refuted
#print axioms j_10_derive_refuted
#print axioms j_11_force_checked
#print axioms j_12_covers_proved
#print axioms j_13_covers_proved
#print axioms j_14_perp_checked
#print axioms j_15_compose_checked
#print axioms j_16_compose_checked
#print axioms j_17_compose_checked
#print axioms j_18_compose_checked
#print axioms j_19_covers_refuted
#print axioms j_20_covers_refuted
#print axioms j_21_covers_proved
#print axioms j_22_covers_proved
#print axioms j_23_force_checked
#print axioms j_24_force_checked
end Cert_Junction
