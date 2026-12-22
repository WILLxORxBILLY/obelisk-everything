import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Attach
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, false, false, false, false, false, false, false, false, false], [false, false, true, false, false, true, false, false, true, false], [false, true, false, false, true, false, false, true, false, false], [false, false, false, false, false, false, false, false, false, false], [false, false, true, false, false, true, false, false, true, false], [false, true, false, false, true, false, false, true, false, false], [false, false, false, false, false, false, false, false, false, false], [false, false, true, false, false, true, false, false, true, false], [false, true, false, false, true, false, false, true, false, false], [false, false, false, false, false, false, false, false, false, false]]
def modelD (i j : Fin 10) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_o : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)))
theorem alg_o_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_o) = [false, false, false, false, false, false, false, false, false, false] := by decide

def alg_r : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)))
theorem alg_r_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r) = [false, true, true, false, true, true, false, true, true, false] := by decide

def alg_poo : Fin 10 → Bool := (ObeliskDictionary.otherProfile alg_r (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile alg_o alg_r) (ObeliskDictionary.otherProfile alg_r (ObeliskDictionary.turnProfile modelD alg_r alg_o)))))
theorem alg_poo_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_poo) = [false, false, false, false, false, false, false, false, false, false] := by decide

def case_leftlines : List ObeliskDictionary.LineVal := [⟨2, 5, by decide⟩, ⟨0, 5, by decide⟩, ⟨1, 5, by decide⟩, ⟨1, 3, by decide⟩, ⟨1, 4, by decide⟩, ⟨0, 4, by decide⟩, ⟨2, 4, by decide⟩, ⟨0, 3, by decide⟩, ⟨2, 3, by decide⟩, ⟨1, 4, by decide⟩, ⟨0, 4, by decide⟩, ⟨2, 4, by decide⟩, ⟨2, 3, by decide⟩, ⟨2, 5, by decide⟩, ⟨0, 5, by decide⟩, ⟨1, 5, by decide⟩, ⟨0, 3, by decide⟩, ⟨1, 3, by decide⟩]

def case_rightlines : List ObeliskDictionary.LineVal := [⟨5, 8, by decide⟩, ⟨5, 8, by decide⟩, ⟨5, 8, by decide⟩, ⟨3, 8, by decide⟩, ⟨4, 8, by decide⟩, ⟨4, 8, by decide⟩, ⟨4, 8, by decide⟩, ⟨3, 8, by decide⟩, ⟨3, 8, by decide⟩, ⟨4, 7, by decide⟩, ⟨4, 7, by decide⟩, ⟨4, 7, by decide⟩, ⟨3, 7, by decide⟩, ⟨5, 7, by decide⟩, ⟨5, 7, by decide⟩, ⟨5, 7, by decide⟩, ⟨3, 7, by decide⟩, ⟨3, 7, by decide⟩]

def case_outers : List ObeliskDictionary.LineVal := [⟨2, 8, by decide⟩, ⟨0, 8, by decide⟩, ⟨1, 8, by decide⟩, ⟨1, 8, by decide⟩, ⟨1, 8, by decide⟩, ⟨0, 8, by decide⟩, ⟨2, 8, by decide⟩, ⟨0, 8, by decide⟩, ⟨2, 8, by decide⟩, ⟨1, 7, by decide⟩, ⟨0, 7, by decide⟩, ⟨2, 7, by decide⟩, ⟨2, 7, by decide⟩, ⟨2, 7, by decide⟩, ⟨0, 7, by decide⟩, ⟨1, 7, by decide⟩, ⟨0, 7, by decide⟩, ⟨1, 7, by decide⟩]

def case_mirrors : List ObeliskDictionary.LineVal := [⟨8, 2, by decide⟩, ⟨8, 0, by decide⟩, ⟨8, 1, by decide⟩, ⟨8, 1, by decide⟩, ⟨8, 1, by decide⟩, ⟨8, 0, by decide⟩, ⟨8, 2, by decide⟩, ⟨8, 0, by decide⟩, ⟨8, 2, by decide⟩, ⟨7, 1, by decide⟩, ⟨7, 0, by decide⟩, ⟨7, 2, by decide⟩, ⟨7, 2, by decide⟩, ⟨7, 2, by decide⟩, ⟨7, 0, by decide⟩, ⟨7, 1, by decide⟩, ⟨7, 0, by decide⟩, ⟨7, 1, by decide⟩]

def read_xt : List Nat := (ObeliskDictionary.compareLinePortCases 1 case_leftlines)

def read_xs : List Nat := (ObeliskDictionary.compareLinePortCases 2 case_leftlines)

def read_yt : List Nat := (ObeliskDictionary.compareLinePortCases 4 case_rightlines)

def read_ys : List Nat := (ObeliskDictionary.compareLinePortCases 5 case_rightlines)

def read_zt : List Nat := (ObeliskDictionary.compareLinePortCases 7 case_rightlines)

def read_zs : List Nat := (ObeliskDictionary.compareLinePortCases 8 case_rightlines)

def read_unit : List Nat := (ObeliskDictionary.otherNatLists read_zt read_zs)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_unit read_unit)

def read_testBtleftlines : List Nat := (ObeliskDictionary.otherNatLists read_yt (ObeliskDictionary.compareLinePortCases 4 case_leftlines))

def read_testBsleftlines : List Nat := (ObeliskDictionary.otherNatLists read_ys (ObeliskDictionary.compareLinePortCases 5 case_leftlines))

def read_testAtouters : List Nat := (ObeliskDictionary.otherNatLists read_xt (ObeliskDictionary.compareLinePortCases 1 case_outers))

def read_testAsouters : List Nat := (ObeliskDictionary.otherNatLists read_xs (ObeliskDictionary.compareLinePortCases 2 case_outers))

def read_testCtouters : List Nat := (ObeliskDictionary.otherNatLists read_zt (ObeliskDictionary.compareLinePortCases 7 case_outers))

def read_testCsouters : List Nat := (ObeliskDictionary.otherNatLists read_zs (ObeliskDictionary.compareLinePortCases 8 case_outers))

def read_testAtmirrors : List Nat := (ObeliskDictionary.otherNatLists read_xt (ObeliskDictionary.compareLinePortCases 1 case_mirrors))

def read_testAsmirrors : List Nat := (ObeliskDictionary.otherNatLists read_xs (ObeliskDictionary.compareLinePortCases 2 case_mirrors))

def read_testCtmirrors : List Nat := (ObeliskDictionary.otherNatLists read_zt (ObeliskDictionary.compareLinePortCases 7 case_mirrors))

def read_testCsmirrors : List Nat := (ObeliskDictionary.otherNatLists read_zs (ObeliskDictionary.compareLinePortCases 8 case_mirrors))

def read_active : List Nat := (ObeliskDictionary.otherNatLists read_yt read_ys)

def read_cross : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_xt read_ys) (ObeliskDictionary.changeNatLists read_xs read_yt))

def read_outside : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareLinePortCases 1 case_outers) (ObeliskDictionary.compareLinePortCases 8 case_outers)) (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareLinePortCases 2 case_outers) (ObeliskDictionary.compareLinePortCases 7 case_outers)))

def read_xactive : List Nat := (ObeliskDictionary.otherNatLists read_xt read_xs)

def read_middleopposite : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_yt read_zs) (ObeliskDictionary.changeNatLists read_ys read_zt))

def read_ready : List Nat := (ObeliskDictionary.changeNatLists (ObeliskDictionary.otherNatLists read_unit read_active) read_outside)

def read_finished : List Nat := (ObeliskDictionary.changeNatLists (ObeliskDictionary.otherNatLists read_unit read_xactive) read_middleopposite)

def read_cold : List Nat := (ObeliskDictionary.changeNatLists (ObeliskDictionary.changeNatLists read_xactive read_active) (ObeliskDictionary.changeNatLists (ObeliskDictionary.otherNatLists read_unit read_outside) (ObeliskDictionary.otherNatLists read_unit read_cross)))

