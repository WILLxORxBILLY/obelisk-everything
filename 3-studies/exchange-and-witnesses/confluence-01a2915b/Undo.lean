import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Fusion
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, true, true], [true, false, true, false], [true, true, false, false], [true, false, false, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_r : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))))
theorem alg_r_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r) = [false, false, false, true] := by decide

def alg_a : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_a_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_a) = [true, true, false, true] := by decide

def alg_b : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_b_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_b) = [true, false, true, true] := by decide

def alg_c : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_a alg_b)
theorem alg_c_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_c) = [false, true, true, false] := by decide

def alg_t : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_c)
theorem alg_t_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t) = [true, true, true, false] := by decide

def alg_s : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_t alg_r)
theorem alg_s_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_s) = [true, true, true, true] := by decide

def alg_z : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_t alg_t)
theorem alg_z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z) = [false, false, false, false] := by decide

def alg_ina : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r)
theorem alg_ina_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ina) = [false, false, false, true] := by decide

def alg_alta : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r)
theorem alg_alta_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_alta) = [false, false, false, true] := by decide

def alg_lefta : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ina alg_alta)
theorem alg_lefta_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_lefta) = [false, false, false, true] := by decide

def alg_mida : Fin 4 → Bool := alg_lefta
theorem alg_mida_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_mida) = [false, false, false, true] := by decide

def alg_righta : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_mida (ObeliskDictionary.turnProfile modelD alg_r alg_ina))
theorem alg_righta_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_righta) = [false, false, false, true] := by decide

def alg_xa : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_mida) alg_r)
theorem alg_xa_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xa) = [false, false, false, false] := by decide

def alg_ya : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_righta) alg_r)
theorem alg_ya_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ya) = [false, false, false, false] := by decide

def alg_xqa : Bool := (ObeliskDictionary.pairD modelD alg_s alg_xa)
theorem alg_xqa_verified : alg_xqa = false := by decide

def alg_yqa : Bool := (ObeliskDictionary.pairD modelD alg_s alg_ya)
theorem alg_yqa_verified : alg_yqa = false := by decide

def alg_uqa : Bool := (ObeliskDictionary.pairD modelD alg_t alg_xa)
theorem alg_uqa_verified : alg_uqa = false := by decide

def alg_vqa : Bool := (ObeliskDictionary.pairD modelD alg_t alg_ya)
theorem alg_vqa_verified : alg_vqa = false := by decide

def alg_inb : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r)
theorem alg_inb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_inb) = [false, false, false, true] := by decide

def alg_altb : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r)
theorem alg_altb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_altb) = [true, true, true, false] := by decide

def alg_leftb : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_inb alg_altb)
theorem alg_leftb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_leftb) = [true, true, true, true] := by decide

def alg_midb : Fin 4 → Bool := alg_leftb
theorem alg_midb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_midb) = [true, true, true, true] := by decide

def alg_rightb : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_midb (ObeliskDictionary.turnProfile modelD alg_r alg_inb))
theorem alg_rightb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rightb) = [true, true, true, false] := by decide

def alg_xb : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_midb) alg_r)
theorem alg_xb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xb) = [true, true, true, true] := by decide

def alg_yb : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_rightb) alg_r)
theorem alg_yb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yb) = [true, true, true, false] := by decide

def alg_xqb : Bool := (ObeliskDictionary.pairD modelD alg_s alg_xb)
theorem alg_xqb_verified : alg_xqb = false := by decide

def alg_yqb : Bool := (ObeliskDictionary.pairD modelD alg_s alg_yb)
theorem alg_yqb_verified : alg_yqb = true := by decide

def alg_uqb : Bool := (ObeliskDictionary.pairD modelD alg_t alg_xb)
theorem alg_uqb_verified : alg_uqb = true := by decide

def alg_vqb : Bool := (ObeliskDictionary.pairD modelD alg_t alg_yb)
theorem alg_vqb_verified : alg_vqb = false := by decide

def alg_inc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r)
theorem alg_inc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_inc) = [false, false, false, true] := by decide

def alg_altc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r)
theorem alg_altc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_altc) = [true, true, true, true] := by decide

def alg_leftc : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_inc alg_altc)
theorem alg_leftc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_leftc) = [true, true, true, false] := by decide

