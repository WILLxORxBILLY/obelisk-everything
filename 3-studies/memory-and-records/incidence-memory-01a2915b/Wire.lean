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

def alg_actora : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_z)
theorem alg_actora_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_actora) = [false, false, false, false] := by decide

def alg_moda : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_actora alg_z)
theorem alg_moda_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_moda) = [false, false, false, false] := by decide

def alg_ua : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r)
theorem alg_ua_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ua) = [false, false, false, true] := by decide

def alg_va : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_moda) alg_r)
theorem alg_va_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_va) = [false, false, false, true] := by decide

def alg_rawa : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r)
theorem alg_rawa_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rawa) = [false, false, false, true] := by decide

def alg_respa : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ua (ObeliskDictionary.turnProfile modelD alg_rawa alg_r))
theorem alg_respa_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_respa) = [false, false, false, true] := by decide

def alg_betaa : Bool := (ObeliskDictionary.pairD modelD alg_t alg_respa)
theorem alg_betaa_verified : alg_betaa = true := by decide

def alg_firsta : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_ua alg_va))
theorem alg_firsta_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_firsta) = [false, false, false, true] := by decide

def alg_seconda : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_firsta alg_ua)
theorem alg_seconda_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_seconda) = [false, false, false, true] := by decide

def alg_ma : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_ua alg_va) alg_r)
theorem alg_ma_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ma) = [false, false, false, false] := by decide

def alg_na : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_seconda) alg_r)
theorem alg_na_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_na) = [false, false, false, false] := by decide

def alg_righta : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD alg_r alg_ma) alg_seconda)
theorem alg_righta_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_righta) = [false, false, false, true] := by decide

def alg_ba : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_righta) alg_r)
theorem alg_ba_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ba) = [false, false, false, false] := by decide

def alg_ga : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_ba (ObeliskDictionary.turnProfile modelD alg_r alg_ba))
theorem alg_ga_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ga) = [false, false, false, false] := by decide

def alg_aa : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ga alg_ma)
theorem alg_aa_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_aa) = [false, false, false, false] := by decide

def alg_msa : Bool := (ObeliskDictionary.pairD modelD alg_s alg_ma)
theorem alg_msa_verified : alg_msa = false := by decide

def alg_mta : Bool := (ObeliskDictionary.pairD modelD alg_t alg_ma)
theorem alg_mta_verified : alg_mta = false := by decide

def alg_nsa : Bool := (ObeliskDictionary.pairD modelD alg_s alg_na)
theorem alg_nsa_verified : alg_nsa = false := by decide

def alg_nta : Bool := (ObeliskDictionary.pairD modelD alg_t alg_na)
theorem alg_nta_verified : alg_nta = false := by decide

def alg_asa : Bool := (ObeliskDictionary.pairD modelD alg_s alg_aa)
theorem alg_asa_verified : alg_asa = false := by decide

def alg_ata : Bool := (ObeliskDictionary.pairD modelD alg_t alg_aa)
theorem alg_ata_verified : alg_ata = false := by decide

def alg_bsa : Bool := (ObeliskDictionary.pairD modelD alg_s alg_ba)
theorem alg_bsa_verified : alg_bsa = false := by decide

def alg_bta : Bool := (ObeliskDictionary.pairD modelD alg_t alg_ba)
theorem alg_bta_verified : alg_bta = false := by decide

def alg_actorb : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_z)
theorem alg_actorb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_actorb) = [false, false, false, false] := by decide

def alg_modb : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_actorb alg_t)
theorem alg_modb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_modb) = [true, true, true, false] := by decide

def alg_ub : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r)
theorem alg_ub_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ub) = [false, false, false, true] := by decide

def alg_vb : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_modb) alg_r)
theorem alg_vb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_vb) = [true, true, true, false] := by decide

def alg_rawb : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r)
theorem alg_rawb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rawb) = [true, true, true, false] := by decide

def alg_respb : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ub (ObeliskDictionary.turnProfile modelD alg_rawb alg_r))
theorem alg_respb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_respb) = [true, true, true, false] := by decide

def alg_betab : Bool := (ObeliskDictionary.pairD modelD alg_t alg_respb)
theorem alg_betab_verified : alg_betab = false := by decide

def alg_firstb : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_ub alg_vb))
theorem alg_firstb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_firstb) = [true, true, true, false] := by decide

def alg_secondb : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_firstb alg_ub)
theorem alg_secondb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_secondb) = [true, true, true, true] := by decide

def alg_mb : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_ub alg_vb) alg_r)
theorem alg_mb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_mb) = [true, true, true, false] := by decide

def alg_nb : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_secondb) alg_r)
theorem alg_nb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_nb) = [true, true, true, true] := by decide

def alg_rightb : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD alg_r alg_mb) alg_secondb)
theorem alg_rightb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rightb) = [true, true, true, true] := by decide

def alg_bb : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_rightb) alg_r)
theorem alg_bb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bb) = [true, true, true, true] := by decide

def alg_gb : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_bb (ObeliskDictionary.turnProfile modelD alg_r alg_bb))
theorem alg_gb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_gb) = [false, false, false, true] := by decide

def alg_ab : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_gb alg_mb)
theorem alg_ab_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ab) = [true, true, true, true] := by decide

