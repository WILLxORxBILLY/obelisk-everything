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

def alg_pa : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r)
theorem alg_pa_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pa) = [false, false, false, true] := by decide

def alg_qa : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r)
theorem alg_qa_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_qa) = [false, false, false, true] := by decide

def alg_ua : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_pa alg_qa)) alg_r)
theorem alg_ua_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ua) = [false, false, false, false] := by decide

def alg_preactora : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_z)
theorem alg_preactora_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_preactora) = [false, false, false, false] := by decide

def alg_foldpremida : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r)))
theorem alg_foldpremida_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpremida) = [false, false, false, true] := by decide

def alg_foldpreya : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_foldpremida (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r))) alg_r)
theorem alg_foldpreya_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpreya) = [false, false, false, false] := by decide

def alg_foldpreysa : Bool := (ObeliskDictionary.pairD modelD alg_s alg_foldpreya)
theorem alg_foldpreysa_verified : alg_foldpreysa = false := by decide

def alg_foldpreyta : Bool := (ObeliskDictionary.pairD modelD alg_t alg_foldpreya)
theorem alg_foldpreyta_verified : alg_foldpreyta = false := by decide

def alg_foldprexa : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_foldpremida) alg_r)
theorem alg_foldprexa_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldprexa) = [false, false, false, false] := by decide

def alg_foldprexsa : Bool := (ObeliskDictionary.pairD modelD alg_s alg_foldprexa)
theorem alg_foldprexsa_verified : alg_foldprexsa = false := by decide

def alg_foldprexta : Bool := (ObeliskDictionary.pairD modelD alg_t alg_foldprexa)
theorem alg_foldprexta_verified : alg_foldprexta = false := by decide

def alg_rivalpremida : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_preactora alg_z)) alg_r)))
theorem alg_rivalpremida_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpremida) = [false, false, false, true] := by decide

def alg_rivalpreya : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_rivalpremida (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r))) alg_r)
theorem alg_rivalpreya_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpreya) = [false, false, false, false] := by decide

def alg_rivalpreysa : Bool := (ObeliskDictionary.pairD modelD alg_s alg_rivalpreya)
theorem alg_rivalpreysa_verified : alg_rivalpreysa = false := by decide

def alg_rivalpreyta : Bool := (ObeliskDictionary.pairD modelD alg_t alg_rivalpreya)
theorem alg_rivalpreyta_verified : alg_rivalpreyta = false := by decide

def alg_rivalprexa : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_rivalpremida) alg_r)
theorem alg_rivalprexa_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalprexa) = [false, false, false, false] := by decide

def alg_rivalprexsa : Bool := (ObeliskDictionary.pairD modelD alg_s alg_rivalprexa)
theorem alg_rivalprexsa_verified : alg_rivalprexsa = false := by decide

def alg_rivalprexta : Bool := (ObeliskDictionary.pairD modelD alg_t alg_rivalprexa)
theorem alg_rivalprexta_verified : alg_rivalprexta = false := by decide

def alg_postactora : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_ua) alg_ua)
theorem alg_postactora_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_postactora) = [false, false, false, false] := by decide

def alg_foldpostmida : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_ua) alg_r) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r)))
theorem alg_foldpostmida_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpostmida) = [false, false, false, true] := by decide

def alg_foldpostya : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_foldpostmida (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_ua) alg_r))) alg_r)
theorem alg_foldpostya_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpostya) = [false, false, false, false] := by decide

def alg_foldpostysa : Bool := (ObeliskDictionary.pairD modelD alg_s alg_foldpostya)
theorem alg_foldpostysa_verified : alg_foldpostysa = false := by decide

def alg_foldpostyta : Bool := (ObeliskDictionary.pairD modelD alg_t alg_foldpostya)
theorem alg_foldpostyta_verified : alg_foldpostyta = false := by decide

def alg_foldpostxa : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_foldpostmida) alg_r)
theorem alg_foldpostxa_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpostxa) = [false, false, false, false] := by decide

def alg_foldpostxsa : Bool := (ObeliskDictionary.pairD modelD alg_s alg_foldpostxa)
theorem alg_foldpostxsa_verified : alg_foldpostxsa = false := by decide

def alg_foldpostxta : Bool := (ObeliskDictionary.pairD modelD alg_t alg_foldpostxa)
theorem alg_foldpostxta_verified : alg_foldpostxta = false := by decide

def alg_rivalpostmida : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_ua) alg_r) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_postactora alg_z)) alg_r)))
theorem alg_rivalpostmida_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpostmida) = [false, false, false, true] := by decide

def alg_rivalpostya : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_rivalpostmida (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_ua) alg_r))) alg_r)
theorem alg_rivalpostya_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpostya) = [false, false, false, false] := by decide

def alg_rivalpostysa : Bool := (ObeliskDictionary.pairD modelD alg_s alg_rivalpostya)
theorem alg_rivalpostysa_verified : alg_rivalpostysa = false := by decide

def alg_rivalpostyta : Bool := (ObeliskDictionary.pairD modelD alg_t alg_rivalpostya)
theorem alg_rivalpostyta_verified : alg_rivalpostyta = false := by decide

def alg_rivalpostxa : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_rivalpostmida) alg_r)
theorem alg_rivalpostxa_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpostxa) = [false, false, false, false] := by decide

def alg_rivalpostxsa : Bool := (ObeliskDictionary.pairD modelD alg_s alg_rivalpostxa)
theorem alg_rivalpostxsa_verified : alg_rivalpostxsa = false := by decide

def alg_rivalpostxta : Bool := (ObeliskDictionary.pairD modelD alg_t alg_rivalpostxa)
theorem alg_rivalpostxta_verified : alg_rivalpostxta = false := by decide

def alg_pb : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r)
theorem alg_pb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pb) = [false, false, false, true] := by decide

def alg_qb : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r)
theorem alg_qb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_qb) = [true, true, true, false] := by decide

def alg_ub : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_pb alg_qb)) alg_r)
theorem alg_ub_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ub) = [true, true, true, true] := by decide

def alg_preactorb : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_z)
theorem alg_preactorb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_preactorb) = [false, false, false, false] := by decide

def alg_foldpremidb : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r)))
theorem alg_foldpremidb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpremidb) = [true, true, true, false] := by decide

def alg_foldpreyb : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_foldpremidb (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r))) alg_r)
theorem alg_foldpreyb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpreyb) = [true, true, true, true] := by decide

def alg_foldpreysb : Bool := (ObeliskDictionary.pairD modelD alg_s alg_foldpreyb)
theorem alg_foldpreysb_verified : alg_foldpreysb = false := by decide

def alg_foldpreytb : Bool := (ObeliskDictionary.pairD modelD alg_t alg_foldpreyb)
theorem alg_foldpreytb_verified : alg_foldpreytb = true := by decide

def alg_foldprexb : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_foldpremidb) alg_r)
theorem alg_foldprexb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldprexb) = [true, true, true, false] := by decide

def alg_foldprexsb : Bool := (ObeliskDictionary.pairD modelD alg_s alg_foldprexb)
theorem alg_foldprexsb_verified : alg_foldprexsb = true := by decide

def alg_foldprextb : Bool := (ObeliskDictionary.pairD modelD alg_t alg_foldprexb)
theorem alg_foldprextb_verified : alg_foldprextb = false := by decide

def alg_rivalpremidb : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_preactorb alg_t)) alg_r)))
theorem alg_rivalpremidb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpremidb) = [true, true, true, false] := by decide

def alg_rivalpreyb : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_rivalpremidb (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r))) alg_r)
theorem alg_rivalpreyb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpreyb) = [true, true, true, true] := by decide

def alg_rivalpreysb : Bool := (ObeliskDictionary.pairD modelD alg_s alg_rivalpreyb)
theorem alg_rivalpreysb_verified : alg_rivalpreysb = false := by decide

def alg_rivalpreytb : Bool := (ObeliskDictionary.pairD modelD alg_t alg_rivalpreyb)
theorem alg_rivalpreytb_verified : alg_rivalpreytb = true := by decide

def alg_rivalprexb : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_rivalpremidb) alg_r)
theorem alg_rivalprexb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalprexb) = [true, true, true, false] := by decide

def alg_rivalprexsb : Bool := (ObeliskDictionary.pairD modelD alg_s alg_rivalprexb)
theorem alg_rivalprexsb_verified : alg_rivalprexsb = true := by decide

def alg_rivalprextb : Bool := (ObeliskDictionary.pairD modelD alg_t alg_rivalprexb)
theorem alg_rivalprextb_verified : alg_rivalprextb = false := by decide

def alg_postactorb : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_ub) alg_ub)
theorem alg_postactorb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_postactorb) = [false, false, false, true] := by decide

def alg_foldpostmidb : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_ub) alg_r) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r)))
theorem alg_foldpostmidb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpostmidb) = [true, true, true, true] := by decide

def alg_foldpostyb : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_foldpostmidb (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_ub) alg_r))) alg_r)
theorem alg_foldpostyb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpostyb) = [true, true, true, true] := by decide

def alg_foldpostysb : Bool := (ObeliskDictionary.pairD modelD alg_s alg_foldpostyb)
theorem alg_foldpostysb_verified : alg_foldpostysb = false := by decide

def alg_foldpostytb : Bool := (ObeliskDictionary.pairD modelD alg_t alg_foldpostyb)
theorem alg_foldpostytb_verified : alg_foldpostytb = true := by decide

