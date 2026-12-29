import ForceDictionary
set_option autoImplicit false
namespace Cert_Crossed
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_I : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_I_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_I) = [false, false] := by decide

def alg_J : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_J_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_J) = [true, true] := by decide

def alg_K : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_J (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_K_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_K) = [true, false] := by decide

def alg_a1 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_a1_verified : alg_a1 = true := by decide

def alg_a2 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))))
theorem alg_a2_verified : alg_a2 = true := by decide

def alg_b1 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_b1_verified : alg_b1 = false := by decide

def alg_b2 : Bool := (ObeliskDictionary.pairD modelD alg_J (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))))
theorem alg_b2_verified : alg_b2 = true := by decide

def alg_actorL : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_J)
theorem alg_actorL_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_actorL) = [true, false] := by decide

def alg_actorR : Fin 2 → Bool := (ObeliskDictionary.otherProfile alg_J alg_K)
theorem alg_actorR_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_actorR) = [false, true] := by decide

def alg_slots : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))]
theorem alg_slots_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_slots)) = [true, false] := by decide

def alg_crossing : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_slots [0])
theorem alg_crossing_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_crossing)) = [true, true] := by decide

def alg_crossing2 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_crossing [0])
theorem alg_crossing2_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_crossing2)) = [false, true] := by decide

def alg_head0 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.headProfile alg_slots))
theorem alg_head0_verified : alg_head0 = true := by decide

def alg_head1 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.headProfile alg_crossing))
theorem alg_head1_verified : alg_head1 = true := by decide

def alg_head2 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.headProfile alg_crossing2))
theorem alg_head2_verified : alg_head2 = false := by decide

def alg_wx : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_wx_verified : ObeliskDictionary.SignedWord.eqWord alg_wx (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_wz : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_wz_verified : ObeliskDictionary.SignedWord.eqWord alg_wz (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_wj : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_wj_verified : ObeliskDictionary.SignedWord.eqWord alg_wj (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_xz : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_wx alg_wz)
theorem alg_xz_verified : ObeliskDictionary.SignedWord.eqWord alg_xz (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_zj : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_wz alg_wj)
theorem alg_zj_verified : ObeliskDictionary.SignedWord.eqWord alg_zj (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_xj : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_wx alg_wj)
theorem alg_xj_verified : ObeliskDictionary.SignedWord.eqWord alg_xj (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_jz : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_wj alg_wz)
theorem alg_jz_verified : ObeliskDictionary.SignedWord.eqWord alg_jz (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_xjx : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_xj alg_wx)
theorem alg_xjx_verified : ObeliskDictionary.SignedWord.eqWord alg_xjx (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_jzx : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_jz alg_wx)
theorem alg_jzx_verified : ObeliskDictionary.SignedWord.eqWord alg_jzx (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_xjj : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_xj alg_wj)
theorem alg_xjj_verified : ObeliskDictionary.SignedWord.eqWord alg_xjj (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_jzj : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_jz alg_wj)
theorem alg_jzj_verified : ObeliskDictionary.SignedWord.eqWord alg_jzj (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_sxz : Bool := (ObeliskDictionary.SignedWord.signBit alg_xz)
theorem alg_sxz_verified : alg_sxz = false := by decide

def alg_szj : Bool := (ObeliskDictionary.SignedWord.signBit alg_zj)
theorem alg_szj_verified : alg_szj = true := by decide

def alg_sxj : Bool := (ObeliskDictionary.SignedWord.signBit alg_xj)
theorem alg_sxj_verified : alg_sxj = false := by decide

def alg_sjz : Bool := (ObeliskDictionary.SignedWord.signBit alg_jz)
theorem alg_sjz_verified : alg_sjz = false := by decide

def alg_sxjx : Bool := (ObeliskDictionary.SignedWord.signBit alg_xjx)
theorem alg_sxjx_verified : alg_sxjx = true := by decide

def alg_sjzx : Bool := (ObeliskDictionary.SignedWord.signBit alg_jzx)
theorem alg_sjzx_verified : alg_sjzx = false := by decide

def alg_sxjj : Bool := (ObeliskDictionary.SignedWord.signBit alg_xjj)
theorem alg_sxjj_verified : alg_sxjj = true := by decide

def alg_sjzj : Bool := (ObeliskDictionary.SignedWord.signBit alg_jzj)
theorem alg_sjzj_verified : alg_sjzj = false := by decide

def alg_wi : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_wi_verified : ObeliskDictionary.SignedWord.eqWord alg_wi (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_mi : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_wj alg_wj)
theorem alg_mi_verified : ObeliskDictionary.SignedWord.eqWord alg_mi (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_mx : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_mi alg_wx)
theorem alg_mx_verified : ObeliskDictionary.SignedWord.eqWord alg_mx (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_mz : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_mi alg_wz)
theorem alg_mz_verified : ObeliskDictionary.SignedWord.eqWord alg_mz (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_mj : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_mi alg_wj)
theorem alg_mj_verified : ObeliskDictionary.SignedWord.eqWord alg_mj (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_si : Bool := (ObeliskDictionary.SignedWord.signBit alg_wi)
theorem alg_si_verified : alg_si = false := by decide

def alg_sx : Bool := (ObeliskDictionary.SignedWord.signBit alg_wx)
theorem alg_sx_verified : alg_sx = false := by decide

def alg_sz : Bool := (ObeliskDictionary.SignedWord.signBit alg_wz)
theorem alg_sz_verified : alg_sz = false := by decide

def alg_sj : Bool := (ObeliskDictionary.SignedWord.signBit alg_wj)
theorem alg_sj_verified : alg_sj = false := by decide

def alg_ni : Bool := (ObeliskDictionary.SignedWord.signBit alg_mi)
theorem alg_ni_verified : alg_ni = true := by decide

def alg_nx : Bool := (ObeliskDictionary.SignedWord.signBit alg_mx)
theorem alg_nx_verified : alg_nx = true := by decide

def alg_nz : Bool := (ObeliskDictionary.SignedWord.signBit alg_mz)
theorem alg_nz_verified : alg_nz = true := by decide

def alg_nj : Bool := (ObeliskDictionary.SignedWord.signBit alg_mj)
theorem alg_nj_verified : alg_nj = true := by decide

def case_starts : List (Fin 2 → Bool) := [alg_I, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_J]

def case_afterX : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_I), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_J)]

def case_afterZ : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_I), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_J)]