def alg_msb : Bool := (ObeliskDictionary.pairD modelD alg_s alg_mb)
theorem alg_msb_verified : alg_msb = true := by decide

def alg_mtb : Bool := (ObeliskDictionary.pairD modelD alg_t alg_mb)
theorem alg_mtb_verified : alg_mtb = false := by decide

def alg_nsb : Bool := (ObeliskDictionary.pairD modelD alg_s alg_nb)
theorem alg_nsb_verified : alg_nsb = false := by decide

def alg_ntb : Bool := (ObeliskDictionary.pairD modelD alg_t alg_nb)
theorem alg_ntb_verified : alg_ntb = true := by decide

def alg_asb : Bool := (ObeliskDictionary.pairD modelD alg_s alg_ab)
theorem alg_asb_verified : alg_asb = false := by decide

def alg_atb : Bool := (ObeliskDictionary.pairD modelD alg_t alg_ab)
theorem alg_atb_verified : alg_atb = true := by decide

def alg_bsb : Bool := (ObeliskDictionary.pairD modelD alg_s alg_bb)
theorem alg_bsb_verified : alg_bsb = false := by decide

def alg_btb : Bool := (ObeliskDictionary.pairD modelD alg_t alg_bb)
theorem alg_btb_verified : alg_btb = true := by decide

def alg_actorc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_z)
theorem alg_actorc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_actorc) = [false, false, false, false] := by decide

def alg_modc : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_actorc alg_s)
theorem alg_modc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_modc) = [true, true, true, true] := by decide

def alg_uc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r)
theorem alg_uc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_uc) = [false, false, false, true] := by decide

def alg_vc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_modc) alg_r)
theorem alg_vc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_vc) = [true, true, true, true] := by decide

def alg_rawc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r)
theorem alg_rawc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rawc) = [true, true, true, true] := by decide

def alg_respc : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_uc (ObeliskDictionary.turnProfile modelD alg_rawc alg_r))
theorem alg_respc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_respc) = [true, true, true, true] := by decide

def alg_betac : Bool := (ObeliskDictionary.pairD modelD alg_t alg_respc)
theorem alg_betac_verified : alg_betac = true := by decide

def alg_firstc : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_uc alg_vc))
theorem alg_firstc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_firstc) = [true, true, true, true] := by decide

def alg_secondc : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_firstc alg_uc)
theorem alg_secondc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_secondc) = [true, true, true, false] := by decide

def alg_mc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_uc alg_vc) alg_r)
theorem alg_mc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_mc) = [true, true, true, true] := by decide

def alg_nc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_secondc) alg_r)
theorem alg_nc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_nc) = [true, true, true, false] := by decide

def alg_rightc : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD alg_r alg_mc) alg_secondc)
theorem alg_rightc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rightc) = [true, true, true, false] := by decide

def alg_bc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_rightc) alg_r)
theorem alg_bc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bc) = [true, true, true, false] := by decide

def alg_gc : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_bc (ObeliskDictionary.turnProfile modelD alg_r alg_bc))
theorem alg_gc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_gc) = [false, false, false, true] := by decide

def alg_ac : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_gc alg_mc)
theorem alg_ac_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ac) = [true, true, true, false] := by decide

def alg_msc : Bool := (ObeliskDictionary.pairD modelD alg_s alg_mc)
theorem alg_msc_verified : alg_msc = false := by decide

def alg_mtc : Bool := (ObeliskDictionary.pairD modelD alg_t alg_mc)
theorem alg_mtc_verified : alg_mtc = true := by decide

def alg_nsc : Bool := (ObeliskDictionary.pairD modelD alg_s alg_nc)
theorem alg_nsc_verified : alg_nsc = true := by decide

def alg_ntc : Bool := (ObeliskDictionary.pairD modelD alg_t alg_nc)
theorem alg_ntc_verified : alg_ntc = false := by decide

def alg_asc : Bool := (ObeliskDictionary.pairD modelD alg_s alg_ac)
theorem alg_asc_verified : alg_asc = true := by decide

def alg_atc : Bool := (ObeliskDictionary.pairD modelD alg_t alg_ac)
theorem alg_atc_verified : alg_atc = false := by decide

def alg_bsc : Bool := (ObeliskDictionary.pairD modelD alg_s alg_bc)
theorem alg_bsc_verified : alg_bsc = true := by decide

def alg_btc : Bool := (ObeliskDictionary.pairD modelD alg_t alg_bc)
theorem alg_btc_verified : alg_btc = false := by decide

def alg_actord : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_t)
theorem alg_actord_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_actord) = [false, false, false, true] := by decide

def alg_modd : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_actord alg_z)
theorem alg_modd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_modd) = [false, false, false, false] := by decide

def alg_ud : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r)
theorem alg_ud_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ud) = [true, true, true, false] := by decide

def alg_vd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_modd) alg_r)
theorem alg_vd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_vd) = [false, false, false, true] := by decide

def alg_rawd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r)
theorem alg_rawd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rawd) = [false, false, false, true] := by decide

def alg_respd : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ud (ObeliskDictionary.turnProfile modelD alg_rawd alg_r))
theorem alg_respd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_respd) = [true, true, true, true] := by decide

def alg_betad : Bool := (ObeliskDictionary.pairD modelD alg_t alg_respd)
theorem alg_betad_verified : alg_betad = true := by decide

