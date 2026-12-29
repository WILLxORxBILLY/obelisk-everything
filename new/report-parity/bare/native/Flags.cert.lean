import ForceDictionary
set_option autoImplicit false
namespace Cert_Flags
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_I : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_I_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_I) = [false, false] := by decide

def alg_a : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_a_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a) = [true, true] := by decide

def alg_b : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_b_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b) = [true, true] := by decide

def alg_c : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_a (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_c_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_c) = [true, false] := by decide

def alg_f : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_b (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_f_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_f) = [false, true] := by decide

def alg_i : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_c (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_i_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_i) = [true, true] := by decide

def alg_j : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_f (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_j_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_j) = [true, true] := by decide

def alg_k : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_c alg_a)
theorem alg_k_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k) = [false, true] := by decide

def alg_l : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_f alg_b)
theorem alg_l_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_l) = [true, false] := by decide

def alg_qX : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_qX_verified : ObeliskDictionary.SignedWord.eqWord alg_qX (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qY : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_qY_verified : ObeliskDictionary.SignedWord.eqWord alg_qY (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qa : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qX alg_qY)
theorem alg_qa_verified : ObeliskDictionary.SignedWord.eqWord alg_qa (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qb : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qY alg_qX)
theorem alg_qb_verified : ObeliskDictionary.SignedWord.eqWord alg_qb (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qc : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qX alg_qa)
theorem alg_qc_verified : ObeliskDictionary.SignedWord.eqWord alg_qc (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qf : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qY alg_qb)
theorem alg_qf_verified : ObeliskDictionary.SignedWord.eqWord alg_qf (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qi : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qX alg_qc)
theorem alg_qi_verified : ObeliskDictionary.SignedWord.eqWord alg_qi (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qj : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qY alg_qf)
theorem alg_qj_verified : ObeliskDictionary.SignedWord.eqWord alg_qj (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qk : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qa alg_qc)
theorem alg_qk_verified : ObeliskDictionary.SignedWord.eqWord alg_qk (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_ql : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qb alg_qf)
theorem alg_ql_verified : ObeliskDictionary.SignedWord.eqWord alg_ql (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_sX : Bool := (ObeliskDictionary.SignedWord.signBit alg_qX)
theorem alg_sX_verified : alg_sX = false := by decide

def alg_sY : Bool := (ObeliskDictionary.SignedWord.signBit alg_qY)
theorem alg_sY_verified : alg_sY = false := by decide

def alg_sa : Bool := (ObeliskDictionary.SignedWord.signBit alg_qa)
theorem alg_sa_verified : alg_sa = true := by decide

def alg_si : Bool := (ObeliskDictionary.SignedWord.signBit alg_qi)
theorem alg_si_verified : alg_si = false := by decide

def alg_sj : Bool := (ObeliskDictionary.SignedWord.signBit alg_qj)
theorem alg_sj_verified : alg_sj = true := by decide

def alg_sk : Bool := (ObeliskDictionary.SignedWord.signBit alg_qk)
theorem alg_sk_verified : alg_sk = false := by decide

def alg_sl : Bool := (ObeliskDictionary.SignedWord.signBit alg_ql)
theorem alg_sl_verified : alg_sl = false := by decide

def alg_leafX : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_leafX_verified : alg_leafX = false := by decide

def alg_leafY : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_leafY_verified : alg_leafY = false := by decide

def alg_madeA : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_madeA_verified : alg_madeA = true := by decide

def alg_madeI : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_c)
theorem alg_madeI_verified : alg_madeI = true := by decide

def alg_madeJ : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_f)
theorem alg_madeJ_verified : alg_madeJ = true := by decide

def alg_madeK : Bool := (ObeliskDictionary.pairD modelD alg_a alg_c)
theorem alg_madeK_verified : alg_madeK = true := by decide

def alg_madeL : Bool := (ObeliskDictionary.pairD modelD alg_b alg_f)
theorem alg_madeL_verified : alg_madeL = true := by decide

def case_src : List (Fin 2 → Bool) := [alg_a, alg_a, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]

def case_dst : List (Fin 2 → Bool) := [alg_i, alg_j, alg_k, alg_l]

def case_srcWords : List (ObeliskDictionary.SignedWord 1) := [alg_qa, alg_qa, alg_qX, alg_qY]

def case_dstWords : List (ObeliskDictionary.SignedWord 1) := [alg_qi, alg_qj, alg_qk, alg_ql]

def case_srcFirst : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]

def case_dstFirst : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]

def read_zero : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_I case_src)