def alg_foldpostxb : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_foldpostmidb) alg_r)
theorem alg_foldpostxb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpostxb) = [true, true, true, true] := by decide

def alg_foldpostxsb : Bool := (ObeliskDictionary.pairD modelD alg_s alg_foldpostxb)
theorem alg_foldpostxsb_verified : alg_foldpostxsb = false := by decide

def alg_foldpostxtb : Bool := (ObeliskDictionary.pairD modelD alg_t alg_foldpostxb)
theorem alg_foldpostxtb_verified : alg_foldpostxtb = true := by decide

def alg_rivalpostmidb : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_ub) alg_r) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_postactorb alg_z)) alg_r)))
theorem alg_rivalpostmidb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpostmidb) = [true, true, true, true] := by decide

def alg_rivalpostyb : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_rivalpostmidb (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_ub) alg_r))) alg_r)
theorem alg_rivalpostyb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpostyb) = [true, true, true, true] := by decide

def alg_rivalpostysb : Bool := (ObeliskDictionary.pairD modelD alg_s alg_rivalpostyb)
theorem alg_rivalpostysb_verified : alg_rivalpostysb = false := by decide

def alg_rivalpostytb : Bool := (ObeliskDictionary.pairD modelD alg_t alg_rivalpostyb)
theorem alg_rivalpostytb_verified : alg_rivalpostytb = true := by decide

def alg_rivalpostxb : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_rivalpostmidb) alg_r)
theorem alg_rivalpostxb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpostxb) = [true, true, true, true] := by decide

def alg_rivalpostxsb : Bool := (ObeliskDictionary.pairD modelD alg_s alg_rivalpostxb)
theorem alg_rivalpostxsb_verified : alg_rivalpostxsb = false := by decide

def alg_rivalpostxtb : Bool := (ObeliskDictionary.pairD modelD alg_t alg_rivalpostxb)
theorem alg_rivalpostxtb_verified : alg_rivalpostxtb = true := by decide

def alg_pc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r)
theorem alg_pc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pc) = [false, false, false, true] := by decide

def alg_qc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r)
theorem alg_qc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_qc) = [true, true, true, true] := by decide

def alg_uc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_pc alg_qc)) alg_r)
theorem alg_uc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_uc) = [true, true, true, false] := by decide

def alg_preactorc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_z)
theorem alg_preactorc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_preactorc) = [false, false, false, false] := by decide

def alg_foldpremidc : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r)))
theorem alg_foldpremidc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpremidc) = [true, true, true, true] := by decide

def alg_foldpreyc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_foldpremidc (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r))) alg_r)
theorem alg_foldpreyc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpreyc) = [true, true, true, false] := by decide

def alg_foldpreysc : Bool := (ObeliskDictionary.pairD modelD alg_s alg_foldpreyc)
theorem alg_foldpreysc_verified : alg_foldpreysc = true := by decide

def alg_foldpreytc : Bool := (ObeliskDictionary.pairD modelD alg_t alg_foldpreyc)
theorem alg_foldpreytc_verified : alg_foldpreytc = false := by decide

def alg_foldprexc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_foldpremidc) alg_r)
theorem alg_foldprexc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldprexc) = [true, true, true, true] := by decide

def alg_foldprexsc : Bool := (ObeliskDictionary.pairD modelD alg_s alg_foldprexc)
theorem alg_foldprexsc_verified : alg_foldprexsc = false := by decide

def alg_foldprextc : Bool := (ObeliskDictionary.pairD modelD alg_t alg_foldprexc)
theorem alg_foldprextc_verified : alg_foldprextc = true := by decide

def alg_rivalpremidc : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_preactorc alg_s)) alg_r)))
theorem alg_rivalpremidc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpremidc) = [true, true, true, true] := by decide

def alg_rivalpreyc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_rivalpremidc (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r))) alg_r)
theorem alg_rivalpreyc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpreyc) = [true, true, true, false] := by decide

def alg_rivalpreysc : Bool := (ObeliskDictionary.pairD modelD alg_s alg_rivalpreyc)
theorem alg_rivalpreysc_verified : alg_rivalpreysc = true := by decide

def alg_rivalpreytc : Bool := (ObeliskDictionary.pairD modelD alg_t alg_rivalpreyc)
theorem alg_rivalpreytc_verified : alg_rivalpreytc = false := by decide

def alg_rivalprexc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_rivalpremidc) alg_r)
theorem alg_rivalprexc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalprexc) = [true, true, true, true] := by decide

def alg_rivalprexsc : Bool := (ObeliskDictionary.pairD modelD alg_s alg_rivalprexc)
theorem alg_rivalprexsc_verified : alg_rivalprexsc = false := by decide

def alg_rivalprextc : Bool := (ObeliskDictionary.pairD modelD alg_t alg_rivalprexc)
theorem alg_rivalprextc_verified : alg_rivalprextc = true := by decide

def alg_postactorc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_uc) alg_uc)
theorem alg_postactorc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_postactorc) = [false, false, false, true] := by decide

def alg_foldpostmidc : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_uc) alg_r) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r)))
theorem alg_foldpostmidc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpostmidc) = [true, true, true, false] := by decide

def alg_foldpostyc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_foldpostmidc (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_uc) alg_r))) alg_r)
theorem alg_foldpostyc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpostyc) = [true, true, true, false] := by decide

def alg_foldpostysc : Bool := (ObeliskDictionary.pairD modelD alg_s alg_foldpostyc)
theorem alg_foldpostysc_verified : alg_foldpostysc = true := by decide

def alg_foldpostytc : Bool := (ObeliskDictionary.pairD modelD alg_t alg_foldpostyc)
theorem alg_foldpostytc_verified : alg_foldpostytc = false := by decide

def alg_foldpostxc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_foldpostmidc) alg_r)
theorem alg_foldpostxc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpostxc) = [true, true, true, false] := by decide

def alg_foldpostxsc : Bool := (ObeliskDictionary.pairD modelD alg_s alg_foldpostxc)
theorem alg_foldpostxsc_verified : alg_foldpostxsc = true := by decide

def alg_foldpostxtc : Bool := (ObeliskDictionary.pairD modelD alg_t alg_foldpostxc)
theorem alg_foldpostxtc_verified : alg_foldpostxtc = false := by decide

def alg_rivalpostmidc : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_uc) alg_r) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_postactorc alg_z)) alg_r)))
theorem alg_rivalpostmidc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpostmidc) = [true, true, true, false] := by decide

def alg_rivalpostyc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_rivalpostmidc (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_uc) alg_r))) alg_r)
theorem alg_rivalpostyc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpostyc) = [true, true, true, false] := by decide

def alg_rivalpostysc : Bool := (ObeliskDictionary.pairD modelD alg_s alg_rivalpostyc)
theorem alg_rivalpostysc_verified : alg_rivalpostysc = true := by decide

def alg_rivalpostytc : Bool := (ObeliskDictionary.pairD modelD alg_t alg_rivalpostyc)
theorem alg_rivalpostytc_verified : alg_rivalpostytc = false := by decide

def alg_rivalpostxc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_rivalpostmidc) alg_r)
theorem alg_rivalpostxc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpostxc) = [true, true, true, false] := by decide

def alg_rivalpostxsc : Bool := (ObeliskDictionary.pairD modelD alg_s alg_rivalpostxc)
theorem alg_rivalpostxsc_verified : alg_rivalpostxsc = true := by decide

def alg_rivalpostxtc : Bool := (ObeliskDictionary.pairD modelD alg_t alg_rivalpostxc)
theorem alg_rivalpostxtc_verified : alg_rivalpostxtc = false := by decide

def alg_pd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r)
theorem alg_pd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pd) = [true, true, true, false] := by decide

def alg_qd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r)
theorem alg_qd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_qd) = [false, false, false, true] := by decide

def alg_ud : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_pd alg_qd)) alg_r)
theorem alg_ud_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ud) = [true, true, true, true] := by decide

def alg_preactord : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_t)
theorem alg_preactord_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_preactord) = [false, false, false, true] := by decide

def alg_foldpremidd : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r)))
theorem alg_foldpremidd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpremidd) = [true, true, true, false] := by decide

def alg_foldpreyd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_foldpremidd (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r))) alg_r)
theorem alg_foldpreyd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpreyd) = [true, true, true, false] := by decide

def alg_foldpreysd : Bool := (ObeliskDictionary.pairD modelD alg_s alg_foldpreyd)
theorem alg_foldpreysd_verified : alg_foldpreysd = true := by decide

def alg_foldpreytd : Bool := (ObeliskDictionary.pairD modelD alg_t alg_foldpreyd)
theorem alg_foldpreytd_verified : alg_foldpreytd = false := by decide

def alg_foldprexd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_foldpremidd) alg_r)
theorem alg_foldprexd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldprexd) = [true, true, true, false] := by decide

def alg_foldprexsd : Bool := (ObeliskDictionary.pairD modelD alg_s alg_foldprexd)
theorem alg_foldprexsd_verified : alg_foldprexsd = true := by decide

def alg_foldprextd : Bool := (ObeliskDictionary.pairD modelD alg_t alg_foldprexd)
theorem alg_foldprextd_verified : alg_foldprextd = false := by decide

def alg_rivalpremidd : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_preactord alg_z)) alg_r)))
theorem alg_rivalpremidd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpremidd) = [true, true, true, false] := by decide

def alg_rivalpreyd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_rivalpremidd (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r))) alg_r)
theorem alg_rivalpreyd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpreyd) = [true, true, true, false] := by decide