def alg_firstd : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_ud alg_vd))
theorem alg_firstd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_firstd) = [true, true, true, false] := by decide

def alg_secondd : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_firstd alg_ud)
theorem alg_secondd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_secondd) = [true, true, true, false] := by decide

def alg_md : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_ud alg_vd) alg_r)
theorem alg_md_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_md) = [true, true, true, false] := by decide

def alg_nd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_secondd) alg_r)
theorem alg_nd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_nd) = [true, true, true, false] := by decide

def alg_rightd : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD alg_r alg_md) alg_secondd)
theorem alg_rightd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rightd) = [false, false, false, true] := by decide

def alg_bd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_rightd) alg_r)
theorem alg_bd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bd) = [false, false, false, false] := by decide

def alg_gd : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_bd (ObeliskDictionary.turnProfile modelD alg_r alg_bd))
theorem alg_gd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_gd) = [false, false, false, false] := by decide

def alg_ad : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_gd alg_md)
theorem alg_ad_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ad) = [true, true, true, false] := by decide

def alg_msd : Bool := (ObeliskDictionary.pairD modelD alg_s alg_md)
theorem alg_msd_verified : alg_msd = true := by decide

def alg_mtd : Bool := (ObeliskDictionary.pairD modelD alg_t alg_md)
theorem alg_mtd_verified : alg_mtd = false := by decide

def alg_nsd : Bool := (ObeliskDictionary.pairD modelD alg_s alg_nd)
theorem alg_nsd_verified : alg_nsd = true := by decide

def alg_ntd : Bool := (ObeliskDictionary.pairD modelD alg_t alg_nd)
theorem alg_ntd_verified : alg_ntd = false := by decide

def alg_asd : Bool := (ObeliskDictionary.pairD modelD alg_s alg_ad)
theorem alg_asd_verified : alg_asd = true := by decide

def alg_atd : Bool := (ObeliskDictionary.pairD modelD alg_t alg_ad)
theorem alg_atd_verified : alg_atd = false := by decide

def alg_bsd : Bool := (ObeliskDictionary.pairD modelD alg_s alg_bd)
theorem alg_bsd_verified : alg_bsd = false := by decide

def alg_btd : Bool := (ObeliskDictionary.pairD modelD alg_t alg_bd)
theorem alg_btd_verified : alg_btd = false := by decide

def alg_actore : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_t)
theorem alg_actore_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_actore) = [false, false, false, true] := by decide

def alg_mode : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_actore alg_t)
theorem alg_mode_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_mode) = [true, true, true, true] := by decide

def alg_ue : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r)
theorem alg_ue_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ue) = [true, true, true, false] := by decide

def alg_ve : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_mode) alg_r)
theorem alg_ve_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ve) = [true, true, true, true] := by decide

def alg_rawe : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r)
theorem alg_rawe_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rawe) = [true, true, true, false] := by decide

def alg_respe : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ue (ObeliskDictionary.turnProfile modelD alg_rawe alg_r))
theorem alg_respe_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_respe) = [false, false, false, true] := by decide

def alg_betae : Bool := (ObeliskDictionary.pairD modelD alg_t alg_respe)
theorem alg_betae_verified : alg_betae = true := by decide

def alg_firste : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_ue alg_ve))
theorem alg_firste_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_firste) = [false, false, false, true] := by decide

def alg_seconde : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_firste alg_ue)
theorem alg_seconde_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_seconde) = [true, true, true, true] := by decide

def alg_me : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_ue alg_ve) alg_r)
theorem alg_me_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_me) = [false, false, false, false] := by decide

def alg_ne : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_seconde) alg_r)
theorem alg_ne_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ne) = [true, true, true, true] := by decide

def alg_righte : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD alg_r alg_me) alg_seconde)
theorem alg_righte_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_righte) = [true, true, true, true] := by decide

def alg_be : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_righte) alg_r)
theorem alg_be_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_be) = [true, true, true, true] := by decide

def alg_ge : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_be (ObeliskDictionary.turnProfile modelD alg_r alg_be))
theorem alg_ge_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ge) = [false, false, false, true] := by decide

def alg_ae : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ge alg_me)
theorem alg_ae_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ae) = [false, false, false, false] := by decide

def alg_mse : Bool := (ObeliskDictionary.pairD modelD alg_s alg_me)
theorem alg_mse_verified : alg_mse = false := by decide

def alg_mte : Bool := (ObeliskDictionary.pairD modelD alg_t alg_me)
theorem alg_mte_verified : alg_mte = false := by decide

def alg_nse : Bool := (ObeliskDictionary.pairD modelD alg_s alg_ne)
theorem alg_nse_verified : alg_nse = false := by decide

def alg_nte : Bool := (ObeliskDictionary.pairD modelD alg_t alg_ne)
theorem alg_nte_verified : alg_nte = true := by decide

def alg_ase : Bool := (ObeliskDictionary.pairD modelD alg_s alg_ae)
theorem alg_ase_verified : alg_ase = false := by decide

def alg_ate : Bool := (ObeliskDictionary.pairD modelD alg_t alg_ae)
theorem alg_ate_verified : alg_ate = false := by decide

def alg_bse : Bool := (ObeliskDictionary.pairD modelD alg_s alg_be)
theorem alg_bse_verified : alg_bse = false := by decide

