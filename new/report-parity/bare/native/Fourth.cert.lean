import ForceDictionary
set_option autoImplicit false
namespace Cert_Fourth
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_I : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_I_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_I) = [false, false] := by decide

def alg_A : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_A_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_A) = [true, true] := by decide

def alg_B : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_B_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_B) = [true, true] := by decide

def alg_holdY : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_holdY_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_holdY) = [true, false] := by decide

def alg_L : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_A)
theorem alg_L_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_L) = [false, true] := by decide

def alg_R : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_B alg_holdY)
theorem alg_R_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_R) = [false, true] := by decide

def alg_backA : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_L (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_backA_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_backA) = [true, true] := by decide

def alg_backB : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_R)
theorem alg_backB_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_backB) = [true, true] := by decide

def alg_qX : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_qX_verified : ObeliskDictionary.SignedWord.eqWord alg_qX (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qY : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 1) => ([ObeliskDictionary.WordToken.Z] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_qY_verified : ObeliskDictionary.SignedWord.eqWord alg_qY (⟨fun (i : Fin 1) => ([false] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_qZ : ObeliskDictionary.SignedWord 1 := (ObeliskDictionary.SignedWord.mul alg_qX alg_qY)
theorem alg_qZ_verified : ObeliskDictionary.SignedWord.eqWord alg_qZ (⟨fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, fun (i : Fin 1) => ([true] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 1) = true := by decide

def alg_xy : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qX alg_qY) (ObeliskDictionary.SignedWord.inv alg_qZ)))
theorem alg_xy_verified : alg_xy = false := by decide

def alg_yx : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qY alg_qX) (ObeliskDictionary.SignedWord.inv alg_qZ)))
theorem alg_yx_verified : alg_yx = true := by decide

def alg_yz : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qY alg_qZ) (ObeliskDictionary.SignedWord.inv alg_qX)))
theorem alg_yz_verified : alg_yz = false := by decide

def alg_zy : Bool := (ObeliskDictionary.SignedWord.signBit (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_qZ alg_qY) (ObeliskDictionary.SignedWord.inv alg_qX)))
theorem alg_zy_verified : alg_zy = true := by decide

def alg_p1 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_p1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p1) = [true, true] := by decide

def alg_p2 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_p1)
theorem alg_p2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p2) = [false, true] := by decide

def alg_p3 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_p2)
theorem alg_p3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p3) = [true, true] := by decide

def alg_p4 : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_p3)
theorem alg_p4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p4) = [false, true] := by decide

def case_roots : List (Fin 2 → Bool) := [alg_L, alg_R]

def case_returns : List (Fin 2 → Bool) := [alg_backA, alg_backB]

def case_first : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))]

def case_path : List (Fin 2 → Bool) := [alg_p1, alg_p2, alg_p3, alg_p4]

def read_rootX : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_roots)

def read_rootY : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_roots)

def read_zero : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_I case_roots)

def read_childOnLeft : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_first)

def read_sign : List Nat := (ObeliskDictionary.otherNatLists [(if alg_yx then 1 else 0), (if alg_xy then 1 else 0)] [(if alg_zy then 1 else 0), (if alg_yz then 1 else 0)])

def read_extra : List Nat := (ObeliskDictionary.otherNatLists read_sign (ObeliskDictionary.changeNatLists [(if alg_yx then 1 else 0), (if alg_xy then 1 else 0)] read_childOnLeft))

def read_afterSign : List Nat := (ObeliskDictionary.otherNatLists read_sign [(if alg_yx then 1 else 0), (if alg_xy then 1 else 0)])

def read_afterExtra : List Nat := (ObeliskDictionary.otherNatLists read_extra [(if alg_yx then 1 else 0), (if alg_xy then 1 else 0)])

def read_onRight : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_first)

def read_s2 : List Nat := (ObeliskDictionary.otherNatLists [(if alg_yx then 1 else 0), (if alg_xy then 1 else 0)] [(if alg_yz then 1 else 0), (if alg_zy then 1 else 0)])

def read_t2 : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists [(if alg_yx then 1 else 0), (if alg_xy then 1 else 0)] [(if alg_yz then 1 else 0), (if alg_zy then 1 else 0)]) (ObeliskDictionary.changeNatLists [(if alg_yx then 1 else 0), (if alg_xy then 1 else 0)] read_onRight))

def read_s3 : List Nat := (ObeliskDictionary.otherNatLists read_s2 [(if alg_yx then 1 else 0), (if alg_xy then 1 else 0)])

def read_t3 : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_t2 [(if alg_yx then 1 else 0), (if alg_xy then 1 else 0)]) (ObeliskDictionary.changeNatLists read_s2 read_onRight))

