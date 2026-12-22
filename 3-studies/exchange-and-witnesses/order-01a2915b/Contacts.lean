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

def alg_da : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ua (ObeliskDictionary.turnProfile modelD alg_va alg_r))
theorem alg_da_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_da) = [false, false, false, true] := by decide

def alg_ga : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ua (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD alg_r alg_va) alg_r))
theorem alg_ga_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ga) = [false, false, false, true] := by decide

def alg_lefta : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ua alg_va)
theorem alg_lefta_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_lefta) = [false, false, false, true] := by decide

def alg_righta : Fin 4 → Bool := alg_ua
theorem alg_righta_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_righta) = [false, false, false, true] := by decide

def alg_presa : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_lefta (ObeliskDictionary.turnProfile modelD alg_righta alg_r))
theorem alg_presa_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_presa) = [false, false, false, true] := by decide

def alg_totouta : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_da) alg_r)
theorem alg_totouta_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_totouta) = [false, false, false, false] := by decide

def alg_totta : Bool := (ObeliskDictionary.pairD modelD alg_t alg_totouta)
theorem alg_totta_verified : alg_totta = false := by decide

def alg_totsa : Bool := (ObeliskDictionary.pairD modelD alg_s alg_totouta)
theorem alg_totsa_verified : alg_totsa = false := by decide

def alg_twouta : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_ga) alg_r)
theorem alg_twouta_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_twouta) = [false, false, false, false] := by decide

def alg_twta : Bool := (ObeliskDictionary.pairD modelD alg_t alg_twouta)
theorem alg_twta_verified : alg_twta = false := by decide

def alg_twsa : Bool := (ObeliskDictionary.pairD modelD alg_s alg_twouta)
theorem alg_twsa_verified : alg_twsa = false := by decide

def alg_crossouta : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_lefta) alg_r)
theorem alg_crossouta_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_crossouta) = [false, false, false, false] := by decide

def alg_crossta : Bool := (ObeliskDictionary.pairD modelD alg_t alg_crossouta)
theorem alg_crossta_verified : alg_crossta = false := by decide

def alg_crosssa : Bool := (ObeliskDictionary.pairD modelD alg_s alg_crossouta)
theorem alg_crosssa_verified : alg_crosssa = false := by decide

def alg_afterouta : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_lefta (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD alg_r alg_righta) alg_r))) alg_r)
theorem alg_afterouta_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_afterouta) = [false, false, false, false] := by decide

def alg_afterta : Bool := (ObeliskDictionary.pairD modelD alg_t alg_afterouta)
theorem alg_afterta_verified : alg_afterta = false := by decide

def alg_aftersa : Bool := (ObeliskDictionary.pairD modelD alg_s alg_afterouta)
theorem alg_aftersa_verified : alg_aftersa = false := by decide

def alg_keepouta : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_presa) alg_r)
theorem alg_keepouta_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_keepouta) = [false, false, false, false] := by decide

def alg_keepta : Bool := (ObeliskDictionary.pairD modelD alg_t alg_keepouta)
theorem alg_keepta_verified : alg_keepta = false := by decide

def alg_keepsa : Bool := (ObeliskDictionary.pairD modelD alg_s alg_keepouta)
theorem alg_keepsa_verified : alg_keepsa = false := by decide

def alg_ub : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r)
theorem alg_ub_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ub) = [false, false, false, true] := by decide

def alg_vb : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r)
theorem alg_vb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_vb) = [true, true, true, false] := by decide

def alg_db : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ub (ObeliskDictionary.turnProfile modelD alg_vb alg_r))
theorem alg_db_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_db) = [true, true, true, false] := by decide

def alg_gb : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ub (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD alg_r alg_vb) alg_r))
theorem alg_gb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_gb) = [true, true, true, true] := by decide

def alg_leftb : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ub alg_vb)
theorem alg_leftb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_leftb) = [true, true, true, true] := by decide

def alg_rightb : Fin 4 → Bool := alg_ub
theorem alg_rightb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rightb) = [false, false, false, true] := by decide

def alg_presb : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_leftb (ObeliskDictionary.turnProfile modelD alg_rightb alg_r))
theorem alg_presb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_presb) = [true, true, true, false] := by decide

def alg_totoutb : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_db) alg_r)
theorem alg_totoutb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_totoutb) = [true, true, true, false] := by decide

def alg_tottb : Bool := (ObeliskDictionary.pairD modelD alg_t alg_totoutb)
theorem alg_tottb_verified : alg_tottb = false := by decide

def alg_totsb : Bool := (ObeliskDictionary.pairD modelD alg_s alg_totoutb)
theorem alg_totsb_verified : alg_totsb = true := by decide

def alg_twoutb : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_gb) alg_r)
theorem alg_twoutb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_twoutb) = [true, true, true, true] := by decide

def alg_twtb : Bool := (ObeliskDictionary.pairD modelD alg_t alg_twoutb)
theorem alg_twtb_verified : alg_twtb = true := by decide

def alg_twsb : Bool := (ObeliskDictionary.pairD modelD alg_s alg_twoutb)
theorem alg_twsb_verified : alg_twsb = false := by decide

def alg_crossoutb : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_leftb) alg_r)
theorem alg_crossoutb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_crossoutb) = [true, true, true, true] := by decide

def alg_crosstb : Bool := (ObeliskDictionary.pairD modelD alg_t alg_crossoutb)
theorem alg_crosstb_verified : alg_crosstb = true := by decide