def alg_rivalpreysd : Bool := (ObeliskDictionary.pairD modelD alg_s alg_rivalpreyd)
theorem alg_rivalpreysd_verified : alg_rivalpreysd = true := by decide

def alg_rivalpreytd : Bool := (ObeliskDictionary.pairD modelD alg_t alg_rivalpreyd)
theorem alg_rivalpreytd_verified : alg_rivalpreytd = false := by decide

def alg_rivalprexd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_rivalpremidd) alg_r)
theorem alg_rivalprexd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalprexd) = [true, true, true, false] := by decide

def alg_rivalprexsd : Bool := (ObeliskDictionary.pairD modelD alg_s alg_rivalprexd)
theorem alg_rivalprexsd_verified : alg_rivalprexsd = true := by decide

def alg_rivalprextd : Bool := (ObeliskDictionary.pairD modelD alg_t alg_rivalprexd)
theorem alg_rivalprextd_verified : alg_rivalprextd = false := by decide

def alg_postactord : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_ud) alg_ud)
theorem alg_postactord_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_postactord) = [false, false, false, true] := by decide

def alg_foldpostmidd : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_ud) alg_r) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r)))
theorem alg_foldpostmidd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpostmidd) = [false, false, false, true] := by decide

def alg_foldpostyd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_foldpostmidd (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_ud) alg_r))) alg_r)
theorem alg_foldpostyd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpostyd) = [true, true, true, false] := by decide

def alg_foldpostysd : Bool := (ObeliskDictionary.pairD modelD alg_s alg_foldpostyd)
theorem alg_foldpostysd_verified : alg_foldpostysd = true := by decide

def alg_foldpostytd : Bool := (ObeliskDictionary.pairD modelD alg_t alg_foldpostyd)
theorem alg_foldpostytd_verified : alg_foldpostytd = false := by decide

def alg_foldpostxd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_foldpostmidd) alg_r)
theorem alg_foldpostxd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpostxd) = [false, false, false, false] := by decide

def alg_foldpostxsd : Bool := (ObeliskDictionary.pairD modelD alg_s alg_foldpostxd)
theorem alg_foldpostxsd_verified : alg_foldpostxsd = false := by decide

def alg_foldpostxtd : Bool := (ObeliskDictionary.pairD modelD alg_t alg_foldpostxd)
theorem alg_foldpostxtd_verified : alg_foldpostxtd = false := by decide

def alg_rivalpostmidd : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_ud) alg_r) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_postactord alg_t)) alg_r)))
theorem alg_rivalpostmidd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpostmidd) = [true, true, true, false] := by decide

def alg_rivalpostyd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_rivalpostmidd (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_ud) alg_r))) alg_r)
theorem alg_rivalpostyd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpostyd) = [false, false, false, false] := by decide

def alg_rivalpostysd : Bool := (ObeliskDictionary.pairD modelD alg_s alg_rivalpostyd)
theorem alg_rivalpostysd_verified : alg_rivalpostysd = false := by decide

def alg_rivalpostytd : Bool := (ObeliskDictionary.pairD modelD alg_t alg_rivalpostyd)
theorem alg_rivalpostytd_verified : alg_rivalpostytd = false := by decide

def alg_rivalpostxd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_rivalpostmidd) alg_r)
theorem alg_rivalpostxd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpostxd) = [true, true, true, false] := by decide

def alg_rivalpostxsd : Bool := (ObeliskDictionary.pairD modelD alg_s alg_rivalpostxd)
theorem alg_rivalpostxsd_verified : alg_rivalpostxsd = true := by decide

def alg_rivalpostxtd : Bool := (ObeliskDictionary.pairD modelD alg_t alg_rivalpostxd)
theorem alg_rivalpostxtd_verified : alg_rivalpostxtd = false := by decide

def alg_pe : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r)
theorem alg_pe_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pe) = [true, true, true, false] := by decide

def alg_qe : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r)
theorem alg_qe_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_qe) = [true, true, true, false] := by decide

def alg_ue : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_pe alg_qe)) alg_r)
theorem alg_ue_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ue) = [true, true, true, false] := by decide

def alg_preactore : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_t)
theorem alg_preactore_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_preactore) = [false, false, false, true] := by decide

def alg_foldpremide : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r)))
theorem alg_foldpremide_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpremide) = [true, true, true, true] := by decide

def alg_foldpreye : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_foldpremide (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r))) alg_r)
theorem alg_foldpreye_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpreye) = [false, false, false, false] := by decide

def alg_foldpreyse : Bool := (ObeliskDictionary.pairD modelD alg_s alg_foldpreye)
theorem alg_foldpreyse_verified : alg_foldpreyse = false := by decide

def alg_foldpreyte : Bool := (ObeliskDictionary.pairD modelD alg_t alg_foldpreye)
theorem alg_foldpreyte_verified : alg_foldpreyte = false := by decide

def alg_foldprexe : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_foldpremide) alg_r)
theorem alg_foldprexe_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldprexe) = [true, true, true, true] := by decide

def alg_foldprexse : Bool := (ObeliskDictionary.pairD modelD alg_s alg_foldprexe)
theorem alg_foldprexse_verified : alg_foldprexse = false := by decide

def alg_foldprexte : Bool := (ObeliskDictionary.pairD modelD alg_t alg_foldprexe)
theorem alg_foldprexte_verified : alg_foldprexte = true := by decide

def alg_rivalpremide : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_preactore alg_t)) alg_r)))
theorem alg_rivalpremide_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpremide) = [false, false, false, true] := by decide

def alg_rivalpreye : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_rivalpremide (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r))) alg_r)
theorem alg_rivalpreye_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpreye) = [true, true, true, true] := by decide

def alg_rivalpreyse : Bool := (ObeliskDictionary.pairD modelD alg_s alg_rivalpreye)
theorem alg_rivalpreyse_verified : alg_rivalpreyse = false := by decide

def alg_rivalpreyte : Bool := (ObeliskDictionary.pairD modelD alg_t alg_rivalpreye)
theorem alg_rivalpreyte_verified : alg_rivalpreyte = true := by decide

def alg_rivalprexe : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_rivalpremide) alg_r)
theorem alg_rivalprexe_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalprexe) = [false, false, false, false] := by decide

def alg_rivalprexse : Bool := (ObeliskDictionary.pairD modelD alg_s alg_rivalprexe)
theorem alg_rivalprexse_verified : alg_rivalprexse = false := by decide

def alg_rivalprexte : Bool := (ObeliskDictionary.pairD modelD alg_t alg_rivalprexe)
theorem alg_rivalprexte_verified : alg_rivalprexte = false := by decide

def alg_postactore : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_ue) alg_ue)
theorem alg_postactore_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_postactore) = [false, false, false, true] := by decide

def alg_foldpostmide : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_ue) alg_r) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r)))
theorem alg_foldpostmide_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpostmide) = [true, true, true, true] := by decide

def alg_foldpostye : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_foldpostmide (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_ue) alg_r))) alg_r)
theorem alg_foldpostye_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpostye) = [false, false, false, false] := by decide

def alg_foldpostyse : Bool := (ObeliskDictionary.pairD modelD alg_s alg_foldpostye)
theorem alg_foldpostyse_verified : alg_foldpostyse = false := by decide

def alg_foldpostyte : Bool := (ObeliskDictionary.pairD modelD alg_t alg_foldpostye)
theorem alg_foldpostyte_verified : alg_foldpostyte = false := by decide

def alg_foldpostxe : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_foldpostmide) alg_r)
theorem alg_foldpostxe_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpostxe) = [true, true, true, true] := by decide

def alg_foldpostxse : Bool := (ObeliskDictionary.pairD modelD alg_s alg_foldpostxe)
theorem alg_foldpostxse_verified : alg_foldpostxse = false := by decide

def alg_foldpostxte : Bool := (ObeliskDictionary.pairD modelD alg_t alg_foldpostxe)
theorem alg_foldpostxte_verified : alg_foldpostxte = true := by decide

def alg_rivalpostmide : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_ue) alg_r) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_postactore alg_t)) alg_r)))
theorem alg_rivalpostmide_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpostmide) = [false, false, false, true] := by decide

def alg_rivalpostye : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_rivalpostmide (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_ue) alg_r))) alg_r)
theorem alg_rivalpostye_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpostye) = [true, true, true, true] := by decide

def alg_rivalpostyse : Bool := (ObeliskDictionary.pairD modelD alg_s alg_rivalpostye)
theorem alg_rivalpostyse_verified : alg_rivalpostyse = false := by decide

def alg_rivalpostyte : Bool := (ObeliskDictionary.pairD modelD alg_t alg_rivalpostye)
theorem alg_rivalpostyte_verified : alg_rivalpostyte = true := by decide

def alg_rivalpostxe : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_rivalpostmide) alg_r)
theorem alg_rivalpostxe_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpostxe) = [false, false, false, false] := by decide

def alg_rivalpostxse : Bool := (ObeliskDictionary.pairD modelD alg_s alg_rivalpostxe)
theorem alg_rivalpostxse_verified : alg_rivalpostxse = false := by decide

def alg_rivalpostxte : Bool := (ObeliskDictionary.pairD modelD alg_t alg_rivalpostxe)
theorem alg_rivalpostxte_verified : alg_rivalpostxte = false := by decide

def alg_pf : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r)
theorem alg_pf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pf) = [true, true, true, false] := by decide

def alg_qf : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r)
theorem alg_qf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_qf) = [true, true, true, true] := by decide

