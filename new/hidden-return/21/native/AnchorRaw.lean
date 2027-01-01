import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Anchor
open ObeliskFundamental

def alg_gP : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 8) => ([ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_gP_verified : ObeliskDictionary.SignedWord.eqWord alg_gP (⟨fun (i : Fin 8) => ([true, true, false, true, true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, true, true, true, false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_gA : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 8) => ([ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_gA_verified : ObeliskDictionary.SignedWord.eqWord alg_gA (⟨fun (i : Fin 8) => ([true, true, false, true, true, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, false, true, false, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_gB : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 8) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_gB_verified : ObeliskDictionary.SignedWord.eqWord alg_gB (⟨fun (i : Fin 8) => ([false, true, false, true, true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, true, true, false, true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_gR : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 8) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_gR_verified : ObeliskDictionary.SignedWord.eqWord alg_gR (⟨fun (i : Fin 8) => ([false, true, true, false, false, false, false, true] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, true, true, false, true, true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_gT : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 8) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_gT_verified : ObeliskDictionary.SignedWord.eqWord alg_gT (⟨fun (i : Fin 8) => ([false, true, false, false, false, true, true, true] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, true, true, false, false, false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_birth : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_gP alg_gA)
theorem alg_birth_verified : ObeliskDictionary.SignedWord.eqWord alg_birth (⟨fun (i : Fin 8) => ([false, false, false, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, false, true, false, true, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_helper : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_gR alg_gT)
theorem alg_helper_verified : ObeliskDictionary.SignedWord.eqWord alg_helper (⟨fun (i : Fin 8) => ([false, false, true, false, false, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, true, false, false, false, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_refw : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_gP alg_gB) alg_helper)
theorem alg_refw_verified : ObeliskDictionary.SignedWord.eqWord alg_refw (⟨fun (i : Fin 8) => ([true, false, true, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, false, false, false, true, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_checkref : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.inv alg_refw)
theorem alg_checkref_verified : ObeliskDictionary.SignedWord.eqWord alg_checkref (⟨fun (i : Fin 8) => ([true, false, true, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, false, false, false, true, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_u0 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_birth alg_gA)
theorem alg_u0_verified : ObeliskDictionary.SignedWord.eqWord alg_u0 (⟨fun (i : Fin 8) => ([true, true, false, true, true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, true, true, true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_v0 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_gB alg_helper)
theorem alg_v0_verified : ObeliskDictionary.SignedWord.eqWord alg_v0 (⟨fun (i : Fin 8) => ([false, true, true, true, true, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, true, true, false, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_w0 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_u0 alg_v0)
theorem alg_w0_verified : ObeliskDictionary.SignedWord.eqWord alg_w0 (⟨fun (i : Fin 8) => ([true, false, true, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, false, false, false, true, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_r0 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_checkref alg_w0))
theorem alg_r0_verified : alg_r0 = true := by decide

def alg_undo0 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w0 (ObeliskDictionary.SignedWord.inv alg_v0)) (ObeliskDictionary.SignedWord.inv alg_gA))
theorem alg_undo0_verified : ObeliskDictionary.SignedWord.eqWord alg_undo0 (⟨fun (i : Fin 8) => ([false, false, false, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, false, true, false, true, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_back0 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv alg_birth) alg_undo0))
theorem alg_back0_verified : alg_back0 = false := by decide

def alg_u1 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_birth alg_gB)
theorem alg_u1_verified : ObeliskDictionary.SignedWord.eqWord alg_u1 (⟨fun (i : Fin 8) => ([false, true, false, true, true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, false, true, true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_v1 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_gA alg_helper)
theorem alg_v1_verified : ObeliskDictionary.SignedWord.eqWord alg_v1 (⟨fun (i : Fin 8) => ([true, true, true, true, true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, false, true, false, true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_w1 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_u1 alg_v1)
theorem alg_w1_verified : ObeliskDictionary.SignedWord.eqWord alg_w1 (⟨fun (i : Fin 8) => ([true, false, true, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, false, false, false, true, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_r1 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_checkref alg_w1))
theorem alg_r1_verified : alg_r1 = false := by decide

def alg_undo1 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w1 (ObeliskDictionary.SignedWord.inv alg_v1)) (ObeliskDictionary.SignedWord.inv alg_gB))
theorem alg_undo1_verified : ObeliskDictionary.SignedWord.eqWord alg_undo1 (⟨fun (i : Fin 8) => ([false, false, false, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, false, true, false, true, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_back1 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv alg_birth) alg_undo1))
theorem alg_back1_verified : alg_back1 = false := by decide

def alg_u2 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_birth alg_gA)
theorem alg_u2_verified : ObeliskDictionary.SignedWord.eqWord alg_u2 (⟨fun (i : Fin 8) => ([true, true, false, true, true, false, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, true, true, true, false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_v2 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_gB alg_helper)
theorem alg_v2_verified : ObeliskDictionary.SignedWord.eqWord alg_v2 (⟨fun (i : Fin 8) => ([false, true, true, true, true, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([true, false, true, true, false, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_w2 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_u2 alg_v2)
theorem alg_w2_verified : ObeliskDictionary.SignedWord.eqWord alg_w2 (⟨fun (i : Fin 8) => ([true, false, true, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, false, false, false, true, false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_r2 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_checkref alg_w2))
theorem alg_r2_verified : alg_r2 = true := by decide

def alg_undo2 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w2 (ObeliskDictionary.SignedWord.inv alg_v2)) (ObeliskDictionary.SignedWord.inv alg_gA))
theorem alg_undo2_verified : ObeliskDictionary.SignedWord.eqWord alg_undo2 (⟨fun (i : Fin 8) => ([false, false, false, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, false, true, false, true, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_back2 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv alg_birth) alg_undo2))
theorem alg_back2_verified : alg_back2 = false := by decide

def alg_u3 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_birth alg_gB)
theorem alg_u3_verified : ObeliskDictionary.SignedWord.eqWord alg_u3 (⟨fun (i : Fin 8) => ([false, true, false, true, true, true, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, false, true, true, true, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_v3 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_gA alg_helper)
theorem alg_v3_verified : ObeliskDictionary.SignedWord.eqWord alg_v3 (⟨fun (i : Fin 8) => ([true, true, true, true, true, true, false, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, true, false, true, false, true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_w3 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul alg_u3 alg_v3)
theorem alg_w3_verified : ObeliskDictionary.SignedWord.eqWord alg_w3 (⟨fun (i : Fin 8) => ([true, false, true, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, false, false, false, true, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_r3 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_checkref alg_w3))
theorem alg_r3_verified : alg_r3 = false := by decide

def alg_undo3 : ObeliskDictionary.SignedWord 8 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_w3 (ObeliskDictionary.SignedWord.inv alg_v3)) (ObeliskDictionary.SignedWord.inv alg_gB))
theorem alg_undo3_verified : ObeliskDictionary.SignedWord.eqWord alg_undo3 (⟨fun (i : Fin 8) => ([false, false, false, false, false, false, true, false] : List Bool).getD i.1 false, fun (i : Fin 8) => ([false, false, true, false, true, false, true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 8) = true := by decide

def alg_back3 : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv alg_birth) alg_undo3))
theorem alg_back3_verified : alg_back3 = false := by decide

def fw_0_list : List Nat := [1, 1, 1, 1]
def fw_0 (i : Fin 4) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, false]
def fq_0 (i : Fin 4) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := [1, 1, 1, 1]
def fw_1 (i : Fin 4) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := [(if alg_back0 then 1 else 0), (if alg_back1 then 1 else 0), (if alg_back2 then 1 else 0), (if alg_back3 then 1 else 0)]
def fq_1 (i : Fin 4) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_2_list : List Nat := [(if alg_r0 then 1 else 0), (if alg_r1 then 1 else 0), (if alg_r2 then 1 else 0), (if alg_r3 then 1 else 0)]
def r_2 (i : Fin 4) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [1, 0, 0, 1]
def q_2 (i : Fin 4) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨2, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_2 q_2).mpr h)

#print axioms alg_gP_verified
#print axioms alg_gA_verified
#print axioms alg_gB_verified
#print axioms alg_gR_verified
#print axioms alg_gT_verified
#print axioms alg_birth_verified
#print axioms alg_helper_verified
#print axioms alg_refw_verified
#print axioms alg_checkref_verified
#print axioms alg_u0_verified
#print axioms alg_v0_verified
#print axioms alg_w0_verified
#print axioms alg_r0_verified
#print axioms alg_undo0_verified
#print axioms alg_back0_verified
#print axioms alg_u1_verified
#print axioms alg_v1_verified
#print axioms alg_w1_verified
#print axioms alg_r1_verified
#print axioms alg_undo1_verified
#print axioms alg_back1_verified
#print axioms alg_u2_verified
#print axioms alg_v2_verified
#print axioms alg_w2_verified
#print axioms alg_r2_verified
#print axioms alg_undo2_verified
#print axioms alg_back2_verified
#print axioms alg_u3_verified
#print axioms alg_v3_verified
#print axioms alg_w3_verified
#print axioms alg_r3_verified
#print axioms alg_undo3_verified
#print axioms alg_back3_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_covers_refuted
end Cert_Anchor
