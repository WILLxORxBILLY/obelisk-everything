import ForceDictionary
set_option autoImplicit false
namespace Cert_TwoLifts
open ObeliskFundamental

def alg_qI : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_qI_verified : ObeliskDictionary.SignedWord.eqWord alg_qI (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_qL : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_qL_verified : ObeliskDictionary.SignedWord.eqWord alg_qL (⟨fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_qR : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_qR_verified : ObeliskDictionary.SignedWord.eqWord alg_qR (⟨fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_qLR : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_qL alg_qR)
theorem alg_qLR_verified : ObeliskDictionary.SignedWord.eqWord alg_qLR (⟨fun (i : Fin 2) => ([false, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_qB : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_qB_verified : ObeliskDictionary.SignedWord.eqWord alg_qB (⟨fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_qLB : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_qL alg_qB)
theorem alg_qLB_verified : ObeliskDictionary.SignedWord.eqWord alg_qLB (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_qRB : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_qR alg_qB)
theorem alg_qRB_verified : ObeliskDictionary.SignedWord.eqWord alg_qRB (⟨fun (i : Fin 2) => ([false, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_qLRB : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_qLR alg_qB)
theorem alg_qLRB_verified : ObeliskDictionary.SignedWord.eqWord alg_qLRB (⟨fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_qC : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_qC_verified : ObeliskDictionary.SignedWord.eqWord alg_qC (⟨fun (i : Fin 2) => ([false, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_qLC : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_qL alg_qC)
theorem alg_qLC_verified : ObeliskDictionary.SignedWord.eqWord alg_qLC (⟨fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_qRC : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_qR alg_qC)
theorem alg_qRC_verified : ObeliskDictionary.SignedWord.eqWord alg_qRC (⟨fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_qLRC : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_qLR alg_qC)
theorem alg_qLRC_verified : ObeliskDictionary.SignedWord.eqWord alg_qLRC (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_qBC : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_qB alg_qC)
theorem alg_qBC_verified : ObeliskDictionary.SignedWord.eqWord alg_qBC (⟨fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_qLBC : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_qLB alg_qC)
theorem alg_qLBC_verified : ObeliskDictionary.SignedWord.eqWord alg_qLBC (⟨fun (i : Fin 2) => ([false, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_qRBC : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_qRB alg_qC)
theorem alg_qRBC_verified : ObeliskDictionary.SignedWord.eqWord alg_qRBC (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_qLRBC : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_qLRB alg_qC)
theorem alg_qLRBC_verified : ObeliskDictionary.SignedWord.eqWord alg_qLRBC (⟨fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_qsqI : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qI alg_qI))
theorem alg_qsqI_verified : alg_qsqI = false := by decide

def alg_qsqL : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qL alg_qL))
theorem alg_qsqL_verified : alg_qsqL = true := by decide

def alg_qsqR : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qR alg_qR))
theorem alg_qsqR_verified : alg_qsqR = true := by decide

def alg_qsqLR : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qLR alg_qLR))
theorem alg_qsqLR_verified : alg_qsqLR = true := by decide

def alg_qsqB : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qB alg_qB))
theorem alg_qsqB_verified : alg_qsqB = true := by decide

def alg_qsqLB : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qLB alg_qLB))
theorem alg_qsqLB_verified : alg_qsqLB = false := by decide

def alg_qsqRB : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qRB alg_qRB))
theorem alg_qsqRB_verified : alg_qsqRB = false := by decide

def alg_qsqLRB : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qLRB alg_qLRB))
theorem alg_qsqLRB_verified : alg_qsqLRB = false := by decide

def alg_qsqC : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qC alg_qC))
theorem alg_qsqC_verified : alg_qsqC = true := by decide

def alg_qsqLC : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qLC alg_qLC))
theorem alg_qsqLC_verified : alg_qsqLC = false := by decide

def alg_qsqRC : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qRC alg_qRC))
theorem alg_qsqRC_verified : alg_qsqRC = false := by decide

