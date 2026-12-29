import ForceDictionary
set_option autoImplicit false
namespace Cert_Tags
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_a : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_a_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a) = [true, true] := by decide

def alg_b : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_b_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b) = [true, true] := by decide

def alg_c : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_a (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_c_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_c) = [true, false] := by decide

def alg_d : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_b (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_d_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d) = [true, false] := by decide

def alg_e : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_a (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_e_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_e) = [false, true] := by decide

def alg_f : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_b (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_f_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_f) = [false, true] := by decide

def alg_g : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_a)
theorem alg_g_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_g) = [false, true] := by decide

def alg_h : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_b)
theorem alg_h_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_h) = [true, false] := by decide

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

def alg_qd : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qX alg_qb)
theorem alg_qd_verified : ObeliskDictionary.SignedWord.eqWord alg_qd (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qe : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qY alg_qa)
theorem alg_qe_verified : ObeliskDictionary.SignedWord.eqWord alg_qe (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qf : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qY alg_qb)
theorem alg_qf_verified : ObeliskDictionary.SignedWord.eqWord alg_qf (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qg : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qa alg_qY)
theorem alg_qg_verified : ObeliskDictionary.SignedWord.eqWord alg_qg (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qh : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qb alg_qX)
theorem alg_qh_verified : ObeliskDictionary.SignedWord.eqWord alg_qh (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qi : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qX alg_qc)
theorem alg_qi_verified : ObeliskDictionary.SignedWord.eqWord alg_qi (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qj : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qY alg_qf)
theorem alg_qj_verified : ObeliskDictionary.SignedWord.eqWord alg_qj (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qk : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qa alg_qc)
theorem alg_qk_verified : ObeliskDictionary.SignedWord.eqWord alg_qk (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_ql : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qb alg_qf)
theorem alg_ql_verified : ObeliskDictionary.SignedWord.eqWord alg_ql (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_xInv : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.inv alg_qX)
theorem alg_xInv_verified : ObeliskDictionary.SignedWord.eqWord alg_xInv (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_yInv : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.inv alg_qY)
theorem alg_yInv_verified : ObeliskDictionary.SignedWord.eqWord alg_yInv (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_zInv : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.inv alg_qa)
theorem alg_zInv_verified : ObeliskDictionary.SignedWord.eqWord alg_zInv (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_sX : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qX alg_xInv))
theorem alg_sX_verified : alg_sX = false := by decide

def alg_sY : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qY alg_yInv))
theorem alg_sY_verified : alg_sY = false := by decide

def alg_sa : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qa alg_zInv))
theorem alg_sa_verified : alg_sa = false := by decide

def alg_sb : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qb alg_zInv))
theorem alg_sb_verified : alg_sb = true := by decide

def alg_sc : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qc alg_yInv))
theorem alg_sc_verified : alg_sc = true := by decide

def alg_sd : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qd alg_yInv))
theorem alg_sd_verified : alg_sd = false := by decide

def alg_se : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qe alg_xInv))
theorem alg_se_verified : alg_se = false := by decide

def alg_sf : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qf alg_xInv))
theorem alg_sf_verified : alg_sf = true := by decide

def alg_sg : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qg alg_xInv))
theorem alg_sg_verified : alg_sg = true := by decide

def alg_sh : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qh alg_yInv))
theorem alg_sh_verified : alg_sh = true := by decide

def alg_si : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qi alg_zInv))
theorem alg_si_verified : alg_si = true := by decide

def alg_sj : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qj alg_zInv))
theorem alg_sj_verified : alg_sj = false := by decide

def alg_sk : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qk alg_xInv))
theorem alg_sk_verified : alg_sk = false := by decide

def alg_sl : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_ql alg_yInv))
theorem alg_sl_verified : alg_sl = false := by decide

def alg_held : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_b alg_a)
theorem alg_held_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_held) = [true, true] := by decide

def alg_m : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_b)
theorem alg_m_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m) = [false, true] := by decide

def alg_right : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_f alg_d)
theorem alg_right_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_right) = [true, true] := by decide

def alg_left : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_m alg_h)
theorem alg_left_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_left) = [true, true] := by decide

def alg_qm : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qb alg_qY)
theorem alg_qm_verified : ObeliskDictionary.SignedWord.eqWord alg_qm (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qr : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qd alg_qf)
theorem alg_qr_verified : ObeliskDictionary.SignedWord.eqWord alg_qr (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qt : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qh alg_qm)
theorem alg_qt_verified : ObeliskDictionary.SignedWord.eqWord alg_qt (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_sr : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qr alg_zInv))
theorem alg_sr_verified : alg_sr = false := by decide

def alg_st : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qt alg_zInv))
theorem alg_st_verified : alg_st = false := by decide

def alg_quiet : Bool := (ObeliskDictionary.pairD modelD alg_b alg_a)
theorem alg_quiet_verified : alg_quiet = false := by decide

