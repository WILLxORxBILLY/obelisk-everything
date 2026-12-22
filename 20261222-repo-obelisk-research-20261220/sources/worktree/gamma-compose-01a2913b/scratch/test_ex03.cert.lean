import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_StarAndSharedPorts
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, false, true], [false, false, true], [true, true, false]]
def modelD (i j : Fin 3) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_ab_diff_profile : Fin 3 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 3)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 3)))
theorem alg_ab_diff_profile_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ab_diff_profile) = [false, false, false] := by decide

def alg_w_left : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_w_left_verified : ObeliskDictionary.SignedWord.eqWord alg_w_left (⟨fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_w_mid : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_w_mid_verified : ObeliskDictionary.SignedWord.eqWord alg_w_mid (⟨fun (i : Fin 2) => ([false, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_w_right : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_w_right_verified : ObeliskDictionary.SignedWord.eqWord alg_w_right (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_w_enacted : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w_left alg_w_mid) alg_w_right)
theorem alg_w_enacted_verified : ObeliskDictionary.SignedWord.eqWord alg_w_enacted (⟨fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_enacted_sign : Bool := (ObeliskDictionary.SignedWord.signBit alg_w_enacted)
theorem alg_enacted_sign_verified : alg_enacted_sign = false := by decide

def excC_0 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (1 : Int)⟩, ⟨(1 : Int), (-1 : Int)⟩⟩
def excA_0 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (0 : Int)⟩, ⟨(1 : Int), (1 : Int)⟩⟩
def excB_0 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (1 : Int)⟩, ⟨(0 : Int), (1 : Int)⟩⟩
theorem j_0_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_0) (Obelisk.Games.comm (Obelisk.Games.el excA_0) (Obelisk.Games.el excB_0))) = 0 := by decide

def excC_1 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(0 : Int), (1 : Int)⟩, ⟨(1 : Int), (0 : Int)⟩⟩
def excA_1 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (0 : Int)⟩, ⟨(1 : Int), (1 : Int)⟩⟩
def excB_1 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (1 : Int)⟩, ⟨(0 : Int), (1 : Int)⟩⟩
theorem j_1_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_1) (Obelisk.Games.comm (Obelisk.Games.el excA_1) (Obelisk.Games.el excB_1))) = (64 : Int) ∧ (0 : Int) < (64 : Int) := by decide

def cp_2 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_2 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
def cr_2 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
theorem j_2_compose_checked : (ObeliskDictionary.mkLine 0 1).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_2 cr_2 * (Obelisk.ExteriorField.form ⟨cp_2, cq_2⟩ w * Obelisk.ExteriorField.form ⟨cq_2, cr_2⟩ w) = Obelisk.SharedPorts.cross ⟨cp_2, cq_2⟩ ⟨cq_2, cr_2⟩ w * Obelisk.ExteriorField.form ⟨cp_2, cr_2⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_2 cq_2 cr_2⟩

theorem j_3_compose_checked : (ObeliskDictionary.mkLine 0 0).isSome = false := by decide

def r_4_list : List Nat := [0, 0]
def r_4 (i : Fin 2) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [0, 1]
def q_4 (i : Fin 2) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

#print axioms modelD_valid
#print axioms alg_ab_diff_profile_verified
#print axioms alg_w_left_verified
#print axioms alg_w_mid_verified
#print axioms alg_w_right_verified
#print axioms alg_w_enacted_verified
#print axioms alg_enacted_sign_verified
#print axioms j_0_witness_checked
#print axioms j_1_witness_checked
#print axioms j_2_compose_checked
#print axioms j_3_compose_checked
#print axioms j_4_covers_refuted
end Cert_StarAndSharedPorts