def excC_0 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(6 : Int), (10 : Int)⟩, ⟨(10 : Int), (10 : Int)⟩⟩
def excA_0 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(3 : Int), (10 : Int)⟩, ⟨(6 : Int), (10 : Int)⟩⟩
def excB_0 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(6 : Int), (10 : Int)⟩, ⟨(9 : Int), (10 : Int)⟩⟩
theorem j_0_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_0) (Obelisk.Games.comm (Obelisk.Games.el excA_0) (Obelisk.Games.el excB_0))) = 0 := by decide

def excC_1 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(3 : Int), (10 : Int)⟩, ⟨(9 : Int), (10 : Int)⟩⟩
def excA_1 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(3 : Int), (10 : Int)⟩, ⟨(6 : Int), (10 : Int)⟩⟩
def excB_1 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(6 : Int), (10 : Int)⟩, ⟨(9 : Int), (10 : Int)⟩⟩
theorem j_1_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_1) (Obelisk.Games.comm (Obelisk.Games.el excA_1) (Obelisk.Games.el excB_1))) = (186624000000 : Int) ∧ (0 : Int) < (186624000000 : Int) := by decide

def cp_2 : Obelisk.ExteriorField.Port Int := ⟨9, 10⟩
def cq_2 : Obelisk.ExteriorField.Port Int := ⟨6, 10⟩
def cr_2 : Obelisk.ExteriorField.Port Int := ⟨3, 10⟩
theorem j_2_compose_checked : (ObeliskDictionary.mkLine 8 2).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_2 cr_2 * (Obelisk.ExteriorField.form ⟨cp_2, cq_2⟩ w * Obelisk.ExteriorField.form ⟨cq_2, cr_2⟩ w) = Obelisk.SharedPorts.cross ⟨cp_2, cq_2⟩ ⟨cq_2, cr_2⟩ w * Obelisk.ExteriorField.form ⟨cp_2, cr_2⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_2 cq_2 cr_2⟩

def excC_3 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(6 : Int), (10 : Int)⟩, ⟨(10 : Int), (10 : Int)⟩⟩
def excA_3 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (10 : Int)⟩, ⟨(6 : Int), (10 : Int)⟩⟩
def excB_3 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(6 : Int), (10 : Int)⟩, ⟨(9 : Int), (10 : Int)⟩⟩
theorem j_3_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_3) (Obelisk.Games.comm (Obelisk.Games.el excA_3) (Obelisk.Games.el excB_3))) = 0 := by decide

def excC_4 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (10 : Int)⟩, ⟨(9 : Int), (10 : Int)⟩⟩
def excA_4 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (10 : Int)⟩, ⟨(6 : Int), (10 : Int)⟩⟩
def excB_4 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(6 : Int), (10 : Int)⟩, ⟨(9 : Int), (10 : Int)⟩⟩
theorem j_4_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_4) (Obelisk.Games.comm (Obelisk.Games.el excA_4) (Obelisk.Games.el excB_4))) = (921600000000 : Int) ∧ (0 : Int) < (921600000000 : Int) := by decide

def cp_5 : Obelisk.ExteriorField.Port Int := ⟨9, 10⟩
def cq_5 : Obelisk.ExteriorField.Port Int := ⟨6, 10⟩
def cr_5 : Obelisk.ExteriorField.Port Int := ⟨1, 10⟩
theorem j_5_compose_checked : (ObeliskDictionary.mkLine 8 0).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_5 cr_5 * (Obelisk.ExteriorField.form ⟨cp_5, cq_5⟩ w * Obelisk.ExteriorField.form ⟨cq_5, cr_5⟩ w) = Obelisk.SharedPorts.cross ⟨cp_5, cq_5⟩ ⟨cq_5, cr_5⟩ w * Obelisk.ExteriorField.form ⟨cp_5, cr_5⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_5 cq_5 cr_5⟩

def excC_6 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(6 : Int), (10 : Int)⟩, ⟨(10 : Int), (10 : Int)⟩⟩
def excA_6 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(2 : Int), (10 : Int)⟩, ⟨(6 : Int), (10 : Int)⟩⟩
def excB_6 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(6 : Int), (10 : Int)⟩, ⟨(9 : Int), (10 : Int)⟩⟩
theorem j_6_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_6) (Obelisk.Games.comm (Obelisk.Games.el excA_6) (Obelisk.Games.el excB_6))) = 0 := by decide

def excC_7 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(2 : Int), (10 : Int)⟩, ⟨(9 : Int), (10 : Int)⟩⟩
def excA_7 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(2 : Int), (10 : Int)⟩, ⟨(6 : Int), (10 : Int)⟩⟩
def excB_7 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(6 : Int), (10 : Int)⟩, ⟨(9 : Int), (10 : Int)⟩⟩
theorem j_7_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_7) (Obelisk.Games.comm (Obelisk.Games.el excA_7) (Obelisk.Games.el excB_7))) = (451584000000 : Int) ∧ (0 : Int) < (451584000000 : Int) := by decide

def cp_8 : Obelisk.ExteriorField.Port Int := ⟨9, 10⟩
def cq_8 : Obelisk.ExteriorField.Port Int := ⟨6, 10⟩
def cr_8 : Obelisk.ExteriorField.Port Int := ⟨2, 10⟩
theorem j_8_compose_checked : (ObeliskDictionary.mkLine 8 1).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_8 cr_8 * (Obelisk.ExteriorField.form ⟨cp_8, cq_8⟩ w * Obelisk.ExteriorField.form ⟨cq_8, cr_8⟩ w) = Obelisk.SharedPorts.cross ⟨cp_8, cq_8⟩ ⟨cq_8, cr_8⟩ w * Obelisk.ExteriorField.form ⟨cp_8, cr_8⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_8 cq_8 cr_8⟩

def excC_9 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(4 : Int), (10 : Int)⟩, ⟨(10 : Int), (10 : Int)⟩⟩
def excA_9 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(2 : Int), (10 : Int)⟩, ⟨(4 : Int), (10 : Int)⟩⟩
def excB_9 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(4 : Int), (10 : Int)⟩, ⟨(9 : Int), (10 : Int)⟩⟩
theorem j_9_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_9) (Obelisk.Games.comm (Obelisk.Games.el excA_9) (Obelisk.Games.el excB_9))) = 0 := by decide

def excC_10 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(2 : Int), (10 : Int)⟩, ⟨(9 : Int), (10 : Int)⟩⟩
def excA_10 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(2 : Int), (10 : Int)⟩, ⟨(4 : Int), (10 : Int)⟩⟩
def excB_10 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(4 : Int), (10 : Int)⟩, ⟨(9 : Int), (10 : Int)⟩⟩
theorem j_10_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_10) (Obelisk.Games.comm (Obelisk.Games.el excA_10) (Obelisk.Games.el excB_10))) = (313600000000 : Int) ∧ (0 : Int) < (313600000000 : Int) := by decide

def cp_11 : Obelisk.ExteriorField.Port Int := ⟨9, 10⟩
def cq_11 : Obelisk.ExteriorField.Port Int := ⟨4, 10⟩
def cr_11 : Obelisk.ExteriorField.Port Int := ⟨2, 10⟩
theorem j_11_compose_checked : (ObeliskDictionary.mkLine 8 1).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_11 cr_11 * (Obelisk.ExteriorField.form ⟨cp_11, cq_11⟩ w * Obelisk.ExteriorField.form ⟨cq_11, cr_11⟩ w) = Obelisk.SharedPorts.cross ⟨cp_11, cq_11⟩ ⟨cq_11, cr_11⟩ w * Obelisk.ExteriorField.form ⟨cp_11, cr_11⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_11 cq_11 cr_11⟩

