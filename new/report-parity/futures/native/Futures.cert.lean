import ForceDictionary
set_option autoImplicit false
namespace Cert_Futures
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, false, true, false, false, false], [false, false, false, true, false, false], [true, false, false, false, false, false], [false, true, false, false, false, false], [false, false, false, false, false, true], [false, false, false, false, true, false]]
def modelD (i j : Fin 6) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_zz : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)))
theorem alg_zz_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_zz) = [true, true, false, false, false, false] := by decide

def alg_ij : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)))
theorem alg_ij_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ij) = [false, true, false, true, false, false] := by decide

def alg_zx : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))
theorem alg_zx_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_zx) = [true, false, false, true, false, false] := by decide

def alg_zj : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_zx (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)))
theorem alg_zj_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_zj) = [true, true, false, true, false, false] := by decide

def alg_xz : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)))
theorem alg_xz_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xz) = [false, true, true, false, false, false] := by decide

def alg_ji : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))
theorem alg_ji_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ji) = [true, false, true, false, false, false] := by decide

def alg_jz : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_ji (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)))
theorem alg_jz_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_jz) = [true, true, true, false, false, false] := by decide

def alg_xx : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)))
theorem alg_xx_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xx) = [false, false, true, true, false, false] := by decide

def alg_xj : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)))
theorem alg_xj_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xj) = [false, true, true, true, false, false] := by decide

def alg_jx : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))
theorem alg_jx_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_jx) = [true, false, true, true, false, false] := by decide

def alg_jj : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_xx alg_zz)
theorem alg_jj_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_jj) = [true, true, true, true, false, false] := by decide

def alg_axial : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_axial_verified : ObeliskDictionary.SignedWord.eqWord alg_axial (⟨fun (i : Fin 2) => ([true, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_minus : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_axial alg_axial)
theorem alg_minus_verified : ObeliskDictionary.SignedWord.eqWord alg_minus (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_c1 : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_c1_verified : ObeliskDictionary.SignedWord.eqWord alg_c1 (⟨fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_c2 : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_c2_verified : ObeliskDictionary.SignedWord.eqWord alg_c2 (⟨fun (i : Fin 2) => ([false, true] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_c3 : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_minus (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_c3_verified : ObeliskDictionary.SignedWord.eqWord alg_c3 (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_c4 : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul alg_minus (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_c4_verified : ObeliskDictionary.SignedWord.eqWord alg_c4 (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_inputZI : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 2) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_inputZI_verified : ObeliskDictionary.SignedWord.eqWord alg_inputZI (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_testA : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_inputZI alg_axial) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_axial alg_inputZI)))
theorem alg_testA_verified : ObeliskDictionary.SignedWord.eqWord alg_testA (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_testM : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_inputZI alg_c1) (ObeliskDictionary.SignedWord.inv (ObeliskDictionary.SignedWord.mul alg_c1 alg_inputZI)))
theorem alg_testM_verified : ObeliskDictionary.SignedWord.eqWord alg_testM (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_doubleA : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_inputZI alg_axial) alg_axial) (ObeliskDictionary.SignedWord.inv alg_inputZI))
theorem alg_doubleA_verified : ObeliskDictionary.SignedWord.eqWord alg_doubleA (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_doubleM : ObeliskDictionary.SignedWord 2 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_inputZI alg_c1) alg_c1) (ObeliskDictionary.SignedWord.inv alg_inputZI))
theorem alg_doubleM_verified : ObeliskDictionary.SignedWord.eqWord alg_doubleM (⟨fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, fun (i : Fin 2) => ([false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 2) = true := by decide

def alg_aSign : Bool := (ObeliskDictionary.SignedWord.signBit alg_testA)
theorem alg_aSign_verified : alg_aSign = true := by decide

def alg_mSign : Bool := (ObeliskDictionary.SignedWord.signBit alg_testM)
theorem alg_mSign_verified : alg_mSign = true := by decide

def alg_aDouble : Bool := (ObeliskDictionary.SignedWord.signBit alg_doubleA)
theorem alg_aDouble_verified : alg_aDouble = true := by decide

def alg_mDouble : Bool := (ObeliskDictionary.SignedWord.signBit alg_doubleM)
theorem alg_mDouble_verified : alg_mDouble = false := by decide

def case_states : List (Fin 6 → Bool) := [(ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)), alg_zz, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)), alg_ij, alg_zx, alg_zj, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)), alg_xz, alg_ji, alg_jz, alg_xx, alg_xj, alg_jx, alg_jj, (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))), (ObeliskDictionary.otherProfile alg_zz (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))), (ObeliskDictionary.otherProfile alg_ij (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))), (ObeliskDictionary.otherProfile alg_zx (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))), (ObeliskDictionary.otherProfile alg_zj (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))), (ObeliskDictionary.otherProfile alg_xz (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))), (ObeliskDictionary.otherProfile alg_ji (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))), (ObeliskDictionary.otherProfile alg_jz (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))), (ObeliskDictionary.otherProfile alg_xx (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))), (ObeliskDictionary.otherProfile alg_xj (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))), (ObeliskDictionary.otherProfile alg_jx (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))), (ObeliskDictionary.otherProfile alg_jj (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)))]