def alg_ab : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_ab_verified : alg_ab = true := by decide

def alg_df : Bool := (ObeliskDictionary.pairD modelD alg_d alg_f)
theorem alg_df_verified : alg_df = true := by decide

def alg_hm : Bool := (ObeliskDictionary.pairD modelD alg_h alg_m)
theorem alg_hm_verified : alg_hm = true := by decide

def case_rows : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_a, alg_b, alg_c, alg_d, alg_e, alg_f, alg_g, alg_h, alg_i, alg_j, alg_k, alg_l]

def case_starts : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]

def case_firstMaker : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_a, alg_b, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_a, alg_b]

def case_secondMaker : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_a, alg_b, alg_a, alg_b, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_c, alg_f, alg_c, alg_f]

def case_raw : List (ObeliskDictionary.SignedWord 1) := [alg_qX, alg_qY, alg_qa, alg_qb, alg_qc, alg_qd, alg_qe, alg_qf, alg_qg, alg_qh, alg_qi, alg_qj, alg_qk, alg_ql]

def case_targets : List (Fin 2 → Bool) := [alg_held, alg_right, alg_left]

def case_origin : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]

def read_bitX : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_rows)

def read_bitY : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_rows)

def read_first : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_starts)

def read_made : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_firstMaker) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_secondMaker)) (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_firstMaker) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_secondMaker)))

def read_routeX : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_targets)

def read_routeY : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_targets)

def read_routeFirst : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_origin)

def fw_0_list : List Nat := [1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_0 (i : Fin 14) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_made
def fq_0 (i : Fin 14) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := [1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_1 (i : Fin 14) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := read_made
def fq_1 (i : Fin 14) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def pr_2_list : List Nat := (ObeliskDictionary.packJointReadings [read_bitX, read_bitY, [(if alg_sX then 1 else 0), (if alg_sY then 1 else 0), (if alg_sa then 1 else 0), (if alg_sb then 1 else 0), (if alg_sc then 1 else 0), (if alg_sd then 1 else 0), (if alg_se then 1 else 0), (if alg_sf then 1 else 0), (if alg_sg then 1 else 0), (if alg_sh then 1 else 0), (if alg_si then 1 else 0), (if alg_sj then 1 else 0), (if alg_sk then 1 else 0), (if alg_sl then 1 else 0)], read_first, read_made] 14)
def pr_2 (i : Fin 14) : Nat := pr_2_list.getD i.1 0
def pid_2 (i : Fin 14) : Nat := i.1
theorem j_2_perp_checked : ObeliskUnified.Covers pr_2 pid_2 := (fibre_iff pr_2 pid_2).mp (checkFibre_sound rfl)

def r_3_list : List Nat := (ObeliskDictionary.packJointReadings [read_bitX, read_bitY, [(if alg_sX then 1 else 0), (if alg_sY then 1 else 0), (if alg_sa then 1 else 0), (if alg_sb then 1 else 0), (if alg_sc then 1 else 0), (if alg_sd then 1 else 0), (if alg_se then 1 else 0), (if alg_sf then 1 else 0), (if alg_sg then 1 else 0), (if alg_sh then 1 else 0), (if alg_si then 1 else 0), (if alg_sj then 1 else 0), (if alg_sk then 1 else 0), (if alg_sl then 1 else 0)], read_first] 14)
def r_3 (i : Fin 14) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := read_made
def q_3 (i : Fin 14) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_refuted : ¬ ObeliskUnified.Covers r_3 q_3 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 14)) (y := (⟨12, by decide⟩ : Fin 14)) rfl (by decide) ((fibre_iff r_3 q_3).mpr h)