def alg_qsqLRC : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qLRC alg_qLRC))
theorem alg_qsqLRC_verified : alg_qsqLRC = false := by decide

def alg_qsqBC : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qBC alg_qBC))
theorem alg_qsqBC_verified : alg_qsqBC = true := by decide

def alg_qsqLBC : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qLBC alg_qLBC))
theorem alg_qsqLBC_verified : alg_qsqLBC = false := by decide

def alg_qsqRBC : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qRBC alg_qRBC))
theorem alg_qsqRBC_verified : alg_qsqRBC = false := by decide

def alg_qsqLRBC : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qLRBC alg_qLRBC))
theorem alg_qsqLRBC_verified : alg_qsqLRBC = false := by decide

def alg_qLwithR : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qL alg_qR) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_qR alg_qL))))
theorem alg_qLwithR_verified : alg_qLwithR = true := by decide

def alg_qLwithLR : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qL alg_qLR) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_qLR alg_qL))))
theorem alg_qLwithLR_verified : alg_qLwithLR = true := by decide

def alg_qLwithB : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qL alg_qB) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_qB alg_qL))))
theorem alg_qLwithB_verified : alg_qLwithB = false := by decide

def alg_qLwithC : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qL alg_qC) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_qC alg_qL))))
theorem alg_qLwithC_verified : alg_qLwithC = false := by decide

def alg_qLwithBC : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qL alg_qBC) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_qBC alg_qL))))
theorem alg_qLwithBC_verified : alg_qLwithBC = false := by decide

def alg_qRwithLR : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qR alg_qLR) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_qLR alg_qR))))
theorem alg_qRwithLR_verified : alg_qRwithLR = true := by decide

def alg_qRwithB : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qR alg_qB) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_qB alg_qR))))
theorem alg_qRwithB_verified : alg_qRwithB = false := by decide

def alg_qRwithC : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qR alg_qC) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_qC alg_qR))))
theorem alg_qRwithC_verified : alg_qRwithC = false := by decide

def alg_qRwithBC : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qR alg_qBC) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_qBC alg_qR))))
theorem alg_qRwithBC_verified : alg_qRwithBC = false := by decide

def alg_qLRwithB : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qLR alg_qB) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_qB alg_qLR))))
theorem alg_qLRwithB_verified : alg_qLRwithB = false := by decide

def alg_qLRwithC : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qLR alg_qC) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_qC alg_qLR))))
theorem alg_qLRwithC_verified : alg_qLRwithC = false := by decide

def alg_qLRwithBC : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qLR alg_qBC) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_qBC alg_qLR))))
theorem alg_qLRwithBC_verified : alg_qLRwithBC = false := by decide

def alg_qBwithC : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qB alg_qC) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_qC alg_qB))))
theorem alg_qBwithC_verified : alg_qBwithC = true := by decide

def alg_qBwithBC : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qB alg_qBC) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_qBC alg_qB))))
theorem alg_qBwithBC_verified : alg_qBwithBC = true := by decide

def alg_qCwithBC : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qC alg_qBC) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_qBC alg_qC))))
theorem alg_qCwithBC_verified : alg_qCwithBC = true := by decide

