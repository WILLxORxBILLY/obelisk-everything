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

def alg_ua : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r)
theorem alg_ua_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ua) = [false, false, false, true] := by decide

def alg_va : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r)
theorem alg_va_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_va) = [false, false, false, true] := by decide

def alg_newa : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_va alg_ua)
theorem alg_newa_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_newa) = [false, false, false, true] := by decide

def alg_outa : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_newa alg_va)
theorem alg_outa_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_outa) = [false, false, false, true] := by decide

def alg_crossa : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ua alg_va)
theorem alg_crossa_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_crossa) = [false, false, false, true] := by decide

def alg_beforea : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ua (ObeliskDictionary.turnProfile modelD alg_va alg_r))
theorem alg_beforea_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_beforea) = [false, false, false, true] := by decide

def alg_mida : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_newa (ObeliskDictionary.turnProfile modelD alg_va alg_r))
theorem alg_mida_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_mida) = [false, false, false, true] := by decide

def alg_finala : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_newa (ObeliskDictionary.turnProfile modelD alg_outa alg_r))
theorem alg_finala_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_finala) = [false, false, false, true] := by decide

def alg_framea : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_va (ObeliskDictionary.turnProfile modelD alg_newa alg_r))
theorem alg_framea_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_framea) = [false, false, false, true] := by decide

def alg_origa : Bool := (ObeliskDictionary.pairD modelD alg_t alg_beforea)
theorem alg_origa_verified : alg_origa = true := by decide

def alg_cuta : Bool := (ObeliskDictionary.pairD modelD alg_t alg_mida)
theorem alg_cuta_verified : alg_cuta = true := by decide

def alg_endbita : Bool := (ObeliskDictionary.pairD modelD alg_t alg_finala)
theorem alg_endbita_verified : alg_endbita = true := by decide

def alg_framebita : Bool := (ObeliskDictionary.pairD modelD alg_t alg_framea)
theorem alg_framebita_verified : alg_framebita = true := by decide

def alg_ub : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r)
theorem alg_ub_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ub) = [false, false, false, true] := by decide

def alg_vb : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r)
theorem alg_vb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_vb) = [true, true, true, false] := by decide

def alg_newb : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_vb alg_ub)
theorem alg_newb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_newb) = [true, true, true, true] := by decide

def alg_outb : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_newb alg_vb)
theorem alg_outb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_outb) = [false, false, false, true] := by decide

def alg_crossb : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ub alg_vb)
theorem alg_crossb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_crossb) = [true, true, true, true] := by decide

def alg_beforeb : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ub (ObeliskDictionary.turnProfile modelD alg_vb alg_r))
theorem alg_beforeb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_beforeb) = [true, true, true, false] := by decide

def alg_midb : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_newb (ObeliskDictionary.turnProfile modelD alg_vb alg_r))
theorem alg_midb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_midb) = [true, true, true, true] := by decide

def alg_finalb : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_newb (ObeliskDictionary.turnProfile modelD alg_outb alg_r))
theorem alg_finalb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_finalb) = [true, true, true, false] := by decide

def alg_frameb : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_vb (ObeliskDictionary.turnProfile modelD alg_newb alg_r))
theorem alg_frameb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_frameb) = [true, true, true, false] := by decide

def alg_origb : Bool := (ObeliskDictionary.pairD modelD alg_t alg_beforeb)
theorem alg_origb_verified : alg_origb = false := by decide

def alg_cutb : Bool := (ObeliskDictionary.pairD modelD alg_t alg_midb)
theorem alg_cutb_verified : alg_cutb = true := by decide

def alg_endbitb : Bool := (ObeliskDictionary.pairD modelD alg_t alg_finalb)
theorem alg_endbitb_verified : alg_endbitb = false := by decide

def alg_framebitb : Bool := (ObeliskDictionary.pairD modelD alg_t alg_frameb)
theorem alg_framebitb_verified : alg_framebitb = false := by decide

