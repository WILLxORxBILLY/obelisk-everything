import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Incidence
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, true, false], [false, true, false, false], [false, false, false, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def excC_0 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(5 : Int), (10 : Int)⟩, ⟨(10 : Int), (10 : Int)⟩⟩
def excA_0 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (10 : Int)⟩, ⟨(5 : Int), (10 : Int)⟩⟩
def excB_0 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(5 : Int), (10 : Int)⟩, ⟨(9 : Int), (10 : Int)⟩⟩
theorem j_0_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_0) (Obelisk.Games.comm (Obelisk.Games.el excA_0) (Obelisk.Games.el excB_0))) = 0 := by decide

def excC_1 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(5 : Int), (10 : Int)⟩, ⟨(10 : Int), (10 : Int)⟩⟩
def excA_1 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(5 : Int), (10 : Int)⟩, ⟨(9 : Int), (10 : Int)⟩⟩
def excB_1 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (10 : Int)⟩, ⟨(5 : Int), (10 : Int)⟩⟩
theorem j_1_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_1) (Obelisk.Games.comm (Obelisk.Games.el excA_1) (Obelisk.Games.el excB_1))) = 0 := by decide

def excC_2 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (10 : Int)⟩, ⟨(9 : Int), (10 : Int)⟩⟩
def excA_2 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (10 : Int)⟩, ⟨(5 : Int), (10 : Int)⟩⟩
def excB_2 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(5 : Int), (10 : Int)⟩, ⟨(9 : Int), (10 : Int)⟩⟩
theorem j_2_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_2) (Obelisk.Games.comm (Obelisk.Games.el excA_2) (Obelisk.Games.el excB_2))) = (1048576000000 : Int) ∧ (0 : Int) < (1048576000000 : Int) := by decide

def cp_3 : Obelisk.ExteriorField.Port Int := ⟨1, 10⟩
def cq_3 : Obelisk.ExteriorField.Port Int := ⟨5, 10⟩
def cr_3 : Obelisk.ExteriorField.Port Int := ⟨9, 10⟩
theorem j_3_compose_checked : (ObeliskDictionary.mkLine 0 2).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_3 cr_3 * (Obelisk.ExteriorField.form ⟨cp_3, cq_3⟩ w * Obelisk.ExteriorField.form ⟨cq_3, cr_3⟩ w) = Obelisk.SharedPorts.cross ⟨cp_3, cq_3⟩ ⟨cq_3, cr_3⟩ w * Obelisk.ExteriorField.form ⟨cp_3, cr_3⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_3 cq_3 cr_3⟩

#print axioms modelD_valid
#print axioms j_0_witness_checked
#print axioms j_1_witness_checked
#print axioms j_2_witness_checked
#print axioms j_3_compose_checked
end Cert_Incidence