def alg_dI : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_dI_verified : ObeliskDictionary.SignedWord.eqWord alg_dI (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_dL : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_dL_verified : ObeliskDictionary.SignedWord.eqWord alg_dL (⟨fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_dR : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_dR_verified : ObeliskDictionary.SignedWord.eqWord alg_dR (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_dLR : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_dL alg_dR)
theorem alg_dLR_verified : ObeliskDictionary.SignedWord.eqWord alg_dLR (⟨fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_dB : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_dB_verified : ObeliskDictionary.SignedWord.eqWord alg_dB (⟨fun (i : Fin 2) => ([false, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_dLB : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_dL alg_dB)
theorem alg_dLB_verified : ObeliskDictionary.SignedWord.eqWord alg_dLB (⟨fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_dRB : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_dR alg_dB)
theorem alg_dRB_verified : ObeliskDictionary.SignedWord.eqWord alg_dRB (⟨fun (i : Fin 2) => ([false, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_dLRB : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_dLR alg_dB)
theorem alg_dLRB_verified : ObeliskDictionary.SignedWord.eqWord alg_dLRB (⟨fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_dC : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_dC_verified : ObeliskDictionary.SignedWord.eqWord alg_dC (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_dLC : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_dL alg_dC)
theorem alg_dLC_verified : ObeliskDictionary.SignedWord.eqWord alg_dLC (⟨fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_dRC : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_dR alg_dC)
theorem alg_dRC_verified : ObeliskDictionary.SignedWord.eqWord alg_dRC (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_dLRC : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_dLR alg_dC)
theorem alg_dLRC_verified : ObeliskDictionary.SignedWord.eqWord alg_dLRC (⟨fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_dBC : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_dB alg_dC)
theorem alg_dBC_verified : ObeliskDictionary.SignedWord.eqWord alg_dBC (⟨fun (i : Fin 2) => ([false, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_dLBC : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_dLB alg_dC)
theorem alg_dLBC_verified : ObeliskDictionary.SignedWord.eqWord alg_dLBC (⟨fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_dRBC : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_dRB alg_dC)
theorem alg_dRBC_verified : ObeliskDictionary.SignedWord.eqWord alg_dRBC (⟨fun (i : Fin 2) => ([false, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_dLRBC : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_dLRB alg_dC)
theorem alg_dLRBC_verified : ObeliskDictionary.SignedWord.eqWord alg_dLRBC (⟨fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_dsqI : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_dI alg_dI))
theorem alg_dsqI_verified : alg_dsqI = false := by decide

def alg_dsqL : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_dL alg_dL))
theorem alg_dsqL_verified : alg_dsqL = false := by decide

def alg_dsqR : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_dR alg_dR))
theorem alg_dsqR_verified : alg_dsqR = false := by decide

def alg_dsqLR : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_dLR alg_dLR))
theorem alg_dsqLR_verified : alg_dsqLR = true := by decide

def alg_dsqB : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_dB alg_dB))
theorem alg_dsqB_verified : alg_dsqB = false := by decide

def alg_dsqLB : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_dLB alg_dLB))
theorem alg_dsqLB_verified : alg_dsqLB = false := by decide

def alg_dsqRB : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_dRB alg_dRB))
theorem alg_dsqRB_verified : alg_dsqRB = false := by decide

def alg_dsqLRB : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_dLRB alg_dLRB))
theorem alg_dsqLRB_verified : alg_dsqLRB = true := by decide

def alg_dsqC : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_dC alg_dC))
theorem alg_dsqC_verified : alg_dsqC = false := by decide

def alg_dsqLC : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_dLC alg_dLC))
theorem alg_dsqLC_verified : alg_dsqLC = false := by decide

def alg_dsqRC : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_dRC alg_dRC))
theorem alg_dsqRC_verified : alg_dsqRC = false := by decide

def alg_dsqLRC : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_dLRC alg_dLRC))
theorem alg_dsqLRC_verified : alg_dsqLRC = true := by decide

def alg_dsqBC : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_dBC alg_dBC))
theorem alg_dsqBC_verified : alg_dsqBC = true := by decide

def alg_dsqLBC : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_dLBC alg_dLBC))
theorem alg_dsqLBC_verified : alg_dsqLBC = true := by decide

def alg_dsqRBC : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_dRBC alg_dRBC))
theorem alg_dsqRBC_verified : alg_dsqRBC = true := by decide

def alg_dsqLRBC : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_dLRBC alg_dLRBC))
theorem alg_dsqLRBC_verified : alg_dsqLRBC = false := by decide