def alg_bte : Bool := (ObeliskDictionary.pairD modelD alg_t alg_be)
theorem alg_bte_verified : alg_bte = true := by decide

def alg_actorf : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_t)
theorem alg_actorf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_actorf) = [false, false, false, true] := by decide

def alg_modf : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_actorf alg_s)
theorem alg_modf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_modf) = [true, true, true, false] := by decide

def alg_uf : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r)
theorem alg_uf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_uf) = [true, true, true, false] := by decide

def alg_vf : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_modf) alg_r)
theorem alg_vf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_vf) = [true, true, true, false] := by decide

def alg_rawf : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r)
theorem alg_rawf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rawf) = [true, true, true, true] := by decide

def alg_respf : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_uf (ObeliskDictionary.turnProfile modelD alg_rawf alg_r))
theorem alg_respf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_respf) = [true, true, true, false] := by decide

def alg_betaf : Bool := (ObeliskDictionary.pairD modelD alg_t alg_respf)
theorem alg_betaf_verified : alg_betaf = false := by decide

def alg_firstf : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_uf alg_vf))
theorem alg_firstf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_firstf) = [true, true, true, true] := by decide

def alg_secondf : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_firstf alg_uf)
theorem alg_secondf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_secondf) = [false, false, false, true] := by decide

def alg_mf : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_uf alg_vf) alg_r)
theorem alg_mf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_mf) = [true, true, true, true] := by decide

def alg_nf : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_secondf) alg_r)
theorem alg_nf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_nf) = [false, false, false, false] := by decide

def alg_rightf : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD alg_r alg_mf) alg_secondf)
theorem alg_rightf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rightf) = [true, true, true, true] := by decide

def alg_bf : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_rightf) alg_r)
theorem alg_bf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bf) = [true, true, true, true] := by decide

def alg_gf : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_bf (ObeliskDictionary.turnProfile modelD alg_r alg_bf))
theorem alg_gf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_gf) = [false, false, false, true] := by decide

def alg_af : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_gf alg_mf)
theorem alg_af_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_af) = [true, true, true, false] := by decide

def alg_msf : Bool := (ObeliskDictionary.pairD modelD alg_s alg_mf)
theorem alg_msf_verified : alg_msf = false := by decide

def alg_mtf : Bool := (ObeliskDictionary.pairD modelD alg_t alg_mf)
theorem alg_mtf_verified : alg_mtf = true := by decide

def alg_nsf : Bool := (ObeliskDictionary.pairD modelD alg_s alg_nf)
theorem alg_nsf_verified : alg_nsf = false := by decide

def alg_ntf : Bool := (ObeliskDictionary.pairD modelD alg_t alg_nf)
theorem alg_ntf_verified : alg_ntf = false := by decide

def alg_asf : Bool := (ObeliskDictionary.pairD modelD alg_s alg_af)
theorem alg_asf_verified : alg_asf = true := by decide

def alg_atf : Bool := (ObeliskDictionary.pairD modelD alg_t alg_af)
theorem alg_atf_verified : alg_atf = false := by decide

def alg_bsf : Bool := (ObeliskDictionary.pairD modelD alg_s alg_bf)
theorem alg_bsf_verified : alg_bsf = false := by decide

def alg_btf : Bool := (ObeliskDictionary.pairD modelD alg_t alg_bf)
theorem alg_btf_verified : alg_btf = true := by decide

def alg_actorg : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_s)
theorem alg_actorg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_actorg) = [false, false, false, true] := by decide

def alg_modg : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_actorg alg_z)
theorem alg_modg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_modg) = [false, false, false, false] := by decide

def alg_ug : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r)
theorem alg_ug_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ug) = [true, true, true, true] := by decide

def alg_vg : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_modg) alg_r)
theorem alg_vg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_vg) = [false, false, false, true] := by decide

def alg_rawg : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r)
theorem alg_rawg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rawg) = [false, false, false, true] := by decide

def alg_respg : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ug (ObeliskDictionary.turnProfile modelD alg_rawg alg_r))
theorem alg_respg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_respg) = [true, true, true, false] := by decide

def alg_betag : Bool := (ObeliskDictionary.pairD modelD alg_t alg_respg)
theorem alg_betag_verified : alg_betag = false := by decide

def alg_firstg : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_ug alg_vg))
theorem alg_firstg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_firstg) = [true, true, true, true] := by decide

def alg_secondg : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_firstg alg_ug)
theorem alg_secondg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_secondg) = [true, true, true, true] := by decide

def alg_mg : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_ug alg_vg) alg_r)
theorem alg_mg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_mg) = [true, true, true, true] := by decide

def alg_ng : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_secondg) alg_r)
theorem alg_ng_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ng) = [true, true, true, true] := by decide

def alg_rightg : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD alg_r alg_mg) alg_secondg)
theorem alg_rightg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rightg) = [false, false, false, true] := by decide

def alg_bg : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_rightg) alg_r)
theorem alg_bg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bg) = [false, false, false, false] := by decide

def alg_gg : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_bg (ObeliskDictionary.turnProfile modelD alg_r alg_bg))
theorem alg_gg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_gg) = [false, false, false, false] := by decide

def alg_ag : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_gg alg_mg)
theorem alg_ag_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ag) = [true, true, true, true] := by decide

