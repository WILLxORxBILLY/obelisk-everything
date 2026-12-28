import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_ThreeSlotQuaternion
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_c : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_c_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_c) = [true, true] := by decide

def alg_reg_id : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]
theorem alg_reg_id_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_reg_id)) = [false, true] := by decide

def alg_reg_p2 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_reg_id [0, 1, 1, 0, 1, 1])
theorem alg_reg_p2_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_reg_p2)) = [true, true] := by decide

def alg_sign_on_id : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.headProfile alg_reg_id))
theorem alg_sign_on_id_verified : alg_sign_on_id = false := by decide

def alg_sign_on_p2 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.headProfile alg_reg_p2))
theorem alg_sign_on_p2_verified : alg_sign_on_p2 = true := by decide

def alg_w_j : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_w_j_verified : ObeliskDictionary.SignedWord.eqWord alg_w_j (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_w_minus_j : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_w_minus_j_verified : ObeliskDictionary.SignedWord.eqWord alg_w_minus_j (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_w_j2 : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_w_j alg_w_j)
theorem alg_w_j2_verified : ObeliskDictionary.SignedWord.eqWord alg_w_j2 (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_w_dual : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.dual alg_w_j)
theorem alg_w_dual_verified : ObeliskDictionary.SignedWord.eqWord alg_w_dual (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_w_unit : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_w_j (ObeliskDictionary.SignedWord.inv alg_w_j))
theorem alg_w_unit_verified : ObeliskDictionary.SignedWord.eqWord alg_w_unit (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_j2_sign : Bool := (ObeliskDictionary.SignedWord.signBit alg_w_j2)
theorem alg_j2_sign_verified : alg_j2_sign = true := by decide

def read_reg_id : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))] 2)

def r_0_list : List Nat := [0, 0]
def r_0 (i : Fin 2) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 1]
def q_0 (i : Fin 2) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_0 q_0).mpr h)

def r_1_list : List Nat := [(if alg_sign_on_id then 1 else 0), (if alg_sign_on_p2 then 1 else 0)]
def r_1 (i : Fin 2) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 1]
def q_1 (i : Fin 2) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

#print axioms modelD_valid
#print axioms alg_c_verified
#print axioms alg_reg_id_verified
#print axioms alg_reg_p2_verified
#print axioms alg_sign_on_id_verified
#print axioms alg_sign_on_p2_verified
#print axioms alg_w_j_verified
#print axioms alg_w_minus_j_verified
#print axioms alg_w_j2_verified
#print axioms alg_w_dual_verified
#print axioms alg_w_unit_verified
#print axioms alg_j2_sign_verified
#print axioms j_0_covers_refuted
#print axioms j_1_covers_proved
end Cert_ThreeSlotQuaternion