def alg_dLwithR : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_dL alg_dR) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_dR alg_dL))))
theorem alg_dLwithR_verified : alg_dLwithR = true := by decide

def alg_dLwithLR : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_dL alg_dLR) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_dLR alg_dL))))
theorem alg_dLwithLR_verified : alg_dLwithLR = true := by decide

def alg_dLwithB : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_dL alg_dB) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_dB alg_dL))))
theorem alg_dLwithB_verified : alg_dLwithB = false := by decide

def alg_dLwithC : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_dL alg_dC) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_dC alg_dL))))
theorem alg_dLwithC_verified : alg_dLwithC = false := by decide

def alg_dLwithBC : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_dL alg_dBC) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_dBC alg_dL))))
theorem alg_dLwithBC_verified : alg_dLwithBC = false := by decide

def alg_dRwithLR : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_dR alg_dLR) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_dLR alg_dR))))
theorem alg_dRwithLR_verified : alg_dRwithLR = true := by decide

def alg_dRwithB : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_dR alg_dB) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_dB alg_dR))))
theorem alg_dRwithB_verified : alg_dRwithB = false := by decide

def alg_dRwithC : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_dR alg_dC) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_dC alg_dR))))
theorem alg_dRwithC_verified : alg_dRwithC = false := by decide

def alg_dRwithBC : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_dR alg_dBC) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_dBC alg_dR))))
theorem alg_dRwithBC_verified : alg_dRwithBC = false := by decide

def alg_dLRwithB : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_dLR alg_dB) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_dB alg_dLR))))
theorem alg_dLRwithB_verified : alg_dLRwithB = false := by decide

def alg_dLRwithC : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_dLR alg_dC) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_dC alg_dLR))))
theorem alg_dLRwithC_verified : alg_dLRwithC = false := by decide

def alg_dLRwithBC : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_dLR alg_dBC) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_dBC alg_dLR))))
theorem alg_dLRwithBC_verified : alg_dLRwithBC = false := by decide

def alg_dBwithC : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_dB alg_dC) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_dC alg_dB))))
theorem alg_dBwithC_verified : alg_dBwithC = true := by decide

def alg_dBwithBC : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_dB alg_dBC) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_dBC alg_dB))))
theorem alg_dBwithBC_verified : alg_dBwithBC = true := by decide

def alg_dCwithBC : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_dC alg_dBC) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_dBC alg_dC))))
theorem alg_dCwithBC_verified : alg_dCwithBC = true := by decide

def alg_qNegL : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_qL (ObeliskDictionary.SignedWord.mul alg_qR alg_qR))
theorem alg_qNegL_verified : ObeliskDictionary.SignedWord.eqWord alg_qNegL (⟨fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_qLRsign : Bool := (ObeliskDictionary.SignedWord.signBit alg_qLR)
theorem alg_qLRsign_verified : alg_qLRsign = true := by decide

def alg_qRLsign : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qR alg_qL))
theorem alg_qRLsign_verified : alg_qRLsign = false := by decide

def alg_qLBsign : Bool := (ObeliskDictionary.SignedWord.signBit alg_qLB)
theorem alg_qLBsign_verified : alg_qLBsign = true := by decide

def alg_qBLsign : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qB alg_qL))
theorem alg_qBLsign_verified : alg_qBLsign = true := by decide

def alg_dLRsign : Bool := (ObeliskDictionary.SignedWord.signBit alg_dLR)
theorem alg_dLRsign_verified : alg_dLRsign = false := by decide

def alg_dRLsign : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_dR alg_dL))
theorem alg_dRLsign_verified : alg_dRLsign = true := by decide

def alg_dLBsign : Bool := (ObeliskDictionary.SignedWord.signBit alg_dLB)
theorem alg_dLBsign_verified : alg_dLBsign = false := by decide

def alg_dBLsign : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_dB alg_dL))
theorem alg_dBLsign_verified : alg_dBLsign = false := by decide