def alg_crosssb : Bool := (ObeliskDictionary.pairD modelD alg_s alg_crossoutb)
theorem alg_crosssb_verified : alg_crosssb = false := by decide

def alg_afteroutb : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_leftb (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD alg_r alg_rightb) alg_r))) alg_r)
theorem alg_afteroutb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_afteroutb) = [true, true, true, false] := by decide

def alg_aftertb : Bool := (ObeliskDictionary.pairD modelD alg_t alg_afteroutb)
theorem alg_aftertb_verified : alg_aftertb = false := by decide

def alg_aftersb : Bool := (ObeliskDictionary.pairD modelD alg_s alg_afteroutb)
theorem alg_aftersb_verified : alg_aftersb = true := by decide

def alg_keepoutb : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_presb) alg_r)
theorem alg_keepoutb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_keepoutb) = [true, true, true, false] := by decide

def alg_keeptb : Bool := (ObeliskDictionary.pairD modelD alg_t alg_keepoutb)
theorem alg_keeptb_verified : alg_keeptb = false := by decide

def alg_keepsb : Bool := (ObeliskDictionary.pairD modelD alg_s alg_keepoutb)
theorem alg_keepsb_verified : alg_keepsb = true := by decide

def alg_uc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r)
theorem alg_uc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_uc) = [false, false, false, true] := by decide

def alg_vc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r)
theorem alg_vc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_vc) = [true, true, true, true] := by decide

def alg_dc : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_uc (ObeliskDictionary.turnProfile modelD alg_vc alg_r))
theorem alg_dc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dc) = [true, true, true, true] := by decide

def alg_gc : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_uc (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD alg_r alg_vc) alg_r))
theorem alg_gc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_gc) = [true, true, true, false] := by decide

def alg_leftc : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_uc alg_vc)
theorem alg_leftc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_leftc) = [true, true, true, false] := by decide

def alg_rightc : Fin 4 → Bool := alg_uc
theorem alg_rightc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rightc) = [false, false, false, true] := by decide

def alg_presc : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_leftc (ObeliskDictionary.turnProfile modelD alg_rightc alg_r))
theorem alg_presc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_presc) = [true, true, true, true] := by decide

def alg_totoutc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_dc) alg_r)
theorem alg_totoutc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_totoutc) = [true, true, true, true] := by decide

def alg_tottc : Bool := (ObeliskDictionary.pairD modelD alg_t alg_totoutc)
theorem alg_tottc_verified : alg_tottc = true := by decide

def alg_totsc : Bool := (ObeliskDictionary.pairD modelD alg_s alg_totoutc)
theorem alg_totsc_verified : alg_totsc = false := by decide

def alg_twoutc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_gc) alg_r)
theorem alg_twoutc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_twoutc) = [true, true, true, false] := by decide

def alg_twtc : Bool := (ObeliskDictionary.pairD modelD alg_t alg_twoutc)
theorem alg_twtc_verified : alg_twtc = false := by decide

def alg_twsc : Bool := (ObeliskDictionary.pairD modelD alg_s alg_twoutc)
theorem alg_twsc_verified : alg_twsc = true := by decide

def alg_crossoutc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_leftc) alg_r)
theorem alg_crossoutc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_crossoutc) = [true, true, true, false] := by decide

def alg_crosstc : Bool := (ObeliskDictionary.pairD modelD alg_t alg_crossoutc)
theorem alg_crosstc_verified : alg_crosstc = false := by decide

def alg_crosssc : Bool := (ObeliskDictionary.pairD modelD alg_s alg_crossoutc)
theorem alg_crosssc_verified : alg_crosssc = true := by decide

def alg_afteroutc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_leftc (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD alg_r alg_rightc) alg_r))) alg_r)
theorem alg_afteroutc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_afteroutc) = [true, true, true, true] := by decide

def alg_aftertc : Bool := (ObeliskDictionary.pairD modelD alg_t alg_afteroutc)
theorem alg_aftertc_verified : alg_aftertc = true := by decide

def alg_aftersc : Bool := (ObeliskDictionary.pairD modelD alg_s alg_afteroutc)
theorem alg_aftersc_verified : alg_aftersc = false := by decide

def alg_keepoutc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_presc) alg_r)
theorem alg_keepoutc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_keepoutc) = [true, true, true, true] := by decide

def alg_keeptc : Bool := (ObeliskDictionary.pairD modelD alg_t alg_keepoutc)
theorem alg_keeptc_verified : alg_keeptc = true := by decide

def alg_keepsc : Bool := (ObeliskDictionary.pairD modelD alg_s alg_keepoutc)
theorem alg_keepsc_verified : alg_keepsc = false := by decide

def alg_ud : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r)
theorem alg_ud_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ud) = [true, true, true, false] := by decide

def alg_vd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r)
theorem alg_vd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_vd) = [false, false, false, true] := by decide

def alg_dd : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ud (ObeliskDictionary.turnProfile modelD alg_vd alg_r))
theorem alg_dd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dd) = [true, true, true, true] := by decide

def alg_gd : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ud (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD alg_r alg_vd) alg_r))
theorem alg_gd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_gd) = [true, true, true, true] := by decide

def alg_leftd : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ud alg_vd)
theorem alg_leftd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_leftd) = [true, true, true, true] := by decide

def alg_rightd : Fin 4 → Bool := alg_ud
theorem alg_rightd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rightd) = [true, true, true, false] := by decide

def alg_presd : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_leftd (ObeliskDictionary.turnProfile modelD alg_rightd alg_r))
theorem alg_presd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_presd) = [true, true, true, true] := by decide

