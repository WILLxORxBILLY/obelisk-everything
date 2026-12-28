import ForceDictionary
set_option autoImplicit false
namespace Cert_Returns
open ObeliskFundamental

def alg_qL : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_qL_verified : ObeliskDictionary.SignedWord.eqWord alg_qL (⟨fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_qR : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_qR_verified : ObeliskDictionary.SignedWord.eqWord alg_qR (⟨fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_qB : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_qB_verified : ObeliskDictionary.SignedWord.eqWord alg_qB (⟨fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_qC : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.J] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_qC_verified : ObeliskDictionary.SignedWord.eqWord alg_qC (⟨fun (i : Fin 2) => ([false, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_dL : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_dL_verified : ObeliskDictionary.SignedWord.eqWord alg_dL (⟨fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_dR : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_dR_verified : ObeliskDictionary.SignedWord.eqWord alg_dR (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_dB : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_dB_verified : ObeliskDictionary.SignedWord.eqWord alg_dB (⟨fun (i : Fin 2) => ([false, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_dC : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_dC_verified : ObeliskDictionary.SignedWord.eqWord alg_dC (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, true] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_qOrderLR : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qL alg_qR) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_qR alg_qL)))
theorem alg_qOrderLR_verified : ObeliskDictionary.SignedWord.eqWord alg_qOrderLR (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_qReturnLR : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qL alg_qR) alg_qL) (ObeliskDictionary.SignedWord.inv alg_qR))
theorem alg_qReturnLR_verified : ObeliskDictionary.SignedWord.eqWord alg_qReturnLR (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_qReturnRL : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qR alg_qL) alg_qR) (ObeliskDictionary.SignedWord.inv alg_qL))
theorem alg_qReturnRL_verified : ObeliskDictionary.SignedWord.eqWord alg_qReturnRL (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_qOrderBC : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qB alg_qC) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_qC alg_qB)))
theorem alg_qOrderBC_verified : ObeliskDictionary.SignedWord.eqWord alg_qOrderBC (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_qReturnBC : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qB alg_qC) alg_qB) (ObeliskDictionary.SignedWord.inv alg_qC))
theorem alg_qReturnBC_verified : ObeliskDictionary.SignedWord.eqWord alg_qReturnBC (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_qReturnCB : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qC alg_qB) alg_qC) (ObeliskDictionary.SignedWord.inv alg_qB))
theorem alg_qReturnCB_verified : ObeliskDictionary.SignedWord.eqWord alg_qReturnCB (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_oqLR : Bool := (ObeliskDictionary.SignedWord.signBit alg_qOrderLR)
theorem alg_oqLR_verified : alg_oqLR = true := by decide

def alg_rqLR : Bool := (ObeliskDictionary.SignedWord.signBit alg_qReturnLR)
theorem alg_rqLR_verified : alg_rqLR = false := by decide

def alg_rqRL : Bool := (ObeliskDictionary.SignedWord.signBit alg_qReturnRL)
theorem alg_rqRL_verified : alg_rqRL = false := by decide

def alg_oqBC : Bool := (ObeliskDictionary.SignedWord.signBit alg_qOrderBC)
theorem alg_oqBC_verified : alg_oqBC = true := by decide

def alg_rqBC : Bool := (ObeliskDictionary.SignedWord.signBit alg_qReturnBC)
theorem alg_rqBC_verified : alg_rqBC = false := by decide

def alg_rqCB : Bool := (ObeliskDictionary.SignedWord.signBit alg_qReturnCB)
theorem alg_rqCB_verified : alg_rqCB = false := by decide

def alg_dOrderLR : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_dL alg_dR) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_dR alg_dL)))
theorem alg_dOrderLR_verified : ObeliskDictionary.SignedWord.eqWord alg_dOrderLR (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_dReturnLR : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_dL alg_dR) alg_dL) (ObeliskDictionary.SignedWord.inv alg_dR))
theorem alg_dReturnLR_verified : ObeliskDictionary.SignedWord.eqWord alg_dReturnLR (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_dReturnRL : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_dR alg_dL) alg_dR) (ObeliskDictionary.SignedWord.inv alg_dL))
theorem alg_dReturnRL_verified : ObeliskDictionary.SignedWord.eqWord alg_dReturnRL (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_dOrderBC : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_dB alg_dC) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_dC alg_dB)))
theorem alg_dOrderBC_verified : ObeliskDictionary.SignedWord.eqWord alg_dOrderBC (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_dReturnBC : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_dB alg_dC) alg_dB) (ObeliskDictionary.SignedWord.inv alg_dC))
theorem alg_dReturnBC_verified : ObeliskDictionary.SignedWord.eqWord alg_dReturnBC (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_dReturnCB : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_dC alg_dB) alg_dC) (ObeliskDictionary.SignedWord.inv alg_dB))
theorem alg_dReturnCB_verified : ObeliskDictionary.SignedWord.eqWord alg_dReturnCB (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_odLR : Bool := (ObeliskDictionary.SignedWord.signBit alg_dOrderLR)
theorem alg_odLR_verified : alg_odLR = true := by decide

def alg_rdLR : Bool := (ObeliskDictionary.SignedWord.signBit alg_dReturnLR)
theorem alg_rdLR_verified : alg_rdLR = true := by decide

def alg_rdRL : Bool := (ObeliskDictionary.SignedWord.signBit alg_dReturnRL)
theorem alg_rdRL_verified : alg_rdRL = true := by decide

def alg_odBC : Bool := (ObeliskDictionary.SignedWord.signBit alg_dOrderBC)
theorem alg_odBC_verified : alg_odBC = true := by decide

def alg_rdBC : Bool := (ObeliskDictionary.SignedWord.signBit alg_dReturnBC)
theorem alg_rdBC_verified : alg_rdBC = true := by decide

def alg_rdCB : Bool := (ObeliskDictionary.SignedWord.signBit alg_dReturnCB)
theorem alg_rdCB_verified : alg_rdCB = true := by decide

def alg_qLB : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_qL alg_qB)
theorem alg_qLB_verified : ObeliskDictionary.SignedWord.eqWord alg_qLB (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_qSquareLB : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_qLB alg_qLB)
theorem alg_qSquareLB_verified : ObeliskDictionary.SignedWord.eqWord alg_qSquareLB (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_qOrderLBR : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qLB alg_qR) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_qR alg_qLB)))
theorem alg_qOrderLBR_verified : ObeliskDictionary.SignedWord.eqWord alg_qOrderLBR (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_qReturnLBR : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qLB alg_qR) alg_qLB) (ObeliskDictionary.SignedWord.inv alg_qR))
theorem alg_qReturnLBR_verified : ObeliskDictionary.SignedWord.eqWord alg_qReturnLBR (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_qReturnRLB : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qR alg_qLB) alg_qR) (ObeliskDictionary.SignedWord.inv alg_qLB))
theorem alg_qReturnRLB_verified : ObeliskDictionary.SignedWord.eqWord alg_qReturnRLB (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_sqLB : Bool := (ObeliskDictionary.SignedWord.signBit alg_qSquareLB)
theorem alg_sqLB_verified : alg_sqLB = false := by decide

def alg_oqLBR : Bool := (ObeliskDictionary.SignedWord.signBit alg_qOrderLBR)
theorem alg_oqLBR_verified : alg_oqLBR = true := by decide

def alg_rqLBR : Bool := (ObeliskDictionary.SignedWord.signBit alg_qReturnLBR)
theorem alg_rqLBR_verified : alg_rqLBR = true := by decide

def alg_rqRLB : Bool := (ObeliskDictionary.SignedWord.signBit alg_qReturnRLB)
theorem alg_rqRLB_verified : alg_rqRLB = false := by decide

def fw_0_list : List Nat := [0]
def fw_0 (i : Fin 1) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := [(if alg_oqLR then 1 else 0)]
def fq_0 (i : Fin 1) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := [0]
def fw_1 (i : Fin 1) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := [(if alg_rqLR then 1 else 0)]
def fq_1 (i : Fin 1) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := [0]
def fw_2 (i : Fin 1) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := [(if alg_rqRL then 1 else 0)]
def fq_2 (i : Fin 1) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := [0]
def fw_3 (i : Fin 1) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := [(if alg_oqBC then 1 else 0)]
def fq_3 (i : Fin 1) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_4_list : List Nat := [0]
def fw_4 (i : Fin 1) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := [(if alg_rqBC then 1 else 0)]
def fq_4 (i : Fin 1) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := [0]
def fw_5 (i : Fin 1) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := [(if alg_rqCB then 1 else 0)]
def fq_5 (i : Fin 1) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := [0]
def fw_6 (i : Fin 1) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := [(if alg_odLR then 1 else 0)]
def fq_6 (i : Fin 1) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_7_list : List Nat := [0]
def fw_7 (i : Fin 1) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := [(if alg_rdLR then 1 else 0)]
def fq_7 (i : Fin 1) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_8_list : List Nat := [0]
def fw_8 (i : Fin 1) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := [(if alg_rdRL then 1 else 0)]
def fq_8 (i : Fin 1) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_9_list : List Nat := [0]
def fw_9 (i : Fin 1) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := [(if alg_odBC then 1 else 0)]
def fq_9 (i : Fin 1) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_10_list : List Nat := [0]
def fw_10 (i : Fin 1) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := [(if alg_rdBC then 1 else 0)]
def fq_10 (i : Fin 1) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_11_list : List Nat := [0]
def fw_11 (i : Fin 1) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := [(if alg_rdCB then 1 else 0)]
def fq_11 (i : Fin 1) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_12_list : List Nat := [0]
def fw_12 (i : Fin 1) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := [(if alg_sqLB then 1 else 0)]
def fq_12 (i : Fin 1) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_13_list : List Nat := [0]
def fw_13 (i : Fin 1) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := [(if alg_oqLBR then 1 else 0)]
def fq_13 (i : Fin 1) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_14_list : List Nat := [0]
def fw_14 (i : Fin 1) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := [(if alg_rqLBR then 1 else 0)]
def fq_14 (i : Fin 1) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_15_list : List Nat := [0]
def fw_15 (i : Fin 1) : Nat := fw_15_list.getD i.1 0
def fq_15_nat_list : List Nat := [(if alg_rqRLB then 1 else 0)]
def fq_15 (i : Fin 1) : Bool := (fq_15_nat_list.getD i.1 0) != 0
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms alg_qL_verified
#print axioms alg_qR_verified
#print axioms alg_qB_verified
#print axioms alg_qC_verified
#print axioms alg_dL_verified
#print axioms alg_dR_verified
#print axioms alg_dB_verified
#print axioms alg_dC_verified
#print axioms alg_qOrderLR_verified
#print axioms alg_qReturnLR_verified
#print axioms alg_qReturnRL_verified
#print axioms alg_qOrderBC_verified
#print axioms alg_qReturnBC_verified
#print axioms alg_qReturnCB_verified
#print axioms alg_oqLR_verified
#print axioms alg_rqLR_verified
#print axioms alg_rqRL_verified
#print axioms alg_oqBC_verified
#print axioms alg_rqBC_verified
#print axioms alg_rqCB_verified
#print axioms alg_dOrderLR_verified
#print axioms alg_dReturnLR_verified
#print axioms alg_dReturnRL_verified
#print axioms alg_dOrderBC_verified
#print axioms alg_dReturnBC_verified
#print axioms alg_dReturnCB_verified
#print axioms alg_odLR_verified
#print axioms alg_rdLR_verified
#print axioms alg_rdRL_verified
#print axioms alg_odBC_verified
#print axioms alg_rdBC_verified
#print axioms alg_rdCB_verified
#print axioms alg_qLB_verified
#print axioms alg_qSquareLB_verified
#print axioms alg_qOrderLBR_verified
#print axioms alg_qReturnLBR_verified
#print axioms alg_qReturnRLB_verified
#print axioms alg_sqLB_verified
#print axioms alg_oqLBR_verified
#print axioms alg_rqLBR_verified
#print axioms alg_rqRLB_verified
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
end Cert_Returns