def alg_msg : Bool := (ObeliskDictionary.pairD modelD alg_s alg_mg)
theorem alg_msg_verified : alg_msg = false := by decide

def alg_mtg : Bool := (ObeliskDictionary.pairD modelD alg_t alg_mg)
theorem alg_mtg_verified : alg_mtg = true := by decide

def alg_nsg : Bool := (ObeliskDictionary.pairD modelD alg_s alg_ng)
theorem alg_nsg_verified : alg_nsg = false := by decide

def alg_ntg : Bool := (ObeliskDictionary.pairD modelD alg_t alg_ng)
theorem alg_ntg_verified : alg_ntg = true := by decide

def alg_asg : Bool := (ObeliskDictionary.pairD modelD alg_s alg_ag)
theorem alg_asg_verified : alg_asg = false := by decide

def alg_atg : Bool := (ObeliskDictionary.pairD modelD alg_t alg_ag)
theorem alg_atg_verified : alg_atg = true := by decide

def alg_bsg : Bool := (ObeliskDictionary.pairD modelD alg_s alg_bg)
theorem alg_bsg_verified : alg_bsg = false := by decide

def alg_btg : Bool := (ObeliskDictionary.pairD modelD alg_t alg_bg)
theorem alg_btg_verified : alg_btg = false := by decide

def alg_actorh : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_s)
theorem alg_actorh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_actorh) = [false, false, false, true] := by decide

def alg_modh : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_actorh alg_t)
theorem alg_modh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_modh) = [true, true, true, true] := by decide

def alg_uh : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r)
theorem alg_uh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_uh) = [true, true, true, true] := by decide

def alg_vh : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_modh) alg_r)
theorem alg_vh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_vh) = [true, true, true, true] := by decide

def alg_rawh : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r)
theorem alg_rawh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rawh) = [true, true, true, false] := by decide

def alg_resph : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_uh (ObeliskDictionary.turnProfile modelD alg_rawh alg_r))
theorem alg_resph_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_resph) = [true, true, true, true] := by decide

def alg_betah : Bool := (ObeliskDictionary.pairD modelD alg_t alg_resph)
theorem alg_betah_verified : alg_betah = true := by decide

def alg_firsth : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_uh alg_vh))
theorem alg_firsth_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_firsth) = [true, true, true, false] := by decide

def alg_secondh : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_firsth alg_uh)
theorem alg_secondh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_secondh) = [false, false, false, true] := by decide

def alg_mh : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_uh alg_vh) alg_r)
theorem alg_mh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_mh) = [true, true, true, false] := by decide

def alg_nh : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_secondh) alg_r)
theorem alg_nh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_nh) = [false, false, false, false] := by decide

def alg_righth : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD alg_r alg_mh) alg_secondh)
theorem alg_righth_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_righth) = [true, true, true, false] := by decide

def alg_bh : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_righth) alg_r)
theorem alg_bh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bh) = [true, true, true, false] := by decide

def alg_gh : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_bh (ObeliskDictionary.turnProfile modelD alg_r alg_bh))
theorem alg_gh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_gh) = [false, false, false, true] := by decide

def alg_ah : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_gh alg_mh)
theorem alg_ah_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ah) = [true, true, true, true] := by decide

def alg_msh : Bool := (ObeliskDictionary.pairD modelD alg_s alg_mh)
theorem alg_msh_verified : alg_msh = true := by decide

def alg_mth : Bool := (ObeliskDictionary.pairD modelD alg_t alg_mh)
theorem alg_mth_verified : alg_mth = false := by decide

def alg_nsh : Bool := (ObeliskDictionary.pairD modelD alg_s alg_nh)
theorem alg_nsh_verified : alg_nsh = false := by decide

def alg_nth : Bool := (ObeliskDictionary.pairD modelD alg_t alg_nh)
theorem alg_nth_verified : alg_nth = false := by decide

def alg_ash : Bool := (ObeliskDictionary.pairD modelD alg_s alg_ah)
theorem alg_ash_verified : alg_ash = false := by decide

def alg_ath : Bool := (ObeliskDictionary.pairD modelD alg_t alg_ah)
theorem alg_ath_verified : alg_ath = true := by decide

def alg_bsh : Bool := (ObeliskDictionary.pairD modelD alg_s alg_bh)
theorem alg_bsh_verified : alg_bsh = true := by decide

def alg_bth : Bool := (ObeliskDictionary.pairD modelD alg_t alg_bh)
theorem alg_bth_verified : alg_bth = false := by decide

def alg_actori : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_s)
theorem alg_actori_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_actori) = [false, false, false, true] := by decide

def alg_modi : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_actori alg_s)
theorem alg_modi_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_modi) = [true, true, true, false] := by decide

def alg_ui : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r)
theorem alg_ui_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ui) = [true, true, true, true] := by decide

def alg_vi : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_modi) alg_r)
theorem alg_vi_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_vi) = [true, true, true, false] := by decide

def alg_rawi : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r)
theorem alg_rawi_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rawi) = [true, true, true, true] := by decide

def alg_respi : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_ui (ObeliskDictionary.turnProfile modelD alg_rawi alg_r))
theorem alg_respi_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_respi) = [false, false, false, true] := by decide

def alg_betai : Bool := (ObeliskDictionary.pairD modelD alg_t alg_respi)
theorem alg_betai_verified : alg_betai = true := by decide