def case_left : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_I)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_J))]

def case_right : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_J (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_I)), (ObeliskDictionary.turnProfile modelD alg_J (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD alg_J (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD alg_J (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_J))]

def case_finalAtZ : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD alg_J (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))))]

def case_extended : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_J (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))))]

def case_earlyL : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_J (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_I)), (ObeliskDictionary.turnProfile modelD alg_J (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD alg_J (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD alg_J (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_J))]

def case_earlyR : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_K (ObeliskDictionary.turnProfile modelD alg_J alg_I)), (ObeliskDictionary.turnProfile modelD alg_K (ObeliskDictionary.turnProfile modelD alg_J (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD alg_K (ObeliskDictionary.turnProfile modelD alg_J (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD alg_K (ObeliskDictionary.turnProfile modelD alg_J alg_J))]

def case_lateL : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_J (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_I))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_J (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_J (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_J (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_J)))]

def case_lateR : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_K (ObeliskDictionary.turnProfile modelD alg_J alg_I))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_K (ObeliskDictionary.turnProfile modelD alg_J (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_K (ObeliskDictionary.turnProfile modelD alg_J (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_K (ObeliskDictionary.turnProfile modelD alg_J alg_J)))]

def case_before : List (Fin 2 → Bool) := [alg_actorL, alg_actorR]

def case_later : List (Fin 2 → Bool) := [(ObeliskDictionary.otherProfile alg_actorL (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.otherProfile alg_actorR (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))]

def case_bank : List (ObeliskDictionary.SignedWord 1) := [alg_wi, alg_wx, alg_wz, alg_wj, alg_mi, alg_mx, alg_mz, alg_mj]

def read_hitX : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_starts)

def read_hitZ : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_starts)

def read_zero : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_I case_starts)

def read_leftX : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_left)

def read_leftZ : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_left)

def read_rightX : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_right)

def read_rightZ : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_right)

def read_nextZ : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_afterX)

def read_nextJ : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_J case_afterZ)