def excC_12 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(5 : Int), (10 : Int)⟩, ⟨(10 : Int), (10 : Int)⟩⟩
def excA_12 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(2 : Int), (10 : Int)⟩, ⟨(5 : Int), (10 : Int)⟩⟩
def excB_12 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(5 : Int), (10 : Int)⟩, ⟨(9 : Int), (10 : Int)⟩⟩
theorem j_12_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_12) (Obelisk.Games.comm (Obelisk.Games.el excA_12) (Obelisk.Games.el excB_12))) = 0 := by decide

def excC_13 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(2 : Int), (10 : Int)⟩, ⟨(9 : Int), (10 : Int)⟩⟩
def excA_13 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(2 : Int), (10 : Int)⟩, ⟨(5 : Int), (10 : Int)⟩⟩
def excB_13 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(5 : Int), (10 : Int)⟩, ⟨(9 : Int), (10 : Int)⟩⟩
theorem j_13_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_13) (Obelisk.Games.comm (Obelisk.Games.el excA_13) (Obelisk.Games.el excB_13))) = (451584000000 : Int) ∧ (0 : Int) < (451584000000 : Int) := by decide

def cp_14 : Obelisk.ExteriorField.Port Int := ⟨9, 10⟩
def cq_14 : Obelisk.ExteriorField.Port Int := ⟨5, 10⟩
def cr_14 : Obelisk.ExteriorField.Port Int := ⟨2, 10⟩
theorem j_14_compose_checked : (ObeliskDictionary.mkLine 8 1).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_14 cr_14 * (Obelisk.ExteriorField.form ⟨cp_14, cq_14⟩ w * Obelisk.ExteriorField.form ⟨cq_14, cr_14⟩ w) = Obelisk.SharedPorts.cross ⟨cp_14, cq_14⟩ ⟨cq_14, cr_14⟩ w * Obelisk.ExteriorField.form ⟨cp_14, cr_14⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_14 cq_14 cr_14⟩

def excC_15 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(5 : Int), (10 : Int)⟩, ⟨(10 : Int), (10 : Int)⟩⟩
def excA_15 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (10 : Int)⟩, ⟨(5 : Int), (10 : Int)⟩⟩
def excB_15 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(5 : Int), (10 : Int)⟩, ⟨(9 : Int), (10 : Int)⟩⟩
theorem j_15_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_15) (Obelisk.Games.comm (Obelisk.Games.el excA_15) (Obelisk.Games.el excB_15))) = 0 := by decide

def excC_16 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (10 : Int)⟩, ⟨(9 : Int), (10 : Int)⟩⟩
def excA_16 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (10 : Int)⟩, ⟨(5 : Int), (10 : Int)⟩⟩
def excB_16 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(5 : Int), (10 : Int)⟩, ⟨(9 : Int), (10 : Int)⟩⟩
theorem j_16_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_16) (Obelisk.Games.comm (Obelisk.Games.el excA_16) (Obelisk.Games.el excB_16))) = (1048576000000 : Int) ∧ (0 : Int) < (1048576000000 : Int) := by decide

def cp_17 : Obelisk.ExteriorField.Port Int := ⟨9, 10⟩
def cq_17 : Obelisk.ExteriorField.Port Int := ⟨5, 10⟩
def cr_17 : Obelisk.ExteriorField.Port Int := ⟨1, 10⟩
theorem j_17_compose_checked : (ObeliskDictionary.mkLine 8 0).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_17 cr_17 * (Obelisk.ExteriorField.form ⟨cp_17, cq_17⟩ w * Obelisk.ExteriorField.form ⟨cq_17, cr_17⟩ w) = Obelisk.SharedPorts.cross ⟨cp_17, cq_17⟩ ⟨cq_17, cr_17⟩ w * Obelisk.ExteriorField.form ⟨cp_17, cr_17⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_17 cq_17 cr_17⟩

def excC_18 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(5 : Int), (10 : Int)⟩, ⟨(10 : Int), (10 : Int)⟩⟩
def excA_18 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(3 : Int), (10 : Int)⟩, ⟨(5 : Int), (10 : Int)⟩⟩
def excB_18 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(5 : Int), (10 : Int)⟩, ⟨(9 : Int), (10 : Int)⟩⟩
theorem j_18_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_18) (Obelisk.Games.comm (Obelisk.Games.el excA_18) (Obelisk.Games.el excB_18))) = 0 := by decide

def excC_19 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(3 : Int), (10 : Int)⟩, ⟨(9 : Int), (10 : Int)⟩⟩
def excA_19 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(3 : Int), (10 : Int)⟩, ⟨(5 : Int), (10 : Int)⟩⟩
def excB_19 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(5 : Int), (10 : Int)⟩, ⟨(9 : Int), (10 : Int)⟩⟩
theorem j_19_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_19) (Obelisk.Games.comm (Obelisk.Games.el excA_19) (Obelisk.Games.el excB_19))) = (147456000000 : Int) ∧ (0 : Int) < (147456000000 : Int) := by decide

def cp_20 : Obelisk.ExteriorField.Port Int := ⟨9, 10⟩
def cq_20 : Obelisk.ExteriorField.Port Int := ⟨5, 10⟩
def cr_20 : Obelisk.ExteriorField.Port Int := ⟨3, 10⟩
theorem j_20_compose_checked : (ObeliskDictionary.mkLine 8 2).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_20 cr_20 * (Obelisk.ExteriorField.form ⟨cp_20, cq_20⟩ w * Obelisk.ExteriorField.form ⟨cq_20, cr_20⟩ w) = Obelisk.SharedPorts.cross ⟨cp_20, cq_20⟩ ⟨cq_20, cr_20⟩ w * Obelisk.ExteriorField.form ⟨cp_20, cr_20⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_20 cq_20 cr_20⟩

def excC_21 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(4 : Int), (10 : Int)⟩, ⟨(10 : Int), (10 : Int)⟩⟩
def excA_21 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (10 : Int)⟩, ⟨(4 : Int), (10 : Int)⟩⟩
def excB_21 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(4 : Int), (10 : Int)⟩, ⟨(9 : Int), (10 : Int)⟩⟩
theorem j_21_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_21) (Obelisk.Games.comm (Obelisk.Games.el excA_21) (Obelisk.Games.el excB_21))) = 0 := by decide

def excC_22 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (10 : Int)⟩, ⟨(9 : Int), (10 : Int)⟩⟩
def excA_22 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (10 : Int)⟩, ⟨(4 : Int), (10 : Int)⟩⟩
def excB_22 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(4 : Int), (10 : Int)⟩, ⟨(9 : Int), (10 : Int)⟩⟩
theorem j_22_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_22) (Obelisk.Games.comm (Obelisk.Games.el excA_22) (Obelisk.Games.el excB_22))) = (921600000000 : Int) ∧ (0 : Int) < (921600000000 : Int) := by decide

def cp_23 : Obelisk.ExteriorField.Port Int := ⟨9, 10⟩
def cq_23 : Obelisk.ExteriorField.Port Int := ⟨4, 10⟩
def cr_23 : Obelisk.ExteriorField.Port Int := ⟨1, 10⟩
theorem j_23_compose_checked : (ObeliskDictionary.mkLine 8 0).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_23 cr_23 * (Obelisk.ExteriorField.form ⟨cp_23, cq_23⟩ w * Obelisk.ExteriorField.form ⟨cq_23, cr_23⟩ w) = Obelisk.SharedPorts.cross ⟨cp_23, cq_23⟩ ⟨cq_23, cr_23⟩ w * Obelisk.ExteriorField.form ⟨cp_23, cr_23⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_23 cq_23 cr_23⟩

def excC_24 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(4 : Int), (10 : Int)⟩, ⟨(10 : Int), (10 : Int)⟩⟩
def excA_24 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(3 : Int), (10 : Int)⟩, ⟨(4 : Int), (10 : Int)⟩⟩
def excB_24 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(4 : Int), (10 : Int)⟩, ⟨(9 : Int), (10 : Int)⟩⟩
theorem j_24_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_24) (Obelisk.Games.comm (Obelisk.Games.el excA_24) (Obelisk.Games.el excB_24))) = 0 := by decide