def alg_uc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r)
theorem alg_uc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_uc) = [false, false, false, true] := by decide

def alg_vc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r)
theorem alg_vc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_vc) = [true, true, true, true] := by decide

def alg_newc : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_vc alg_uc)
theorem alg_newc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_newc) = [true, true, true, false] := by decide

def alg_outc : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_newc alg_vc)
theorem alg_outc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_outc) = [false, false, false, true] := by decide

def alg_crossc : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_uc alg_vc)
theorem alg_crossc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_crossc) = [true, true, true, false] := by decide

def alg_beforec : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_uc (ObeliskDictionary.turnProfile modelD alg_vc alg_r))
theorem alg_beforec_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_beforec) = [true, true, true, true] := by decide

def alg_midc : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_newc (ObeliskDictionary.turnProfile modelD alg_vc alg_r))
theorem alg_midc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_midc) = [true, true, true, false] := by decide

def alg_finalc : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_newc (ObeliskDictionary.turnProfile modelD alg_outc alg_r))
theorem alg_finalc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_finalc) = [true, true, true, true] := by decide

def alg_framec : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_vc (ObeliskDictionary.turnProfile modelD alg_newc alg_r))
theorem alg_framec_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_framec) = [true, true, true, true] := by decide

def alg_origc : Bool := (ObeliskDictionary.pairD modelD alg_t alg_beforec)
theorem alg_origc_verified : alg_origc = true := by decide

def alg_cutc : Bool := (ObeliskDictionary.pairD modelD alg_t alg_midc)
theorem alg_cutc_verified : alg_cutc = false := by decide

def alg_endbitc : Bool := (ObeliskDictionary.pairD modelD alg_t alg_finalc)
theorem alg_endbitc_verified : alg_endbitc = true := by decide

def alg_framebitc : Bool := (ObeliskDictionary.pairD modelD alg_t alg_framec)
theorem alg_framebitc_verified : alg_framebitc = true := by decide

def alg_ud : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r)
theorem alg_ud_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ud) = [true, true, true, false] := by decide

def alg_vd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r)
theorem alg_vd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_vd) = [false, false, false, true] := by decide

def alg_newd : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_vd alg_ud)
theorem alg_newd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_newd) = [true, true, true, true] := by decide

def alg_outd : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_newd alg_vd)
theorem alg_outd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_outd) = [true, true, true, false] := by decide

def alg_crossd : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ud alg_vd)
theorem alg_crossd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_crossd) = [true, true, true, true] := by decide

def alg_befored : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ud (ObeliskDictionary.turnProfile modelD alg_vd alg_r))
theorem alg_befored_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_befored) = [true, true, true, true] := by decide

def alg_midd : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_newd (ObeliskDictionary.turnProfile modelD alg_vd alg_r))
theorem alg_midd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_midd) = [true, true, true, false] := by decide

def alg_finald : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_newd (ObeliskDictionary.turnProfile modelD alg_outd alg_r))
theorem alg_finald_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_finald) = [true, true, true, true] := by decide

def alg_framed : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_vd (ObeliskDictionary.turnProfile modelD alg_newd alg_r))
theorem alg_framed_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_framed) = [true, true, true, true] := by decide

def alg_origd : Bool := (ObeliskDictionary.pairD modelD alg_t alg_befored)
theorem alg_origd_verified : alg_origd = true := by decide

def alg_cutd : Bool := (ObeliskDictionary.pairD modelD alg_t alg_midd)
theorem alg_cutd_verified : alg_cutd = false := by decide

def alg_endbitd : Bool := (ObeliskDictionary.pairD modelD alg_t alg_finald)
theorem alg_endbitd_verified : alg_endbitd = true := by decide

def alg_framebitd : Bool := (ObeliskDictionary.pairD modelD alg_t alg_framed)
theorem alg_framebitd_verified : alg_framebitd = true := by decide

def alg_ue : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r)
theorem alg_ue_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ue) = [true, true, true, false] := by decide