def read_parityL : List Nat := (ObeliskDictionary.otherNatLists read_hitX read_nextZ)

def read_parityR : List Nat := (ObeliskDictionary.otherNatLists read_hitZ read_nextJ)

def read_parityGap : List Nat := (ObeliskDictionary.otherNatLists read_parityL read_parityR)

def read_firstL : List Nat := (ObeliskDictionary.otherNatLists read_parityL (ObeliskDictionary.changeNatLists read_hitX read_nextZ))

def read_firstR : List Nat := (ObeliskDictionary.otherNatLists read_parityR (ObeliskDictionary.changeNatLists read_hitZ read_nextJ))

def read_endA : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_finalAtZ)

def read_endB : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_finalAtZ)

def read_mark : List Nat := (ObeliskDictionary.otherNatLists [(if alg_a1 then 1 else 0), (if alg_b1 then 1 else 0)] [(if alg_a2 then 1 else 0), (if alg_b2 then 1 else 0)])

def read_shown : List Nat := (ObeliskDictionary.changeNatLists read_mark read_endA)

def read_extra : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_finalAtZ)

def read_extA : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_extended)

def read_extB : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_extended)

def read_markPlus : List Nat := (ObeliskDictionary.otherNatLists read_mark read_extra)

def read_shownPlus : List Nat := (ObeliskDictionary.changeNatLists read_markPlus read_extA)

def read_viewNow : List Nat := (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_before) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_before))

def read_viewLater : List Nat := (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_later) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_later))

def read_slots : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))] 2)

def pr_0_list : List Nat := (ObeliskDictionary.packJointReadings [read_hitX, read_hitZ] 4)
def pr_0 (i : Fin 4) : Nat := pr_0_list.getD i.1 0
def pid_0 (i : Fin 4) : Nat := i.1
theorem j_0_perp_checked : ObeliskUnified.Covers pr_0 pid_0 := (fibre_iff pr_0 pid_0).mp (checkFibre_sound rfl)

def fw_1_list : List Nat := read_zero
def fw_1 (i : Fin 4) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_leftX read_rightX)
def fq_1 (i : Fin 4) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := read_zero
def fw_2 (i : Fin 4) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_leftZ read_rightZ)
def fq_2 (i : Fin 4) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := read_zero
def fw_3 (i : Fin 4) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_parityGap read_hitX)
def fq_3 (i : Fin 4) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := read_hitX
def fw_4 (i : Fin 4) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := read_parityGap
def fq_4 (i : Fin 4) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def fw_5_list : List Nat := read_hitX
def fw_5 (i : Fin 4) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := read_parityGap
def fq_5 (i : Fin 4) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := read_zero
def fw_6 (i : Fin 4) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_firstL read_firstR)
def fq_6 (i : Fin 4) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := [0, 0]
def fw_7 (i : Fin 2) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := read_endA
def fq_7 (i : Fin 2) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := [0, 0]
def fw_8 (i : Fin 2) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := read_endB
def fq_8 (i : Fin 2) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_9_list : List Nat := [0, 0]
def fw_9 (i : Fin 2) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := [(if alg_a2 then 1 else 0), (if alg_b2 then 1 else 0)]
def fq_9 (i : Fin 2) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_10_list : List Nat := [0, 1]
def fw_10 (i : Fin 2) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := read_mark
def fq_10 (i : Fin 2) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := [0, 1]
def fw_11 (i : Fin 2) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := read_mark
def fq_11 (i : Fin 2) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 1 fq_11 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def r_12_list : List Nat := (ObeliskDictionary.packJointReadings [read_endA, read_endB] 2)
def r_12 (i : Fin 2) : Nat := r_12_list.getD i.1 0
def q_12_list : List Nat := read_mark
def q_12 (i : Fin 2) : Nat := q_12_list.getD i.1 0
theorem j_12_covers_refuted : ¬ ObeliskUnified.Covers r_12 q_12 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_12 q_12).mpr h)