def read_x1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) case_states)

def read_x2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) case_states)

def read_z1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) case_states)

def read_z2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) case_states)

def read_s0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) case_states)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_s0 read_s0)

def read_s1 : List Nat := (ObeliskDictionary.otherNatLists read_s0 read_z1)

def read_x1next : List Nat := (ObeliskDictionary.otherNatLists read_x1 read_z1)

def read_s2 : List Nat := (ObeliskDictionary.otherNatLists read_s1 read_z2)

def read_x2next : List Nat := (ObeliskDictionary.otherNatLists read_x2 read_z2)

def read_s3 : List Nat := (ObeliskDictionary.otherNatLists read_s2 read_x1next)

def read_s4 : List Nat := (ObeliskDictionary.otherNatLists read_s3 read_x2next)

def read_dz1 : List Nat := (ObeliskDictionary.otherNatLists read_s0 read_s1)

def read_dz2 : List Nat := (ObeliskDictionary.otherNatLists read_s1 read_s2)

def read_dx1 : List Nat := (ObeliskDictionary.otherNatLists read_dz1 (ObeliskDictionary.otherNatLists read_s2 read_s3))

def read_dx2 : List Nat := (ObeliskDictionary.otherNatLists read_dz2 (ObeliskDictionary.otherNatLists read_s3 read_s4))

def read_bothZ : List Nat := (ObeliskDictionary.otherNatLists read_z1 read_z2)

def read_activeJX : List Nat := (ObeliskDictionary.otherNatLists read_x1 read_bothZ)

def read_onceJX : List Nat := (ObeliskDictionary.otherNatLists read_s0 (ObeliskDictionary.changeNatLists read_activeJX read_bothZ))

def read_twiceJX : List Nat := (ObeliskDictionary.otherNatLists read_onceJX (ObeliskDictionary.changeNatLists read_activeJX (ObeliskDictionary.otherNatLists read_bothZ read_activeJX)))

def read_twiceXI : List Nat := (ObeliskDictionary.otherNatLists read_s1 read_z1)

def pr_0_list : List Nat := (ObeliskDictionary.packJointReadings [read_x1, read_x2, read_z1, read_z2, read_s0] 30)
def pr_0 (i : Fin 30) : Nat := pr_0_list.getD i.1 0
def pid_0 (i : Fin 30) : Nat := i.1
theorem j_0_perp_checked : ObeliskUnified.Covers pr_0 pid_0 := (fibre_iff pr_0 pid_0).mp (checkFibre_sound rfl)