def alg_ve : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r)
theorem alg_ve_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ve) = [true, true, true, false] := by decide

def alg_newe : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ve alg_ue)
theorem alg_newe_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_newe) = [true, true, true, false] := by decide

def alg_oute : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_newe alg_ve)
theorem alg_oute_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_oute) = [true, true, true, false] := by decide

def alg_crosse : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ue alg_ve)
theorem alg_crosse_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_crosse) = [true, true, true, false] := by decide

def alg_beforee : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ue (ObeliskDictionary.turnProfile modelD alg_ve alg_r))
theorem alg_beforee_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_beforee) = [false, false, false, true] := by decide

def alg_mide : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_newe (ObeliskDictionary.turnProfile modelD alg_ve alg_r))
theorem alg_mide_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_mide) = [false, false, false, true] := by decide

def alg_finale : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_newe (ObeliskDictionary.turnProfile modelD alg_oute alg_r))
theorem alg_finale_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_finale) = [false, false, false, true] := by decide

def alg_framee : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ve (ObeliskDictionary.turnProfile modelD alg_newe alg_r))
theorem alg_framee_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_framee) = [false, false, false, true] := by decide

def alg_orige : Bool := (ObeliskDictionary.pairD modelD alg_t alg_beforee)
theorem alg_orige_verified : alg_orige = true := by decide

def alg_cute : Bool := (ObeliskDictionary.pairD modelD alg_t alg_mide)
theorem alg_cute_verified : alg_cute = true := by decide

def alg_endbite : Bool := (ObeliskDictionary.pairD modelD alg_t alg_finale)
theorem alg_endbite_verified : alg_endbite = true := by decide

def alg_framebite : Bool := (ObeliskDictionary.pairD modelD alg_t alg_framee)
theorem alg_framebite_verified : alg_framebite = true := by decide

def alg_uf : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r)
theorem alg_uf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_uf) = [true, true, true, false] := by decide

def alg_vf : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r)
theorem alg_vf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_vf) = [true, true, true, true] := by decide

def alg_newf : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_vf alg_uf)
theorem alg_newf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_newf) = [false, false, false, true] := by decide

def alg_outf : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_newf alg_vf)
theorem alg_outf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_outf) = [true, true, true, false] := by decide

def alg_crossf : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_uf alg_vf)
theorem alg_crossf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_crossf) = [false, false, false, true] := by decide

def alg_beforef : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_uf (ObeliskDictionary.turnProfile modelD alg_vf alg_r))
theorem alg_beforef_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_beforef) = [true, true, true, false] := by decide

def alg_midf : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_newf (ObeliskDictionary.turnProfile modelD alg_vf alg_r))
theorem alg_midf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_midf) = [true, true, true, true] := by decide

def alg_finalf : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_newf (ObeliskDictionary.turnProfile modelD alg_outf alg_r))
theorem alg_finalf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_finalf) = [true, true, true, false] := by decide

def alg_framef : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_vf (ObeliskDictionary.turnProfile modelD alg_newf alg_r))
theorem alg_framef_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_framef) = [true, true, true, false] := by decide

def alg_origf : Bool := (ObeliskDictionary.pairD modelD alg_t alg_beforef)
theorem alg_origf_verified : alg_origf = false := by decide

def alg_cutf : Bool := (ObeliskDictionary.pairD modelD alg_t alg_midf)
theorem alg_cutf_verified : alg_cutf = true := by decide

def alg_endbitf : Bool := (ObeliskDictionary.pairD modelD alg_t alg_finalf)
theorem alg_endbitf_verified : alg_endbitf = false := by decide

def alg_framebitf : Bool := (ObeliskDictionary.pairD modelD alg_t alg_framef)
theorem alg_framebitf_verified : alg_framebitf = false := by decide

def alg_ug : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r)
theorem alg_ug_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ug) = [true, true, true, true] := by decide

def alg_vg : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r)
theorem alg_vg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_vg) = [false, false, false, true] := by decide