def alg_midc : Fin 4 → Bool := alg_leftc
theorem alg_midc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_midc) = [true, true, true, false] := by decide

def alg_rightc : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_midc (ObeliskDictionary.turnProfile modelD alg_r alg_inc))
theorem alg_rightc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rightc) = [true, true, true, true] := by decide

def alg_xc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_midc) alg_r)
theorem alg_xc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xc) = [true, true, true, false] := by decide

def alg_yc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_rightc) alg_r)
theorem alg_yc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yc) = [true, true, true, true] := by decide

def alg_xqc : Bool := (ObeliskDictionary.pairD modelD alg_s alg_xc)
theorem alg_xqc_verified : alg_xqc = true := by decide

def alg_yqc : Bool := (ObeliskDictionary.pairD modelD alg_s alg_yc)
theorem alg_yqc_verified : alg_yqc = false := by decide

def alg_uqc : Bool := (ObeliskDictionary.pairD modelD alg_t alg_xc)
theorem alg_uqc_verified : alg_uqc = false := by decide

def alg_vqc : Bool := (ObeliskDictionary.pairD modelD alg_t alg_yc)
theorem alg_vqc_verified : alg_vqc = true := by decide

def alg_ind : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r)
theorem alg_ind_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ind) = [true, true, true, false] := by decide

def alg_altd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r)
theorem alg_altd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_altd) = [false, false, false, true] := by decide

def alg_leftd : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ind alg_altd)
theorem alg_leftd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_leftd) = [true, true, true, true] := by decide

def alg_midd : Fin 4 → Bool := alg_leftd
theorem alg_midd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_midd) = [true, true, true, true] := by decide

def alg_rightd : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_midd (ObeliskDictionary.turnProfile modelD alg_r alg_ind))
theorem alg_rightd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rightd) = [true, true, true, true] := by decide

def alg_xd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_midd) alg_r)
theorem alg_xd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xd) = [true, true, true, true] := by decide

def alg_yd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_rightd) alg_r)
theorem alg_yd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yd) = [true, true, true, true] := by decide

def alg_xqd : Bool := (ObeliskDictionary.pairD modelD alg_s alg_xd)
theorem alg_xqd_verified : alg_xqd = false := by decide

def alg_yqd : Bool := (ObeliskDictionary.pairD modelD alg_s alg_yd)
theorem alg_yqd_verified : alg_yqd = false := by decide

def alg_uqd : Bool := (ObeliskDictionary.pairD modelD alg_t alg_xd)
theorem alg_uqd_verified : alg_uqd = true := by decide

def alg_vqd : Bool := (ObeliskDictionary.pairD modelD alg_t alg_yd)
theorem alg_vqd_verified : alg_vqd = true := by decide

def alg_ine : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r)
theorem alg_ine_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ine) = [true, true, true, false] := by decide

def alg_alte : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r)
theorem alg_alte_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_alte) = [true, true, true, false] := by decide

def alg_lefte : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ine alg_alte)
theorem alg_lefte_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_lefte) = [true, true, true, false] := by decide

def alg_mide : Fin 4 → Bool := alg_lefte
theorem alg_mide_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_mide) = [true, true, true, false] := by decide

def alg_righte : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_mide (ObeliskDictionary.turnProfile modelD alg_r alg_ine))
theorem alg_righte_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_righte) = [false, false, false, true] := by decide

def alg_xe : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_mide) alg_r)
theorem alg_xe_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xe) = [true, true, true, false] := by decide

def alg_ye : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_righte) alg_r)
theorem alg_ye_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ye) = [false, false, false, false] := by decide

def alg_xqe : Bool := (ObeliskDictionary.pairD modelD alg_s alg_xe)
theorem alg_xqe_verified : alg_xqe = true := by decide

def alg_yqe : Bool := (ObeliskDictionary.pairD modelD alg_s alg_ye)
theorem alg_yqe_verified : alg_yqe = false := by decide

def alg_uqe : Bool := (ObeliskDictionary.pairD modelD alg_t alg_xe)
theorem alg_uqe_verified : alg_uqe = false := by decide

def alg_vqe : Bool := (ObeliskDictionary.pairD modelD alg_t alg_ye)
theorem alg_vqe_verified : alg_vqe = false := by decide

def alg_inf : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r)
theorem alg_inf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_inf) = [true, true, true, false] := by decide