def read_S : List Nat := (ObeliskDictionary.otherNatLists [(if alg_sa then 1 else 0), (if alg_sa then 1 else 0), (if alg_sX then 1 else 0), (if alg_sY then 1 else 0)] [(if alg_si then 1 else 0), (if alg_sj then 1 else 0), (if alg_sk then 1 else 0), (if alg_sl then 1 else 0)])

def read_F : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_srcFirst) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_dstFirst))

def read_built : List Nat := (ObeliskDictionary.otherNatLists [(if alg_madeA then 1 else 0), (if alg_madeA then 1 else 0), (if alg_leafX then 1 else 0), (if alg_leafY then 1 else 0)] [(if alg_madeI then 1 else 0), (if alg_madeJ then 1 else 0), (if alg_madeK then 1 else 0), (if alg_madeL then 1 else 0)])

def read_U : List Nat := (ObeliskDictionary.changeNatLists read_built (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_src))

def read_V : List Nat := (ObeliskDictionary.changeNatLists read_built (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_src))

def read_d0000 : List Nat := (ObeliskDictionary.otherNatLists read_zero read_zero)

def read_d0001 : List Nat := (ObeliskDictionary.otherNatLists read_V read_zero)

def read_d0010 : List Nat := (ObeliskDictionary.otherNatLists read_U read_zero)

def read_d0011 : List Nat := (ObeliskDictionary.otherNatLists read_U read_V)

def read_d0100 : List Nat := (ObeliskDictionary.otherNatLists read_F read_zero)

def read_d0101 : List Nat := (ObeliskDictionary.otherNatLists read_F read_V)

def read_d0110 : List Nat := (ObeliskDictionary.otherNatLists read_F read_U)

def read_d0111 : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_F read_U) read_V)

def read_d1000 : List Nat := (ObeliskDictionary.otherNatLists read_S read_zero)

def read_d1001 : List Nat := (ObeliskDictionary.otherNatLists read_S read_V)

def read_d1010 : List Nat := (ObeliskDictionary.otherNatLists read_S read_U)

def read_d1011 : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_S read_U) read_V)

def read_d1100 : List Nat := (ObeliskDictionary.otherNatLists read_S read_F)

def read_d1101 : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_S read_F) read_V)

def read_d1110 : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_S read_F) read_U)

def read_d1111 : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_S read_F) read_U) read_V)