def alg_newg : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_vg alg_ug)
theorem alg_newg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_newg) = [true, true, true, false] := by decide

def alg_outg : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_newg alg_vg)
theorem alg_outg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_outg) = [true, true, true, true] := by decide

def alg_crossg : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ug alg_vg)
theorem alg_crossg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_crossg) = [true, true, true, false] := by decide

def alg_beforeg : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ug (ObeliskDictionary.turnProfile modelD alg_vg alg_r))
theorem alg_beforeg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_beforeg) = [true, true, true, false] := by decide

def alg_midg : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_newg (ObeliskDictionary.turnProfile modelD alg_vg alg_r))
theorem alg_midg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_midg) = [true, true, true, true] := by decide

def alg_finalg : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_newg (ObeliskDictionary.turnProfile modelD alg_outg alg_r))
theorem alg_finalg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_finalg) = [true, true, true, false] := by decide

def alg_frameg : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_vg (ObeliskDictionary.turnProfile modelD alg_newg alg_r))
theorem alg_frameg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_frameg) = [true, true, true, false] := by decide

def alg_origg : Bool := (ObeliskDictionary.pairD modelD alg_t alg_beforeg)
theorem alg_origg_verified : alg_origg = false := by decide

def alg_cutg : Bool := (ObeliskDictionary.pairD modelD alg_t alg_midg)
theorem alg_cutg_verified : alg_cutg = true := by decide

def alg_endbitg : Bool := (ObeliskDictionary.pairD modelD alg_t alg_finalg)
theorem alg_endbitg_verified : alg_endbitg = false := by decide

def alg_framebitg : Bool := (ObeliskDictionary.pairD modelD alg_t alg_frameg)
theorem alg_framebitg_verified : alg_framebitg = false := by decide

def alg_uh : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r)
theorem alg_uh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_uh) = [true, true, true, true] := by decide

def alg_vh : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r)
theorem alg_vh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_vh) = [true, true, true, false] := by decide

def alg_newh : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_vh alg_uh)
theorem alg_newh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_newh) = [false, false, false, true] := by decide

def alg_outh : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_newh alg_vh)
theorem alg_outh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_outh) = [true, true, true, true] := by decide

def alg_crossh : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_uh alg_vh)
theorem alg_crossh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_crossh) = [false, false, false, true] := by decide

def alg_beforeh : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_uh (ObeliskDictionary.turnProfile modelD alg_vh alg_r))
theorem alg_beforeh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_beforeh) = [true, true, true, true] := by decide

def alg_midh : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_newh (ObeliskDictionary.turnProfile modelD alg_vh alg_r))
theorem alg_midh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_midh) = [true, true, true, false] := by decide

def alg_finalh : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_newh (ObeliskDictionary.turnProfile modelD alg_outh alg_r))
theorem alg_finalh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_finalh) = [true, true, true, true] := by decide

def alg_frameh : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_vh (ObeliskDictionary.turnProfile modelD alg_newh alg_r))
theorem alg_frameh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_frameh) = [true, true, true, true] := by decide

def alg_origh : Bool := (ObeliskDictionary.pairD modelD alg_t alg_beforeh)
theorem alg_origh_verified : alg_origh = true := by decide

def alg_cuth : Bool := (ObeliskDictionary.pairD modelD alg_t alg_midh)
theorem alg_cuth_verified : alg_cuth = false := by decide

def alg_endbith : Bool := (ObeliskDictionary.pairD modelD alg_t alg_finalh)
theorem alg_endbith_verified : alg_endbith = true := by decide

def alg_framebith : Bool := (ObeliskDictionary.pairD modelD alg_t alg_frameh)
theorem alg_framebith_verified : alg_framebith = true := by decide

def alg_ui : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r)
theorem alg_ui_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ui) = [true, true, true, true] := by decide

def alg_vi : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r)
theorem alg_vi_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_vi) = [true, true, true, true] := by decide