def alg_altf : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r)
theorem alg_altf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_altf) = [true, true, true, true] := by decide

def alg_leftf : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_inf alg_altf)
theorem alg_leftf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_leftf) = [false, false, false, true] := by decide

def alg_midf : Fin 4 → Bool := alg_leftf
theorem alg_midf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_midf) = [false, false, false, true] := by decide

def alg_rightf : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_midf (ObeliskDictionary.turnProfile modelD alg_r alg_inf))
theorem alg_rightf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rightf) = [true, true, true, false] := by decide

def alg_xf : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_midf) alg_r)
theorem alg_xf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xf) = [false, false, false, false] := by decide

def alg_yf : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_rightf) alg_r)
theorem alg_yf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yf) = [true, true, true, false] := by decide

def alg_xqf : Bool := (ObeliskDictionary.pairD modelD alg_s alg_xf)
theorem alg_xqf_verified : alg_xqf = false := by decide

def alg_yqf : Bool := (ObeliskDictionary.pairD modelD alg_s alg_yf)
theorem alg_yqf_verified : alg_yqf = true := by decide

def alg_uqf : Bool := (ObeliskDictionary.pairD modelD alg_t alg_xf)
theorem alg_uqf_verified : alg_uqf = false := by decide

def alg_vqf : Bool := (ObeliskDictionary.pairD modelD alg_t alg_yf)
theorem alg_vqf_verified : alg_vqf = false := by decide

def alg_ing : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r)
theorem alg_ing_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ing) = [true, true, true, true] := by decide

def alg_altg : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r)
theorem alg_altg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_altg) = [false, false, false, true] := by decide

def alg_leftg : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ing alg_altg)
theorem alg_leftg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_leftg) = [true, true, true, false] := by decide

def alg_midg : Fin 4 → Bool := alg_leftg
theorem alg_midg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_midg) = [true, true, true, false] := by decide

def alg_rightg : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_midg (ObeliskDictionary.turnProfile modelD alg_r alg_ing))
theorem alg_rightg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rightg) = [true, true, true, false] := by decide

def alg_xg : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_midg) alg_r)
theorem alg_xg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xg) = [true, true, true, false] := by decide

def alg_yg : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_rightg) alg_r)
theorem alg_yg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yg) = [true, true, true, false] := by decide

def alg_xqg : Bool := (ObeliskDictionary.pairD modelD alg_s alg_xg)
theorem alg_xqg_verified : alg_xqg = true := by decide

def alg_yqg : Bool := (ObeliskDictionary.pairD modelD alg_s alg_yg)
theorem alg_yqg_verified : alg_yqg = true := by decide

def alg_uqg : Bool := (ObeliskDictionary.pairD modelD alg_t alg_xg)
theorem alg_uqg_verified : alg_uqg = false := by decide

def alg_vqg : Bool := (ObeliskDictionary.pairD modelD alg_t alg_yg)
theorem alg_vqg_verified : alg_vqg = false := by decide

def alg_inh : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r)
theorem alg_inh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_inh) = [true, true, true, true] := by decide

def alg_alth : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r)
theorem alg_alth_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_alth) = [true, true, true, false] := by decide

def alg_lefth : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_inh alg_alth)
theorem alg_lefth_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_lefth) = [false, false, false, true] := by decide

def alg_midh : Fin 4 → Bool := alg_lefth
theorem alg_midh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_midh) = [false, false, false, true] := by decide

def alg_righth : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_midh (ObeliskDictionary.turnProfile modelD alg_r alg_inh))
theorem alg_righth_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_righth) = [true, true, true, true] := by decide

def alg_xh : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_midh) alg_r)
theorem alg_xh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xh) = [false, false, false, false] := by decide

def alg_yh : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_righth) alg_r)
theorem alg_yh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yh) = [true, true, true, true] := by decide

def alg_xqh : Bool := (ObeliskDictionary.pairD modelD alg_s alg_xh)
theorem alg_xqh_verified : alg_xqh = false := by decide

def alg_yqh : Bool := (ObeliskDictionary.pairD modelD alg_s alg_yh)
theorem alg_yqh_verified : alg_yqh = false := by decide

def alg_uqh : Bool := (ObeliskDictionary.pairD modelD alg_t alg_xh)
theorem alg_uqh_verified : alg_uqh = false := by decide