def alg_negLRsign : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qNegL alg_qR))
theorem alg_negLRsign_verified : alg_negLRsign = false := by decide

def alg_negRLsign : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qR alg_qNegL))
theorem alg_negRLsign_verified : alg_negRLsign = true := by decide

def alg_negLBsign : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qNegL alg_qB))
theorem alg_negLBsign_verified : alg_negLBsign = false := by decide

def alg_negBLsign : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qB alg_qNegL))
theorem alg_negBLsign_verified : alg_negBLsign = false := by decide

def alg_negSquare : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul alg_qNegL alg_qNegL))
theorem alg_negSquare_verified : alg_negSquare = true := by decide

def read_ordersDiffer : List Nat := (ObeliskDictionary.otherNatLists [(if alg_qLwithR then 1 else 0), (if alg_qLwithLR then 1 else 0), (if alg_qLwithB then 1 else 0), (if alg_qLwithC then 1 else 0), (if alg_qLwithBC then 1 else 0), (if alg_qRwithLR then 1 else 0), (if alg_qRwithB then 1 else 0), (if alg_qRwithC then 1 else 0), (if alg_qRwithBC then 1 else 0), (if alg_qLRwithB then 1 else 0), (if alg_qLRwithC then 1 else 0), (if alg_qLRwithBC then 1 else 0), (if alg_qBwithC then 1 else 0), (if alg_qBwithBC then 1 else 0), (if alg_qCwithBC then 1 else 0)] [(if alg_dLwithR then 1 else 0), (if alg_dLwithLR then 1 else 0), (if alg_dLwithB then 1 else 0), (if alg_dLwithC then 1 else 0), (if alg_dLwithBC then 1 else 0), (if alg_dRwithLR then 1 else 0), (if alg_dRwithB then 1 else 0), (if alg_dRwithC then 1 else 0), (if alg_dRwithBC then 1 else 0), (if alg_dLRwithB then 1 else 0), (if alg_dLRwithC then 1 else 0), (if alg_dLRwithBC then 1 else 0), (if alg_dBwithC then 1 else 0), (if alg_dBwithBC then 1 else 0), (if alg_dCwithBC then 1 else 0)])

def read_qRelative : List Nat := (ObeliskDictionary.otherNatLists [(if alg_qLRsign then 1 else 0), (if alg_qLBsign then 1 else 0)] [(if alg_qRLsign then 1 else 0), (if alg_qBLsign then 1 else 0)])

def read_dRelative : List Nat := (ObeliskDictionary.otherNatLists [(if alg_dLRsign then 1 else 0), (if alg_dLBsign then 1 else 0)] [(if alg_dRLsign then 1 else 0), (if alg_dBLsign then 1 else 0)])

def read_nRelative : List Nat := (ObeliskDictionary.otherNatLists [(if alg_negLRsign then 1 else 0), (if alg_negLBsign then 1 else 0)] [(if alg_negRLsign then 1 else 0), (if alg_negBLsign then 1 else 0)])

def fw_0_list : List Nat := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def fw_0 (i : Fin 15) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_ordersDiffer
def fq_0 (i : Fin 15) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_1 (i : Fin 6) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := [(if alg_qsqL then 1 else 0), (if alg_qsqR then 1 else 0), (if alg_qsqLR then 1 else 0), (if alg_qsqB then 1 else 0), (if alg_qsqC then 1 else 0), (if alg_qsqBC then 1 else 0)]
def fq_1 (i : Fin 6) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_2_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_2 (i : Fin 6) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := [(if alg_dsqL then 1 else 0), (if alg_dsqR then 1 else 0), (if alg_dsqLR then 1 else 0), (if alg_dsqB then 1 else 0), (if alg_dsqC then 1 else 0), (if alg_dsqBC then 1 else 0)]
def fq_2 (i : Fin 6) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.free 0 2) := by decide