def alg_totoutd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_dd) alg_r)
theorem alg_totoutd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_totoutd) = [true, true, true, true] := by decide

def alg_tottd : Bool := (ObeliskDictionary.pairD modelD alg_t alg_totoutd)
theorem alg_tottd_verified : alg_tottd = true := by decide

def alg_totsd : Bool := (ObeliskDictionary.pairD modelD alg_s alg_totoutd)
theorem alg_totsd_verified : alg_totsd = false := by decide

def alg_twoutd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_gd) alg_r)
theorem alg_twoutd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_twoutd) = [true, true, true, true] := by decide

def alg_twtd : Bool := (ObeliskDictionary.pairD modelD alg_t alg_twoutd)
theorem alg_twtd_verified : alg_twtd = true := by decide

def alg_twsd : Bool := (ObeliskDictionary.pairD modelD alg_s alg_twoutd)
theorem alg_twsd_verified : alg_twsd = false := by decide

def alg_crossoutd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_leftd) alg_r)
theorem alg_crossoutd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_crossoutd) = [true, true, true, true] := by decide

def alg_crosstd : Bool := (ObeliskDictionary.pairD modelD alg_t alg_crossoutd)
theorem alg_crosstd_verified : alg_crosstd = true := by decide

def alg_crosssd : Bool := (ObeliskDictionary.pairD modelD alg_s alg_crossoutd)
theorem alg_crosssd_verified : alg_crosssd = false := by decide

def alg_afteroutd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_leftd (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD alg_r alg_rightd) alg_r))) alg_r)
theorem alg_afteroutd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_afteroutd) = [false, false, false, false] := by decide

def alg_aftertd : Bool := (ObeliskDictionary.pairD modelD alg_t alg_afteroutd)
theorem alg_aftertd_verified : alg_aftertd = false := by decide

def alg_aftersd : Bool := (ObeliskDictionary.pairD modelD alg_s alg_afteroutd)
theorem alg_aftersd_verified : alg_aftersd = false := by decide

def alg_keepoutd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_presd) alg_r)
theorem alg_keepoutd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_keepoutd) = [true, true, true, true] := by decide

def alg_keeptd : Bool := (ObeliskDictionary.pairD modelD alg_t alg_keepoutd)
theorem alg_keeptd_verified : alg_keeptd = true := by decide

def alg_keepsd : Bool := (ObeliskDictionary.pairD modelD alg_s alg_keepoutd)
theorem alg_keepsd_verified : alg_keepsd = false := by decide

def alg_ue : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r)
theorem alg_ue_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ue) = [true, true, true, false] := by decide

def alg_ve : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r)
theorem alg_ve_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ve) = [true, true, true, false] := by decide

def alg_de : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ue (ObeliskDictionary.turnProfile modelD alg_ve alg_r))
theorem alg_de_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_de) = [false, false, false, true] := by decide

def alg_ge : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ue (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD alg_r alg_ve) alg_r))
theorem alg_ge_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ge) = [true, true, true, false] := by decide

def alg_lefte : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ue alg_ve)
theorem alg_lefte_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_lefte) = [true, true, true, false] := by decide

def alg_righte : Fin 4 → Bool := alg_ue
theorem alg_righte_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_righte) = [true, true, true, false] := by decide

def alg_prese : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_lefte (ObeliskDictionary.turnProfile modelD alg_righte alg_r))
theorem alg_prese_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_prese) = [false, false, false, true] := by decide

def alg_totoute : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_de) alg_r)
theorem alg_totoute_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_totoute) = [false, false, false, false] := by decide

def alg_totte : Bool := (ObeliskDictionary.pairD modelD alg_t alg_totoute)
theorem alg_totte_verified : alg_totte = false := by decide

def alg_totse : Bool := (ObeliskDictionary.pairD modelD alg_s alg_totoute)
theorem alg_totse_verified : alg_totse = false := by decide

def alg_twoute : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_ge) alg_r)
theorem alg_twoute_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_twoute) = [true, true, true, false] := by decide

def alg_twte : Bool := (ObeliskDictionary.pairD modelD alg_t alg_twoute)
theorem alg_twte_verified : alg_twte = false := by decide

def alg_twse : Bool := (ObeliskDictionary.pairD modelD alg_s alg_twoute)
theorem alg_twse_verified : alg_twse = true := by decide

def alg_crossoute : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_lefte) alg_r)
theorem alg_crossoute_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_crossoute) = [true, true, true, false] := by decide

def alg_crosste : Bool := (ObeliskDictionary.pairD modelD alg_t alg_crossoute)
theorem alg_crosste_verified : alg_crosste = false := by decide

def alg_crossse : Bool := (ObeliskDictionary.pairD modelD alg_s alg_crossoute)
theorem alg_crossse_verified : alg_crossse = true := by decide

def alg_afteroute : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_lefte (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD alg_r alg_righte) alg_r))) alg_r)
theorem alg_afteroute_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_afteroute) = [true, true, true, false] := by decide

def alg_afterte : Bool := (ObeliskDictionary.pairD modelD alg_t alg_afteroute)
theorem alg_afterte_verified : alg_afterte = false := by decide

def alg_afterse : Bool := (ObeliskDictionary.pairD modelD alg_s alg_afteroute)
theorem alg_afterse_verified : alg_afterse = true := by decide

def alg_keepoute : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_prese) alg_r)
theorem alg_keepoute_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_keepoute) = [false, false, false, false] := by decide