def fw_13_list : List Nat := [0, 0]
def fw_13 (i : Fin 2) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := read_shown
def fq_13 (i : Fin 2) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_14_list : List Nat := [0, 0]
def fw_14 (i : Fin 2) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := read_extra
def fq_14 (i : Fin 2) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_15_list : List Nat := [0, 0]
def fw_15 (i : Fin 2) : Nat := fw_15_list.getD i.1 0
def fq_15_nat_list : List Nat := read_extA
def fq_15 (i : Fin 2) : Bool := (fq_15_nat_list.getD i.1 0) != 0
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_16_list : List Nat := [0, 0]
def fw_16 (i : Fin 2) : Nat := fw_16_list.getD i.1 0
def fq_16_nat_list : List Nat := read_extB
def fq_16 (i : Fin 2) : Bool := (fq_16_nat_list.getD i.1 0) != 0
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_17_list : List Nat := [0, 1]
def fw_17 (i : Fin 2) : Nat := fw_17_list.getD i.1 0
def fq_17_nat_list : List Nat := read_shownPlus
def fq_17 (i : Fin 2) : Bool := (fq_17_nat_list.getD i.1 0) != 0
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 0 fq_17 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_18_list : List Nat := [0, 1]
def fw_18 (i : Fin 2) : Nat := fw_18_list.getD i.1 0
def fq_18_nat_list : List Nat := read_shownPlus
def fq_18 (i : Fin 2) : Bool := (fq_18_nat_list.getD i.1 0) != 0
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 1 fq_18 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def r_19_list : List Nat := (ObeliskDictionary.packJointReadings [read_endA, read_endB, read_shown] 2)
def r_19 (i : Fin 2) : Nat := r_19_list.getD i.1 0
def q_19_list : List Nat := read_shownPlus
def q_19 (i : Fin 2) : Nat := q_19_list.getD i.1 0
theorem j_19_covers_refuted : ¬ ObeliskUnified.Covers r_19 q_19 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_19 q_19).mpr h)

def fw_20_list : List Nat := read_zero
def fw_20 (i : Fin 4) : Nat := fw_20_list.getD i.1 0
def fq_20_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_earlyL) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_earlyR))
def fq_20 (i : Fin 4) : Bool := (fq_20_nat_list.getD i.1 0) != 0
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 0 fq_20 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_21_list : List Nat := read_zero
def fw_21 (i : Fin 4) : Nat := fw_21_list.getD i.1 0
def fq_21_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_earlyL) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_earlyR))
def fq_21 (i : Fin 4) : Bool := (fq_21_nat_list.getD i.1 0) != 0
theorem j_21_force_checked : ObeliskDictionary.evalForce fw_21 0 fq_21 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_22_list : List Nat := read_zero
def fw_22 (i : Fin 4) : Nat := fw_22_list.getD i.1 0
def fq_22_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_lateL) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_lateR))
def fq_22 (i : Fin 4) : Bool := (fq_22_nat_list.getD i.1 0) != 0
theorem j_22_force_checked : ObeliskDictionary.evalForce fw_22 0 fq_22 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_23_list : List Nat := read_zero
def fw_23 (i : Fin 4) : Nat := fw_23_list.getD i.1 0
def fq_23_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_lateL) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_lateR))
def fq_23 (i : Fin 4) : Bool := (fq_23_nat_list.getD i.1 0) != 0
theorem j_23_force_checked : ObeliskDictionary.evalForce fw_23 0 fq_23 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_24_list : List Nat := [0, 0]
def fw_24 (i : Fin 2) : Nat := fw_24_list.getD i.1 0
def fq_24_nat_list : List Nat := read_viewNow
def fq_24 (i : Fin 2) : Bool := (fq_24_nat_list.getD i.1 0) != 0
theorem j_24_force_checked : ObeliskDictionary.evalForce fw_24 0 fq_24 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_25_list : List Nat := [0, 1]
def fw_25 (i : Fin 2) : Nat := fw_25_list.getD i.1 0
def fq_25_nat_list : List Nat := read_viewLater
def fq_25 (i : Fin 2) : Bool := (fq_25_nat_list.getD i.1 0) != 0
theorem j_25_force_checked : ObeliskDictionary.evalForce fw_25 0 fq_25 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_26_list : List Nat := [0, 1]
def fw_26 (i : Fin 2) : Nat := fw_26_list.getD i.1 0
def fq_26_nat_list : List Nat := read_viewLater
def fq_26 (i : Fin 2) : Bool := (fq_26_nat_list.getD i.1 0) != 0
theorem j_26_force_checked : ObeliskDictionary.evalForce fw_26 1 fq_26 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def r_27_list : List Nat := read_viewNow
def r_27 (i : Fin 2) : Nat := r_27_list.getD i.1 0
def q_27_list : List Nat := read_viewLater
def q_27 (i : Fin 2) : Nat := q_27_list.getD i.1 0
theorem j_27_covers_refuted : ¬ ObeliskUnified.Covers r_27 q_27 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_27 q_27).mpr h)