def alg_uf : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_pf alg_qf)) alg_r)
theorem alg_uf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_uf) = [false, false, false, false] := by decide

def alg_preactorf : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_t)
theorem alg_preactorf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_preactorf) = [false, false, false, true] := by decide

def alg_foldpremidf : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r)))
theorem alg_foldpremidf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpremidf) = [false, false, false, true] := by decide

def alg_foldpreyf : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_foldpremidf (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r))) alg_r)
theorem alg_foldpreyf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpreyf) = [true, true, true, true] := by decide

def alg_foldpreysf : Bool := (ObeliskDictionary.pairD modelD alg_s alg_foldpreyf)
theorem alg_foldpreysf_verified : alg_foldpreysf = false := by decide

def alg_foldpreytf : Bool := (ObeliskDictionary.pairD modelD alg_t alg_foldpreyf)
theorem alg_foldpreytf_verified : alg_foldpreytf = true := by decide

def alg_foldprexf : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_foldpremidf) alg_r)
theorem alg_foldprexf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldprexf) = [false, false, false, false] := by decide

def alg_foldprexsf : Bool := (ObeliskDictionary.pairD modelD alg_s alg_foldprexf)
theorem alg_foldprexsf_verified : alg_foldprexsf = false := by decide

def alg_foldprextf : Bool := (ObeliskDictionary.pairD modelD alg_t alg_foldprexf)
theorem alg_foldprextf_verified : alg_foldprextf = false := by decide

def alg_rivalpremidf : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_preactorf alg_s)) alg_r)))
theorem alg_rivalpremidf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpremidf) = [true, true, true, true] := by decide

def alg_rivalpreyf : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_rivalpremidf (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r))) alg_r)
theorem alg_rivalpreyf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpreyf) = [false, false, false, false] := by decide

def alg_rivalpreysf : Bool := (ObeliskDictionary.pairD modelD alg_s alg_rivalpreyf)
theorem alg_rivalpreysf_verified : alg_rivalpreysf = false := by decide

def alg_rivalpreytf : Bool := (ObeliskDictionary.pairD modelD alg_t alg_rivalpreyf)
theorem alg_rivalpreytf_verified : alg_rivalpreytf = false := by decide

def alg_rivalprexf : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_rivalpremidf) alg_r)
theorem alg_rivalprexf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalprexf) = [true, true, true, true] := by decide

def alg_rivalprexsf : Bool := (ObeliskDictionary.pairD modelD alg_s alg_rivalprexf)
theorem alg_rivalprexsf_verified : alg_rivalprexsf = false := by decide

def alg_rivalprextf : Bool := (ObeliskDictionary.pairD modelD alg_t alg_rivalprexf)
theorem alg_rivalprextf_verified : alg_rivalprextf = true := by decide

def alg_postactorf : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_uf) alg_uf)
theorem alg_postactorf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_postactorf) = [false, false, false, false] := by decide

def alg_foldpostmidf : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_uf) alg_r) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r)))
theorem alg_foldpostmidf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpostmidf) = [true, true, true, false] := by decide

def alg_foldpostyf : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_foldpostmidf (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_uf) alg_r))) alg_r)
theorem alg_foldpostyf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpostyf) = [true, true, true, true] := by decide

def alg_foldpostysf : Bool := (ObeliskDictionary.pairD modelD alg_s alg_foldpostyf)
theorem alg_foldpostysf_verified : alg_foldpostysf = false := by decide

def alg_foldpostytf : Bool := (ObeliskDictionary.pairD modelD alg_t alg_foldpostyf)
theorem alg_foldpostytf_verified : alg_foldpostytf = true := by decide

def alg_foldpostxf : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_foldpostmidf) alg_r)
theorem alg_foldpostxf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpostxf) = [true, true, true, false] := by decide

def alg_foldpostxsf : Bool := (ObeliskDictionary.pairD modelD alg_s alg_foldpostxf)
theorem alg_foldpostxsf_verified : alg_foldpostxsf = true := by decide

def alg_foldpostxtf : Bool := (ObeliskDictionary.pairD modelD alg_t alg_foldpostxf)
theorem alg_foldpostxtf_verified : alg_foldpostxtf = false := by decide

def alg_rivalpostmidf : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_uf) alg_r) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_postactorf alg_t)) alg_r)))
theorem alg_rivalpostmidf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpostmidf) = [true, true, true, false] := by decide

def alg_rivalpostyf : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_rivalpostmidf (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_uf) alg_r))) alg_r)
theorem alg_rivalpostyf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpostyf) = [true, true, true, true] := by decide

def alg_rivalpostysf : Bool := (ObeliskDictionary.pairD modelD alg_s alg_rivalpostyf)
theorem alg_rivalpostysf_verified : alg_rivalpostysf = false := by decide

def alg_rivalpostytf : Bool := (ObeliskDictionary.pairD modelD alg_t alg_rivalpostyf)
theorem alg_rivalpostytf_verified : alg_rivalpostytf = true := by decide

def alg_rivalpostxf : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_rivalpostmidf) alg_r)
theorem alg_rivalpostxf_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpostxf) = [true, true, true, false] := by decide

def alg_rivalpostxsf : Bool := (ObeliskDictionary.pairD modelD alg_s alg_rivalpostxf)
theorem alg_rivalpostxsf_verified : alg_rivalpostxsf = true := by decide

def alg_rivalpostxtf : Bool := (ObeliskDictionary.pairD modelD alg_t alg_rivalpostxf)
theorem alg_rivalpostxtf_verified : alg_rivalpostxtf = false := by decide

def alg_pg : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r)
theorem alg_pg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pg) = [true, true, true, true] := by decide

def alg_qg : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r)
theorem alg_qg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_qg) = [false, false, false, true] := by decide

def alg_ug : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_pg alg_qg)) alg_r)
theorem alg_ug_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ug) = [true, true, true, false] := by decide

def alg_preactorg : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_s)
theorem alg_preactorg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_preactorg) = [false, false, false, true] := by decide

def alg_foldpremidg : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_z) alg_r)))
theorem alg_foldpremidg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpremidg) = [true, true, true, true] := by decide

def alg_foldpreyg : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_foldpremidg (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r))) alg_r)
theorem alg_foldpreyg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpreyg) = [true, true, true, true] := by decide

def alg_foldpreysg : Bool := (ObeliskDictionary.pairD modelD alg_s alg_foldpreyg)
theorem alg_foldpreysg_verified : alg_foldpreysg = false := by decide

def alg_foldpreytg : Bool := (ObeliskDictionary.pairD modelD alg_t alg_foldpreyg)
theorem alg_foldpreytg_verified : alg_foldpreytg = true := by decide

def alg_foldprexg : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_foldpremidg) alg_r)
theorem alg_foldprexg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldprexg) = [true, true, true, true] := by decide

def alg_foldprexsg : Bool := (ObeliskDictionary.pairD modelD alg_s alg_foldprexg)
theorem alg_foldprexsg_verified : alg_foldprexsg = false := by decide

def alg_foldprextg : Bool := (ObeliskDictionary.pairD modelD alg_t alg_foldprexg)
theorem alg_foldprextg_verified : alg_foldprextg = true := by decide

def alg_rivalpremidg : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_preactorg alg_z)) alg_r)))
theorem alg_rivalpremidg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpremidg) = [true, true, true, true] := by decide

def alg_rivalpreyg : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_rivalpremidg (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r))) alg_r)
theorem alg_rivalpreyg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpreyg) = [true, true, true, true] := by decide

def alg_rivalpreysg : Bool := (ObeliskDictionary.pairD modelD alg_s alg_rivalpreyg)
theorem alg_rivalpreysg_verified : alg_rivalpreysg = false := by decide

def alg_rivalpreytg : Bool := (ObeliskDictionary.pairD modelD alg_t alg_rivalpreyg)
theorem alg_rivalpreytg_verified : alg_rivalpreytg = true := by decide

def alg_rivalprexg : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_rivalpremidg) alg_r)
theorem alg_rivalprexg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalprexg) = [true, true, true, true] := by decide

def alg_rivalprexsg : Bool := (ObeliskDictionary.pairD modelD alg_s alg_rivalprexg)
theorem alg_rivalprexsg_verified : alg_rivalprexsg = false := by decide

def alg_rivalprextg : Bool := (ObeliskDictionary.pairD modelD alg_t alg_rivalprexg)
theorem alg_rivalprextg_verified : alg_rivalprextg = true := by decide

def alg_postactorg : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_ug) alg_ug)
theorem alg_postactorg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_postactorg) = [false, false, false, true] := by decide

def alg_foldpostmidg : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_ug) alg_r) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r)))
theorem alg_foldpostmidg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpostmidg) = [false, false, false, true] := by decide

def alg_foldpostyg : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_foldpostmidg (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_ug) alg_r))) alg_r)
theorem alg_foldpostyg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpostyg) = [true, true, true, true] := by decide

def alg_foldpostysg : Bool := (ObeliskDictionary.pairD modelD alg_s alg_foldpostyg)
theorem alg_foldpostysg_verified : alg_foldpostysg = false := by decide

def alg_foldpostytg : Bool := (ObeliskDictionary.pairD modelD alg_t alg_foldpostyg)
theorem alg_foldpostytg_verified : alg_foldpostytg = true := by decide

def alg_foldpostxg : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_foldpostmidg) alg_r)
theorem alg_foldpostxg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpostxg) = [false, false, false, false] := by decide