def alg_vqh : Bool := (ObeliskDictionary.pairD modelD alg_t alg_yh)
theorem alg_vqh_verified : alg_vqh = true := by decide

def alg_ini : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r)
theorem alg_ini_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ini) = [true, true, true, true] := by decide

def alg_alti : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r)
theorem alg_alti_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_alti) = [true, true, true, true] := by decide

def alg_lefti : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ini alg_alti)
theorem alg_lefti_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_lefti) = [true, true, true, true] := by decide

def alg_midi : Fin 4 → Bool := alg_lefti
theorem alg_midi_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_midi) = [true, true, true, true] := by decide

def alg_righti : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_midi (ObeliskDictionary.turnProfile modelD alg_r alg_ini))
theorem alg_righti_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_righti) = [false, false, false, true] := by decide

def alg_xi : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_midi) alg_r)
theorem alg_xi_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xi) = [true, true, true, true] := by decide

def alg_yi : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_righti) alg_r)
theorem alg_yi_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yi) = [false, false, false, false] := by decide

def alg_xqi : Bool := (ObeliskDictionary.pairD modelD alg_s alg_xi)
theorem alg_xqi_verified : alg_xqi = false := by decide

def alg_yqi : Bool := (ObeliskDictionary.pairD modelD alg_s alg_yi)
theorem alg_yqi_verified : alg_yqi = false := by decide

def alg_uqi : Bool := (ObeliskDictionary.pairD modelD alg_t alg_xi)
theorem alg_uqi_verified : alg_uqi = true := by decide

def alg_vqi : Bool := (ObeliskDictionary.pairD modelD alg_t alg_yi)
theorem alg_vqi_verified : alg_vqi = false := by decide

def read_firstout : List Nat := (ObeliskDictionary.packJointReadings [[(if alg_xqa then 1 else 0), (if alg_xqb then 1 else 0), (if alg_xqc then 1 else 0), (if alg_xqd then 1 else 0), (if alg_xqe then 1 else 0), (if alg_xqf then 1 else 0), (if alg_xqg then 1 else 0), (if alg_xqh then 1 else 0), (if alg_xqi then 1 else 0)], [(if alg_uqa then 1 else 0), (if alg_uqb then 1 else 0), (if alg_uqc then 1 else 0), (if alg_uqd then 1 else 0), (if alg_uqe then 1 else 0), (if alg_uqf then 1 else 0), (if alg_uqg then 1 else 0), (if alg_uqh then 1 else 0), (if alg_uqi then 1 else 0)]] 9)

def read_otherout : List Nat := (ObeliskDictionary.packJointReadings [[(if alg_yqa then 1 else 0), (if alg_yqb then 1 else 0), (if alg_yqc then 1 else 0), (if alg_yqd then 1 else 0), (if alg_yqe then 1 else 0), (if alg_yqf then 1 else 0), (if alg_yqg then 1 else 0), (if alg_yqh then 1 else 0), (if alg_yqi then 1 else 0)], [(if alg_vqa then 1 else 0), (if alg_vqb then 1 else 0), (if alg_vqc then 1 else 0), (if alg_vqd then 1 else 0), (if alg_vqe then 1 else 0), (if alg_vqf then 1 else 0), (if alg_vqg then 1 else 0), (if alg_vqh then 1 else 0), (if alg_vqi then 1 else 0)]] 9)

def read_kept : List Nat := (ObeliskDictionary.packJointReadings [read_firstout, read_otherout] 9)

def r_0_list : List Nat := read_kept
def r_0 (i : Fin 9) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8]
def q_0 (i : Fin 9) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_proved : ObeliskUnified.Covers r_0 q_0 := (fibre_iff r_0 q_0).mp (checkFibre_sound rfl)

def r_1_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8]
def r_1 (i : Fin 9) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := read_kept
def q_1 (i : Fin 9) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def r_2_list : List Nat := read_firstout
def r_2 (i : Fin 9) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8]
def q_2 (i : Fin 9) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 9)) (y := (⟨5, by decide⟩ : Fin 9)) rfl (by decide) ((fibre_iff r_2 q_2).mpr h)