def fw_28_list : List Nat := [0, 0]
def fw_28 (i : Fin 2) : Nat := fw_28_list.getD i.1 0
def fq_28_nat_list : List Nat := [(if alg_head0 then 1 else 0), (if alg_head1 then 1 else 0)]
def fq_28 (i : Fin 2) : Bool := (fq_28_nat_list.getD i.1 0) != 0
theorem j_28_force_checked : ObeliskDictionary.evalForce fw_28 0 fq_28 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def r_29_list : List Nat := [(if alg_head0 then 1 else 0), (if alg_head1 then 1 else 0)]
def r_29 (i : Fin 2) : Nat := r_29_list.getD i.1 0
def q_29_list : List Nat := [(if alg_head1 then 1 else 0), (if alg_head2 then 1 else 0)]
def q_29 (i : Fin 2) : Nat := q_29_list.getD i.1 0
theorem j_29_covers_refuted : ¬ ObeliskUnified.Covers r_29 q_29 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_29 q_29).mpr h)

def fw_30_list : List Nat := [0, 1]
def fw_30 (i : Fin 2) : Nat := fw_30_list.getD i.1 0
def fq_30_nat_list : List Nat := [(if alg_sxz then 1 else 0), (if alg_szj then 1 else 0)]
def fq_30 (i : Fin 2) : Bool := (fq_30_nat_list.getD i.1 0) != 0
theorem j_30_force_checked : ObeliskDictionary.evalForce fw_30 0 fq_30 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_31_list : List Nat := [0, 1]
def fw_31 (i : Fin 2) : Nat := fw_31_list.getD i.1 0
def fq_31_nat_list : List Nat := [(if alg_sxz then 1 else 0), (if alg_szj then 1 else 0)]
def fq_31 (i : Fin 2) : Bool := (fq_31_nat_list.getD i.1 0) != 0
theorem j_31_force_checked : ObeliskDictionary.evalForce fw_31 1 fq_31 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_32_list : List Nat := [0, 0]
def fw_32 (i : Fin 2) : Nat := fw_32_list.getD i.1 0
def fq_32_nat_list : List Nat := [(if alg_sxj then 1 else 0), (if alg_sjz then 1 else 0)]
def fq_32 (i : Fin 2) : Bool := (fq_32_nat_list.getD i.1 0) != 0
theorem j_32_force_checked : ObeliskDictionary.evalForce fw_32 0 fq_32 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_33_list : List Nat := [(if alg_sxj then 1 else 0), (if alg_sjz then 1 else 0)]
def r_33 (i : Fin 2) : Nat := r_33_list.getD i.1 0
def q_33_list : List Nat := [(if alg_sxjx then 1 else 0), (if alg_sjzx then 1 else 0)]
def q_33 (i : Fin 2) : Nat := q_33_list.getD i.1 0
theorem j_33_covers_refuted : ¬ ObeliskUnified.Covers r_33 q_33 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_33 q_33).mpr h)

def r_34_list : List Nat := [(if alg_sxj then 1 else 0), (if alg_sjz then 1 else 0)]
def r_34 (i : Fin 2) : Nat := r_34_list.getD i.1 0
def q_34_list : List Nat := [(if alg_sxjj then 1 else 0), (if alg_sjzj then 1 else 0)]
def q_34 (i : Fin 2) : Nat := q_34_list.getD i.1 0
theorem j_34_covers_refuted : ¬ ObeliskUnified.Covers r_34 q_34 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_34 q_34).mpr h)