def alg_foldpostxsg : Bool := (ObeliskDictionary.pairD modelD alg_s alg_foldpostxg)
theorem alg_foldpostxsg_verified : alg_foldpostxsg = false := by decide

def alg_foldpostxtg : Bool := (ObeliskDictionary.pairD modelD alg_t alg_foldpostxg)
theorem alg_foldpostxtg_verified : alg_foldpostxtg = false := by decide

def alg_rivalpostmidg : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_ug) alg_r) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_postactorg alg_s)) alg_r)))
theorem alg_rivalpostmidg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpostmidg) = [true, true, true, true] := by decide

def alg_rivalpostyg : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_rivalpostmidg (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_ug) alg_r))) alg_r)
theorem alg_rivalpostyg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpostyg) = [false, false, false, false] := by decide

def alg_rivalpostysg : Bool := (ObeliskDictionary.pairD modelD alg_s alg_rivalpostyg)
theorem alg_rivalpostysg_verified : alg_rivalpostysg = false := by decide

def alg_rivalpostytg : Bool := (ObeliskDictionary.pairD modelD alg_t alg_rivalpostyg)
theorem alg_rivalpostytg_verified : alg_rivalpostytg = false := by decide

def alg_rivalpostxg : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_rivalpostmidg) alg_r)
theorem alg_rivalpostxg_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpostxg) = [true, true, true, true] := by decide

def alg_rivalpostxsg : Bool := (ObeliskDictionary.pairD modelD alg_s alg_rivalpostxg)
theorem alg_rivalpostxsg_verified : alg_rivalpostxsg = false := by decide

def alg_rivalpostxtg : Bool := (ObeliskDictionary.pairD modelD alg_t alg_rivalpostxg)
theorem alg_rivalpostxtg_verified : alg_rivalpostxtg = true := by decide

def alg_ph : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r)
theorem alg_ph_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ph) = [true, true, true, true] := by decide

def alg_qh : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r)
theorem alg_qh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_qh) = [true, true, true, false] := by decide

def alg_uh : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_ph alg_qh)) alg_r)
theorem alg_uh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_uh) = [false, false, false, false] := by decide

def alg_preactorh : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_s)
theorem alg_preactorh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_preactorh) = [false, false, false, true] := by decide

def alg_foldpremidh : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_t) alg_r)))
theorem alg_foldpremidh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpremidh) = [false, false, false, true] := by decide

def alg_foldpreyh : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_foldpremidh (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r))) alg_r)
theorem alg_foldpreyh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpreyh) = [true, true, true, false] := by decide

def alg_foldpreysh : Bool := (ObeliskDictionary.pairD modelD alg_s alg_foldpreyh)
theorem alg_foldpreysh_verified : alg_foldpreysh = true := by decide

def alg_foldpreyth : Bool := (ObeliskDictionary.pairD modelD alg_t alg_foldpreyh)
theorem alg_foldpreyth_verified : alg_foldpreyth = false := by decide

def alg_foldprexh : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_foldpremidh) alg_r)
theorem alg_foldprexh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldprexh) = [false, false, false, false] := by decide

def alg_foldprexsh : Bool := (ObeliskDictionary.pairD modelD alg_s alg_foldprexh)
theorem alg_foldprexsh_verified : alg_foldprexsh = false := by decide

def alg_foldprexth : Bool := (ObeliskDictionary.pairD modelD alg_t alg_foldprexh)
theorem alg_foldprexth_verified : alg_foldprexth = false := by decide

def alg_rivalpremidh : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_preactorh alg_t)) alg_r)))
theorem alg_rivalpremidh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpremidh) = [true, true, true, false] := by decide

def alg_rivalpreyh : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_rivalpremidh (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r))) alg_r)
theorem alg_rivalpreyh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpreyh) = [false, false, false, false] := by decide

def alg_rivalpreysh : Bool := (ObeliskDictionary.pairD modelD alg_s alg_rivalpreyh)
theorem alg_rivalpreysh_verified : alg_rivalpreysh = false := by decide

def alg_rivalpreyth : Bool := (ObeliskDictionary.pairD modelD alg_t alg_rivalpreyh)
theorem alg_rivalpreyth_verified : alg_rivalpreyth = false := by decide

def alg_rivalprexh : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_rivalpremidh) alg_r)
theorem alg_rivalprexh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalprexh) = [true, true, true, false] := by decide

def alg_rivalprexsh : Bool := (ObeliskDictionary.pairD modelD alg_s alg_rivalprexh)
theorem alg_rivalprexsh_verified : alg_rivalprexsh = true := by decide

def alg_rivalprexth : Bool := (ObeliskDictionary.pairD modelD alg_t alg_rivalprexh)
theorem alg_rivalprexth_verified : alg_rivalprexth = false := by decide

def alg_postactorh : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_uh) alg_uh)
theorem alg_postactorh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_postactorh) = [false, false, false, false] := by decide

def alg_foldpostmidh : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_uh) alg_r) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r)))
theorem alg_foldpostmidh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpostmidh) = [true, true, true, true] := by decide

def alg_foldpostyh : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_foldpostmidh (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_uh) alg_r))) alg_r)
theorem alg_foldpostyh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpostyh) = [true, true, true, false] := by decide

def alg_foldpostysh : Bool := (ObeliskDictionary.pairD modelD alg_s alg_foldpostyh)
theorem alg_foldpostysh_verified : alg_foldpostysh = true := by decide

def alg_foldpostyth : Bool := (ObeliskDictionary.pairD modelD alg_t alg_foldpostyh)
theorem alg_foldpostyth_verified : alg_foldpostyth = false := by decide

def alg_foldpostxh : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_foldpostmidh) alg_r)
theorem alg_foldpostxh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpostxh) = [true, true, true, true] := by decide

def alg_foldpostxsh : Bool := (ObeliskDictionary.pairD modelD alg_s alg_foldpostxh)
theorem alg_foldpostxsh_verified : alg_foldpostxsh = false := by decide

def alg_foldpostxth : Bool := (ObeliskDictionary.pairD modelD alg_t alg_foldpostxh)
theorem alg_foldpostxth_verified : alg_foldpostxth = true := by decide

def alg_rivalpostmidh : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_uh) alg_r) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_postactorh alg_s)) alg_r)))
theorem alg_rivalpostmidh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpostmidh) = [true, true, true, true] := by decide

def alg_rivalpostyh : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_rivalpostmidh (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_uh) alg_r))) alg_r)
theorem alg_rivalpostyh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpostyh) = [true, true, true, false] := by decide

def alg_rivalpostysh : Bool := (ObeliskDictionary.pairD modelD alg_s alg_rivalpostyh)
theorem alg_rivalpostysh_verified : alg_rivalpostysh = true := by decide

def alg_rivalpostyth : Bool := (ObeliskDictionary.pairD modelD alg_t alg_rivalpostyh)
theorem alg_rivalpostyth_verified : alg_rivalpostyth = false := by decide

def alg_rivalpostxh : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_rivalpostmidh) alg_r)
theorem alg_rivalpostxh_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpostxh) = [true, true, true, true] := by decide

def alg_rivalpostxsh : Bool := (ObeliskDictionary.pairD modelD alg_s alg_rivalpostxh)
theorem alg_rivalpostxsh_verified : alg_rivalpostxsh = false := by decide

def alg_rivalpostxth : Bool := (ObeliskDictionary.pairD modelD alg_t alg_rivalpostxh)
theorem alg_rivalpostxth_verified : alg_rivalpostxth = true := by decide

def alg_pi : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r)
theorem alg_pi_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pi) = [true, true, true, true] := by decide

def alg_qi : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r)
theorem alg_qi_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_qi) = [true, true, true, true] := by decide

def alg_ui : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_pi alg_qi)) alg_r)
theorem alg_ui_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ui) = [true, true, true, true] := by decide

def alg_preactori : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_s)
theorem alg_preactori_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_preactori) = [false, false, false, true] := by decide

def alg_foldpremidi : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r)))
theorem alg_foldpremidi_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpremidi) = [true, true, true, false] := by decide

def alg_foldpreyi : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_foldpremidi (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r))) alg_r)
theorem alg_foldpreyi_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpreyi) = [false, false, false, false] := by decide

def alg_foldpreysi : Bool := (ObeliskDictionary.pairD modelD alg_s alg_foldpreyi)
theorem alg_foldpreysi_verified : alg_foldpreysi = false := by decide

def alg_foldpreyti : Bool := (ObeliskDictionary.pairD modelD alg_t alg_foldpreyi)
theorem alg_foldpreyti_verified : alg_foldpreyti = false := by decide

def alg_foldprexi : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_foldpremidi) alg_r)
theorem alg_foldprexi_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldprexi) = [true, true, true, false] := by decide

def alg_foldprexsi : Bool := (ObeliskDictionary.pairD modelD alg_s alg_foldprexi)
theorem alg_foldprexsi_verified : alg_foldprexsi = true := by decide

def alg_foldprexti : Bool := (ObeliskDictionary.pairD modelD alg_t alg_foldprexi)
theorem alg_foldprexti_verified : alg_foldprexti = false := by decide

def alg_rivalpremidi : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_preactori alg_s)) alg_r)))
theorem alg_rivalpremidi_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpremidi) = [false, false, false, true] := by decide

def alg_rivalpreyi : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_rivalpremidi (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r))) alg_r)
theorem alg_rivalpreyi_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpreyi) = [true, true, true, false] := by decide