def alg_firsti : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_ui alg_vi))
theorem alg_firsti_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_firsti) = [false, false, false, true] := by decide

def alg_secondi : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_firsti alg_ui)
theorem alg_secondi_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_secondi) = [true, true, true, false] := by decide

def alg_mi : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_ui alg_vi) alg_r)
theorem alg_mi_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_mi) = [false, false, false, false] := by decide

def alg_ni : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_secondi) alg_r)
theorem alg_ni_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ni) = [true, true, true, false] := by decide

def alg_righti : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.turnProfile modelD alg_r alg_mi) alg_secondi)
theorem alg_righti_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_righti) = [true, true, true, false] := by decide

def alg_bi : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_righti) alg_r)
theorem alg_bi_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bi) = [true, true, true, false] := by decide

def alg_gi : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_bi (ObeliskDictionary.turnProfile modelD alg_r alg_bi))
theorem alg_gi_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_gi) = [false, false, false, true] := by decide

def alg_ai : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_gi alg_mi)
theorem alg_ai_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ai) = [false, false, false, false] := by decide

def alg_msi : Bool := (ObeliskDictionary.pairD modelD alg_s alg_mi)
theorem alg_msi_verified : alg_msi = false := by decide

def alg_mti : Bool := (ObeliskDictionary.pairD modelD alg_t alg_mi)
theorem alg_mti_verified : alg_mti = false := by decide

def alg_nsi : Bool := (ObeliskDictionary.pairD modelD alg_s alg_ni)
theorem alg_nsi_verified : alg_nsi = true := by decide

def alg_nti : Bool := (ObeliskDictionary.pairD modelD alg_t alg_ni)
theorem alg_nti_verified : alg_nti = false := by decide

def alg_asi : Bool := (ObeliskDictionary.pairD modelD alg_s alg_ai)
theorem alg_asi_verified : alg_asi = false := by decide

def alg_ati : Bool := (ObeliskDictionary.pairD modelD alg_t alg_ai)
theorem alg_ati_verified : alg_ati = false := by decide

def alg_bsi : Bool := (ObeliskDictionary.pairD modelD alg_s alg_bi)
theorem alg_bsi_verified : alg_bsi = true := by decide

def alg_bti : Bool := (ObeliskDictionary.pairD modelD alg_t alg_bi)
theorem alg_bti_verified : alg_bti = false := by decide

def read_colm : List Nat := (ObeliskDictionary.packJointReadings [[(if alg_msa then 1 else 0), (if alg_msb then 1 else 0), (if alg_msc then 1 else 0), (if alg_msd then 1 else 0), (if alg_mse then 1 else 0), (if alg_msf then 1 else 0), (if alg_msg then 1 else 0), (if alg_msh then 1 else 0), (if alg_msi then 1 else 0)], [(if alg_mta then 1 else 0), (if alg_mtb then 1 else 0), (if alg_mtc then 1 else 0), (if alg_mtd then 1 else 0), (if alg_mte then 1 else 0), (if alg_mtf then 1 else 0), (if alg_mtg then 1 else 0), (if alg_mth then 1 else 0), (if alg_mti then 1 else 0)]] 9)

def read_coln : List Nat := (ObeliskDictionary.packJointReadings [[(if alg_nsa then 1 else 0), (if alg_nsb then 1 else 0), (if alg_nsc then 1 else 0), (if alg_nsd then 1 else 0), (if alg_nse then 1 else 0), (if alg_nsf then 1 else 0), (if alg_nsg then 1 else 0), (if alg_nsh then 1 else 0), (if alg_nsi then 1 else 0)], [(if alg_nta then 1 else 0), (if alg_ntb then 1 else 0), (if alg_ntc then 1 else 0), (if alg_ntd then 1 else 0), (if alg_nte then 1 else 0), (if alg_ntf then 1 else 0), (if alg_ntg then 1 else 0), (if alg_nth then 1 else 0), (if alg_nti then 1 else 0)]] 9)

def read_cola : List Nat := (ObeliskDictionary.packJointReadings [[(if alg_asa then 1 else 0), (if alg_asb then 1 else 0), (if alg_asc then 1 else 0), (if alg_asd then 1 else 0), (if alg_ase then 1 else 0), (if alg_asf then 1 else 0), (if alg_asg then 1 else 0), (if alg_ash then 1 else 0), (if alg_asi then 1 else 0)], [(if alg_ata then 1 else 0), (if alg_atb then 1 else 0), (if alg_atc then 1 else 0), (if alg_atd then 1 else 0), (if alg_ate then 1 else 0), (if alg_atf then 1 else 0), (if alg_atg then 1 else 0), (if alg_ath then 1 else 0), (if alg_ati then 1 else 0)]] 9)

def read_colb : List Nat := (ObeliskDictionary.packJointReadings [[(if alg_bsa then 1 else 0), (if alg_bsb then 1 else 0), (if alg_bsc then 1 else 0), (if alg_bsd then 1 else 0), (if alg_bse then 1 else 0), (if alg_bsf then 1 else 0), (if alg_bsg then 1 else 0), (if alg_bsh then 1 else 0), (if alg_bsi then 1 else 0)], [(if alg_bta then 1 else 0), (if alg_btb then 1 else 0), (if alg_btc then 1 else 0), (if alg_btd then 1 else 0), (if alg_bte then 1 else 0), (if alg_btf then 1 else 0), (if alg_btg then 1 else 0), (if alg_bth then 1 else 0), (if alg_bti then 1 else 0)]] 9)