def ccls_35_list : List Nat := (ObeliskDictionary.compileNerodeClasses 8 [(if alg_si then 1 else 0), (if alg_sx then 1 else 0), (if alg_sz then 1 else 0), (if alg_sj then 1 else 0), (if alg_ni then 1 else 0), (if alg_nx then 1 else 0), (if alg_nz then 1 else 0), (if alg_nj then 1 else 0)] [(fun (s : Nat) => (ObeliskDictionary.findWordIdx case_bank (ObeliskDictionary.SignedWord.mul (case_bank.getD s (ObeliskDictionary.SignedWord.one 1)) alg_wx))), (fun (s : Nat) => (ObeliskDictionary.findWordIdx case_bank (ObeliskDictionary.SignedWord.mul (case_bank.getD s (ObeliskDictionary.SignedWord.one 1)) alg_wz))), (fun (s : Nat) => (ObeliskDictionary.findWordIdx case_bank (ObeliskDictionary.SignedWord.mul (case_bank.getD s (ObeliskDictionary.SignedWord.one 1)) alg_wj)))])
def ccls_35 (i : Fin 8) : Nat := ccls_35_list.getD i.1 0
def cview_35_list : List Nat := [(if alg_si then 1 else 0), (if alg_sx then 1 else 0), (if alg_sz then 1 else 0), (if alg_sj then 1 else 0), (if alg_ni then 1 else 0), (if alg_nx then 1 else 0), (if alg_nz then 1 else 0), (if alg_nj then 1 else 0)]
def cview_35 (i : Fin 8) : Nat := cview_35_list.getD i.1 0
def en_fns_cm_35 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_35 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findWordIdx case_bank (ObeliskDictionary.SignedWord.mul (case_bank.getD s (ObeliskDictionary.SignedWord.one 1)) alg_wx))), (fun (s : Nat) => (ObeliskDictionary.findWordIdx case_bank (ObeliskDictionary.SignedWord.mul (case_bank.getD s (ObeliskDictionary.SignedWord.one 1)) alg_wz))), (fun (s : Nat) => (ObeliskDictionary.findWordIdx case_bank (ObeliskDictionary.SignedWord.mul (case_bank.getD s (ObeliskDictionary.SignedWord.one 1)) alg_wj)))]
def mach_cm_35 : Machine (Fin 8) (Fin 3) where
  enabled s a := (en_fns_cm_35.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_35.getD a.1 (fun x => x)) s.1) % 8, Nat.mod_lt _ (by decide)⟩
def rec_cm_35_list : List Nat := (ObeliskDictionary.compileNerodeClasses 8 [(if alg_si then 1 else 0), (if alg_sx then 1 else 0), (if alg_sz then 1 else 0), (if alg_sj then 1 else 0), (if alg_ni then 1 else 0), (if alg_nx then 1 else 0), (if alg_nz then 1 else 0), (if alg_nj then 1 else 0)] [(fun (s : Nat) => (ObeliskDictionary.findWordIdx case_bank (ObeliskDictionary.SignedWord.mul (case_bank.getD s (ObeliskDictionary.SignedWord.one 1)) alg_wx))), (fun (s : Nat) => (ObeliskDictionary.findWordIdx case_bank (ObeliskDictionary.SignedWord.mul (case_bank.getD s (ObeliskDictionary.SignedWord.one 1)) alg_wz))), (fun (s : Nat) => (ObeliskDictionary.findWordIdx case_bank (ObeliskDictionary.SignedWord.mul (case_bank.getD s (ObeliskDictionary.SignedWord.one 1)) alg_wj)))])
def rec_cm_35 (i : Fin 8) : Nat := rec_cm_35_list.getD i.1 0
def lab_cm_35_list : List Nat := [0, 1, 2]
def lab_cm_35 (i : Fin 3) : Nat := lab_cm_35_list.getD i.1 0
theorem j_35_compile_checked : ObeliskDictionary.countDistinctNat ccls_35_list = 4 ∧ ObeliskUnified.Covers ccls_35 cview_35 ∧ Reusable mach_cm_35 rec_cm_35 lab_cm_35 :=
  ⟨by decide, ⟨(fibre_iff ccls_35 cview_35).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def en_fns_36 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_36 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findWordIdx case_bank (ObeliskDictionary.SignedWord.mul (case_bank.getD s (ObeliskDictionary.SignedWord.one 1)) alg_wx))), (fun (s : Nat) => (ObeliskDictionary.findWordIdx case_bank (ObeliskDictionary.SignedWord.mul (case_bank.getD s (ObeliskDictionary.SignedWord.one 1)) alg_wz))), (fun (s : Nat) => (ObeliskDictionary.findWordIdx case_bank (ObeliskDictionary.SignedWord.mul (case_bank.getD s (ObeliskDictionary.SignedWord.one 1)) alg_wj)))]
