import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Wiring
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, true, false], [false, true, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def cp_0 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_0 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
def cr_0 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
theorem j_0_compose_checked : (ObeliskDictionary.mkLine 0 2).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_0 cr_0 * (Obelisk.ExteriorField.form ⟨cp_0, cq_0⟩ w * Obelisk.ExteriorField.form ⟨cq_0, cr_0⟩ w) = Obelisk.SharedPorts.cross ⟨cp_0, cq_0⟩ ⟨cq_0, cr_0⟩ w * Obelisk.ExteriorField.form ⟨cp_0, cr_0⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_0 cq_0 cr_0⟩

def cp_1 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
def cq_1 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
def cr_1 : Obelisk.ExteriorField.Port Int := ⟨1, -1⟩
theorem j_1_compose_checked : (ObeliskDictionary.mkLine 1 3).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_1 cr_1 * (Obelisk.ExteriorField.form ⟨cp_1, cq_1⟩ w * Obelisk.ExteriorField.form ⟨cq_1, cr_1⟩ w) = Obelisk.SharedPorts.cross ⟨cp_1, cq_1⟩ ⟨cq_1, cr_1⟩ w * Obelisk.ExteriorField.form ⟨cp_1, cr_1⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_1 cq_1 cr_1⟩

def cp_2 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_2 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
def cr_2 : Obelisk.ExteriorField.Port Int := ⟨1, -1⟩
theorem j_2_compose_checked : (ObeliskDictionary.mkLine 0 3).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_2 cr_2 * (Obelisk.ExteriorField.form ⟨cp_2, cq_2⟩ w * Obelisk.ExteriorField.form ⟨cq_2, cr_2⟩ w) = Obelisk.SharedPorts.cross ⟨cp_2, cq_2⟩ ⟨cq_2, cr_2⟩ w * Obelisk.ExteriorField.form ⟨cp_2, cr_2⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_2 cq_2 cr_2⟩

def cp_3 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_3 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
def cr_3 : Obelisk.ExteriorField.Port Int := ⟨1, -1⟩
theorem j_3_compose_checked : (ObeliskDictionary.mkLine 0 3).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_3 cr_3 * (Obelisk.ExteriorField.form ⟨cp_3, cq_3⟩ w * Obelisk.ExteriorField.form ⟨cq_3, cr_3⟩ w) = Obelisk.SharedPorts.cross ⟨cp_3, cq_3⟩ ⟨cq_3, cr_3⟩ w * Obelisk.ExteriorField.form ⟨cp_3, cr_3⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_3 cq_3 cr_3⟩

theorem j_4_compose_checked : (ObeliskDictionary.mkLine 0 0).isSome = false := by decide

#print axioms modelD_valid
#print axioms j_0_compose_checked
#print axioms j_1_compose_checked
#print axioms j_2_compose_checked
#print axioms j_3_compose_checked
#print axioms j_4_compose_checked
end Cert_Wiring