def excC_25 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(3 : Int), (10 : Int)⟩, ⟨(9 : Int), (10 : Int)⟩⟩
def excA_25 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(3 : Int), (10 : Int)⟩, ⟨(4 : Int), (10 : Int)⟩⟩
def excB_25 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(4 : Int), (10 : Int)⟩, ⟨(9 : Int), (10 : Int)⟩⟩
theorem j_25_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_25) (Obelisk.Games.comm (Obelisk.Games.el excA_25) (Obelisk.Games.el excB_25))) = (57600000000 : Int) ∧ (0 : Int) < (57600000000 : Int) := by decide

def cp_26 : Obelisk.ExteriorField.Port Int := ⟨9, 10⟩
def cq_26 : Obelisk.ExteriorField.Port Int := ⟨4, 10⟩
def cr_26 : Obelisk.ExteriorField.Port Int := ⟨3, 10⟩
theorem j_26_compose_checked : (ObeliskDictionary.mkLine 8 2).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_26 cr_26 * (Obelisk.ExteriorField.form ⟨cp_26, cq_26⟩ w * Obelisk.ExteriorField.form ⟨cq_26, cr_26⟩ w) = Obelisk.SharedPorts.cross ⟨cp_26, cq_26⟩ ⟨cq_26, cr_26⟩ w * Obelisk.ExteriorField.form ⟨cp_26, cr_26⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_26 cq_26 cr_26⟩

def excC_27 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(5 : Int), (10 : Int)⟩, ⟨(10 : Int), (10 : Int)⟩⟩
def excA_27 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(2 : Int), (10 : Int)⟩, ⟨(5 : Int), (10 : Int)⟩⟩
def excB_27 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(5 : Int), (10 : Int)⟩, ⟨(8 : Int), (10 : Int)⟩⟩
theorem j_27_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_27) (Obelisk.Games.comm (Obelisk.Games.el excA_27) (Obelisk.Games.el excB_27))) = 0 := by decide

def excC_28 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(2 : Int), (10 : Int)⟩, ⟨(8 : Int), (10 : Int)⟩⟩
def excA_28 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(2 : Int), (10 : Int)⟩, ⟨(5 : Int), (10 : Int)⟩⟩
def excB_28 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(5 : Int), (10 : Int)⟩, ⟨(8 : Int), (10 : Int)⟩⟩
theorem j_28_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_28) (Obelisk.Games.comm (Obelisk.Games.el excA_28) (Obelisk.Games.el excB_28))) = (186624000000 : Int) ∧ (0 : Int) < (186624000000 : Int) := by decide

def cp_29 : Obelisk.ExteriorField.Port Int := ⟨8, 10⟩
def cq_29 : Obelisk.ExteriorField.Port Int := ⟨5, 10⟩
def cr_29 : Obelisk.ExteriorField.Port Int := ⟨2, 10⟩
theorem j_29_compose_checked : (ObeliskDictionary.mkLine 7 1).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_29 cr_29 * (Obelisk.ExteriorField.form ⟨cp_29, cq_29⟩ w * Obelisk.ExteriorField.form ⟨cq_29, cr_29⟩ w) = Obelisk.SharedPorts.cross ⟨cp_29, cq_29⟩ ⟨cq_29, cr_29⟩ w * Obelisk.ExteriorField.form ⟨cp_29, cr_29⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_29 cq_29 cr_29⟩

def excC_30 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(5 : Int), (10 : Int)⟩, ⟨(10 : Int), (10 : Int)⟩⟩
def excA_30 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (10 : Int)⟩, ⟨(5 : Int), (10 : Int)⟩⟩
def excB_30 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(5 : Int), (10 : Int)⟩, ⟨(8 : Int), (10 : Int)⟩⟩
theorem j_30_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_30) (Obelisk.Games.comm (Obelisk.Games.el excA_30) (Obelisk.Games.el excB_30))) = 0 := by decide

def excC_31 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (10 : Int)⟩, ⟨(8 : Int), (10 : Int)⟩⟩
def excA_31 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (10 : Int)⟩, ⟨(5 : Int), (10 : Int)⟩⟩
def excB_31 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(5 : Int), (10 : Int)⟩, ⟨(8 : Int), (10 : Int)⟩⟩
theorem j_31_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_31) (Obelisk.Games.comm (Obelisk.Games.el excA_31) (Obelisk.Games.el excB_31))) = (451584000000 : Int) ∧ (0 : Int) < (451584000000 : Int) := by decide

def cp_32 : Obelisk.ExteriorField.Port Int := ⟨8, 10⟩
def cq_32 : Obelisk.ExteriorField.Port Int := ⟨5, 10⟩
def cr_32 : Obelisk.ExteriorField.Port Int := ⟨1, 10⟩
theorem j_32_compose_checked : (ObeliskDictionary.mkLine 7 0).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_32 cr_32 * (Obelisk.ExteriorField.form ⟨cp_32, cq_32⟩ w * Obelisk.ExteriorField.form ⟨cq_32, cr_32⟩ w) = Obelisk.SharedPorts.cross ⟨cp_32, cq_32⟩ ⟨cq_32, cr_32⟩ w * Obelisk.ExteriorField.form ⟨cp_32, cr_32⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_32 cq_32 cr_32⟩

def excC_33 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(5 : Int), (10 : Int)⟩, ⟨(10 : Int), (10 : Int)⟩⟩
def excA_33 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(3 : Int), (10 : Int)⟩, ⟨(5 : Int), (10 : Int)⟩⟩
def excB_33 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(5 : Int), (10 : Int)⟩, ⟨(8 : Int), (10 : Int)⟩⟩
theorem j_33_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_33) (Obelisk.Games.comm (Obelisk.Games.el excA_33) (Obelisk.Games.el excB_33))) = 0 := by decide

def excC_34 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(3 : Int), (10 : Int)⟩, ⟨(8 : Int), (10 : Int)⟩⟩
def excA_34 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(3 : Int), (10 : Int)⟩, ⟨(5 : Int), (10 : Int)⟩⟩
def excB_34 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(5 : Int), (10 : Int)⟩, ⟨(8 : Int), (10 : Int)⟩⟩
theorem j_34_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_34) (Obelisk.Games.comm (Obelisk.Games.el excA_34) (Obelisk.Games.el excB_34))) = (57600000000 : Int) ∧ (0 : Int) < (57600000000 : Int) := by decide

def cp_35 : Obelisk.ExteriorField.Port Int := ⟨8, 10⟩
def cq_35 : Obelisk.ExteriorField.Port Int := ⟨5, 10⟩
def cr_35 : Obelisk.ExteriorField.Port Int := ⟨3, 10⟩
theorem j_35_compose_checked : (ObeliskDictionary.mkLine 7 2).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_35 cr_35 * (Obelisk.ExteriorField.form ⟨cp_35, cq_35⟩ w * Obelisk.ExteriorField.form ⟨cq_35, cr_35⟩ w) = Obelisk.SharedPorts.cross ⟨cp_35, cq_35⟩ ⟨cq_35, cr_35⟩ w * Obelisk.ExteriorField.form ⟨cp_35, cr_35⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_35 cq_35 cr_35⟩

def excC_36 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(4 : Int), (10 : Int)⟩, ⟨(10 : Int), (10 : Int)⟩⟩
def excA_36 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(3 : Int), (10 : Int)⟩, ⟨(4 : Int), (10 : Int)⟩⟩
def excB_36 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(4 : Int), (10 : Int)⟩, ⟨(8 : Int), (10 : Int)⟩⟩
theorem j_36_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_36) (Obelisk.Games.comm (Obelisk.Games.el excA_36) (Obelisk.Games.el excB_36))) = 0 := by decide