def r_3_list : List Nat := [(if alg_qsqL then 1 else 0), (if alg_qsqR then 1 else 0), (if alg_qsqLR then 1 else 0), (if alg_qsqB then 1 else 0), (if alg_qsqC then 1 else 0), (if alg_qsqBC then 1 else 0)]
def r_3 (i : Fin 6) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [(if alg_dsqL then 1 else 0), (if alg_dsqR then 1 else 0), (if alg_dsqLR then 1 else 0), (if alg_dsqB then 1 else 0), (if alg_dsqC then 1 else 0), (if alg_dsqBC then 1 else 0)]
def q_3 (i : Fin 6) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_refuted : ¬ ObeliskUnified.Covers r_3 q_3 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 6)) (y := (⟨2, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_3 q_3).mpr h)

def r_4_list : List Nat := [(if alg_qsqI then 1 else 0), (if alg_qsqL then 1 else 0), (if alg_qsqR then 1 else 0), (if alg_qsqLR then 1 else 0), (if alg_qsqB then 1 else 0), (if alg_qsqLB then 1 else 0), (if alg_qsqRB then 1 else 0), (if alg_qsqLRB then 1 else 0), (if alg_qsqC then 1 else 0), (if alg_qsqLC then 1 else 0), (if alg_qsqRC then 1 else 0), (if alg_qsqLRC then 1 else 0), (if alg_qsqBC then 1 else 0), (if alg_qsqLBC then 1 else 0), (if alg_qsqRBC then 1 else 0), (if alg_qsqLRBC then 1 else 0)]
def r_4 (i : Fin 16) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [(if alg_dsqI then 1 else 0), (if alg_dsqL then 1 else 0), (if alg_dsqR then 1 else 0), (if alg_dsqLR then 1 else 0), (if alg_dsqB then 1 else 0), (if alg_dsqLB then 1 else 0), (if alg_dsqRB then 1 else 0), (if alg_dsqLRB then 1 else 0), (if alg_dsqC then 1 else 0), (if alg_dsqLC then 1 else 0), (if alg_dsqRC then 1 else 0), (if alg_dsqLRC then 1 else 0), (if alg_dsqBC then 1 else 0), (if alg_dsqLBC then 1 else 0), (if alg_dsqRBC then 1 else 0), (if alg_dsqLRBC then 1 else 0)]
def q_4 (i : Fin 16) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨7, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def r_5_list : List Nat := [(if alg_dsqI then 1 else 0), (if alg_dsqL then 1 else 0), (if alg_dsqR then 1 else 0), (if alg_dsqLR then 1 else 0), (if alg_dsqB then 1 else 0), (if alg_dsqLB then 1 else 0), (if alg_dsqRB then 1 else 0), (if alg_dsqLRB then 1 else 0), (if alg_dsqC then 1 else 0), (if alg_dsqLC then 1 else 0), (if alg_dsqRC then 1 else 0), (if alg_dsqLRC then 1 else 0), (if alg_dsqBC then 1 else 0), (if alg_dsqLBC then 1 else 0), (if alg_dsqRBC then 1 else 0), (if alg_dsqLRBC then 1 else 0)]
def r_5 (i : Fin 16) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := [(if alg_qsqI then 1 else 0), (if alg_qsqL then 1 else 0), (if alg_qsqR then 1 else 0), (if alg_qsqLR then 1 else 0), (if alg_qsqB then 1 else 0), (if alg_qsqLB then 1 else 0), (if alg_qsqRB then 1 else 0), (if alg_qsqLRB then 1 else 0), (if alg_qsqC then 1 else 0), (if alg_qsqLC then 1 else 0), (if alg_qsqRC then 1 else 0), (if alg_qsqLRC then 1 else 0), (if alg_qsqBC then 1 else 0), (if alg_qsqLBC then 1 else 0), (if alg_qsqRBC then 1 else 0), (if alg_qsqLRBC then 1 else 0)]
def q_5 (i : Fin 16) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨1, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def fw_6_list : List Nat := [1, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 1, 1]
def fw_6 (i : Fin 15) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := [(if alg_qLwithR then 1 else 0), (if alg_qLwithLR then 1 else 0), (if alg_qLwithB then 1 else 0), (if alg_qLwithC then 1 else 0), (if alg_qLwithBC then 1 else 0), (if alg_qRwithLR then 1 else 0), (if alg_qRwithB then 1 else 0), (if alg_qRwithC then 1 else 0), (if alg_qRwithBC then 1 else 0), (if alg_qLRwithB then 1 else 0), (if alg_qLRwithC then 1 else 0), (if alg_qLRwithBC then 1 else 0), (if alg_qBwithC then 1 else 0), (if alg_qBwithBC then 1 else 0), (if alg_qCwithBC then 1 else 0)]
def fq_6 (i : Fin 15) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 2) := by decide