def r_3_list : List Nat := read_otherout
def r_3 (i : Fin 9) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8]
def q_3 (i : Fin 9) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_refuted : ¬ ObeliskUnified.Covers r_3 q_3 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 9)) (y := (⟨4, by decide⟩ : Fin 9)) rfl (by decide) ((fibre_iff r_3 q_3).mpr h)

#print axioms modelD_valid
#print axioms alg_r_verified
#print axioms alg_a_verified
#print axioms alg_b_verified
#print axioms alg_c_verified
#print axioms alg_t_verified
#print axioms alg_s_verified
#print axioms alg_z_verified
#print axioms alg_ina_verified
#print axioms alg_alta_verified
#print axioms alg_lefta_verified
#print axioms alg_mida_verified
#print axioms alg_righta_verified
#print axioms alg_xa_verified
#print axioms alg_ya_verified
#print axioms alg_xqa_verified
#print axioms alg_yqa_verified
#print axioms alg_uqa_verified
#print axioms alg_vqa_verified
#print axioms alg_inb_verified
#print axioms alg_altb_verified
#print axioms alg_leftb_verified
#print axioms alg_midb_verified
#print axioms alg_rightb_verified
#print axioms alg_xb_verified
#print axioms alg_yb_verified
#print axioms alg_xqb_verified
#print axioms alg_yqb_verified
#print axioms alg_uqb_verified
#print axioms alg_vqb_verified
#print axioms alg_inc_verified
#print axioms alg_altc_verified
#print axioms alg_leftc_verified
#print axioms alg_midc_verified
#print axioms alg_rightc_verified
#print axioms alg_xc_verified
#print axioms alg_yc_verified
#print axioms alg_xqc_verified
#print axioms alg_yqc_verified
#print axioms alg_uqc_verified
#print axioms alg_vqc_verified
#print axioms alg_ind_verified
#print axioms alg_altd_verified
#print axioms alg_leftd_verified
#print axioms alg_midd_verified
#print axioms alg_rightd_verified
#print axioms alg_xd_verified
#print axioms alg_yd_verified
#print axioms alg_xqd_verified
#print axioms alg_yqd_verified
#print axioms alg_uqd_verified
#print axioms alg_vqd_verified
#print axioms alg_ine_verified
#print axioms alg_alte_verified
#print axioms alg_lefte_verified
#print axioms alg_mide_verified
#print axioms alg_righte_verified
#print axioms alg_xe_verified
#print axioms alg_ye_verified
#print axioms alg_xqe_verified
#print axioms alg_yqe_verified
#print axioms alg_uqe_verified
#print axioms alg_vqe_verified
#print axioms alg_inf_verified
#print axioms alg_altf_verified
#print axioms alg_leftf_verified
#print axioms alg_midf_verified
#print axioms alg_rightf_verified
#print axioms alg_xf_verified
#print axioms alg_yf_verified
#print axioms alg_xqf_verified
#print axioms alg_yqf_verified
#print axioms alg_uqf_verified
#print axioms alg_vqf_verified
#print axioms alg_ing_verified
#print axioms alg_altg_verified
#print axioms alg_leftg_verified
#print axioms alg_midg_verified
#print axioms alg_rightg_verified
#print axioms alg_xg_verified
#print axioms alg_yg_verified
#print axioms alg_xqg_verified
#print axioms alg_yqg_verified
#print axioms alg_uqg_verified
#print axioms alg_vqg_verified
#print axioms alg_inh_verified
#print axioms alg_alth_verified
#print axioms alg_lefth_verified
#print axioms alg_midh_verified
#print axioms alg_righth_verified
#print axioms alg_xh_verified
#print axioms alg_yh_verified
#print axioms alg_xqh_verified
#print axioms alg_yqh_verified
#print axioms alg_uqh_verified
#print axioms alg_vqh_verified
#print axioms alg_ini_verified
#print axioms alg_alti_verified
#print axioms alg_lefti_verified
#print axioms alg_midi_verified
#print axioms alg_righti_verified
#print axioms alg_xi_verified
#print axioms alg_yi_verified
#print axioms alg_xqi_verified
#print axioms alg_yqi_verified
#print axioms alg_uqi_verified
#print axioms alg_vqi_verified
#print axioms j_0_covers_proved
#print axioms j_1_covers_proved
#print axioms j_2_covers_refuted
#print axioms j_3_covers_refuted
end Cert_Fusion