def alg_keepte : Bool := (ObeliskDictionary.pairD modelD alg_t alg_keepoute)
theorem alg_keepte_verified : alg_keepte = false := by decide

def alg_keepse : Bool := (ObeliskDictionary.pairD modelD alg_s alg_keepoute)
theorem alg_keepse_verified : alg_keepse = false := by decide

def alg_uf : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r)
theorem alg_uf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_uf) = [true, true, true, false] := by decide

def alg_vf : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r)
theorem alg_vf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_vf) = [true, true, true, true] := by decide

def alg_df : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_uf (ObeliskDictionary.turnProfile modelD alg_vf alg_r))
theorem alg_df_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_df) = [true, true, true, false] := by decide

def alg_gf : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_uf (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD alg_r alg_vf) alg_r))
theorem alg_gf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_gf) = [false, false, false, true] := by decide

def alg_leftf : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_uf alg_vf)
theorem alg_leftf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_leftf) = [false, false, false, true] := by decide

def alg_rightf : Fin 4 → Bool := alg_uf
theorem alg_rightf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rightf) = [true, true, true, false] := by decide

def alg_presf : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_leftf (ObeliskDictionary.turnProfile modelD alg_rightf alg_r))
theorem alg_presf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_presf) = [true, true, true, false] := by decide

def alg_totoutf : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_df) alg_r)
theorem alg_totoutf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_totoutf) = [true, true, true, false] := by decide

def alg_tottf : Bool := (ObeliskDictionary.pairD modelD alg_t alg_totoutf)
theorem alg_tottf_verified : alg_tottf = false := by decide

def alg_totsf : Bool := (ObeliskDictionary.pairD modelD alg_s alg_totoutf)
theorem alg_totsf_verified : alg_totsf = true := by decide

def alg_twoutf : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_gf) alg_r)
theorem alg_twoutf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_twoutf) = [false, false, false, false] := by decide

def alg_twtf : Bool := (ObeliskDictionary.pairD modelD alg_t alg_twoutf)
theorem alg_twtf_verified : alg_twtf = false := by decide

def alg_twsf : Bool := (ObeliskDictionary.pairD modelD alg_s alg_twoutf)
theorem alg_twsf_verified : alg_twsf = false := by decide

def alg_crossoutf : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_leftf) alg_r)
theorem alg_crossoutf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_crossoutf) = [false, false, false, false] := by decide

def alg_crosstf : Bool := (ObeliskDictionary.pairD modelD alg_t alg_crossoutf)
theorem alg_crosstf_verified : alg_crosstf = false := by decide

def alg_crosssf : Bool := (ObeliskDictionary.pairD modelD alg_s alg_crossoutf)
theorem alg_crosssf_verified : alg_crosssf = false := by decide

def alg_afteroutf : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_leftf (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD alg_r alg_rightf) alg_r))) alg_r)
theorem alg_afteroutf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_afteroutf) = [true, true, true, true] := by decide

def alg_aftertf : Bool := (ObeliskDictionary.pairD modelD alg_t alg_afteroutf)
theorem alg_aftertf_verified : alg_aftertf = true := by decide

def alg_aftersf : Bool := (ObeliskDictionary.pairD modelD alg_s alg_afteroutf)
theorem alg_aftersf_verified : alg_aftersf = false := by decide

def alg_keepoutf : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_presf) alg_r)
theorem alg_keepoutf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_keepoutf) = [true, true, true, false] := by decide

def alg_keeptf : Bool := (ObeliskDictionary.pairD modelD alg_t alg_keepoutf)
theorem alg_keeptf_verified : alg_keeptf = false := by decide

def alg_keepsf : Bool := (ObeliskDictionary.pairD modelD alg_s alg_keepoutf)
theorem alg_keepsf_verified : alg_keepsf = true := by decide

def alg_ug : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r)
theorem alg_ug_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ug) = [true, true, true, true] := by decide

def alg_vg : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r)
theorem alg_vg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_vg) = [false, false, false, true] := by decide

def alg_dg : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ug (ObeliskDictionary.turnProfile modelD alg_vg alg_r))
theorem alg_dg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dg) = [true, true, true, false] := by decide

def alg_gg : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ug (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD alg_r alg_vg) alg_r))
theorem alg_gg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_gg) = [true, true, true, false] := by decide

def alg_leftg : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ug alg_vg)
theorem alg_leftg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_leftg) = [true, true, true, false] := by decide

def alg_rightg : Fin 4 → Bool := alg_ug
theorem alg_rightg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rightg) = [true, true, true, true] := by decide

def alg_presg : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_leftg (ObeliskDictionary.turnProfile modelD alg_rightg alg_r))
theorem alg_presg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_presg) = [true, true, true, false] := by decide

def alg_totoutg : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_dg) alg_r)
theorem alg_totoutg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_totoutg) = [true, true, true, false] := by decide

def alg_tottg : Bool := (ObeliskDictionary.pairD modelD alg_t alg_totoutg)
theorem alg_tottg_verified : alg_tottg = false := by decide

def alg_totsg : Bool := (ObeliskDictionary.pairD modelD alg_s alg_totoutg)
theorem alg_totsg_verified : alg_totsg = true := by decide

def alg_twoutg : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_gg) alg_r)
theorem alg_twoutg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_twoutg) = [true, true, true, false] := by decide

def alg_twtg : Bool := (ObeliskDictionary.pairD modelD alg_t alg_twoutg)
theorem alg_twtg_verified : alg_twtg = false := by decide