def fw_7_list : List Nat := [1, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 1, 1]
def fw_7 (i : Fin 15) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := [(if alg_qLwithR then 1 else 0), (if alg_qLwithLR then 1 else 0), (if alg_qLwithB then 1 else 0), (if alg_qLwithC then 1 else 0), (if alg_qLwithBC then 1 else 0), (if alg_qRwithLR then 1 else 0), (if alg_qRwithB then 1 else 0), (if alg_qRwithC then 1 else 0), (if alg_qRwithBC then 1 else 0), (if alg_qLRwithB then 1 else 0), (if alg_qLRwithC then 1 else 0), (if alg_qLRwithBC then 1 else 0), (if alg_qBwithC then 1 else 0), (if alg_qBwithBC then 1 else 0), (if alg_qCwithBC then 1 else 0)]
def fq_7 (i : Fin 15) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_8_list : List Nat := [0, 1]
def fw_8 (i : Fin 2) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := read_qRelative
def fq_8 (i : Fin 2) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_9_list : List Nat := [0, 1]
def fw_9 (i : Fin 2) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := read_qRelative
def fq_9 (i : Fin 2) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 1 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_10_list : List Nat := [0, 0]
def fw_10 (i : Fin 2) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_qRelative read_dRelative)
def fq_10 (i : Fin 2) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := [0, 0]
def fw_11 (i : Fin 2) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_qRelative read_nRelative)
def fq_11 (i : Fin 2) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := [0, 0]
def fw_12 (i : Fin 2) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := (ObeliskDictionary.otherNatLists [(if alg_qLRsign then 1 else 0), (if alg_qLBsign then 1 else 0)] [(if alg_negLRsign then 1 else 0), (if alg_negLBsign then 1 else 0)])
def fq_12 (i : Fin 2) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_13_list : List Nat := [0, 0]
def fw_13 (i : Fin 2) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := (ObeliskDictionary.otherNatLists [(if alg_qRLsign then 1 else 0), (if alg_qBLsign then 1 else 0)] [(if alg_negRLsign then 1 else 0), (if alg_negBLsign then 1 else 0)])
def fq_13 (i : Fin 2) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_14_list : List Nat := [0]
def fw_14 (i : Fin 1) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := [(if alg_negSquare then 1 else 0)]
def fq_14 (i : Fin 1) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