def alg_rivalpreysi : Bool := (ObeliskDictionary.pairD modelD alg_s alg_rivalpreyi)
theorem alg_rivalpreysi_verified : alg_rivalpreysi = true := by decide

def alg_rivalpreyti : Bool := (ObeliskDictionary.pairD modelD alg_t alg_rivalpreyi)
theorem alg_rivalpreyti_verified : alg_rivalpreyti = false := by decide

def alg_rivalprexi : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_rivalpremidi) alg_r)
theorem alg_rivalprexi_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalprexi) = [false, false, false, false] := by decide

def alg_rivalprexsi : Bool := (ObeliskDictionary.pairD modelD alg_s alg_rivalprexi)
theorem alg_rivalprexsi_verified : alg_rivalprexsi = false := by decide

def alg_rivalprexti : Bool := (ObeliskDictionary.pairD modelD alg_t alg_rivalprexi)
theorem alg_rivalprexti_verified : alg_rivalprexti = false := by decide

def alg_postactori : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_ui) alg_ui)
theorem alg_postactori_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_postactori) = [false, false, false, true] := by decide

def alg_foldpostmidi : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_ui) alg_r) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_s) alg_r)))
theorem alg_foldpostmidi_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpostmidi) = [true, true, true, false] := by decide

def alg_foldpostyi : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_foldpostmidi (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_ui) alg_r))) alg_r)
theorem alg_foldpostyi_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpostyi) = [false, false, false, false] := by decide

def alg_foldpostysi : Bool := (ObeliskDictionary.pairD modelD alg_s alg_foldpostyi)
theorem alg_foldpostysi_verified : alg_foldpostysi = false := by decide

def alg_foldpostyti : Bool := (ObeliskDictionary.pairD modelD alg_t alg_foldpostyi)
theorem alg_foldpostyti_verified : alg_foldpostyti = false := by decide

def alg_foldpostxi : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_foldpostmidi) alg_r)
theorem alg_foldpostxi_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_foldpostxi) = [true, true, true, false] := by decide

def alg_foldpostxsi : Bool := (ObeliskDictionary.pairD modelD alg_s alg_foldpostxi)
theorem alg_foldpostxsi_verified : alg_foldpostxsi = true := by decide

def alg_foldpostxti : Bool := (ObeliskDictionary.pairD modelD alg_t alg_foldpostxi)
theorem alg_foldpostxti_verified : alg_foldpostxti = false := by decide

def alg_rivalpostmidi : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_ui) alg_r) (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_postactori alg_s)) alg_r)))
theorem alg_rivalpostmidi_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpostmidi) = [false, false, false, true] := by decide

def alg_rivalpostyi : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r (ObeliskDictionary.turnProfile modelD alg_rivalpostmidi (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_ui) alg_r))) alg_r)
theorem alg_rivalpostyi_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpostyi) = [true, true, true, false] := by decide

def alg_rivalpostysi : Bool := (ObeliskDictionary.pairD modelD alg_s alg_rivalpostyi)
theorem alg_rivalpostysi_verified : alg_rivalpostysi = true := by decide

def alg_rivalpostyti : Bool := (ObeliskDictionary.pairD modelD alg_t alg_rivalpostyi)
theorem alg_rivalpostyti_verified : alg_rivalpostyti = false := by decide

def alg_rivalpostxi : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.turnProfile modelD alg_r alg_rivalpostmidi) alg_r)
theorem alg_rivalpostxi_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_rivalpostxi) = [false, false, false, false] := by decide

def alg_rivalpostxsi : Bool := (ObeliskDictionary.pairD modelD alg_s alg_rivalpostxi)
theorem alg_rivalpostxsi_verified : alg_rivalpostxsi = false := by decide

def alg_rivalpostxti : Bool := (ObeliskDictionary.pairD modelD alg_t alg_rivalpostxi)
theorem alg_rivalpostxti_verified : alg_rivalpostxti = false := by decide

def read_foldprexcol : List Nat := (ObeliskDictionary.packJointReadings [[(if alg_foldprexsa then 1 else 0), (if alg_foldprexsb then 1 else 0), (if alg_foldprexsc then 1 else 0), (if alg_foldprexsd then 1 else 0), (if alg_foldprexse then 1 else 0), (if alg_foldprexsf then 1 else 0), (if alg_foldprexsg then 1 else 0), (if alg_foldprexsh then 1 else 0), (if alg_foldprexsi then 1 else 0)], [(if alg_foldprexta then 1 else 0), (if alg_foldprextb then 1 else 0), (if alg_foldprextc then 1 else 0), (if alg_foldprextd then 1 else 0), (if alg_foldprexte then 1 else 0), (if alg_foldprextf then 1 else 0), (if alg_foldprextg then 1 else 0), (if alg_foldprexth then 1 else 0), (if alg_foldprexti then 1 else 0)]] 9)

def read_foldpreycol : List Nat := (ObeliskDictionary.packJointReadings [[(if alg_foldpreysa then 1 else 0), (if alg_foldpreysb then 1 else 0), (if alg_foldpreysc then 1 else 0), (if alg_foldpreysd then 1 else 0), (if alg_foldpreyse then 1 else 0), (if alg_foldpreysf then 1 else 0), (if alg_foldpreysg then 1 else 0), (if alg_foldpreysh then 1 else 0), (if alg_foldpreysi then 1 else 0)], [(if alg_foldpreyta then 1 else 0), (if alg_foldpreytb then 1 else 0), (if alg_foldpreytc then 1 else 0), (if alg_foldpreytd then 1 else 0), (if alg_foldpreyte then 1 else 0), (if alg_foldpreytf then 1 else 0), (if alg_foldpreytg then 1 else 0), (if alg_foldpreyth then 1 else 0), (if alg_foldpreyti then 1 else 0)]] 9)

def read_foldprepair : List Nat := (ObeliskDictionary.packJointReadings [read_foldprexcol, read_foldpreycol] 9)

def read_foldpostxcol : List Nat := (ObeliskDictionary.packJointReadings [[(if alg_foldpostxsa then 1 else 0), (if alg_foldpostxsb then 1 else 0), (if alg_foldpostxsc then 1 else 0), (if alg_foldpostxsd then 1 else 0), (if alg_foldpostxse then 1 else 0), (if alg_foldpostxsf then 1 else 0), (if alg_foldpostxsg then 1 else 0), (if alg_foldpostxsh then 1 else 0), (if alg_foldpostxsi then 1 else 0)], [(if alg_foldpostxta then 1 else 0), (if alg_foldpostxtb then 1 else 0), (if alg_foldpostxtc then 1 else 0), (if alg_foldpostxtd then 1 else 0), (if alg_foldpostxte then 1 else 0), (if alg_foldpostxtf then 1 else 0), (if alg_foldpostxtg then 1 else 0), (if alg_foldpostxth then 1 else 0), (if alg_foldpostxti then 1 else 0)]] 9)

def read_foldpostycol : List Nat := (ObeliskDictionary.packJointReadings [[(if alg_foldpostysa then 1 else 0), (if alg_foldpostysb then 1 else 0), (if alg_foldpostysc then 1 else 0), (if alg_foldpostysd then 1 else 0), (if alg_foldpostyse then 1 else 0), (if alg_foldpostysf then 1 else 0), (if alg_foldpostysg then 1 else 0), (if alg_foldpostysh then 1 else 0), (if alg_foldpostysi then 1 else 0)], [(if alg_foldpostyta then 1 else 0), (if alg_foldpostytb then 1 else 0), (if alg_foldpostytc then 1 else 0), (if alg_foldpostytd then 1 else 0), (if alg_foldpostyte then 1 else 0), (if alg_foldpostytf then 1 else 0), (if alg_foldpostytg then 1 else 0), (if alg_foldpostyth then 1 else 0), (if alg_foldpostyti then 1 else 0)]] 9)

def read_foldpostpair : List Nat := (ObeliskDictionary.packJointReadings [read_foldpostxcol, read_foldpostycol] 9)

def read_rivalprexcol : List Nat := (ObeliskDictionary.packJointReadings [[(if alg_rivalprexsa then 1 else 0), (if alg_rivalprexsb then 1 else 0), (if alg_rivalprexsc then 1 else 0), (if alg_rivalprexsd then 1 else 0), (if alg_rivalprexse then 1 else 0), (if alg_rivalprexsf then 1 else 0), (if alg_rivalprexsg then 1 else 0), (if alg_rivalprexsh then 1 else 0), (if alg_rivalprexsi then 1 else 0)], [(if alg_rivalprexta then 1 else 0), (if alg_rivalprextb then 1 else 0), (if alg_rivalprextc then 1 else 0), (if alg_rivalprextd then 1 else 0), (if alg_rivalprexte then 1 else 0), (if alg_rivalprextf then 1 else 0), (if alg_rivalprextg then 1 else 0), (if alg_rivalprexth then 1 else 0), (if alg_rivalprexti then 1 else 0)]] 9)

def read_rivalpreycol : List Nat := (ObeliskDictionary.packJointReadings [[(if alg_rivalpreysa then 1 else 0), (if alg_rivalpreysb then 1 else 0), (if alg_rivalpreysc then 1 else 0), (if alg_rivalpreysd then 1 else 0), (if alg_rivalpreyse then 1 else 0), (if alg_rivalpreysf then 1 else 0), (if alg_rivalpreysg then 1 else 0), (if alg_rivalpreysh then 1 else 0), (if alg_rivalpreysi then 1 else 0)], [(if alg_rivalpreyta then 1 else 0), (if alg_rivalpreytb then 1 else 0), (if alg_rivalpreytc then 1 else 0), (if alg_rivalpreytd then 1 else 0), (if alg_rivalpreyte then 1 else 0), (if alg_rivalpreytf then 1 else 0), (if alg_rivalpreytg then 1 else 0), (if alg_rivalpreyth then 1 else 0), (if alg_rivalpreyti then 1 else 0)]] 9)