def read_entrance : List Nat := (ObeliskDictionary.packJointReadings [read_colm, read_coln] 9)

def read_middle : List Nat := (ObeliskDictionary.packJointReadings [read_colm, read_colb] 9)

def read_resultpair : List Nat := (ObeliskDictionary.packJointReadings [read_cola, read_colb] 9)

def read_opposite : List Nat := (ObeliskDictionary.packJointReadings [read_cola, read_coln] 9)

def r_0_list : List Nat := read_entrance
def r_0 (i : Fin 9) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8]
def q_0 (i : Fin 9) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_proved : ObeliskUnified.Covers r_0 q_0 := (fibre_iff r_0 q_0).mp (checkFibre_sound rfl)

def r_1_list : List Nat := read_middle
def r_1 (i : Fin 9) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8]
def q_1 (i : Fin 9) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def r_2_list : List Nat := read_resultpair
def r_2 (i : Fin 9) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8]
def q_2 (i : Fin 9) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

def r_3_list : List Nat := read_opposite
def r_3 (i : Fin 9) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8]
def q_3 (i : Fin 9) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_refuted : ¬ ObeliskUnified.Covers r_3 q_3 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 9)) (y := (⟨6, by decide⟩ : Fin 9)) rfl (by decide) ((fibre_iff r_3 q_3).mpr h)

