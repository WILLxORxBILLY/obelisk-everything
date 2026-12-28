import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_PortRead
open ObeliskFundamental

def case_start : List ObeliskDictionary.LineVal := [⟨0, 1, by decide⟩, ⟨0, 3, by decide⟩]

def case_cc : List ObeliskDictionary.LineVal := [⟨0, 2, by decide⟩, ⟨0, 2, by decide⟩]

def case_cb : List ObeliskDictionary.LineVal := [⟨0, 2, by decide⟩, ⟨0, 1, by decide⟩]

def case_dcOut : List ObeliskDictionary.LineVal := [⟨0, 3, by decide⟩, ⟨0, 2, by decide⟩]

def case_dbOut : List ObeliskDictionary.LineVal := [⟨0, 3, by decide⟩, ⟨0, 1, by decide⟩]

def read_question : List Nat := (ObeliskDictionary.compareLinePortCases 1 case_start)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_question read_question)

def r_0_list : List Nat := (ObeliskDictionary.compareLinePortCases 2 case_start)
def r_0 (i : Fin 2) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := read_question
def q_0 (i : Fin 2) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_0 q_0).mpr h)

def cp_1 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_1 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
def cr_1 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
theorem j_1_compose_checked : (ObeliskDictionary.mkLine 0 2).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_1 cr_1 * (Obelisk.ExteriorField.form ⟨cp_1, cq_1⟩ w * Obelisk.ExteriorField.form ⟨cq_1, cr_1⟩ w) = Obelisk.SharedPorts.cross ⟨cp_1, cq_1⟩ ⟨cq_1, cr_1⟩ w * Obelisk.ExteriorField.form ⟨cp_1, cr_1⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_1 cq_1 cr_1⟩

def cp_2 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_2 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
def cr_2 : Obelisk.ExteriorField.Port Int := ⟨1, -1⟩
theorem j_2_compose_checked : (ObeliskDictionary.mkLine 0 3).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_2 cr_2 * (Obelisk.ExteriorField.form ⟨cp_2, cq_2⟩ w * Obelisk.ExteriorField.form ⟨cq_2, cr_2⟩ w) = Obelisk.SharedPorts.cross ⟨cp_2, cq_2⟩ ⟨cq_2, cr_2⟩ w * Obelisk.ExteriorField.form ⟨cp_2, cr_2⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_2 cq_2 cr_2⟩

def cp_3 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_3 : Obelisk.ExteriorField.Port Int := ⟨1, -1⟩
def cr_3 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
theorem j_3_compose_checked : (ObeliskDictionary.mkLine 0 1).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_3 cr_3 * (Obelisk.ExteriorField.form ⟨cp_3, cq_3⟩ w * Obelisk.ExteriorField.form ⟨cq_3, cr_3⟩ w) = Obelisk.SharedPorts.cross ⟨cp_3, cq_3⟩ ⟨cq_3, cr_3⟩ w * Obelisk.ExteriorField.form ⟨cp_3, cr_3⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_3 cq_3 cr_3⟩

def cp_4 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_4 : Obelisk.ExteriorField.Port Int := ⟨1, -1⟩
def cr_4 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
theorem j_4_compose_checked : (ObeliskDictionary.mkLine 0 2).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_4 cr_4 * (Obelisk.ExteriorField.form ⟨cp_4, cq_4⟩ w * Obelisk.ExteriorField.form ⟨cq_4, cr_4⟩ w) = Obelisk.SharedPorts.cross ⟨cp_4, cq_4⟩ ⟨cq_4, cr_4⟩ w * Obelisk.ExteriorField.form ⟨cp_4, cr_4⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_4 cq_4 cr_4⟩

def r_5_list : List Nat := (ObeliskDictionary.compareLinePortCases 2 case_cc)
def r_5 (i : Fin 2) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := read_question
def q_5 (i : Fin 2) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def r_6_list : List Nat := (ObeliskDictionary.compareLinePortCases 2 case_cb)
def r_6 (i : Fin 2) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := read_question
def q_6 (i : Fin 2) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_proved : ObeliskUnified.Covers r_6 q_6 := (fibre_iff r_6 q_6).mp (checkFibre_sound rfl)

def r_7_list : List Nat := (ObeliskDictionary.compareLinePortCases 2 case_dcOut)
def r_7 (i : Fin 2) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := read_question
def q_7 (i : Fin 2) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_proved : ObeliskUnified.Covers r_7 q_7 := (fibre_iff r_7 q_7).mp (checkFibre_sound rfl)

def r_8_list : List Nat := (ObeliskDictionary.compareLinePortCases 2 case_dbOut)
def r_8 (i : Fin 2) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := read_question
def q_8 (i : Fin 2) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_refuted : ¬ ObeliskUnified.Covers r_8 q_8 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_8 q_8).mpr h)

def fw_9_list : List Nat := read_zero
def fw_9 (i : Fin 2) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareLinePortCases 2 case_cb) read_question)
def fq_9 (i : Fin 2) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_10_list : List Nat := read_zero
def fw_10 (i : Fin 2) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareLinePortCases 2 case_dcOut) read_question)
def fq_10 (i : Fin 2) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def r_11_list : List Nat := (ObeliskDictionary.compareLinePortCases 1 case_start)
def r_11 (i : Fin 2) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := read_question
def q_11 (i : Fin 2) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_proved : ObeliskUnified.Covers r_11 q_11 := (fibre_iff r_11 q_11).mp (checkFibre_sound rfl)

#print axioms j_0_covers_refuted
#print axioms j_1_compose_checked
#print axioms j_2_compose_checked
#print axioms j_3_compose_checked
#print axioms j_4_compose_checked
#print axioms j_5_covers_refuted
#print axioms j_6_covers_proved
#print axioms j_7_covers_proved
#print axioms j_8_covers_refuted
#print axioms j_9_force_checked
#print axioms j_10_force_checked
#print axioms j_11_covers_proved
end Cert_PortRead
