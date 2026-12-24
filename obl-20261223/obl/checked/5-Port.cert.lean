import ForceDictionary
set_option autoImplicit false
namespace Cert_Ports
open ObeliskFundamental

def cp_0 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_0 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
def cr_0 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
theorem j_0_compose_checked : (ObeliskDictionary.mkLine 0 1).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_0 cr_0 * (Obelisk.ExteriorField.form ⟨cp_0, cq_0⟩ w * Obelisk.ExteriorField.form ⟨cq_0, cr_0⟩ w) = Obelisk.SharedPorts.cross ⟨cp_0, cq_0⟩ ⟨cq_0, cr_0⟩ w * Obelisk.ExteriorField.form ⟨cp_0, cr_0⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_0 cq_0 cr_0⟩

theorem j_1_compose_checked : (ObeliskDictionary.mkLine 0 0).isSome = false := by decide

theorem j_2_compose_checked : (2 : Nat) ≠ 4 := by decide

def excC_3 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (1 : Int)⟩, ⟨(1 : Int), (-1 : Int)⟩⟩
def excA_3 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (0 : Int)⟩, ⟨(1 : Int), (1 : Int)⟩⟩
def excB_3 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (1 : Int)⟩, ⟨(0 : Int), (1 : Int)⟩⟩
theorem j_3_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_3) (Obelisk.Games.comm (Obelisk.Games.el excA_3) (Obelisk.Games.el excB_3))) = 0 := by decide

def excC_4 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(0 : Int), (1 : Int)⟩, ⟨(1 : Int), (0 : Int)⟩⟩
def excA_4 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (0 : Int)⟩, ⟨(1 : Int), (1 : Int)⟩⟩
def excB_4 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (1 : Int)⟩, ⟨(0 : Int), (1 : Int)⟩⟩
theorem j_4_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_4) (Obelisk.Games.comm (Obelisk.Games.el excA_4) (Obelisk.Games.el excB_4))) = (64 : Int) ∧ (0 : Int) < (64 : Int) := by decide

#print axioms j_0_compose_checked
#print axioms j_1_compose_checked
#print axioms j_2_compose_checked
#print axioms j_3_witness_checked
#print axioms j_4_witness_checked
end Cert_Ports