def r_4_list : List Nat := read_colm
def r_4 (i : Fin 9) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [(if alg_betaa then 1 else 0), (if alg_betab then 1 else 0), (if alg_betac then 1 else 0), (if alg_betad then 1 else 0), (if alg_betae then 1 else 0), (if alg_betaf then 1 else 0), (if alg_betag then 1 else 0), (if alg_betah then 1 else 0), (if alg_betai then 1 else 0)]
def q_4 (i : Fin 9) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 9)) (y := (⟨3, by decide⟩ : Fin 9)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def r_5_list : List Nat := read_coln
def r_5 (i : Fin 9) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := [(if alg_betaa then 1 else 0), (if alg_betab then 1 else 0), (if alg_betac then 1 else 0), (if alg_betad then 1 else 0), (if alg_betae then 1 else 0), (if alg_betaf then 1 else 0), (if alg_betag then 1 else 0), (if alg_betah then 1 else 0), (if alg_betai then 1 else 0)]
def q_5 (i : Fin 9) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 9)) (y := (⟨5, by decide⟩ : Fin 9)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

#print axioms modelD_valid
#print axioms alg_r_verified
#print axioms alg_a_verified
#print axioms alg_b_verified
#print axioms alg_c_verified
#print axioms alg_t_verified
#print axioms alg_s_verified
#print axioms alg_z_verified
#print axioms alg_actora_verified
#print axioms alg_moda_verified
#print axioms alg_ua_verified
#print axioms alg_va_verified
#print axioms alg_rawa_verified
#print axioms alg_respa_verified
#print axioms alg_betaa_verified
#print axioms alg_firsta_verified
#print axioms alg_seconda_verified
#print axioms alg_ma_verified
#print axioms alg_na_verified
#print axioms alg_righta_verified
#print axioms alg_ba_verified
#print axioms alg_ga_verified
#print axioms alg_aa_verified
#print axioms alg_msa_verified
#print axioms alg_mta_verified
#print axioms alg_nsa_verified
#print axioms alg_nta_verified
#print axioms alg_asa_verified
#print axioms alg_ata_verified
#print axioms alg_bsa_verified
#print axioms alg_bta_verified
#print axioms alg_actorb_verified
#print axioms alg_modb_verified
#print axioms alg_ub_verified
#print axioms alg_vb_verified
#print axioms alg_rawb_verified
#print axioms alg_respb_verified
#print axioms alg_betab_verified
#print axioms alg_firstb_verified
#print axioms alg_secondb_verified
#print axioms alg_mb_verified
#print axioms alg_nb_verified
#print axioms alg_rightb_verified
#print axioms alg_bb_verified
#print axioms alg_gb_verified
#print axioms alg_ab_verified
#print axioms alg_msb_verified
#print axioms alg_mtb_verified
#print axioms alg_nsb_verified
#print axioms alg_ntb_verified
#print axioms alg_asb_verified
#print axioms alg_atb_verified
#print axioms alg_bsb_verified
#print axioms alg_btb_verified
#print axioms alg_actorc_verified
#print axioms alg_modc_verified
#print axioms alg_uc_verified
#print axioms alg_vc_verified
#print axioms alg_rawc_verified
#print axioms alg_respc_verified
#print axioms alg_betac_verified
#print axioms alg_firstc_verified
#print axioms alg_secondc_verified
#print axioms alg_mc_verified
#print axioms alg_nc_verified
#print axioms alg_rightc_verified
#print axioms alg_bc_verified
#print axioms alg_gc_verified
#print axioms alg_ac_verified
#print axioms alg_msc_verified
#print axioms alg_mtc_verified
#print axioms alg_nsc_verified
#print axioms alg_ntc_verified
#print axioms alg_asc_verified
#print axioms alg_atc_verified
#print axioms alg_bsc_verified
#print axioms alg_btc_verified
#print axioms alg_actord_verified
#print axioms alg_modd_verified
#print axioms alg_ud_verified
#print axioms alg_vd_verified
#print axioms alg_rawd_verified
#print axioms alg_respd_verified
#print axioms alg_betad_verified
#print axioms alg_firstd_verified
#print axioms alg_secondd_verified
#print axioms alg_md_verified
#print axioms alg_nd_verified
#print axioms alg_rightd_verified
#print axioms alg_bd_verified
#print axioms alg_gd_verified
#print axioms alg_ad_verified
#print axioms alg_msd_verified
#print axioms alg_mtd_verified
#print axioms alg_nsd_verified
#print axioms alg_ntd_verified
#print axioms alg_asd_verified
#print axioms alg_atd_verified
#print axioms alg_bsd_verified
#print axioms alg_btd_verified
#print axioms alg_actore_verified
#print axioms alg_mode_verified
#print axioms alg_ue_verified
#print axioms alg_ve_verified
#print axioms alg_rawe_verified
#print axioms alg_respe_verified
#print axioms alg_betae_verified
#print axioms alg_firste_verified
#print axioms alg_seconde_verified
#print axioms alg_me_verified
#print axioms alg_ne_verified
#print axioms alg_righte_verified
#print axioms alg_be_verified
#print axioms alg_ge_verified
#print axioms alg_ae_verified
#print axioms alg_mse_verified
#print axioms alg_mte_verified
#print axioms alg_nse_verified
#print axioms alg_nte_verified
#print axioms alg_ase_verified
#print axioms alg_ate_verified
#print axioms alg_bse_verified
#print axioms alg_bte_verified
#print axioms alg_actorf_verified
#print axioms alg_modf_verified
#print axioms alg_uf_verified
#print axioms alg_vf_verified
#print axioms alg_rawf_verified
#print axioms alg_respf_verified
#print axioms alg_betaf_verified
#print axioms alg_firstf_verified
#print axioms alg_secondf_verified
#print axioms alg_mf_verified
#print axioms alg_nf_verified
#print axioms alg_rightf_verified
#print axioms alg_bf_verified
#print axioms alg_gf_verified
#print axioms alg_af_verified
#print axioms alg_msf_verified
#print axioms alg_mtf_verified
#print axioms alg_nsf_verified
#print axioms alg_ntf_verified
#print axioms alg_asf_verified
#print axioms alg_atf_verified
#print axioms alg_bsf_verified
#print axioms alg_btf_verified
#print axioms alg_actorg_verified
#print axioms alg_modg_verified
#print axioms alg_ug_verified
#print axioms alg_vg_verified
#print axioms alg_rawg_verified
#print axioms alg_respg_verified
#print axioms alg_betag_verified
#print axioms alg_firstg_verified
#print axioms alg_secondg_verified
#print axioms alg_mg_verified
#print axioms alg_ng_verified
#print axioms alg_rightg_verified
#print axioms alg_bg_verified
#print axioms alg_gg_verified
#print axioms alg_ag_verified
#print axioms alg_msg_verified
#print axioms alg_mtg_verified
#print axioms alg_nsg_verified
#print axioms alg_ntg_verified
#print axioms alg_asg_verified
#print axioms alg_atg_verified
#print axioms alg_bsg_verified
#print axioms alg_btg_verified
#print axioms alg_actorh_verified
#print axioms alg_modh_verified
#print axioms alg_uh_verified
#print axioms alg_vh_verified
#print axioms alg_rawh_verified
#print axioms alg_resph_verified
#print axioms alg_betah_verified
#print axioms alg_firsth_verified
#print axioms alg_secondh_verified
#print axioms alg_mh_verified
#print axioms alg_nh_verified
#print axioms alg_righth_verified
#print axioms alg_bh_verified
#print axioms alg_gh_verified
#print axioms alg_ah_verified
#print axioms alg_msh_verified
#print axioms alg_mth_verified
#print axioms alg_nsh_verified
#print axioms alg_nth_verified
#print axioms alg_ash_verified
#print axioms alg_ath_verified
#print axioms alg_bsh_verified
#print axioms alg_bth_verified
#print axioms alg_actori_verified
#print axioms alg_modi_verified
#print axioms alg_ui_verified
#print axioms alg_vi_verified
#print axioms alg_rawi_verified
#print axioms alg_respi_verified
#print axioms alg_betai_verified
#print axioms alg_firsti_verified
#print axioms alg_secondi_verified
#print axioms alg_mi_verified
#print axioms alg_ni_verified
#print axioms alg_righti_verified
#print axioms alg_bi_verified
#print axioms alg_gi_verified
#print axioms alg_ai_verified
#print axioms alg_msi_verified
#print axioms alg_mti_verified
#print axioms alg_nsi_verified
#print axioms alg_nti_verified
#print axioms alg_asi_verified
#print axioms alg_ati_verified
#print axioms alg_bsi_verified
#print axioms alg_bti_verified
#print axioms j_0_covers_proved
#print axioms j_1_covers_proved
#print axioms j_2_covers_proved
#print axioms j_3_covers_refuted
#print axioms j_4_covers_refuted
#print axioms j_5_covers_refuted
end Cert_Fusion