def mach_36 : Machine (Fin 8) (Fin 3) where
  enabled s a := (en_fns_36.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_36.getD a.1 (fun x => x)) s.1) % 8, Nat.mod_lt _ (by decide)⟩
def rec_36_list : List Nat := [(if alg_si then 1 else 0), (if alg_sx then 1 else 0), (if alg_sz then 1 else 0), (if alg_sj then 1 else 0), (if alg_ni then 1 else 0), (if alg_nx then 1 else 0), (if alg_nz then 1 else 0), (if alg_nj then 1 else 0)]
def rec_36 (i : Fin 8) : Nat := rec_36_list.getD i.1 0
def lab_36_list : List Nat := [0, 1, 2]
def lab_36 (i : Fin 3) : Nat := lab_36_list.getD i.1 0
theorem j_36_reuse_refuted : ¬ Reusable mach_36 rec_36 lab_36 :=
  reusable_not_of_witness ⟨0, by decide⟩ ⟨2, by decide⟩ ⟨0, by decide⟩ ⟨0, by decide⟩ rfl rfl rfl

#print axioms modelD_valid
#print axioms alg_I_verified
#print axioms alg_J_verified
#print axioms alg_K_verified
#print axioms alg_a1_verified
#print axioms alg_a2_verified
#print axioms alg_b1_verified
#print axioms alg_b2_verified
#print axioms alg_actorL_verified
#print axioms alg_actorR_verified
#print axioms alg_slots_verified
#print axioms alg_crossing_verified
#print axioms alg_crossing2_verified
#print axioms alg_head0_verified
#print axioms alg_head1_verified
#print axioms alg_head2_verified
#print axioms alg_wx_verified
#print axioms alg_wz_verified
#print axioms alg_wj_verified
#print axioms alg_xz_verified
#print axioms alg_zj_verified
#print axioms alg_xj_verified
#print axioms alg_jz_verified
#print axioms alg_xjx_verified
#print axioms alg_jzx_verified
#print axioms alg_xjj_verified
#print axioms alg_jzj_verified
#print axioms alg_sxz_verified
#print axioms alg_szj_verified
#print axioms alg_sxj_verified
#print axioms alg_sjz_verified
#print axioms alg_sxjx_verified
#print axioms alg_sjzx_verified
#print axioms alg_sxjj_verified
#print axioms alg_sjzj_verified
#print axioms alg_wi_verified
#print axioms alg_mi_verified
#print axioms alg_mx_verified
#print axioms alg_mz_verified
#print axioms alg_mj_verified
#print axioms alg_si_verified
#print axioms alg_sx_verified
#print axioms alg_sz_verified
#print axioms alg_sj_verified
#print axioms alg_ni_verified
#print axioms alg_nx_verified
#print axioms alg_nz_verified
#print axioms alg_nj_verified
#print axioms j_0_perp_checked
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
#print axioms j_12_covers_refuted
#print axioms j_13_force_checked
#print axioms j_14_force_checked
#print axioms j_15_force_checked
#print axioms j_16_force_checked
#print axioms j_17_force_checked
#print axioms j_18_force_checked
#print axioms j_19_covers_refuted
#print axioms j_20_force_checked
#print axioms j_21_force_checked
#print axioms j_22_force_checked
#print axioms j_23_force_checked
#print axioms j_24_force_checked
#print axioms j_25_force_checked
#print axioms j_26_force_checked
#print axioms j_27_covers_refuted
#print axioms j_28_force_checked
#print axioms j_29_covers_refuted
#print axioms j_30_force_checked
#print axioms j_31_force_checked
#print axioms j_32_force_checked
#print axioms j_33_covers_refuted
#print axioms j_34_covers_refuted
#print axioms j_35_compile_checked
#print axioms j_36_reuse_refuted
end Cert_Crossed