def read_rivalprepair : List Nat := (ObeliskDictionary.packJointReadings [read_rivalprexcol, read_rivalpreycol] 9)

def read_rivalpostxcol : List Nat := (ObeliskDictionary.packJointReadings [[(if alg_rivalpostxsa then 1 else 0), (if alg_rivalpostxsb then 1 else 0), (if alg_rivalpostxsc then 1 else 0), (if alg_rivalpostxsd then 1 else 0), (if alg_rivalpostxse then 1 else 0), (if alg_rivalpostxsf then 1 else 0), (if alg_rivalpostxsg then 1 else 0), (if alg_rivalpostxsh then 1 else 0), (if alg_rivalpostxsi then 1 else 0)], [(if alg_rivalpostxta then 1 else 0), (if alg_rivalpostxtb then 1 else 0), (if alg_rivalpostxtc then 1 else 0), (if alg_rivalpostxtd then 1 else 0), (if alg_rivalpostxte then 1 else 0), (if alg_rivalpostxtf then 1 else 0), (if alg_rivalpostxtg then 1 else 0), (if alg_rivalpostxth then 1 else 0), (if alg_rivalpostxti then 1 else 0)]] 9)

def read_rivalpostycol : List Nat := (ObeliskDictionary.packJointReadings [[(if alg_rivalpostysa then 1 else 0), (if alg_rivalpostysb then 1 else 0), (if alg_rivalpostysc then 1 else 0), (if alg_rivalpostysd then 1 else 0), (if alg_rivalpostyse then 1 else 0), (if alg_rivalpostysf then 1 else 0), (if alg_rivalpostysg then 1 else 0), (if alg_rivalpostysh then 1 else 0), (if alg_rivalpostysi then 1 else 0)], [(if alg_rivalpostyta then 1 else 0), (if alg_rivalpostytb then 1 else 0), (if alg_rivalpostytc then 1 else 0), (if alg_rivalpostytd then 1 else 0), (if alg_rivalpostyte then 1 else 0), (if alg_rivalpostytf then 1 else 0), (if alg_rivalpostytg then 1 else 0), (if alg_rivalpostyth then 1 else 0), (if alg_rivalpostyti then 1 else 0)]] 9)

def read_rivalpostpair : List Nat := (ObeliskDictionary.packJointReadings [read_rivalpostxcol, read_rivalpostycol] 9)

def r_0_list : List Nat := read_foldprepair
def r_0 (i : Fin 9) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8]
def q_0 (i : Fin 9) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_proved : ObeliskUnified.Covers r_0 q_0 := (fibre_iff r_0 q_0).mp (checkFibre_sound rfl)

def r_1_list : List Nat := read_foldpostpair
def r_1 (i : Fin 9) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8]
def q_1 (i : Fin 9) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def r_2_list : List Nat := read_foldprexcol
def r_2 (i : Fin 9) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := read_foldpostxcol
def q_2 (i : Fin 9) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 9)) (y := (⟨5, by decide⟩ : Fin 9)) rfl (by decide) ((fibre_iff r_2 q_2).mpr h)

def r_3_list : List Nat := read_foldpreycol
def r_3 (i : Fin 9) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := read_foldpostycol
def q_3 (i : Fin 9) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_proved : ObeliskUnified.Covers r_3 q_3 := (fibre_iff r_3 q_3).mp (checkFibre_sound rfl)

def r_4_list : List Nat := read_rivalprepair
def r_4 (i : Fin 9) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8]
def q_4 (i : Fin 9) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_proved : ObeliskUnified.Covers r_4 q_4 := (fibre_iff r_4 q_4).mp (checkFibre_sound rfl)

def r_5_list : List Nat := read_rivalpostpair
def r_5 (i : Fin 9) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8]
def q_5 (i : Fin 9) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_proved : ObeliskUnified.Covers r_5 q_5 := (fibre_iff r_5 q_5).mp (checkFibre_sound rfl)

def r_6_list : List Nat := read_rivalprexcol
def r_6 (i : Fin 9) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := read_rivalpostxcol
def q_6 (i : Fin 9) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_refuted : ¬ ObeliskUnified.Covers r_6 q_6 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 9)) (y := (⟨3, by decide⟩ : Fin 9)) rfl (by decide) ((fibre_iff r_6 q_6).mpr h)

def r_7_list : List Nat := read_rivalpreycol
def r_7 (i : Fin 9) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := read_rivalpostycol
def q_7 (i : Fin 9) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_refuted : ¬ ObeliskUnified.Covers r_7 q_7 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 9)) (y := (⟨5, by decide⟩ : Fin 9)) rfl (by decide) ((fibre_iff r_7 q_7).mpr h)

