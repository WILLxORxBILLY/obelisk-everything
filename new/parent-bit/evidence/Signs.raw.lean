import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Signs
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_sw : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_sw_verified : ObeliskDictionary.SignedWord.eqWord alg_sw (⟨fun (i : Fin 2) => ([false, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_sr : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_sr_verified : ObeliskDictionary.SignedWord.eqWord alg_sr (⟨fun (i : Fin 2) => ([false, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_pw : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_pw_verified : ObeliskDictionary.SignedWord.eqWord alg_pw (⟨fun (i : Fin 2) => ([false, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_pr : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_pr_verified : ObeliskDictionary.SignedWord.eqWord alg_pr (⟨fun (i : Fin 2) => ([false, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_sf : Bool := (ObeliskDictionary.SignedWord.signBit alg_sw)
theorem alg_sf_verified : alg_sf = false := by decide

def alg_sb : Bool := (ObeliskDictionary.SignedWord.signBit alg_sr)
theorem alg_sb_verified : alg_sb = false := by decide

def alg_pf : Bool := (ObeliskDictionary.SignedWord.signBit alg_pw)
theorem alg_pf_verified : alg_pf = false := by decide

def alg_pb : Bool := (ObeliskDictionary.SignedWord.signBit alg_pr)
theorem alg_pb_verified : alg_pb = true := by decide

def read_bitPairs : List Nat := (ObeliskDictionary.otherNatLists [(if alg_sf then 1 else 0), (if alg_pf then 1 else 0)] [(if alg_sb then 1 else 0), (if alg_pb then 1 else 0)])

def r_0_list : List Nat := [(if alg_sf then 1 else 0), (if alg_pf then 1 else 0)]
def r_0 (i : Fin 2) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := read_bitPairs
def q_0 (i : Fin 2) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_0 q_0).mpr h)

def r_1_list : List Nat := (ObeliskDictionary.packJointReadings [[(if alg_sf then 1 else 0), (if alg_pf then 1 else 0)], [(if alg_sb then 1 else 0), (if alg_pb then 1 else 0)]] 2)
def r_1 (i : Fin 2) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := read_bitPairs
def q_1 (i : Fin 2) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

#print axioms modelD_valid
#print axioms alg_sw_verified
#print axioms alg_sr_verified
#print axioms alg_pw_verified
#print axioms alg_pr_verified
#print axioms alg_sf_verified
#print axioms alg_sb_verified
#print axioms alg_pf_verified
#print axioms alg_pb_verified
#print axioms j_0_covers_refuted
#print axioms j_1_covers_proved
end Cert_Signs