def read_s4 : List Nat := (ObeliskDictionary.otherNatLists read_s3 [(if alg_yz then 1 else 0), (if alg_zy then 1 else 0)])

def read_t4 : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_t3 [(if alg_yz then 1 else 0), (if alg_zy then 1 else 0)]) (ObeliskDictionary.changeNatLists read_s3 read_onRight))

def fw_0_list : List Nat := read_zero
def fw_0 (i : Fin 2) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_rootX
def fq_0 (i : Fin 2) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := read_zero
def fw_1 (i : Fin 2) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := read_rootY
def fq_1 (i : Fin 2) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := read_zero
def fw_2 (i : Fin 2) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_returns)
def fq_2 (i : Fin 2) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_3_list : List Nat := read_zero
def fw_3 (i : Fin 2) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_returns)
def fq_3 (i : Fin 2) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_4_list : List Nat := [0]
def fw_4 (i : Fin 1) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false]
def fq_4 (i : Fin 1) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := read_zero
def fw_5 (i : Fin 2) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := read_sign
def fq_5 (i : Fin 2) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := read_childOnLeft
def fw_6 (i : Fin 2) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := read_extra
def fq_6 (i : Fin 2) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 1 fq_6 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_7_list : List Nat := read_childOnLeft
def fw_7 (i : Fin 2) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := read_extra
def fq_7 (i : Fin 2) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def r_8_list : List Nat := (ObeliskDictionary.packJointReadings [read_rootX, read_rootY, read_sign] 2)
def r_8 (i : Fin 2) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := read_extra
def q_8 (i : Fin 2) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_refuted : ¬ ObeliskUnified.Covers r_8 q_8 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_8 q_8).mpr h)

def fw_9_list : List Nat := read_zero
def fw_9 (i : Fin 2) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_afterSign [(if alg_yx then 1 else 0), (if alg_xy then 1 else 0)])
def fq_9 (i : Fin 2) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_10_list : List Nat := read_childOnLeft
def fw_10 (i : Fin 2) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_afterExtra [(if alg_yx then 1 else 0), (if alg_xy then 1 else 0)])
def fq_10 (i : Fin 2) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 1 fq_10 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_11_list : List Nat := read_childOnLeft
def fw_11 (i : Fin 2) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_afterExtra [(if alg_yx then 1 else 0), (if alg_xy then 1 else 0)])
def fq_11 (i : Fin 2) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_12_list : List Nat := [0, 1, 0, 1]
def fw_12 (i : Fin 4) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_path)
def fq_12 (i : Fin 4) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_13_list : List Nat := [0, 1, 0, 1]
def fw_13 (i : Fin 4) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_path)
def fq_13 (i : Fin 4) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 1 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_14_list : List Nat := [0, 0, 0, 0]
def fw_14 (i : Fin 4) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_path)
def fq_14 (i : Fin 4) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_15_list : List Nat := read_zero
def fw_15 (i : Fin 2) : Nat := fw_15_list.getD i.1 0
def fq_15_nat_list : List Nat := read_s2
def fq_15 (i : Fin 2) : Bool := (fq_15_nat_list.getD i.1 0) != 0
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_16_list : List Nat := read_zero
def fw_16 (i : Fin 2) : Nat := fw_16_list.getD i.1 0
def fq_16_nat_list : List Nat := read_s4
def fq_16 (i : Fin 2) : Bool := (fq_16_nat_list.getD i.1 0) != 0
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_17_list : List Nat := read_zero
def fw_17 (i : Fin 2) : Nat := fw_17_list.getD i.1 0
def fq_17_nat_list : List Nat := read_t4
def fq_17 (i : Fin 2) : Bool := (fq_17_nat_list.getD i.1 0) != 0
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 0 fq_17 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms modelD_valid
#print axioms alg_I_verified
#print axioms alg_A_verified
#print axioms alg_B_verified
#print axioms alg_holdY_verified
#print axioms alg_L_verified
#print axioms alg_R_verified
#print axioms alg_backA_verified
#print axioms alg_backB_verified
#print axioms alg_qX_verified
#print axioms alg_qY_verified
#print axioms alg_qZ_verified
#print axioms alg_xy_verified
#print axioms alg_yx_verified
#print axioms alg_yz_verified
#print axioms alg_zy_verified
#print axioms alg_p1_verified
#print axioms alg_p2_verified
#print axioms alg_p3_verified
#print axioms alg_p4_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_covers_refuted
#print axioms j_9_force_checked
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_force_checked
#print axioms j_13_force_checked
#print axioms j_14_force_checked
#print axioms j_15_force_checked
#print axioms j_16_force_checked
#print axioms j_17_force_checked
end Cert_Fourth