#print axioms alg_qI_verified
#print axioms alg_qL_verified
#print axioms alg_qR_verified
#print axioms alg_qLR_verified
#print axioms alg_qB_verified
#print axioms alg_qLB_verified
#print axioms alg_qRB_verified
#print axioms alg_qLRB_verified
#print axioms alg_qC_verified
#print axioms alg_qLC_verified
#print axioms alg_qRC_verified
#print axioms alg_qLRC_verified
#print axioms alg_qBC_verified
#print axioms alg_qLBC_verified
#print axioms alg_qRBC_verified
#print axioms alg_qLRBC_verified
#print axioms alg_qsqI_verified
#print axioms alg_qsqL_verified
#print axioms alg_qsqR_verified
#print axioms alg_qsqLR_verified
#print axioms alg_qsqB_verified
#print axioms alg_qsqLB_verified
#print axioms alg_qsqRB_verified
#print axioms alg_qsqLRB_verified
#print axioms alg_qsqC_verified
#print axioms alg_qsqLC_verified
#print axioms alg_qsqRC_verified
#print axioms alg_qsqLRC_verified
#print axioms alg_qsqBC_verified
#print axioms alg_qsqLBC_verified
#print axioms alg_qsqRBC_verified
#print axioms alg_qsqLRBC_verified
#print axioms alg_qLwithR_verified
#print axioms alg_qLwithLR_verified
#print axioms alg_qLwithB_verified
#print axioms alg_qLwithC_verified
#print axioms alg_qLwithBC_verified
#print axioms alg_qRwithLR_verified
#print axioms alg_qRwithB_verified
#print axioms alg_qRwithC_verified
#print axioms alg_qRwithBC_verified
#print axioms alg_qLRwithB_verified
#print axioms alg_qLRwithC_verified
#print axioms alg_qLRwithBC_verified
#print axioms alg_qBwithC_verified
#print axioms alg_qBwithBC_verified
#print axioms alg_qCwithBC_verified
#print axioms alg_dI_verified
#print axioms alg_dL_verified
#print axioms alg_dR_verified
#print axioms alg_dLR_verified
#print axioms alg_dB_verified
#print axioms alg_dLB_verified
#print axioms alg_dRB_verified
#print axioms alg_dLRB_verified
#print axioms alg_dC_verified
#print axioms alg_dLC_verified
#print axioms alg_dRC_verified
#print axioms alg_dLRC_verified
#print axioms alg_dBC_verified
#print axioms alg_dLBC_verified
#print axioms alg_dRBC_verified
#print axioms alg_dLRBC_verified
#print axioms alg_dsqI_verified
#print axioms alg_dsqL_verified
#print axioms alg_dsqR_verified
#print axioms alg_dsqLR_verified
#print axioms alg_dsqB_verified
#print axioms alg_dsqLB_verified
#print axioms alg_dsqRB_verified
#print axioms alg_dsqLRB_verified
#print axioms alg_dsqC_verified
#print axioms alg_dsqLC_verified
#print axioms alg_dsqRC_verified
#print axioms alg_dsqLRC_verified
#print axioms alg_dsqBC_verified
#print axioms alg_dsqLBC_verified
#print axioms alg_dsqRBC_verified
#print axioms alg_dsqLRBC_verified
#print axioms alg_dLwithR_verified
#print axioms alg_dLwithLR_verified
#print axioms alg_dLwithB_verified
#print axioms alg_dLwithC_verified
#print axioms alg_dLwithBC_verified
#print axioms alg_dRwithLR_verified
#print axioms alg_dRwithB_verified
#print axioms alg_dRwithC_verified
#print axioms alg_dRwithBC_verified
#print axioms alg_dLRwithB_verified
#print axioms alg_dLRwithC_verified
#print axioms alg_dLRwithBC_verified
#print axioms alg_dBwithC_verified
#print axioms alg_dBwithBC_verified
#print axioms alg_dCwithBC_verified
#print axioms alg_qNegL_verified
#print axioms alg_qLRsign_verified
#print axioms alg_qRLsign_verified
#print axioms alg_qLBsign_verified
#print axioms alg_qBLsign_verified
#print axioms alg_dLRsign_verified
#print axioms alg_dRLsign_verified
#print axioms alg_dLBsign_verified
#print axioms alg_dBLsign_verified
#print axioms alg_negLRsign_verified
#print axioms alg_negRLsign_verified
#print axioms alg_negLBsign_verified
#print axioms alg_negBLsign_verified
#print axioms alg_negSquare_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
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
#print axioms j_13_force_checked
#print axioms j_14_force_checked
end Cert_TwoLifts