def excC_37 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(3 : Int), (10 : Int)⟩, ⟨(8 : Int), (10 : Int)⟩⟩
def excA_37 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(3 : Int), (10 : Int)⟩, ⟨(4 : Int), (10 : Int)⟩⟩
def excB_37 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(4 : Int), (10 : Int)⟩, ⟨(8 : Int), (10 : Int)⟩⟩
theorem j_37_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_37) (Obelisk.Games.comm (Obelisk.Games.el excA_37) (Obelisk.Games.el excB_37))) = (25600000000 : Int) ∧ (0 : Int) < (25600000000 : Int) := by decide

def cp_38 : Obelisk.ExteriorField.Port Int := ⟨8, 10⟩
def cq_38 : Obelisk.ExteriorField.Port Int := ⟨4, 10⟩
def cr_38 : Obelisk.ExteriorField.Port Int := ⟨3, 10⟩
theorem j_38_compose_checked : (ObeliskDictionary.mkLine 7 2).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_38 cr_38 * (Obelisk.ExteriorField.form ⟨cp_38, cq_38⟩ w * Obelisk.ExteriorField.form ⟨cq_38, cr_38⟩ w) = Obelisk.SharedPorts.cross ⟨cp_38, cq_38⟩ ⟨cq_38, cr_38⟩ w * Obelisk.ExteriorField.form ⟨cp_38, cr_38⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_38 cq_38 cr_38⟩

def excC_39 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(6 : Int), (10 : Int)⟩, ⟨(10 : Int), (10 : Int)⟩⟩
def excA_39 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(3 : Int), (10 : Int)⟩, ⟨(6 : Int), (10 : Int)⟩⟩
def excB_39 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(6 : Int), (10 : Int)⟩, ⟨(8 : Int), (10 : Int)⟩⟩
theorem j_39_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_39) (Obelisk.Games.comm (Obelisk.Games.el excA_39) (Obelisk.Games.el excB_39))) = 0 := by decide

def excC_40 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(3 : Int), (10 : Int)⟩, ⟨(8 : Int), (10 : Int)⟩⟩
def excA_40 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(3 : Int), (10 : Int)⟩, ⟨(6 : Int), (10 : Int)⟩⟩
def excB_40 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(6 : Int), (10 : Int)⟩, ⟨(8 : Int), (10 : Int)⟩⟩
theorem j_40_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_40) (Obelisk.Games.comm (Obelisk.Games.el excA_40) (Obelisk.Games.el excB_40))) = (57600000000 : Int) ∧ (0 : Int) < (57600000000 : Int) := by decide

def cp_41 : Obelisk.ExteriorField.Port Int := ⟨8, 10⟩
def cq_41 : Obelisk.ExteriorField.Port Int := ⟨6, 10⟩
def cr_41 : Obelisk.ExteriorField.Port Int := ⟨3, 10⟩
theorem j_41_compose_checked : (ObeliskDictionary.mkLine 7 2).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_41 cr_41 * (Obelisk.ExteriorField.form ⟨cp_41, cq_41⟩ w * Obelisk.ExteriorField.form ⟨cq_41, cr_41⟩ w) = Obelisk.SharedPorts.cross ⟨cp_41, cq_41⟩ ⟨cq_41, cr_41⟩ w * Obelisk.ExteriorField.form ⟨cp_41, cr_41⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_41 cq_41 cr_41⟩

def excC_42 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(6 : Int), (10 : Int)⟩, ⟨(10 : Int), (10 : Int)⟩⟩
def excA_42 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (10 : Int)⟩, ⟨(6 : Int), (10 : Int)⟩⟩
def excB_42 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(6 : Int), (10 : Int)⟩, ⟨(8 : Int), (10 : Int)⟩⟩
theorem j_42_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_42) (Obelisk.Games.comm (Obelisk.Games.el excA_42) (Obelisk.Games.el excB_42))) = 0 := by decide

def excC_43 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (10 : Int)⟩, ⟨(8 : Int), (10 : Int)⟩⟩
def excA_43 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (10 : Int)⟩, ⟨(6 : Int), (10 : Int)⟩⟩
def excB_43 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(6 : Int), (10 : Int)⟩, ⟨(8 : Int), (10 : Int)⟩⟩
theorem j_43_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_43) (Obelisk.Games.comm (Obelisk.Games.el excA_43) (Obelisk.Games.el excB_43))) = (313600000000 : Int) ∧ (0 : Int) < (313600000000 : Int) := by decide

def cp_44 : Obelisk.ExteriorField.Port Int := ⟨8, 10⟩
def cq_44 : Obelisk.ExteriorField.Port Int := ⟨6, 10⟩
def cr_44 : Obelisk.ExteriorField.Port Int := ⟨1, 10⟩
theorem j_44_compose_checked : (ObeliskDictionary.mkLine 7 0).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_44 cr_44 * (Obelisk.ExteriorField.form ⟨cp_44, cq_44⟩ w * Obelisk.ExteriorField.form ⟨cq_44, cr_44⟩ w) = Obelisk.SharedPorts.cross ⟨cp_44, cq_44⟩ ⟨cq_44, cr_44⟩ w * Obelisk.ExteriorField.form ⟨cp_44, cr_44⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_44 cq_44 cr_44⟩

def excC_45 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(6 : Int), (10 : Int)⟩, ⟨(10 : Int), (10 : Int)⟩⟩
def excA_45 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(2 : Int), (10 : Int)⟩, ⟨(6 : Int), (10 : Int)⟩⟩
def excB_45 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(6 : Int), (10 : Int)⟩, ⟨(8 : Int), (10 : Int)⟩⟩
theorem j_45_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_45) (Obelisk.Games.comm (Obelisk.Games.el excA_45) (Obelisk.Games.el excB_45))) = 0 := by decide

def excC_46 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(2 : Int), (10 : Int)⟩, ⟨(8 : Int), (10 : Int)⟩⟩
def excA_46 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(2 : Int), (10 : Int)⟩, ⟨(6 : Int), (10 : Int)⟩⟩
def excB_46 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(6 : Int), (10 : Int)⟩, ⟨(8 : Int), (10 : Int)⟩⟩
theorem j_46_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_46) (Obelisk.Games.comm (Obelisk.Games.el excA_46) (Obelisk.Games.el excB_46))) = (147456000000 : Int) ∧ (0 : Int) < (147456000000 : Int) := by decide

def cp_47 : Obelisk.ExteriorField.Port Int := ⟨8, 10⟩
def cq_47 : Obelisk.ExteriorField.Port Int := ⟨6, 10⟩
def cr_47 : Obelisk.ExteriorField.Port Int := ⟨2, 10⟩
theorem j_47_compose_checked : (ObeliskDictionary.mkLine 7 1).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_47 cr_47 * (Obelisk.ExteriorField.form ⟨cp_47, cq_47⟩ w * Obelisk.ExteriorField.form ⟨cq_47, cr_47⟩ w) = Obelisk.SharedPorts.cross ⟨cp_47, cq_47⟩ ⟨cq_47, cr_47⟩ w * Obelisk.ExteriorField.form ⟨cp_47, cr_47⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_47 cq_47 cr_47⟩

def excC_48 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(4 : Int), (10 : Int)⟩, ⟨(10 : Int), (10 : Int)⟩⟩
def excA_48 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (10 : Int)⟩, ⟨(4 : Int), (10 : Int)⟩⟩
def excB_48 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(4 : Int), (10 : Int)⟩, ⟨(8 : Int), (10 : Int)⟩⟩
theorem j_48_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_48) (Obelisk.Games.comm (Obelisk.Games.el excA_48) (Obelisk.Games.el excB_48))) = 0 := by decide

def excC_49 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (10 : Int)⟩, ⟨(8 : Int), (10 : Int)⟩⟩
def excA_49 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (10 : Int)⟩, ⟨(4 : Int), (10 : Int)⟩⟩
def excB_49 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(4 : Int), (10 : Int)⟩, ⟨(8 : Int), (10 : Int)⟩⟩
theorem j_49_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_49) (Obelisk.Games.comm (Obelisk.Games.el excA_49) (Obelisk.Games.el excB_49))) = (451584000000 : Int) ∧ (0 : Int) < (451584000000 : Int) := by decide