#print axioms modelD_valid
#print axioms alg_r_verified
#print axioms alg_a_verified
#print axioms alg_b_verified
#print axioms alg_c_verified
#print axioms alg_t_verified
#print axioms alg_s_verified
#print axioms alg_z_verified
#print axioms alg_pa_verified
#print axioms alg_qa_verified
#print axioms alg_ua_verified
#print axioms alg_preactora_verified
#print axioms alg_foldpremida_verified
#print axioms alg_foldpreya_verified
#print axioms alg_foldpreysa_verified
#print axioms alg_foldpreyta_verified
#print axioms alg_foldprexa_verified
#print axioms alg_foldprexsa_verified
#print axioms alg_foldprexta_verified
#print axioms alg_rivalpremida_verified
#print axioms alg_rivalpreya_verified
#print axioms alg_rivalpreysa_verified
#print axioms alg_rivalpreyta_verified
#print axioms alg_rivalprexa_verified
#print axioms alg_rivalprexsa_verified
#print axioms alg_rivalprexta_verified
#print axioms alg_postactora_verified
#print axioms alg_foldpostmida_verified
#print axioms alg_foldpostya_verified
#print axioms alg_foldpostysa_verified
#print axioms alg_foldpostyta_verified
#print axioms alg_foldpostxa_verified
#print axioms alg_foldpostxsa_verified
#print axioms alg_foldpostxta_verified
#print axioms alg_rivalpostmida_verified
#print axioms alg_rivalpostya_verified
#print axioms alg_rivalpostysa_verified
#print axioms alg_rivalpostyta_verified
#print axioms alg_rivalpostxa_verified
#print axioms alg_rivalpostxsa_verified
#print axioms alg_rivalpostxta_verified
#print axioms alg_pb_verified
#print axioms alg_qb_verified
#print axioms alg_ub_verified
#print axioms alg_preactorb_verified
#print axioms alg_foldpremidb_verified
#print axioms alg_foldpreyb_verified
#print axioms alg_foldpreysb_verified
#print axioms alg_foldpreytb_verified
#print axioms alg_foldprexb_verified
#print axioms alg_foldprexsb_verified
#print axioms alg_foldprextb_verified
#print axioms alg_rivalpremidb_verified
#print axioms alg_rivalpreyb_verified
#print axioms alg_rivalpreysb_verified
#print axioms alg_rivalpreytb_verified
#print axioms alg_rivalprexb_verified
#print axioms alg_rivalprexsb_verified
#print axioms alg_rivalprextb_verified
#print axioms alg_postactorb_verified
#print axioms alg_foldpostmidb_verified
#print axioms alg_foldpostyb_verified
#print axioms alg_foldpostysb_verified
#print axioms alg_foldpostytb_verified
#print axioms alg_foldpostxb_verified
#print axioms alg_foldpostxsb_verified
#print axioms alg_foldpostxtb_verified
#print axioms alg_rivalpostmidb_verified
#print axioms alg_rivalpostyb_verified
#print axioms alg_rivalpostysb_verified
#print axioms alg_rivalpostytb_verified
#print axioms alg_rivalpostxb_verified
#print axioms alg_rivalpostxsb_verified
#print axioms alg_rivalpostxtb_verified
#print axioms alg_pc_verified
#print axioms alg_qc_verified
#print axioms alg_uc_verified
#print axioms alg_preactorc_verified
#print axioms alg_foldpremidc_verified
#print axioms alg_foldpreyc_verified
#print axioms alg_foldpreysc_verified
#print axioms alg_foldpreytc_verified
#print axioms alg_foldprexc_verified
#print axioms alg_foldprexsc_verified
#print axioms alg_foldprextc_verified
#print axioms alg_rivalpremidc_verified
#print axioms alg_rivalpreyc_verified
#print axioms alg_rivalpreysc_verified
#print axioms alg_rivalpreytc_verified
#print axioms alg_rivalprexc_verified
#print axioms alg_rivalprexsc_verified
#print axioms alg_rivalprextc_verified
#print axioms alg_postactorc_verified
#print axioms alg_foldpostmidc_verified
#print axioms alg_foldpostyc_verified
#print axioms alg_foldpostysc_verified
#print axioms alg_foldpostytc_verified
#print axioms alg_foldpostxc_verified
#print axioms alg_foldpostxsc_verified
#print axioms alg_foldpostxtc_verified
#print axioms alg_rivalpostmidc_verified
#print axioms alg_rivalpostyc_verified
#print axioms alg_rivalpostysc_verified
#print axioms alg_rivalpostytc_verified
#print axioms alg_rivalpostxc_verified
#print axioms alg_rivalpostxsc_verified
#print axioms alg_rivalpostxtc_verified
#print axioms alg_pd_verified
#print axioms alg_qd_verified
#print axioms alg_ud_verified
#print axioms alg_preactord_verified
#print axioms alg_foldpremidd_verified
#print axioms alg_foldpreyd_verified
#print axioms alg_foldpreysd_verified
#print axioms alg_foldpreytd_verified
#print axioms alg_foldprexd_verified
#print axioms alg_foldprexsd_verified
#print axioms alg_foldprextd_verified
#print axioms alg_rivalpremidd_verified
#print axioms alg_rivalpreyd_verified
#print axioms alg_rivalpreysd_verified
#print axioms alg_rivalpreytd_verified
#print axioms alg_rivalprexd_verified
#print axioms alg_rivalprexsd_verified
#print axioms alg_rivalprextd_verified
#print axioms alg_postactord_verified
#print axioms alg_foldpostmidd_verified
#print axioms alg_foldpostyd_verified
#print axioms alg_foldpostysd_verified
#print axioms alg_foldpostytd_verified
#print axioms alg_foldpostxd_verified
#print axioms alg_foldpostxsd_verified
#print axioms alg_foldpostxtd_verified
#print axioms alg_rivalpostmidd_verified
#print axioms alg_rivalpostyd_verified
#print axioms alg_rivalpostysd_verified
#print axioms alg_rivalpostytd_verified
#print axioms alg_rivalpostxd_verified
#print axioms alg_rivalpostxsd_verified
#print axioms alg_rivalpostxtd_verified
#print axioms alg_pe_verified
#print axioms alg_qe_verified
#print axioms alg_ue_verified
#print axioms alg_preactore_verified
#print axioms alg_foldpremide_verified
#print axioms alg_foldpreye_verified
#print axioms alg_foldpreyse_verified
#print axioms alg_foldpreyte_verified
#print axioms alg_foldprexe_verified
#print axioms alg_foldprexse_verified
#print axioms alg_foldprexte_verified
#print axioms alg_rivalpremide_verified
#print axioms alg_rivalpreye_verified
#print axioms alg_rivalpreyse_verified
#print axioms alg_rivalpreyte_verified
#print axioms alg_rivalprexe_verified
#print axioms alg_rivalprexse_verified
#print axioms alg_rivalprexte_verified
#print axioms alg_postactore_verified
#print axioms alg_foldpostmide_verified
#print axioms alg_foldpostye_verified
#print axioms alg_foldpostyse_verified
#print axioms alg_foldpostyte_verified
#print axioms alg_foldpostxe_verified
#print axioms alg_foldpostxse_verified
#print axioms alg_foldpostxte_verified
#print axioms alg_rivalpostmide_verified
#print axioms alg_rivalpostye_verified
#print axioms alg_rivalpostyse_verified
#print axioms alg_rivalpostyte_verified
#print axioms alg_rivalpostxe_verified
#print axioms alg_rivalpostxse_verified
#print axioms alg_rivalpostxte_verified
#print axioms alg_pf_verified
#print axioms alg_qf_verified
#print axioms alg_uf_verified
#print axioms alg_preactorf_verified
#print axioms alg_foldpremidf_verified
#print axioms alg_foldpreyf_verified
#print axioms alg_foldpreysf_verified
#print axioms alg_foldpreytf_verified
#print axioms alg_foldprexf_verified
#print axioms alg_foldprexsf_verified
#print axioms alg_foldprextf_verified
#print axioms alg_rivalpremidf_verified
#print axioms alg_rivalpreyf_verified
#print axioms alg_rivalpreysf_verified
#print axioms alg_rivalpreytf_verified
#print axioms alg_rivalprexf_verified
#print axioms alg_rivalprexsf_verified
#print axioms alg_rivalprextf_verified
#print axioms alg_postactorf_verified
#print axioms alg_foldpostmidf_verified
#print axioms alg_foldpostyf_verified
#print axioms alg_foldpostysf_verified
#print axioms alg_foldpostytf_verified
#print axioms alg_foldpostxf_verified
#print axioms alg_foldpostxsf_verified
#print axioms alg_foldpostxtf_verified
#print axioms alg_rivalpostmidf_verified
#print axioms alg_rivalpostyf_verified
#print axioms alg_rivalpostysf_verified
#print axioms alg_rivalpostytf_verified
#print axioms alg_rivalpostxf_verified
#print axioms alg_rivalpostxsf_verified
#print axioms alg_rivalpostxtf_verified
#print axioms alg_pg_verified
#print axioms alg_qg_verified
#print axioms alg_ug_verified
#print axioms alg_preactorg_verified
#print axioms alg_foldpremidg_verified
#print axioms alg_foldpreyg_verified
#print axioms alg_foldpreysg_verified
#print axioms alg_foldpreytg_verified
#print axioms alg_foldprexg_verified
#print axioms alg_foldprexsg_verified
#print axioms alg_foldprextg_verified
#print axioms alg_rivalpremidg_verified
#print axioms alg_rivalpreyg_verified
#print axioms alg_rivalpreysg_verified
#print axioms alg_rivalpreytg_verified
#print axioms alg_rivalprexg_verified
#print axioms alg_rivalprexsg_verified
#print axioms alg_rivalprextg_verified
#print axioms alg_postactorg_verified
#print axioms alg_foldpostmidg_verified
#print axioms alg_foldpostyg_verified
#print axioms alg_foldpostysg_verified
#print axioms alg_foldpostytg_verified
#print axioms alg_foldpostxg_verified
#print axioms alg_foldpostxsg_verified
#print axioms alg_foldpostxtg_verified
#print axioms alg_rivalpostmidg_verified
#print axioms alg_rivalpostyg_verified
#print axioms alg_rivalpostysg_verified
#print axioms alg_rivalpostytg_verified
#print axioms alg_rivalpostxg_verified
#print axioms alg_rivalpostxsg_verified
#print axioms alg_rivalpostxtg_verified
#print axioms alg_ph_verified
#print axioms alg_qh_verified
#print axioms alg_uh_verified
#print axioms alg_preactorh_verified
#print axioms alg_foldpremidh_verified
#print axioms alg_foldpreyh_verified
#print axioms alg_foldpreysh_verified
#print axioms alg_foldpreyth_verified
#print axioms alg_foldprexh_verified
#print axioms alg_foldprexsh_verified
#print axioms alg_foldprexth_verified
#print axioms alg_rivalpremidh_verified
#print axioms alg_rivalpreyh_verified
#print axioms alg_rivalpreysh_verified
#print axioms alg_rivalpreyth_verified
#print axioms alg_rivalprexh_verified
#print axioms alg_rivalprexsh_verified
#print axioms alg_rivalprexth_verified
#print axioms alg_postactorh_verified
#print axioms alg_foldpostmidh_verified
#print axioms alg_foldpostyh_verified
#print axioms alg_foldpostysh_verified
#print axioms alg_foldpostyth_verified
#print axioms alg_foldpostxh_verified
#print axioms alg_foldpostxsh_verified
#print axioms alg_foldpostxth_verified
#print axioms alg_rivalpostmidh_verified
#print axioms alg_rivalpostyh_verified
#print axioms alg_rivalpostysh_verified
#print axioms alg_rivalpostyth_verified
#print axioms alg_rivalpostxh_verified
#print axioms alg_rivalpostxsh_verified
#print axioms alg_rivalpostxth_verified
#print axioms alg_pi_verified
#print axioms alg_qi_verified
#print axioms alg_ui_verified
#print axioms alg_preactori_verified
#print axioms alg_foldpremidi_verified
#print axioms alg_foldpreyi_verified
#print axioms alg_foldpreysi_verified
#print axioms alg_foldpreyti_verified
#print axioms alg_foldprexi_verified
#print axioms alg_foldprexsi_verified
#print axioms alg_foldprexti_verified
#print axioms alg_rivalpremidi_verified
#print axioms alg_rivalpreyi_verified
#print axioms alg_rivalpreysi_verified
#print axioms alg_rivalpreyti_verified
#print axioms alg_rivalprexi_verified
#print axioms alg_rivalprexsi_verified
#print axioms alg_rivalprexti_verified
#print axioms alg_postactori_verified
#print axioms alg_foldpostmidi_verified
#print axioms alg_foldpostyi_verified
#print axioms alg_foldpostysi_verified
#print axioms alg_foldpostyti_verified
#print axioms alg_foldpostxi_verified
#print axioms alg_foldpostxsi_verified
#print axioms alg_foldpostxti_verified
#print axioms alg_rivalpostmidi_verified
#print axioms alg_rivalpostyi_verified
#print axioms alg_rivalpostysi_verified
#print axioms alg_rivalpostyti_verified
#print axioms alg_rivalpostxi_verified
#print axioms alg_rivalpostxsi_verified
#print axioms alg_rivalpostxti_verified
#print axioms j_0_covers_proved
#print axioms j_1_covers_proved
#print axioms j_2_covers_refuted
#print axioms j_3_covers_proved
#print axioms j_4_covers_proved
#print axioms j_5_covers_proved
#print axioms j_6_covers_refuted
#print axioms j_7_covers_refuted
end Cert_Fusion