def fw_0_list : List Nat := read_zero
def fw_0 (i : Fin 4) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_src) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_dst))
def fq_0 (i : Fin 4) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := read_zero
def fw_1 (i : Fin 4) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_src) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_dst))
def fq_1 (i : Fin 4) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := read_zero
def fw_2 (i : Fin 4) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.changeNatLists read_S read_F)
def fq_2 (i : Fin 4) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := read_zero
def fw_3 (i : Fin 4) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.changeNatLists read_S read_U)
def fq_3 (i : Fin 4) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := read_zero
def fw_4 (i : Fin 4) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := (ObeliskDictionary.changeNatLists read_S read_V)
def fq_4 (i : Fin 4) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := read_zero
def fw_5 (i : Fin 4) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := (ObeliskDictionary.changeNatLists read_F read_U)
def fq_5 (i : Fin 4) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := read_zero
def fw_6 (i : Fin 4) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := (ObeliskDictionary.changeNatLists read_F read_V)
def fq_6 (i : Fin 4) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := read_zero
def fw_7 (i : Fin 4) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := (ObeliskDictionary.changeNatLists read_U read_V)
def fq_7 (i : Fin 4) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := read_zero
def fw_8 (i : Fin 4) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [false, false, false, false]
def fq_8 (i : Fin 4) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_9_list : List Nat := read_zero
def fw_9 (i : Fin 4) : Nat := fw_9_list.getD i.1 0
def fq_9_list : List Bool := [false, false, false, false]
def fq_9 (i : Fin 4) : Bool := fq_9_list.getD i.1 false
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_10_list : List Nat := read_zero
def fw_10 (i : Fin 4) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [false, false, false, false]
def fq_10 (i : Fin 4) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := read_zero
def fw_11 (i : Fin 4) : Nat := fw_11_list.getD i.1 0
def fq_11_list : List Bool := [false, false, false, false]
def fq_11 (i : Fin 4) : Bool := fq_11_list.getD i.1 false
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := read_zero
def fw_12 (i : Fin 4) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [false, false, false, false]
def fq_12 (i : Fin 4) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_13_list : List Nat := read_zero
def fw_13 (i : Fin 4) : Nat := fw_13_list.getD i.1 0
def fq_13_list : List Bool := [false, false, false, false]
def fq_13 (i : Fin 4) : Bool := fq_13_list.getD i.1 false
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_14_list : List Nat := read_zero
def fw_14 (i : Fin 4) : Nat := fw_14_list.getD i.1 0
def fq_14_list : List Bool := [false, false, false, false]
def fq_14 (i : Fin 4) : Bool := fq_14_list.getD i.1 false
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_15_list : List Nat := read_zero
def fw_15 (i : Fin 4) : Nat := fw_15_list.getD i.1 0
def fq_15_list : List Bool := [false, false, false, false]
def fq_15 (i : Fin 4) : Bool := fq_15_list.getD i.1 false
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_16_list : List Nat := read_zero
def fw_16 (i : Fin 4) : Nat := fw_16_list.getD i.1 0
def fq_16_list : List Bool := [false, false, false, false]
def fq_16 (i : Fin 4) : Bool := fq_16_list.getD i.1 false
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_17_list : List Nat := read_zero
def fw_17 (i : Fin 4) : Nat := fw_17_list.getD i.1 0
def fq_17_list : List Bool := [false, false, false, false]
def fq_17 (i : Fin 4) : Bool := fq_17_list.getD i.1 false
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 0 fq_17 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_18_list : List Nat := read_zero
def fw_18 (i : Fin 4) : Nat := fw_18_list.getD i.1 0
def fq_18_list : List Bool := [false, false, false, false]
def fq_18 (i : Fin 4) : Bool := fq_18_list.getD i.1 false
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 0 fq_18 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_19_list : List Nat := read_zero
def fw_19 (i : Fin 4) : Nat := fw_19_list.getD i.1 0
def fq_19_list : List Bool := [false, false, false, false]
def fq_19 (i : Fin 4) : Bool := fq_19_list.getD i.1 false
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 0 fq_19 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_20_list : List Nat := read_zero
def fw_20 (i : Fin 4) : Nat := fw_20_list.getD i.1 0
def fq_20_list : List Bool := [false, false, false, false]
def fq_20 (i : Fin 4) : Bool := fq_20_list.getD i.1 false
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 0 fq_20 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_21_list : List Nat := read_zero
def fw_21 (i : Fin 4) : Nat := fw_21_list.getD i.1 0
def fq_21_list : List Bool := [false, false, false, false]
def fq_21 (i : Fin 4) : Bool := fq_21_list.getD i.1 false
theorem j_21_force_checked : ObeliskDictionary.evalForce fw_21 0 fq_21 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_22_list : List Nat := read_zero
def fw_22 (i : Fin 4) : Nat := fw_22_list.getD i.1 0
def fq_22_list : List Bool := [false, false, false, false]
def fq_22 (i : Fin 4) : Bool := fq_22_list.getD i.1 false
theorem j_22_force_checked : ObeliskDictionary.evalForce fw_22 0 fq_22 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_23_list : List Nat := read_zero
def fw_23 (i : Fin 4) : Nat := fw_23_list.getD i.1 0
def fq_23_list : List Bool := [false, false, false, false]
def fq_23 (i : Fin 4) : Bool := fq_23_list.getD i.1 false
theorem j_23_force_checked : ObeliskDictionary.evalForce fw_23 0 fq_23 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms modelD_valid
#print axioms alg_I_verified
#print axioms alg_a_verified
#print axioms alg_b_verified
#print axioms alg_c_verified
#print axioms alg_f_verified
#print axioms alg_i_verified
#print axioms alg_j_verified
#print axioms alg_k_verified
#print axioms alg_l_verified
#print axioms alg_qX_verified
#print axioms alg_qY_verified
#print axioms alg_qa_verified
#print axioms alg_qb_verified
#print axioms alg_qc_verified
#print axioms alg_qf_verified
#print axioms alg_qi_verified
#print axioms alg_qj_verified
#print axioms alg_qk_verified
#print axioms alg_ql_verified
#print axioms alg_sX_verified
#print axioms alg_sY_verified
#print axioms alg_sa_verified
#print axioms alg_si_verified
#print axioms alg_sj_verified
#print axioms alg_sk_verified
#print axioms alg_sl_verified
#print axioms alg_leafX_verified
#print axioms alg_leafY_verified
#print axioms alg_madeA_verified
#print axioms alg_madeI_verified
#print axioms alg_madeJ_verified
#print axioms alg_madeK_verified
#print axioms alg_madeL_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_force_checked
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_force_checked
#print axioms j_13_force_checked
#print axioms j_14_force_checked
#print axioms j_15_force_checked
#print axioms j_16_force_checked
#print axioms j_17_force_checked
#print axioms j_18_force_checked
#print axioms j_19_force_checked
#print axioms j_20_force_checked
#print axioms j_21_force_checked
#print axioms j_22_force_checked
#print axioms j_23_force_checked
end Cert_Flags