def cp_50 : Obelisk.ExteriorField.Port Int := ⟨8, 10⟩
def cq_50 : Obelisk.ExteriorField.Port Int := ⟨4, 10⟩
def cr_50 : Obelisk.ExteriorField.Port Int := ⟨1, 10⟩
theorem j_50_compose_checked : (ObeliskDictionary.mkLine 7 0).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_50 cr_50 * (Obelisk.ExteriorField.form ⟨cp_50, cq_50⟩ w * Obelisk.ExteriorField.form ⟨cq_50, cr_50⟩ w) = Obelisk.SharedPorts.cross ⟨cp_50, cq_50⟩ ⟨cq_50, cr_50⟩ w * Obelisk.ExteriorField.form ⟨cp_50, cr_50⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_50 cq_50 cr_50⟩

def excC_51 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(4 : Int), (10 : Int)⟩, ⟨(10 : Int), (10 : Int)⟩⟩
def excA_51 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(2 : Int), (10 : Int)⟩, ⟨(4 : Int), (10 : Int)⟩⟩
def excB_51 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(4 : Int), (10 : Int)⟩, ⟨(8 : Int), (10 : Int)⟩⟩
theorem j_51_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_51) (Obelisk.Games.comm (Obelisk.Games.el excA_51) (Obelisk.Games.el excB_51))) = 0 := by decide

def excC_52 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(2 : Int), (10 : Int)⟩, ⟨(8 : Int), (10 : Int)⟩⟩
def excA_52 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(2 : Int), (10 : Int)⟩, ⟨(4 : Int), (10 : Int)⟩⟩
def excB_52 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(4 : Int), (10 : Int)⟩, ⟨(8 : Int), (10 : Int)⟩⟩
theorem j_52_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_52) (Obelisk.Games.comm (Obelisk.Games.el excA_52) (Obelisk.Games.el excB_52))) = (147456000000 : Int) ∧ (0 : Int) < (147456000000 : Int) := by decide

def cp_53 : Obelisk.ExteriorField.Port Int := ⟨8, 10⟩
def cq_53 : Obelisk.ExteriorField.Port Int := ⟨4, 10⟩
def cr_53 : Obelisk.ExteriorField.Port Int := ⟨2, 10⟩
theorem j_53_compose_checked : (ObeliskDictionary.mkLine 7 1).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_53 cr_53 * (Obelisk.ExteriorField.form ⟨cp_53, cq_53⟩ w * Obelisk.ExteriorField.form ⟨cq_53, cr_53⟩ w) = Obelisk.SharedPorts.cross ⟨cp_53, cq_53⟩ ⟨cq_53, cr_53⟩ w * Obelisk.ExteriorField.form ⟨cp_53, cr_53⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_53 cq_53 cr_53⟩

def fw_54_list : List Nat := read_zero
def fw_54 (i : Fin 18) : Nat := fw_54_list.getD i.1 0
def fq_54_nat_list : List Nat := read_testBtleftlines
def fq_54 (i : Fin 18) : Bool := (fq_54_nat_list.getD i.1 0) != 0
theorem j_54_force_checked : ObeliskDictionary.evalForce fw_54 0 fq_54 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_55_list : List Nat := read_zero
def fw_55 (i : Fin 18) : Nat := fw_55_list.getD i.1 0
def fq_55_nat_list : List Nat := read_testBsleftlines
def fq_55 (i : Fin 18) : Bool := (fq_55_nat_list.getD i.1 0) != 0
theorem j_55_force_checked : ObeliskDictionary.evalForce fw_55 0 fq_55 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_56_list : List Nat := read_zero
def fw_56 (i : Fin 18) : Nat := fw_56_list.getD i.1 0
def fq_56_nat_list : List Nat := read_testAtouters
def fq_56 (i : Fin 18) : Bool := (fq_56_nat_list.getD i.1 0) != 0
theorem j_56_force_checked : ObeliskDictionary.evalForce fw_56 0 fq_56 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_57_list : List Nat := read_zero
def fw_57 (i : Fin 18) : Nat := fw_57_list.getD i.1 0
def fq_57_nat_list : List Nat := read_testAsouters
def fq_57 (i : Fin 18) : Bool := (fq_57_nat_list.getD i.1 0) != 0
theorem j_57_force_checked : ObeliskDictionary.evalForce fw_57 0 fq_57 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_58_list : List Nat := read_zero
def fw_58 (i : Fin 18) : Nat := fw_58_list.getD i.1 0
def fq_58_nat_list : List Nat := read_testCtouters
def fq_58 (i : Fin 18) : Bool := (fq_58_nat_list.getD i.1 0) != 0
theorem j_58_force_checked : ObeliskDictionary.evalForce fw_58 0 fq_58 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_59_list : List Nat := read_zero
def fw_59 (i : Fin 18) : Nat := fw_59_list.getD i.1 0
def fq_59_nat_list : List Nat := read_testCsouters
def fq_59 (i : Fin 18) : Bool := (fq_59_nat_list.getD i.1 0) != 0
theorem j_59_force_checked : ObeliskDictionary.evalForce fw_59 0 fq_59 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_60_list : List Nat := read_zero
def fw_60 (i : Fin 18) : Nat := fw_60_list.getD i.1 0
def fq_60_nat_list : List Nat := read_testAtmirrors
def fq_60 (i : Fin 18) : Bool := (fq_60_nat_list.getD i.1 0) != 0
theorem j_60_force_checked : ObeliskDictionary.evalForce fw_60 0 fq_60 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_61_list : List Nat := read_zero
def fw_61 (i : Fin 18) : Nat := fw_61_list.getD i.1 0
def fq_61_nat_list : List Nat := read_testAsmirrors
def fq_61 (i : Fin 18) : Bool := (fq_61_nat_list.getD i.1 0) != 0
theorem j_61_force_checked : ObeliskDictionary.evalForce fw_61 0 fq_61 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_62_list : List Nat := read_zero
def fw_62 (i : Fin 18) : Nat := fw_62_list.getD i.1 0
def fq_62_nat_list : List Nat := read_testCtmirrors
def fq_62 (i : Fin 18) : Bool := (fq_62_nat_list.getD i.1 0) != 0
theorem j_62_force_checked : ObeliskDictionary.evalForce fw_62 0 fq_62 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_63_list : List Nat := read_zero
def fw_63 (i : Fin 18) : Nat := fw_63_list.getD i.1 0
def fq_63_nat_list : List Nat := read_testCsmirrors
def fq_63 (i : Fin 18) : Bool := (fq_63_nat_list.getD i.1 0) != 0
theorem j_63_force_checked : ObeliskDictionary.evalForce fw_63 0 fq_63 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_64_list : List Nat := read_zero
def fw_64 (i : Fin 18) : Nat := fw_64_list.getD i.1 0
def fq_64_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_64 (i : Fin 18) : Bool := fq_64_list.getD i.1 false
theorem j_64_force_checked : ObeliskDictionary.evalForce fw_64 0 fq_64 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_65_list : List Nat := (ObeliskDictionary.packJointReadings [read_yt, read_ys, read_zt, read_zs] 18)
def r_65 (i : Fin 18) : Nat := r_65_list.getD i.1 0
def q_65_list : List Nat := [0, 0, 1, 1, 0, 0, 1, 0, 0, 0, 0, 1, 1, 0, 0, 1, 0, 0]
def q_65 (i : Fin 18) : Nat := q_65_list.getD i.1 0
theorem j_65_covers_refuted : ¬ ObeliskUnified.Covers r_65 q_65 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 18)) (y := (⟨2, by decide⟩ : Fin 18)) rfl (by decide) ((fibre_iff r_65 q_65).mpr h)