def alg_newi : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_vi alg_ui)
theorem alg_newi_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_newi) = [true, true, true, true] := by decide

def alg_outi : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_newi alg_vi)
theorem alg_outi_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_outi) = [true, true, true, true] := by decide

def alg_crossi : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ui alg_vi)
theorem alg_crossi_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_crossi) = [true, true, true, true] := by decide

def alg_beforei : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ui (ObeliskDictionary.turnProfile modelD alg_vi alg_r))
theorem alg_beforei_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_beforei) = [false, false, false, true] := by decide

def alg_midi : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_newi (ObeliskDictionary.turnProfile modelD alg_vi alg_r))
theorem alg_midi_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_midi) = [false, false, false, true] := by decide

def alg_finali : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_newi (ObeliskDictionary.turnProfile modelD alg_outi alg_r))
theorem alg_finali_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_finali) = [false, false, false, true] := by decide

def alg_framei : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_vi (ObeliskDictionary.turnProfile modelD alg_newi alg_r))
theorem alg_framei_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_framei) = [false, false, false, true] := by decide

def alg_origi : Bool := (ObeliskDictionary.pairD modelD alg_t alg_beforei)
theorem alg_origi_verified : alg_origi = true := by decide

def alg_cuti : Bool := (ObeliskDictionary.pairD modelD alg_t alg_midi)
theorem alg_cuti_verified : alg_cuti = true := by decide

def alg_endbiti : Bool := (ObeliskDictionary.pairD modelD alg_t alg_finali)
theorem alg_endbiti_verified : alg_endbiti = true := by decide

def alg_framebiti : Bool := (ObeliskDictionary.pairD modelD alg_t alg_framei)
theorem alg_framebiti_verified : alg_framebiti = true := by decide

def r_0_list : List Nat := [(if alg_origa then 1 else 0), (if alg_origb then 1 else 0), (if alg_origc then 1 else 0), (if alg_origd then 1 else 0), (if alg_orige then 1 else 0), (if alg_origf then 1 else 0), (if alg_origg then 1 else 0), (if alg_origh then 1 else 0), (if alg_origi then 1 else 0), (if alg_origa then 1 else 0), (if alg_origb then 1 else 0), (if alg_origc then 1 else 0), (if alg_origd then 1 else 0), (if alg_orige then 1 else 0), (if alg_origf then 1 else 0), (if alg_origg then 1 else 0), (if alg_origh then 1 else 0), (if alg_origi then 1 else 0)]
def r_0 (i : Fin 18) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [(if alg_endbita then 1 else 0), (if alg_endbitb then 1 else 0), (if alg_endbitc then 1 else 0), (if alg_endbitd then 1 else 0), (if alg_endbite then 1 else 0), (if alg_endbitf then 1 else 0), (if alg_endbitg then 1 else 0), (if alg_endbith then 1 else 0), (if alg_endbiti then 1 else 0), (if alg_endbita then 1 else 0), (if alg_endbitb then 1 else 0), (if alg_endbitc then 1 else 0), (if alg_endbitd then 1 else 0), (if alg_endbite then 1 else 0), (if alg_endbitf then 1 else 0), (if alg_endbitg then 1 else 0), (if alg_endbith then 1 else 0), (if alg_endbiti then 1 else 0)]
def q_0 (i : Fin 18) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_proved : ObeliskUnified.Covers r_0 q_0 := (fibre_iff r_0 q_0).mp (checkFibre_sound rfl)

