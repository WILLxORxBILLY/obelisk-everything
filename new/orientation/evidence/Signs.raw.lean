import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Signs
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_o : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_o_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_o) = [false, false] := by decide

def alg_p : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true] := by decide

def case_tX : List (Fin 2 → Bool) := [alg_o, alg_o, alg_o, alg_o, alg_o, alg_o, alg_o, alg_o, alg_o, alg_o, alg_o, alg_o, alg_o, alg_o, alg_o, alg_o, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p, alg_p, alg_p, alg_p, alg_p, alg_p, alg_p, alg_p, alg_p, alg_p, alg_p, alg_p, alg_p, alg_p, alg_p, alg_p]

def case_tY : List (Fin 2 → Bool) := [alg_o, alg_o, alg_o, alg_o, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p, alg_p, alg_p, alg_p, alg_o, alg_o, alg_o, alg_o, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p, alg_p, alg_p, alg_p, alg_o, alg_o, alg_o, alg_o, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p, alg_p, alg_p, alg_p, alg_o, alg_o, alg_o, alg_o, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p, alg_p, alg_p, alg_p]

def case_tZ : List (Fin 2 → Bool) := [alg_o, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p, alg_o, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p, alg_o, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p, alg_o, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p, alg_o, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p, alg_o, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p, alg_o, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p, alg_o, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p, alg_o, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p, alg_o, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p, alg_o, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p, alg_o, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p, alg_o, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p, alg_o, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p, alg_o, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p, alg_o, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p]

def read_Xa : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_tX)

def read_Xb : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_tX)

def read_Ya : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_tY)

def read_Yb : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_tY)

def read_Za : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_tZ)

def read_Zb : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_tZ)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_Xa read_Xa)

def read_positive : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_Xa read_Yb) (ObeliskDictionary.changeNatLists read_Xb read_Ya))

def read_Ua : List Nat := (ObeliskDictionary.otherNatLists read_Xa read_Ya)

def read_Va : List Nat := (ObeliskDictionary.otherNatLists read_Ya read_Za)

def read_Ub : List Nat := (ObeliskDictionary.otherNatLists read_Xb read_Yb)

def read_Vb : List Nat := (ObeliskDictionary.otherNatLists read_Yb read_Zb)

def read_firstXY : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_Xa read_Ya) (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_Xb read_Yb) (ObeliskDictionary.changeNatLists read_Xb read_Ya)))

def read_firstYX : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_Ya read_Xa) (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_Yb read_Xb) (ObeliskDictionary.changeNatLists read_Yb read_Xa)))

def read_firstYZ : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_Ya read_Za) (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_Yb read_Zb) (ObeliskDictionary.changeNatLists read_Yb read_Za)))

def read_firstUZ : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_Ua read_Za) (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_Ub read_Zb) (ObeliskDictionary.changeNatLists read_Ub read_Za)))

def read_firstXV : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_Xa read_Va) (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_Xb read_Vb) (ObeliskDictionary.changeNatLists read_Xb read_Va)))

def read_firstUX : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_Ua read_Xa) (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_Ub read_Xb) (ObeliskDictionary.changeNatLists read_Ub read_Xa)))

def read_firstXX : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_Xa read_Xa) (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_Xb read_Xb) (ObeliskDictionary.changeNatLists read_Xb read_Xa)))

def read_secondXY : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_Ya read_Xa) (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_Yb read_Xb) (ObeliskDictionary.changeNatLists read_Yb read_Xa)))

def read_secondYX : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_Xa read_Ya) (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_Xb read_Yb) (ObeliskDictionary.changeNatLists read_Xb read_Ya)))

def read_secondYZ : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_Za read_Ya) (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_Zb read_Yb) (ObeliskDictionary.changeNatLists read_Zb read_Ya)))

def read_secondUZ : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_Za read_Ua) (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_Zb read_Ub) (ObeliskDictionary.changeNatLists read_Zb read_Ua)))

def read_secondXV : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_Va read_Xa) (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_Vb read_Xb) (ObeliskDictionary.changeNatLists read_Vb read_Xa)))

def read_secondUX : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_Xa read_Ua) (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_Xb read_Ub) (ObeliskDictionary.changeNatLists read_Xb read_Ua)))

def read_secondXX : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_Xa read_Xa) (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_Xb read_Xb) (ObeliskDictionary.changeNatLists read_Xb read_Xa)))