def pr_1_list : List Nat := (ObeliskDictionary.packJointReadings [read_s0, read_s1, read_s2, read_s3] 30)
def pr_1 (i : Fin 30) : Nat := pr_1_list.getD i.1 0
def pid_1 (i : Fin 30) : Nat := i.1
theorem j_1_perp_checked : ¬ ObeliskUnified.Covers pr_1 pid_1 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 30)) (y := (⟨4, by decide⟩ : Fin 30)) rfl (by decide) ((fibre_iff pr_1 pid_1).mpr h)

def pr_2_list : List Nat := (ObeliskDictionary.packJointReadings [read_s0, read_s1, read_s2, read_s3, read_s4] 30)
def pr_2 (i : Fin 30) : Nat := pr_2_list.getD i.1 0
def pid_2 (i : Fin 30) : Nat := i.1
theorem j_2_perp_checked : ObeliskUnified.Covers pr_2 pid_2 := (fibre_iff pr_2 pid_2).mp (checkFibre_sound rfl)

def r_3_list : List Nat := (ObeliskDictionary.packJointReadings [read_s0, read_s1, read_s2, read_s3, read_s4] 30)
def r_3 (i : Fin 30) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := (ObeliskDictionary.packJointReadings [read_x1, read_x2, read_z1, read_z2, read_s0] 30)
def q_3 (i : Fin 30) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_proved : ObeliskUnified.Covers r_3 q_3 := (fibre_iff r_3 q_3).mp (checkFibre_sound rfl)

def fw_4_list : List Nat := read_zero
def fw_4 (i : Fin 30) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_dx1 read_x1)
def fq_4 (i : Fin 30) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := read_zero
def fw_5 (i : Fin 30) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_dx2 read_x2)
def fq_5 (i : Fin 30) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := read_zero
def fw_6 (i : Fin 30) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_dz1 read_z1)
def fq_6 (i : Fin 30) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := read_zero
def fw_7 (i : Fin 30) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_dz2 read_z2)
def fq_7 (i : Fin 30) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := read_activeJX
def fw_8 (i : Fin 30) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_twiceJX read_s0)
def fq_8 (i : Fin 30) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 1 fq_8 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_9_list : List Nat := read_activeJX
def fw_9 (i : Fin 30) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_twiceJX read_s0)
def fq_9 (i : Fin 30) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 2) := by decide

def fw_10_list : List Nat := read_zero
def fw_10 (i : Fin 30) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_twiceXI read_s0)
def fq_10 (i : Fin 30) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := [0, 0]
def fw_11 (i : Fin 2) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := [(if alg_aSign then 1 else 0), (if alg_mSign then 1 else 0)]
def fq_11 (i : Fin 2) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_12_list : List Nat := [0]
def fw_12 (i : Fin 1) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := [(if alg_aDouble then 1 else 0)]
def fq_12 (i : Fin 1) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_13_list : List Nat := [0]
def fw_13 (i : Fin 1) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := [(if alg_mDouble then 1 else 0)]
def fq_13 (i : Fin 1) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms modelD_valid
#print axioms alg_zz_verified
#print axioms alg_ij_verified
#print axioms alg_zx_verified
#print axioms alg_zj_verified
#print axioms alg_xz_verified
#print axioms alg_ji_verified
#print axioms alg_jz_verified
#print axioms alg_xx_verified
#print axioms alg_xj_verified
#print axioms alg_jx_verified
#print axioms alg_jj_verified
#print axioms alg_axial_verified
#print axioms alg_minus_verified
#print axioms alg_c1_verified
#print axioms alg_c2_verified
#print axioms alg_c3_verified
#print axioms alg_c4_verified
#print axioms alg_inputZI_verified
#print axioms alg_testA_verified
#print axioms alg_testM_verified
#print axioms alg_doubleA_verified
#print axioms alg_doubleM_verified
#print axioms alg_aSign_verified
#print axioms alg_mSign_verified
#print axioms alg_aDouble_verified
#print axioms alg_mDouble_verified
#print axioms j_0_perp_checked
#print axioms j_1_perp_checked
#print axioms j_2_perp_checked
#print axioms j_3_covers_proved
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
end Cert_Futures