def r_66_list : List Nat := (ObeliskDictionary.packJointReadings [read_xt, read_xs, read_yt, read_ys] 18)
def r_66 (i : Fin 18) : Nat := r_66_list.getD i.1 0
def q_66_list : List Nat := [0, 0, 1, 1, 0, 0, 1, 0, 0, 0, 0, 1, 1, 0, 0, 1, 0, 0]
def q_66 (i : Fin 18) : Nat := q_66_list.getD i.1 0
theorem j_66_covers_refuted : ¬ ObeliskUnified.Covers r_66 q_66 := fun h =>
  collision_refutes (x := (⟨3, by decide⟩ : Fin 18)) (y := (⟨17, by decide⟩ : Fin 18)) rfl (by decide) ((fibre_iff r_66 q_66).mpr h)

def r_67_list : List Nat := (ObeliskDictionary.packJointReadings [read_cross, read_yt, read_ys, read_zt, read_zs] 18)
def r_67 (i : Fin 18) : Nat := r_67_list.getD i.1 0
def q_67_list : List Nat := [0, 0, 1, 1, 0, 0, 1, 0, 0, 0, 0, 1, 1, 0, 0, 1, 0, 0]
def q_67 (i : Fin 18) : Nat := q_67_list.getD i.1 0
theorem j_67_covers_refuted : ¬ ObeliskUnified.Covers r_67 q_67 := fun h =>
  collision_refutes (x := (⟨3, by decide⟩ : Fin 18)) (y := (⟨7, by decide⟩ : Fin 18)) rfl (by decide) ((fibre_iff r_67 q_67).mpr h)

def dreads_cols_68 : List (List Nat) := [read_active, read_cross, read_outside]
def dreads_68 (x : Fin 18) (r : Fin 3) : Bool := ((dreads_cols_68.getD r.1 []).getD x.1 0) != 0
def dtgt_68_list : List Bool := [false, false, true, true, false, false, true, false, false, false, false, true, true, false, false, true, false, false]
def dtgt_68 (i : Fin 18) : Bool := dtgt_68_list.getD i.1 false
def dform_68 : ObeliskDictionary.Formula 3 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3))))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3))))))))
theorem j_68_derive_proved : ∀ x : Fin 18, dform_68.eval (dreads_68 x) = dtgt_68 x := by decide

def w_69_0_list : List Bool := [true, true, true, false, true, true, true, false, false, true, true, true, false, true, true, true, false, false]
def w_69_0 (i : Fin 18) : Bool := w_69_0_list.getD i.1 false
def w_69_1_list : List Bool := [false, false, true, false, false, false, true, false, false, false, false, true, false, false, false, true, false, false]
def w_69_1 (i : Fin 18) : Bool := w_69_1_list.getD i.1 false
def w_69_2_list : List Bool := [false, false, true, true, true, false, false, false, false, false, false, true, true, true, false, false, false, false]
def w_69_2 (i : Fin 18) : Bool := w_69_2_list.getD i.1 false
def w_69_3 (x : Fin 18) : Bool := (xor false (w_69_2 x)) && (xor (xor false (w_69_0 x)) (w_69_2 x))
def tgt_69_0_list : List Bool := [false, false, true, true, false, false, true, false, false, false, false, true, true, false, false, true, false, false]
def tgt_69_0 (i : Fin 18) : Bool := tgt_69_0_list.getD i.1 false
def out_69_0 (x : Fin 18) : Bool := (xor (xor false (w_69_1 x)) (w_69_3 x))
theorem j_69_build_target_0 : out_69_0 = tgt_69_0 := checkBoolEq_sound rfl

def bw_70_0_list : List Bool := [true, true, true, false, true, true, true, false, false, true, true, true, false, true, true, true, false, false]
def bw_70_0 (i : Fin 18) : Bool := bw_70_0_list.getD i.1 false
def bw_70_1_list : List Bool := [false, false, true, false, false, false, true, false, false, false, false, true, false, false, false, true, false, false]
def bw_70_1 (i : Fin 18) : Bool := bw_70_1_list.getD i.1 false
def bw_70_2_list : List Bool := [false, false, true, true, true, false, false, false, false, false, false, true, true, true, false, false, false, false]
def bw_70_2 (i : Fin 18) : Bool := bw_70_2_list.getD i.1 false
def ftgt_70_list : List Bool := [false, false, true, true, false, false, true, false, false, false, false, true, true, false, false, true, false, false]
def ftgt_70 (i : Fin 18) : Bool := ftgt_70_list.getD i.1 false
inductive Bank_70 : (Fin 18 → Bool) → Prop where
  | w0 : Bank_70 bw_70_0
  | w1 : Bank_70 bw_70_1
  | w2 : Bank_70 bw_70_2
def cancelS_70 : List (Fin 18) := [(⟨0, by decide⟩ : Fin 18), (⟨3, by decide⟩ : Fin 18), (⟨4, by decide⟩ : Fin 18), (⟨7, by decide⟩ : Fin 18)]
theorem j_70_build0_refuted : ¬ InAffine Bank_70 ftgt_70 := by
  apply cancellation_refutes_free_build cancelS_70 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

def r_71_list : List Nat := (ObeliskDictionary.packJointReadings [read_xt, read_xs, read_yt, read_ys] 18)
def r_71 (i : Fin 18) : Nat := r_71_list.getD i.1 0
def q_71_list : List Nat := [1, 1, 0, 0, 1, 1, 0, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 0]
def q_71 (i : Fin 18) : Nat := q_71_list.getD i.1 0
theorem j_71_covers_proved : ObeliskUnified.Covers r_71 q_71 := (fibre_iff r_71 q_71).mp (checkFibre_sound rfl)

def fw_72_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 0, 0]
def fw_72 (i : Fin 18) : Nat := fw_72_list.getD i.1 0
def fq_72_list : List Bool := [false, false, false, false, false, false, false, true, true, false, false, false, false, false, false, false, true, true]
def fq_72 (i : Fin 18) : Bool := fq_72_list.getD i.1 false
theorem j_72_force_checked : ObeliskDictionary.evalForce fw_72 1 fq_72 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_73_list : List Nat := [1, 1, 1, 1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 0, 0]
def fw_73 (i : Fin 18) : Nat := fw_73_list.getD i.1 0
def fq_73_list : List Bool := [false, false, true, true, false, false, true, false, false, false, false, true, true, false, false, true, false, false]
def fq_73 (i : Fin 18) : Bool := fq_73_list.getD i.1 false
theorem j_73_force_checked : ObeliskDictionary.evalForce fw_73 0 fq_73 = (ObeliskDictionary.ForceVal.forcedFalse 7) := by decide

def r_74_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17]
def r_74 (i : Fin 18) : Nat := r_74_list.getD i.1 0
def q_74_list : List Nat := (ObeliskDictionary.packJointReadings [read_xt, read_xs, read_yt, read_ys, read_zt, read_zs] 18)
def q_74 (i : Fin 18) : Nat := q_74_list.getD i.1 0
theorem j_74_covers_proved : ObeliskUnified.Covers r_74 q_74 := (fibre_iff r_74 q_74).mp (checkFibre_sound rfl)