def r_1_list : List Nat := [(if alg_origa then 1 else 0), (if alg_origb then 1 else 0), (if alg_origc then 1 else 0), (if alg_origd then 1 else 0), (if alg_orige then 1 else 0), (if alg_origf then 1 else 0), (if alg_origg then 1 else 0), (if alg_origh then 1 else 0), (if alg_origi then 1 else 0), (if alg_origa then 1 else 0), (if alg_origb then 1 else 0), (if alg_origc then 1 else 0), (if alg_origd then 1 else 0), (if alg_orige then 1 else 0), (if alg_origf then 1 else 0), (if alg_origg then 1 else 0), (if alg_origh then 1 else 0), (if alg_origi then 1 else 0)]
def r_1 (i : Fin 18) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [(if alg_endbita then 1 else 0), (if alg_endbitb then 1 else 0), (if alg_endbitc then 1 else 0), (if alg_endbitd then 1 else 0), (if alg_endbite then 1 else 0), (if alg_endbitf then 1 else 0), (if alg_endbitg then 1 else 0), (if alg_endbith then 1 else 0), (if alg_endbiti then 1 else 0), (if alg_framebita then 1 else 0), (if alg_framebitb then 1 else 0), (if alg_framebitc then 1 else 0), (if alg_framebitd then 1 else 0), (if alg_framebite then 1 else 0), (if alg_framebitf then 1 else 0), (if alg_framebitg then 1 else 0), (if alg_framebith then 1 else 0), (if alg_framebiti then 1 else 0)]
def q_1 (i : Fin 18) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def r_2_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 0, 1, 2, 3, 4, 5, 6, 7, 8]
def r_2 (i : Fin 18) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [(if alg_endbita then 1 else 0), (if alg_endbitb then 1 else 0), (if alg_endbitc then 1 else 0), (if alg_endbitd then 1 else 0), (if alg_endbite then 1 else 0), (if alg_endbitf then 1 else 0), (if alg_endbitg then 1 else 0), (if alg_endbith then 1 else 0), (if alg_endbiti then 1 else 0), (if alg_cuta then 1 else 0), (if alg_cutb then 1 else 0), (if alg_cutc then 1 else 0), (if alg_cutd then 1 else 0), (if alg_cute then 1 else 0), (if alg_cutf then 1 else 0), (if alg_cutg then 1 else 0), (if alg_cuth then 1 else 0), (if alg_cuti then 1 else 0)]
def q_2 (i : Fin 18) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 18)) (y := (⟨10, by decide⟩ : Fin 18)) rfl (by decide) ((fibre_iff r_2 q_2).mpr h)

def r_3_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 0, 9, 10, 11, 4, 12, 13, 14, 8]
def r_3 (i : Fin 18) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [(if alg_endbita then 1 else 0), (if alg_endbitb then 1 else 0), (if alg_endbitc then 1 else 0), (if alg_endbitd then 1 else 0), (if alg_endbite then 1 else 0), (if alg_endbitf then 1 else 0), (if alg_endbitg then 1 else 0), (if alg_endbith then 1 else 0), (if alg_endbiti then 1 else 0), (if alg_cuta then 1 else 0), (if alg_cutb then 1 else 0), (if alg_cutc then 1 else 0), (if alg_cutd then 1 else 0), (if alg_cute then 1 else 0), (if alg_cutf then 1 else 0), (if alg_cutg then 1 else 0), (if alg_cuth then 1 else 0), (if alg_cuti then 1 else 0)]
def q_3 (i : Fin 18) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_proved : ObeliskUnified.Covers r_3 q_3 := (fibre_iff r_3 q_3).mp (checkFibre_sound rfl)