def alg_twsg : Bool := (ObeliskDictionary.pairD modelD alg_s alg_twoutg)
theorem alg_twsg_verified : alg_twsg = true := by decide

def alg_crossoutg : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_leftg) alg_r)
theorem alg_crossoutg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_crossoutg) = [true, true, true, false] := by decide

def alg_crosstg : Bool := (ObeliskDictionary.pairD modelD alg_t alg_crossoutg)
theorem alg_crosstg_verified : alg_crosstg = false := by decide

def alg_crosssg : Bool := (ObeliskDictionary.pairD modelD alg_s alg_crossoutg)
theorem alg_crosssg_verified : alg_crosssg = true := by decide

def alg_afteroutg : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_leftg (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD alg_r alg_rightg) alg_r))) alg_r)
theorem alg_afteroutg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_afteroutg) = [false, false, false, false] := by decide

def alg_aftertg : Bool := (ObeliskDictionary.pairD modelD alg_t alg_afteroutg)
theorem alg_aftertg_verified : alg_aftertg = false := by decide

def alg_aftersg : Bool := (ObeliskDictionary.pairD modelD alg_s alg_afteroutg)
theorem alg_aftersg_verified : alg_aftersg = false := by decide

def alg_keepoutg : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_presg) alg_r)
theorem alg_keepoutg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_keepoutg) = [true, true, true, false] := by decide

def alg_keeptg : Bool := (ObeliskDictionary.pairD modelD alg_t alg_keepoutg)
theorem alg_keeptg_verified : alg_keeptg = false := by decide

def alg_keepsg : Bool := (ObeliskDictionary.pairD modelD alg_s alg_keepoutg)
theorem alg_keepsg_verified : alg_keepsg = true := by decide

def alg_uh : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r)
theorem alg_uh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_uh) = [true, true, true, true] := by decide

def alg_vh : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r)
theorem alg_vh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_vh) = [true, true, true, false] := by decide

def alg_dh : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_uh (ObeliskDictionary.turnProfile modelD alg_vh alg_r))
theorem alg_dh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dh) = [true, true, true, true] := by decide

def alg_gh : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_uh (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD alg_r alg_vh) alg_r))
theorem alg_gh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_gh) = [false, false, false, true] := by decide

def alg_lefth : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_uh alg_vh)
theorem alg_lefth_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_lefth) = [false, false, false, true] := by decide

def alg_righth : Fin 4 → Bool := alg_uh
theorem alg_righth_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_righth) = [true, true, true, true] := by decide

def alg_presh : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_lefth (ObeliskDictionary.turnProfile modelD alg_righth alg_r))
theorem alg_presh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_presh) = [true, true, true, true] := by decide

def alg_totouth : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_dh) alg_r)
theorem alg_totouth_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_totouth) = [true, true, true, true] := by decide

def alg_totth : Bool := (ObeliskDictionary.pairD modelD alg_t alg_totouth)
theorem alg_totth_verified : alg_totth = true := by decide

def alg_totsh : Bool := (ObeliskDictionary.pairD modelD alg_s alg_totouth)
theorem alg_totsh_verified : alg_totsh = false := by decide

def alg_twouth : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_gh) alg_r)
theorem alg_twouth_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_twouth) = [false, false, false, false] := by decide

def alg_twth : Bool := (ObeliskDictionary.pairD modelD alg_t alg_twouth)
theorem alg_twth_verified : alg_twth = false := by decide

def alg_twsh : Bool := (ObeliskDictionary.pairD modelD alg_s alg_twouth)
theorem alg_twsh_verified : alg_twsh = false := by decide

def alg_crossouth : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_lefth) alg_r)
theorem alg_crossouth_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_crossouth) = [false, false, false, false] := by decide

def alg_crossth : Bool := (ObeliskDictionary.pairD modelD alg_t alg_crossouth)
theorem alg_crossth_verified : alg_crossth = false := by decide

def alg_crosssh : Bool := (ObeliskDictionary.pairD modelD alg_s alg_crossouth)
theorem alg_crosssh_verified : alg_crosssh = false := by decide

def alg_afterouth : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_lefth (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD alg_r alg_righth) alg_r))) alg_r)
theorem alg_afterouth_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_afterouth) = [true, true, true, false] := by decide

def alg_afterth : Bool := (ObeliskDictionary.pairD modelD alg_t alg_afterouth)
theorem alg_afterth_verified : alg_afterth = false := by decide

def alg_aftersh : Bool := (ObeliskDictionary.pairD modelD alg_s alg_afterouth)
theorem alg_aftersh_verified : alg_aftersh = true := by decide

def alg_keepouth : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_presh) alg_r)
theorem alg_keepouth_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_keepouth) = [true, true, true, true] := by decide

def alg_keepth : Bool := (ObeliskDictionary.pairD modelD alg_t alg_keepouth)
theorem alg_keepth_verified : alg_keepth = true := by decide

def alg_keepsh : Bool := (ObeliskDictionary.pairD modelD alg_s alg_keepouth)
theorem alg_keepsh_verified : alg_keepsh = false := by decide

def alg_ui : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r)
theorem alg_ui_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ui) = [true, true, true, true] := by decide

def alg_vi : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r)
theorem alg_vi_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_vi) = [true, true, true, true] := by decide

def alg_di : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ui (ObeliskDictionary.turnProfile modelD alg_vi alg_r))
theorem alg_di_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_di) = [false, false, false, true] := by decide

def alg_gi : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ui (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD alg_r alg_vi) alg_r))
theorem alg_gi_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_gi) = [true, true, true, true] := by decide