def r_4_list : List Nat := (ObeliskDictionary.packJointReadings [read_bitX, read_bitY, [(if alg_sX then 1 else 0), (if alg_sY then 1 else 0), (if alg_sa then 1 else 0), (if alg_sb then 1 else 0), (if alg_sc then 1 else 0), (if alg_sd then 1 else 0), (if alg_se then 1 else 0), (if alg_sf then 1 else 0), (if alg_sg then 1 else 0), (if alg_sh then 1 else 0), (if alg_si then 1 else 0), (if alg_sj then 1 else 0), (if alg_sk then 1 else 0), (if alg_sl then 1 else 0)], read_made] 14)
def r_4 (i : Fin 14) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := read_first
def q_4 (i : Fin 14) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨2, by decide⟩ : Fin 14)) (y := (⟨11, by decide⟩ : Fin 14)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def r_5_list : List Nat := (ObeliskDictionary.packJointReadings [read_bitX, read_bitY, read_first, read_made] 14)
def r_5 (i : Fin 14) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := [(if alg_sX then 1 else 0), (if alg_sY then 1 else 0), (if alg_sa then 1 else 0), (if alg_sb then 1 else 0), (if alg_sc then 1 else 0), (if alg_sd then 1 else 0), (if alg_se then 1 else 0), (if alg_sf then 1 else 0), (if alg_sg then 1 else 0), (if alg_sh then 1 else 0), (if alg_si then 1 else 0), (if alg_sj then 1 else 0), (if alg_sk then 1 else 0), (if alg_sl then 1 else 0)]
def q_5 (i : Fin 14) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨2, by decide⟩ : Fin 14)) (y := (⟨10, by decide⟩ : Fin 14)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def fw_6_list : List Nat := [0]
def fw_6 (i : Fin 1) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := [(if alg_quiet then 1 else 0)]
def fq_6 (i : Fin 1) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := [0, 0, 0]
def fw_7 (i : Fin 3) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := read_routeX
def fq_7 (i : Fin 3) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_8_list : List Nat := [0, 0, 0]
def fw_8 (i : Fin 3) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := read_routeY
def fq_8 (i : Fin 3) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_9_list : List Nat := [0, 0, 0]
def fw_9 (i : Fin 3) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := [(if alg_sa then 1 else 0), (if alg_sr then 1 else 0), (if alg_st then 1 else 0)]
def fq_9 (i : Fin 3) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_10_list : List Nat := [0, 0, 0]
def fw_10 (i : Fin 3) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := [(if alg_ab then 1 else 0), (if alg_df then 1 else 0), (if alg_hm then 1 else 0)]
def fq_10 (i : Fin 3) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_11_list : List Nat := [0, 0, 1]
def fw_11 (i : Fin 3) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := read_routeFirst
def fq_11 (i : Fin 3) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := [0, 0, 1]
def fw_12 (i : Fin 3) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := read_routeFirst
def fq_12 (i : Fin 3) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 1 fq_12 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def r_13_list : List Nat := (ObeliskDictionary.packJointReadings [read_routeX, read_routeY, [(if alg_sa then 1 else 0), (if alg_sr then 1 else 0), (if alg_st then 1 else 0)], [(if alg_ab then 1 else 0), (if alg_df then 1 else 0), (if alg_hm then 1 else 0)]] 3)
def r_13 (i : Fin 3) : Nat := r_13_list.getD i.1 0
def q_13_list : List Nat := read_routeFirst
def q_13 (i : Fin 3) : Nat := q_13_list.getD i.1 0
theorem j_13_covers_refuted : ¬ ObeliskUnified.Covers r_13 q_13 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 3)) (y := (⟨2, by decide⟩ : Fin 3)) rfl (by decide) ((fibre_iff r_13 q_13).mpr h)

#print axioms modelD_valid
#print axioms alg_a_verified
#print axioms alg_b_verified
#print axioms alg_c_verified
#print axioms alg_d_verified
#print axioms alg_e_verified
#print axioms alg_f_verified
#print axioms alg_g_verified
#print axioms alg_h_verified
#print axioms alg_i_verified
#print axioms alg_j_verified
#print axioms alg_k_verified
#print axioms alg_l_verified
#print axioms alg_qX_verified
#print axioms alg_qY_verified
#print axioms alg_qa_verified
#print axioms alg_qb_verified
#print axioms alg_qc_verified
#print axioms alg_qd_verified
#print axioms alg_qe_verified
#print axioms alg_qf_verified
#print axioms alg_qg_verified
#print axioms alg_qh_verified
#print axioms alg_qi_verified
#print axioms alg_qj_verified
#print axioms alg_qk_verified
#print axioms alg_ql_verified
#print axioms alg_xInv_verified
#print axioms alg_yInv_verified
#print axioms alg_zInv_verified
#print axioms alg_sX_verified
#print axioms alg_sY_verified
#print axioms alg_sa_verified
#print axioms alg_sb_verified
#print axioms alg_sc_verified
#print axioms alg_sd_verified
#print axioms alg_se_verified
#print axioms alg_sf_verified
#print axioms alg_sg_verified
#print axioms alg_sh_verified
#print axioms alg_si_verified
#print axioms alg_sj_verified
#print axioms alg_sk_verified
#print axioms alg_sl_verified
#print axioms alg_held_verified
#print axioms alg_m_verified
#print axioms alg_right_verified
#print axioms alg_left_verified
#print axioms alg_qm_verified
#print axioms alg_qr_verified
#print axioms alg_qt_verified
#print axioms alg_sr_verified
#print axioms alg_st_verified
#print axioms alg_quiet_verified
#print axioms alg_ab_verified
#print axioms alg_df_verified
#print axioms alg_hm_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_perp_checked
#print axioms j_3_covers_refuted
#print axioms j_4_covers_refuted
#print axioms j_5_covers_refuted
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_force_checked
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_force_checked
#print axioms j_13_covers_refuted
end Cert_Tags