def pr_0_list : List Nat := (ObeliskDictionary.packJointReadings [read_Xa, read_Xb, read_Ya, read_Yb, read_Za, read_Zb] 64)
def pr_0 (i : Fin 64) : Nat := pr_0_list.getD i.1 0
def pid_0 (i : Fin 64) : Nat := i.1
theorem j_0_perp_checked : ObeliskUnified.Covers pr_0 pid_0 := (fibre_iff pr_0 pid_0).mp (checkFibre_sound rfl)

def fw_1_list : List Nat := read_zero
def fw_1 (i : Fin 64) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_firstXY read_firstUZ) (ObeliskDictionary.otherNatLists read_firstYZ read_firstXV))
def fq_1 (i : Fin 64) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := read_zero
def fw_2 (i : Fin 64) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_firstXY read_firstYX) read_positive)
def fq_2 (i : Fin 64) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := read_positive
def fw_3 (i : Fin 64) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_firstXY read_firstUX)
def fq_3 (i : Fin 64) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 24) := by decide

def fw_4_list : List Nat := read_positive
def fw_4 (i : Fin 64) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := read_firstXX
def fq_4 (i : Fin 64) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 1 fq_4 = (ObeliskDictionary.ForceVal.forcedTrue 24) := by decide

def fw_5_list : List Nat := read_positive
def fw_5 (i : Fin 64) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := read_firstXY
def fq_5 (i : Fin 64) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.free 28 24) := by decide

def fw_6_list : List Nat := read_zero
def fw_6 (i : Fin 64) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_secondXY read_secondUZ) (ObeliskDictionary.otherNatLists read_secondYZ read_secondXV))
def fq_6 (i : Fin 64) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := read_zero
def fw_7 (i : Fin 64) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_secondXY read_secondYX) read_positive)
def fq_7 (i : Fin 64) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := read_positive
def fw_8 (i : Fin 64) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_secondXY read_secondUX)
def fq_8 (i : Fin 64) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 1 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 24) := by decide

def fw_9_list : List Nat := read_positive
def fw_9 (i : Fin 64) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := read_secondXX
def fq_9 (i : Fin 64) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 1 fq_9 = (ObeliskDictionary.ForceVal.forcedTrue 24) := by decide

def fw_10_list : List Nat := read_positive
def fw_10 (i : Fin 64) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := read_secondXY
def fq_10 (i : Fin 64) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 1 fq_10 = (ObeliskDictionary.ForceVal.free 24 28) := by decide

def fw_11_list : List Nat := read_positive
def fw_11 (i : Fin 64) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_firstXY read_secondXY)
def fq_11 (i : Fin 64) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 1 fq_11 = (ObeliskDictionary.ForceVal.forcedTrue 24) := by decide

def fw_12_list : List Nat := read_positive
def fw_12 (i : Fin 64) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_firstXY read_secondXY)
def fq_12 (i : Fin 64) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_13_list : List Nat := (ObeliskDictionary.packJointReadings [read_Ua, read_Ub, read_positive] 64)
def r_13 (i : Fin 64) : Nat := r_13_list.getD i.1 0
def q_13_list : List Nat := read_firstXY
def q_13 (i : Fin 64) : Nat := q_13_list.getD i.1 0
theorem j_13_covers_refuted : ¬ ObeliskUnified.Covers r_13 q_13 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 64)) (y := (⟨20, by decide⟩ : Fin 64)) rfl (by decide) ((fibre_iff r_13 q_13).mpr h)

def r_14_list : List Nat := (ObeliskDictionary.packJointReadings [read_Xa, read_Xb, read_Ya, read_Yb] 64)
def r_14 (i : Fin 64) : Nat := r_14_list.getD i.1 0
def q_14_list : List Nat := read_firstXY
def q_14 (i : Fin 64) : Nat := q_14_list.getD i.1 0
theorem j_14_covers_proved : ObeliskUnified.Covers r_14 q_14 := (fibre_iff r_14 q_14).mp (checkFibre_sound rfl)

#print axioms modelD_valid
#print axioms alg_o_verified
#print axioms alg_p_verified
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
#print axioms j_12_force_checked
#print axioms j_13_covers_refuted
#print axioms j_14_covers_proved
end Cert_Signs