def alg_lefti : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ui alg_vi)
theorem alg_lefti_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_lefti) = [true, true, true, true] := by decide

def alg_righti : Fin 4 → Bool := alg_ui
theorem alg_righti_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_righti) = [true, true, true, true] := by decide

def alg_presi : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_lefti (ObeliskDictionary.turnProfile modelD alg_righti alg_r))
theorem alg_presi_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_presi) = [false, false, false, true] := by decide

def alg_totouti : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_di) alg_r)
theorem alg_totouti_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_totouti) = [false, false, false, false] := by decide

def alg_totti : Bool := (ObeliskDictionary.pairD modelD alg_t alg_totouti)
theorem alg_totti_verified : alg_totti = false := by decide

def alg_totsi : Bool := (ObeliskDictionary.pairD modelD alg_s alg_totouti)
theorem alg_totsi_verified : alg_totsi = false := by decide

def alg_twouti : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_gi) alg_r)
theorem alg_twouti_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_twouti) = [true, true, true, true] := by decide

def alg_twti : Bool := (ObeliskDictionary.pairD modelD alg_t alg_twouti)
theorem alg_twti_verified : alg_twti = true := by decide

def alg_twsi : Bool := (ObeliskDictionary.pairD modelD alg_s alg_twouti)
theorem alg_twsi_verified : alg_twsi = false := by decide

def alg_crossouti : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_lefti) alg_r)
theorem alg_crossouti_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_crossouti) = [true, true, true, true] := by decide

def alg_crossti : Bool := (ObeliskDictionary.pairD modelD alg_t alg_crossouti)
theorem alg_crossti_verified : alg_crossti = true := by decide

def alg_crosssi : Bool := (ObeliskDictionary.pairD modelD alg_s alg_crossouti)
theorem alg_crosssi_verified : alg_crosssi = false := by decide

def alg_afterouti : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_lefti (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD alg_r alg_righti) alg_r))) alg_r)
theorem alg_afterouti_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_afterouti) = [true, true, true, true] := by decide

def alg_afterti : Bool := (ObeliskDictionary.pairD modelD alg_t alg_afterouti)
theorem alg_afterti_verified : alg_afterti = true := by decide

def alg_aftersi : Bool := (ObeliskDictionary.pairD modelD alg_s alg_afterouti)
theorem alg_aftersi_verified : alg_aftersi = false := by decide

def alg_keepouti : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_presi) alg_r)
theorem alg_keepouti_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_keepouti) = [false, false, false, false] := by decide

def alg_keepti : Bool := (ObeliskDictionary.pairD modelD alg_t alg_keepouti)
theorem alg_keepti_verified : alg_keepti = false := by decide

def alg_keepsi : Bool := (ObeliskDictionary.pairD modelD alg_s alg_keepouti)
theorem alg_keepsi_verified : alg_keepsi = false := by decide

def read_totbits : List Nat := (ObeliskDictionary.packJointReadings [[(if alg_totsa then 1 else 0), (if alg_totsb then 1 else 0), (if alg_totsc then 1 else 0), (if alg_totsd then 1 else 0), (if alg_totse then 1 else 0), (if alg_totsf then 1 else 0), (if alg_totsg then 1 else 0), (if alg_totsh then 1 else 0), (if alg_totsi then 1 else 0)], [(if alg_totta then 1 else 0), (if alg_tottb then 1 else 0), (if alg_tottc then 1 else 0), (if alg_tottd then 1 else 0), (if alg_totte then 1 else 0), (if alg_tottf then 1 else 0), (if alg_tottg then 1 else 0), (if alg_totth then 1 else 0), (if alg_totti then 1 else 0)]] 9)

def read_twbits : List Nat := (ObeliskDictionary.packJointReadings [[(if alg_twsa then 1 else 0), (if alg_twsb then 1 else 0), (if alg_twsc then 1 else 0), (if alg_twsd then 1 else 0), (if alg_twse then 1 else 0), (if alg_twsf then 1 else 0), (if alg_twsg then 1 else 0), (if alg_twsh then 1 else 0), (if alg_twsi then 1 else 0)], [(if alg_twta then 1 else 0), (if alg_twtb then 1 else 0), (if alg_twtc then 1 else 0), (if alg_twtd then 1 else 0), (if alg_twte then 1 else 0), (if alg_twtf then 1 else 0), (if alg_twtg then 1 else 0), (if alg_twth then 1 else 0), (if alg_twti then 1 else 0)]] 9)

def read_crossbits : List Nat := (ObeliskDictionary.packJointReadings [[(if alg_crosssa then 1 else 0), (if alg_crosssb then 1 else 0), (if alg_crosssc then 1 else 0), (if alg_crosssd then 1 else 0), (if alg_crossse then 1 else 0), (if alg_crosssf then 1 else 0), (if alg_crosssg then 1 else 0), (if alg_crosssh then 1 else 0), (if alg_crosssi then 1 else 0)], [(if alg_crossta then 1 else 0), (if alg_crosstb then 1 else 0), (if alg_crosstc then 1 else 0), (if alg_crosstd then 1 else 0), (if alg_crosste then 1 else 0), (if alg_crosstf then 1 else 0), (if alg_crosstg then 1 else 0), (if alg_crossth then 1 else 0), (if alg_crossti then 1 else 0)]] 9)