def fw_75_list : List Nat := read_zero
def fw_75 (i : Fin 18) : Nat := fw_75_list.getD i.1 0
def fq_75_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_75 (i : Fin 18) : Bool := fq_75_list.getD i.1 false
theorem j_75_force_checked : ObeliskDictionary.evalForce fw_75 0 fq_75 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_76_list : List Nat := read_zero
def fw_76 (i : Fin 18) : Nat := fw_76_list.getD i.1 0
def fq_76_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_76 (i : Fin 18) : Bool := fq_76_list.getD i.1 false
theorem j_76_force_checked : ObeliskDictionary.evalForce fw_76 0 fq_76 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_77_list : List Nat := read_zero
def fw_77 (i : Fin 18) : Nat := fw_77_list.getD i.1 0
def fq_77_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_77 (i : Fin 18) : Bool := fq_77_list.getD i.1 false
theorem j_77_force_checked : ObeliskDictionary.evalForce fw_77 0 fq_77 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_78_list : List Nat := read_zero
def fw_78 (i : Fin 18) : Nat := fw_78_list.getD i.1 0
def fq_78_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_78 (i : Fin 18) : Bool := fq_78_list.getD i.1 false
theorem j_78_force_checked : ObeliskDictionary.evalForce fw_78 0 fq_78 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_79_list : List Nat := read_zero
def fw_79 (i : Fin 18) : Nat := fw_79_list.getD i.1 0
def fq_79_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_79 (i : Fin 18) : Bool := fq_79_list.getD i.1 false
theorem j_79_force_checked : ObeliskDictionary.evalForce fw_79 0 fq_79 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_80_list : List Nat := read_zero
def fw_80 (i : Fin 18) : Nat := fw_80_list.getD i.1 0
def fq_80_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_80 (i : Fin 18) : Bool := fq_80_list.getD i.1 false
theorem j_80_force_checked : ObeliskDictionary.evalForce fw_80 0 fq_80 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_81_list : List Nat := read_cold
def fw_81 (i : Fin 18) : Nat := fw_81_list.getD i.1 0
def fq_81_list : List Bool := [true, true, false, false, true, true, false, false, false, true, true, false, false, true, true, false, false, false]
def fq_81 (i : Fin 18) : Bool := fq_81_list.getD i.1 false
theorem j_81_force_checked : ObeliskDictionary.evalForce fw_81 1 fq_81 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_82_list : List Nat := read_ready
def fw_82 (i : Fin 18) : Nat := fw_82_list.getD i.1 0
def fq_82_list : List Bool := [false, false, true, true, false, false, true, false, false, false, false, true, true, false, false, true, false, false]
def fq_82 (i : Fin 18) : Bool := fq_82_list.getD i.1 false
theorem j_82_force_checked : ObeliskDictionary.evalForce fw_82 1 fq_82 = (ObeliskDictionary.ForceVal.forcedTrue 3) := by decide

def fw_83_list : List Nat := read_finished
def fw_83 (i : Fin 18) : Nat := fw_83_list.getD i.1 0
def fq_83_list : List Bool := [true, true, false, false, true, true, false, false, false, true, true, false, false, true, true, false, false, false]
def fq_83 (i : Fin 18) : Bool := fq_83_list.getD i.1 false
theorem j_83_force_checked : ObeliskDictionary.evalForce fw_83 1 fq_83 = (ObeliskDictionary.ForceVal.forcedTrue 5) := by decide

def r_84_list : List Nat := read_xactive
def r_84 (i : Fin 18) : Nat := r_84_list.getD i.1 0
def q_84_list : List Nat := read_finished
def q_84 (i : Fin 18) : Nat := q_84_list.getD i.1 0
theorem j_84_covers_refuted : ¬ ObeliskUnified.Covers r_84 q_84 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 18)) (y := (⟨5, by decide⟩ : Fin 18)) rfl (by decide) ((fibre_iff r_84 q_84).mpr h)

def r_85_list : List Nat := (ObeliskDictionary.packJointReadings [read_yt, read_ys, read_zt, read_zs] 18)
def r_85 (i : Fin 18) : Nat := r_85_list.getD i.1 0
def q_85_list : List Nat := read_finished
def q_85 (i : Fin 18) : Nat := q_85_list.getD i.1 0
theorem j_85_covers_refuted : ¬ ObeliskUnified.Covers r_85 q_85 := fun h =>
  collision_refutes (x := (⟨4, by decide⟩ : Fin 18)) (y := (⟨5, by decide⟩ : Fin 18)) rfl (by decide) ((fibre_iff r_85 q_85).mpr h)

def dreads_cols_86 : List (List Nat) := [read_xactive, read_middleopposite]
def dreads_86 (x : Fin 18) (r : Fin 2) : Bool := ((dreads_cols_86.getD r.1 []).getD x.1 0) != 0
def dtgt_86_nat_list : List Nat := read_finished
def dtgt_86 (i : Fin 18) : Bool := (dtgt_86_nat_list.getD i.1 0) != 0
def dform_86 : ObeliskDictionary.Formula 2 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2)))))
theorem j_86_derive_proved : ∀ x : Fin 18, dform_86.eval (dreads_86 x) = dtgt_86 x := by decide

def fw_87_list : List Nat := read_zero
def fw_87 (i : Fin 18) : Nat := fw_87_list.getD i.1 0
def fq_87_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_87 (i : Fin 18) : Bool := fq_87_list.getD i.1 false
theorem j_87_force_checked : ObeliskDictionary.evalForce fw_87 0 fq_87 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms modelD_valid
#print axioms alg_o_verified
#print axioms alg_r_verified
#print axioms alg_poo_verified
#print axioms j_0_witness_checked
#print axioms j_1_witness_checked
#print axioms j_2_compose_checked
#print axioms j_3_witness_checked
#print axioms j_4_witness_checked
#print axioms j_5_compose_checked
#print axioms j_6_witness_checked
#print axioms j_7_witness_checked
#print axioms j_8_compose_checked
#print axioms j_9_witness_checked
#print axioms j_10_witness_checked
#print axioms j_11_compose_checked
#print axioms j_12_witness_checked
#print axioms j_13_witness_checked
#print axioms j_14_compose_checked
#print axioms j_15_witness_checked
#print axioms j_16_witness_checked
#print axioms j_17_compose_checked
#print axioms j_18_witness_checked
#print axioms j_19_witness_checked
#print axioms j_20_compose_checked
#print axioms j_21_witness_checked
#print axioms j_22_witness_checked
#print axioms j_23_compose_checked
#print axioms j_24_witness_checked
#print axioms j_25_witness_checked
#print axioms j_26_compose_checked
#print axioms j_27_witness_checked
#print axioms j_28_witness_checked
#print axioms j_29_compose_checked
#print axioms j_30_witness_checked
#print axioms j_31_witness_checked
#print axioms j_32_compose_checked
#print axioms j_33_witness_checked
#print axioms j_34_witness_checked
#print axioms j_35_compose_checked
#print axioms j_36_witness_checked
#print axioms j_37_witness_checked
#print axioms j_38_compose_checked
#print axioms j_39_witness_checked
#print axioms j_40_witness_checked
#print axioms j_41_compose_checked
#print axioms j_42_witness_checked
#print axioms j_43_witness_checked
#print axioms j_44_compose_checked
#print axioms j_45_witness_checked
#print axioms j_46_witness_checked
#print axioms j_47_compose_checked
#print axioms j_48_witness_checked
#print axioms j_49_witness_checked
#print axioms j_50_compose_checked
#print axioms j_51_witness_checked
#print axioms j_52_witness_checked
#print axioms j_53_compose_checked
#print axioms j_54_force_checked
#print axioms j_55_force_checked
#print axioms j_56_force_checked
#print axioms j_57_force_checked
#print axioms j_58_force_checked
#print axioms j_59_force_checked
#print axioms j_60_force_checked
#print axioms j_61_force_checked
#print axioms j_62_force_checked
#print axioms j_63_force_checked
#print axioms j_64_force_checked
#print axioms j_65_covers_refuted
#print axioms j_66_covers_refuted
#print axioms j_67_covers_refuted
#print axioms j_68_derive_proved
#print axioms j_69_build_target_0
#print axioms j_70_build0_refuted
#print axioms j_71_covers_proved
#print axioms j_72_force_checked
#print axioms j_73_force_checked
#print axioms j_74_covers_proved
#print axioms j_75_force_checked
#print axioms j_76_force_checked
#print axioms j_77_force_checked
#print axioms j_78_force_checked
#print axioms j_79_force_checked
#print axioms j_80_force_checked
#print axioms j_81_force_checked
#print axioms j_82_force_checked
#print axioms j_83_force_checked
#print axioms j_84_covers_refuted
#print axioms j_85_covers_refuted
#print axioms j_86_derive_proved
#print axioms j_87_force_checked
end Cert_Attach
