import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Contact
open ObeliskFundamental

def case_before : List ObeliskDictionary.LineVal := [⟨1, 0, by decide⟩, ⟨2, 0, by decide⟩]

def case_after : List ObeliskDictionary.LineVal := [⟨1, 2, by decide⟩, ⟨2, 3, by decide⟩]

def read_wasB : List Nat := (ObeliskDictionary.compareLinePortCases 1 case_before)

def cp_0 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
def cq_0 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cr_0 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
theorem j_0_compose_checked : (ObeliskDictionary.mkLine 1 2).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_0 cr_0 * (Obelisk.ExteriorField.form ⟨cp_0, cq_0⟩ w * Obelisk.ExteriorField.form ⟨cq_0, cr_0⟩ w) = Obelisk.SharedPorts.cross ⟨cp_0, cq_0⟩ ⟨cq_0, cr_0⟩ w * Obelisk.ExteriorField.form ⟨cp_0, cr_0⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_0 cq_0 cr_0⟩

def cp_1 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
def cq_1 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cr_1 : Obelisk.ExteriorField.Port Int := ⟨2, 1⟩
theorem j_1_compose_checked : (ObeliskDictionary.mkLine 2 3).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_1 cr_1 * (Obelisk.ExteriorField.form ⟨cp_1, cq_1⟩ w * Obelisk.ExteriorField.form ⟨cq_1, cr_1⟩ w) = Obelisk.SharedPorts.cross ⟨cp_1, cq_1⟩ ⟨cq_1, cr_1⟩ w * Obelisk.ExteriorField.form ⟨cp_1, cr_1⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_1 cq_1 cr_1⟩

def excC_2 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(0 : Int), (1 : Int)⟩, ⟨(1 : Int), (0 : Int)⟩⟩
def excA_2 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(0 : Int), (1 : Int)⟩, ⟨(1 : Int), (0 : Int)⟩⟩
def excB_2 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (0 : Int)⟩, ⟨(1 : Int), (1 : Int)⟩⟩
theorem j_2_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_2) (Obelisk.Games.comm (Obelisk.Games.el excA_2) (Obelisk.Games.el excB_2))) = 0 := by decide

def excC_3 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(0 : Int), (1 : Int)⟩, ⟨(1 : Int), (0 : Int)⟩⟩
def excA_3 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (1 : Int)⟩, ⟨(1 : Int), (0 : Int)⟩⟩
def excB_3 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (0 : Int)⟩, ⟨(2 : Int), (1 : Int)⟩⟩
theorem j_3_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_3) (Obelisk.Games.comm (Obelisk.Games.el excA_3) (Obelisk.Games.el excB_3))) = 0 := by decide

def excC_4 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(0 : Int), (1 : Int)⟩, ⟨(1 : Int), (1 : Int)⟩⟩
def excA_4 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(0 : Int), (1 : Int)⟩, ⟨(1 : Int), (0 : Int)⟩⟩
def excB_4 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (0 : Int)⟩, ⟨(1 : Int), (1 : Int)⟩⟩
theorem j_4_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_4) (Obelisk.Games.comm (Obelisk.Games.el excA_4) (Obelisk.Games.el excB_4))) = (64 : Int) ∧ (0 : Int) < (64 : Int) := by decide

def excC_5 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(0 : Int), (1 : Int)⟩, ⟨(1 : Int), (1 : Int)⟩⟩
def excA_5 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (1 : Int)⟩, ⟨(1 : Int), (0 : Int)⟩⟩
def excB_5 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (0 : Int)⟩, ⟨(2 : Int), (1 : Int)⟩⟩
theorem j_5_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_5) (Obelisk.Games.comm (Obelisk.Games.el excA_5) (Obelisk.Games.el excB_5))) = (64 : Int) ∧ (0 : Int) < (64 : Int) := by decide

def r_6_list : List Nat := (ObeliskDictionary.compareLinePortCases 0 case_before)
def r_6 (i : Fin 2) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := read_wasB
def q_6 (i : Fin 2) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_refuted : ¬ ObeliskUnified.Covers r_6 q_6 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_6 q_6).mpr h)

def r_7_list : List Nat := (ObeliskDictionary.compareLinePortCases 1 case_after)
def r_7 (i : Fin 2) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := read_wasB
def q_7 (i : Fin 2) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_proved : ObeliskUnified.Covers r_7 q_7 := (fibre_iff r_7 q_7).mp (checkFibre_sound rfl)

def pr_8_list : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareLinePortCases 1 case_after)] 2)
def pr_8 (i : Fin 2) : Nat := pr_8_list.getD i.1 0
def pid_8 (i : Fin 2) : Nat := i.1
theorem j_8_perp_checked : ObeliskUnified.Covers pr_8 pid_8 := (fibre_iff pr_8 pid_8).mp (checkFibre_sound rfl)

def excC_9 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (1 : Int)⟩, ⟨(2 : Int), (1 : Int)⟩⟩
def excA_9 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(0 : Int), (1 : Int)⟩, ⟨(1 : Int), (0 : Int)⟩⟩
def excB_9 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (0 : Int)⟩, ⟨(0 : Int), (1 : Int)⟩⟩
theorem j_9_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_9) (Obelisk.Games.comm (Obelisk.Games.el excA_9) (Obelisk.Games.el excB_9))) = 0 := by decide

#print axioms j_0_compose_checked
#print axioms j_1_compose_checked
#print axioms j_2_witness_checked
#print axioms j_3_witness_checked
#print axioms j_4_witness_checked
#print axioms j_5_witness_checked
#print axioms j_6_covers_refuted
#print axioms j_7_covers_proved
#print axioms j_8_perp_checked
#print axioms j_9_witness_checked
end Cert_Contact