#print axioms modelD_valid
#print axioms alg_r_verified
#print axioms alg_a_verified
#print axioms alg_b_verified
#print axioms alg_c_verified
#print axioms alg_t_verified
#print axioms alg_s_verified
#print axioms alg_z_verified
#print axioms alg_ua_verified
#print axioms alg_va_verified
#print axioms alg_newa_verified
#print axioms alg_outa_verified
#print axioms alg_crossa_verified
#print axioms alg_beforea_verified
#print axioms alg_mida_verified
#print axioms alg_finala_verified
#print axioms alg_framea_verified
#print axioms alg_origa_verified
#print axioms alg_cuta_verified
#print axioms alg_endbita_verified
#print axioms alg_framebita_verified
#print axioms alg_ub_verified
#print axioms alg_vb_verified
#print axioms alg_newb_verified
#print axioms alg_outb_verified
#print axioms alg_crossb_verified
#print axioms alg_beforeb_verified
#print axioms alg_midb_verified
#print axioms alg_finalb_verified
#print axioms alg_frameb_verified
#print axioms alg_origb_verified
#print axioms alg_cutb_verified
#print axioms alg_endbitb_verified
#print axioms alg_framebitb_verified
#print axioms alg_uc_verified
#print axioms alg_vc_verified
#print axioms alg_newc_verified
#print axioms alg_outc_verified
#print axioms alg_crossc_verified
#print axioms alg_beforec_verified
#print axioms alg_midc_verified
#print axioms alg_finalc_verified
#print axioms alg_framec_verified
#print axioms alg_origc_verified
#print axioms alg_cutc_verified
#print axioms alg_endbitc_verified
#print axioms alg_framebitc_verified
#print axioms alg_ud_verified
#print axioms alg_vd_verified
#print axioms alg_newd_verified
#print axioms alg_outd_verified
#print axioms alg_crossd_verified
#print axioms alg_befored_verified
#print axioms alg_midd_verified
#print axioms alg_finald_verified
#print axioms alg_framed_verified
#print axioms alg_origd_verified
#print axioms alg_cutd_verified
#print axioms alg_endbitd_verified
#print axioms alg_framebitd_verified
#print axioms alg_ue_verified
#print axioms alg_ve_verified
#print axioms alg_newe_verified
#print axioms alg_oute_verified
#print axioms alg_crosse_verified
#print axioms alg_beforee_verified
#print axioms alg_mide_verified
#print axioms alg_finale_verified
#print axioms alg_framee_verified
#print axioms alg_orige_verified
#print axioms alg_cute_verified
#print axioms alg_endbite_verified
#print axioms alg_framebite_verified
#print axioms alg_uf_verified
#print axioms alg_vf_verified
#print axioms alg_newf_verified
#print axioms alg_outf_verified
#print axioms alg_crossf_verified
#print axioms alg_beforef_verified
#print axioms alg_midf_verified
#print axioms alg_finalf_verified
#print axioms alg_framef_verified
#print axioms alg_origf_verified
#print axioms alg_cutf_verified
#print axioms alg_endbitf_verified
#print axioms alg_framebitf_verified
#print axioms alg_ug_verified
#print axioms alg_vg_verified
#print axioms alg_newg_verified
#print axioms alg_outg_verified
#print axioms alg_crossg_verified
#print axioms alg_beforeg_verified
#print axioms alg_midg_verified
#print axioms alg_finalg_verified
#print axioms alg_frameg_verified
#print axioms alg_origg_verified
#print axioms alg_cutg_verified
#print axioms alg_endbitg_verified
#print axioms alg_framebitg_verified
#print axioms alg_uh_verified
#print axioms alg_vh_verified
#print axioms alg_newh_verified
#print axioms alg_outh_verified
#print axioms alg_crossh_verified
#print axioms alg_beforeh_verified
#print axioms alg_midh_verified
#print axioms alg_finalh_verified
#print axioms alg_frameh_verified
#print axioms alg_origh_verified
#print axioms alg_cuth_verified
#print axioms alg_endbith_verified
#print axioms alg_framebith_verified
#print axioms alg_ui_verified
#print axioms alg_vi_verified
#print axioms alg_newi_verified
#print axioms alg_outi_verified
#print axioms alg_crossi_verified
#print axioms alg_beforei_verified
#print axioms alg_midi_verified
#print axioms alg_finali_verified
#print axioms alg_framei_verified
#print axioms alg_origi_verified
#print axioms alg_cuti_verified
#print axioms alg_endbiti_verified
#print axioms alg_framebiti_verified
#print axioms j_0_covers_proved
#print axioms j_1_covers_proved
#print axioms j_2_covers_refuted
#print axioms j_3_covers_proved
end Cert_Fusion