def read_afterbits : List Nat := (ObeliskDictionary.packJointReadings [[(if alg_aftersa then 1 else 0), (if alg_aftersb then 1 else 0), (if alg_aftersc then 1 else 0), (if alg_aftersd then 1 else 0), (if alg_afterse then 1 else 0), (if alg_aftersf then 1 else 0), (if alg_aftersg then 1 else 0), (if alg_aftersh then 1 else 0), (if alg_aftersi then 1 else 0)], [(if alg_afterta then 1 else 0), (if alg_aftertb then 1 else 0), (if alg_aftertc then 1 else 0), (if alg_aftertd then 1 else 0), (if alg_afterte then 1 else 0), (if alg_aftertf then 1 else 0), (if alg_aftertg then 1 else 0), (if alg_afterth then 1 else 0), (if alg_afterti then 1 else 0)]] 9)

def read_keepbits : List Nat := (ObeliskDictionary.packJointReadings [[(if alg_keepsa then 1 else 0), (if alg_keepsb then 1 else 0), (if alg_keepsc then 1 else 0), (if alg_keepsd then 1 else 0), (if alg_keepse then 1 else 0), (if alg_keepsf then 1 else 0), (if alg_keepsg then 1 else 0), (if alg_keepsh then 1 else 0), (if alg_keepsi then 1 else 0)], [(if alg_keepta then 1 else 0), (if alg_keeptb then 1 else 0), (if alg_keeptc then 1 else 0), (if alg_keeptd then 1 else 0), (if alg_keepte then 1 else 0), (if alg_keeptf then 1 else 0), (if alg_keeptg then 1 else 0), (if alg_keepth then 1 else 0), (if alg_keepti then 1 else 0)]] 9)

def read_joint : List Nat := (ObeliskDictionary.packJointReadings [read_twbits, read_totbits] 9)

def read_replay : List Nat := (ObeliskDictionary.packJointReadings [read_twbits, read_afterbits] 9)

def r_0_list : List Nat := read_totbits
def r_0 (i : Fin 9) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := read_keepbits
def q_0 (i : Fin 9) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_proved : ObeliskUnified.Covers r_0 q_0 := (fibre_iff r_0 q_0).mp (checkFibre_sound rfl)

def r_1_list : List Nat := read_keepbits
def r_1 (i : Fin 9) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := read_totbits
def q_1 (i : Fin 9) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def r_2_list : List Nat := read_twbits
def r_2 (i : Fin 9) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := read_afterbits
def q_2 (i : Fin 9) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 9)) (y := (⟨5, by decide⟩ : Fin 9)) rfl (by decide) ((fibre_iff r_2 q_2).mpr h)

def r_3_list : List Nat := read_totbits
def r_3 (i : Fin 9) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := read_twbits
def q_3 (i : Fin 9) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_refuted : ¬ ObeliskUnified.Covers r_3 q_3 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 9)) (y := (⟨4, by decide⟩ : Fin 9)) rfl (by decide) ((fibre_iff r_3 q_3).mpr h)

def r_4_list : List Nat := read_joint
def r_4 (i : Fin 9) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8]
def q_4 (i : Fin 9) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_proved : ObeliskUnified.Covers r_4 q_4 := (fibre_iff r_4 q_4).mp (checkFibre_sound rfl)

def r_5_list : List Nat := read_replay
def r_5 (i : Fin 9) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8]
def q_5 (i : Fin 9) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_proved : ObeliskUnified.Covers r_5 q_5 := (fibre_iff r_5 q_5).mp (checkFibre_sound rfl)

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
#print axioms alg_da_verified
#print axioms alg_ga_verified
#print axioms alg_lefta_verified
#print axioms alg_righta_verified
#print axioms alg_presa_verified
#print axioms alg_totouta_verified
#print axioms alg_totta_verified
#print axioms alg_totsa_verified
#print axioms alg_twouta_verified
#print axioms alg_twta_verified
#print axioms alg_twsa_verified
#print axioms alg_crossouta_verified
#print axioms alg_crossta_verified
#print axioms alg_crosssa_verified
#print axioms alg_afterouta_verified
#print axioms alg_afterta_verified
#print axioms alg_aftersa_verified
#print axioms alg_keepouta_verified
#print axioms alg_keepta_verified
#print axioms alg_keepsa_verified
#print axioms alg_ub_verified
#print axioms alg_vb_verified
#print axioms alg_db_verified
#print axioms alg_gb_verified
#print axioms alg_leftb_verified
#print axioms alg_rightb_verified
#print axioms alg_presb_verified
#print axioms alg_totoutb_verified
#print axioms alg_tottb_verified
#print axioms alg_totsb_verified
#print axioms alg_twoutb_verified
#print axioms alg_twtb_verified
#print axioms alg_twsb_verified
#print axioms alg_crossoutb_verified
#print axioms alg_crosstb_verified
#print axioms alg_crosssb_verified
#print axioms alg_afteroutb_verified
#print axioms alg_aftertb_verified
#print axioms alg_aftersb_verified
#print axioms alg_keepoutb_verified
#print axioms alg_keeptb_verified
#print axioms alg_keepsb_verified
#print axioms alg_uc_verified
#print axioms alg_vc_verified
#print axioms alg_dc_verified
#print axioms alg_gc_verified
#print axioms alg_leftc_verified
#print axioms alg_rightc_verified
#print axioms alg_presc_verified
#print axioms alg_totoutc_verified
#print axioms alg_tottc_verified
#print axioms alg_totsc_verified
#print axioms alg_twoutc_verified
#print axioms alg_twtc_verified
#print axioms alg_twsc_verified
#print axioms alg_crossoutc_verified
#print axioms alg_crosstc_verified
#print axioms alg_crosssc_verified
#print axioms alg_afteroutc_verified
#print axioms alg_aftertc_verified
#print axioms alg_aftersc_verified
#print axioms alg_keepoutc_verified
#print axioms alg_keeptc_verified
#print axioms alg_keepsc_verified
#print axioms alg_ud_verified
#print axioms alg_vd_verified
#print axioms alg_dd_verified
#print axioms alg_gd_verified
#print axioms alg_leftd_verified
#print axioms alg_rightd_verified
#print axioms alg_presd_verified
#print axioms alg_totoutd_verified
#print axioms alg_tottd_verified
#print axioms alg_totsd_verified
#print axioms alg_twoutd_verified
#print axioms alg_twtd_verified
#print axioms alg_twsd_verified
#print axioms alg_crossoutd_verified
#print axioms alg_crosstd_verified
#print axioms alg_crosssd_verified
#print axioms alg_afteroutd_verified
#print axioms alg_aftertd_verified
#print axioms alg_aftersd_verified
#print axioms alg_keepoutd_verified
#print axioms alg_keeptd_verified
#print axioms alg_keepsd_verified
#print axioms alg_ue_verified
#print axioms alg_ve_verified
#print axioms alg_de_verified
#print axioms alg_ge_verified
#print axioms alg_lefte_verified
#print axioms alg_righte_verified
#print axioms alg_prese_verified
#print axioms alg_totoute_verified
#print axioms alg_totte_verified
#print axioms alg_totse_verified
#print axioms alg_twoute_verified
#print axioms alg_twte_verified
#print axioms alg_twse_verified
#print axioms alg_crossoute_verified
#print axioms alg_crosste_verified
#print axioms alg_crossse_verified
#print axioms alg_afteroute_verified
#print axioms alg_afterte_verified
#print axioms alg_afterse_verified
#print axioms alg_keepoute_verified
#print axioms alg_keepte_verified
#print axioms alg_keepse_verified
#print axioms alg_uf_verified
#print axioms alg_vf_verified
#print axioms alg_df_verified
#print axioms alg_gf_verified
#print axioms alg_leftf_verified
#print axioms alg_rightf_verified
#print axioms alg_presf_verified
#print axioms alg_totoutf_verified
#print axioms alg_tottf_verified
#print axioms alg_totsf_verified
#print axioms alg_twoutf_verified
#print axioms alg_twtf_verified
#print axioms alg_twsf_verified
#print axioms alg_crossoutf_verified
#print axioms alg_crosstf_verified
#print axioms alg_crosssf_verified
#print axioms alg_afteroutf_verified
#print axioms alg_aftertf_verified
#print axioms alg_aftersf_verified
#print axioms alg_keepoutf_verified
#print axioms alg_keeptf_verified
#print axioms alg_keepsf_verified
#print axioms alg_ug_verified
#print axioms alg_vg_verified
#print axioms alg_dg_verified
#print axioms alg_gg_verified
#print axioms alg_leftg_verified
#print axioms alg_rightg_verified
#print axioms alg_presg_verified
#print axioms alg_totoutg_verified
#print axioms alg_tottg_verified
#print axioms alg_totsg_verified
#print axioms alg_twoutg_verified
#print axioms alg_twtg_verified
#print axioms alg_twsg_verified
#print axioms alg_crossoutg_verified
#print axioms alg_crosstg_verified
#print axioms alg_crosssg_verified
#print axioms alg_afteroutg_verified
#print axioms alg_aftertg_verified
#print axioms alg_aftersg_verified
#print axioms alg_keepoutg_verified
#print axioms alg_keeptg_verified
#print axioms alg_keepsg_verified
#print axioms alg_uh_verified
#print axioms alg_vh_verified
#print axioms alg_dh_verified
#print axioms alg_gh_verified
#print axioms alg_lefth_verified
#print axioms alg_righth_verified
#print axioms alg_presh_verified
#print axioms alg_totouth_verified
#print axioms alg_totth_verified
#print axioms alg_totsh_verified
#print axioms alg_twouth_verified
#print axioms alg_twth_verified
#print axioms alg_twsh_verified
#print axioms alg_crossouth_verified
#print axioms alg_crossth_verified
#print axioms alg_crosssh_verified
#print axioms alg_afterouth_verified
#print axioms alg_afterth_verified
#print axioms alg_aftersh_verified
#print axioms alg_keepouth_verified
#print axioms alg_keepth_verified
#print axioms alg_keepsh_verified
#print axioms alg_ui_verified
#print axioms alg_vi_verified
#print axioms alg_di_verified
#print axioms alg_gi_verified
#print axioms alg_lefti_verified
#print axioms alg_righti_verified
#print axioms alg_presi_verified
#print axioms alg_totouti_verified
#print axioms alg_totti_verified
#print axioms alg_totsi_verified
#print axioms alg_twouti_verified
#print axioms alg_twti_verified
#print axioms alg_twsi_verified
#print axioms alg_crossouti_verified
#print axioms alg_crossti_verified
#print axioms alg_crosssi_verified
#print axioms alg_afterouti_verified
#print axioms alg_afterti_verified
#print axioms alg_aftersi_verified
#print axioms alg_keepouti_verified
#print axioms alg_keepti_verified
#print axioms alg_keepsi_verified
#print axioms j_0_covers_proved
#print axioms j_1_covers_proved
#print axioms j_2_covers_refuted
#print axioms j_3_covers_refuted
#print axioms j_4_covers_proved
#print axioms j_5_covers_proved
end Cert_Fusion
