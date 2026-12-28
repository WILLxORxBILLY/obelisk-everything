import ForceDictionary
set_option autoImplicit false
namespace Cert_SixGaps
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_origin : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_origin_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_origin) = [false, false, false, false] := by decide

def alg_lr : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_lr_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_lr) = [true, true, false, false] := by decide

def alg_bc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_bc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bc) = [false, false, true, true] := by decide

def alg_lrb : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_lr (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_lrb_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_lrb) = [true, true, false, true] := by decide

def alg_lrc : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_lr (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_lrc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_lrc) = [true, true, true, false] := by decide

def alg_lrbc : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_lr alg_bc)
theorem alg_lrbc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_lrbc) = [true, true, true, true] := by decide

def case_ideals : List (Fin 4 → Bool) := [alg_origin, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_lr, alg_lrb, alg_lrc, alg_lrbc]

def case_centered : List (Fin 4 → Bool) := [(ObeliskDictionary.otherProfile alg_lr alg_origin), (ObeliskDictionary.otherProfile alg_lr (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.otherProfile alg_lr (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))), (ObeliskDictionary.otherProfile alg_lr alg_lr), (ObeliskDictionary.otherProfile alg_lr alg_lrb), (ObeliskDictionary.otherProfile alg_lr alg_lrc), (ObeliskDictionary.otherProfile alg_lr alg_lrbc)]

def case_cube : List (Fin 4 → Bool) := [alg_origin, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_lr, (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))), alg_lrb, (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), alg_lrc, alg_bc, (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_bc), (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_bc), alg_lrbc]

def case_six : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_lr, (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), alg_bc]

def case_firsts : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_lr, alg_lr, alg_lr, (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))]

def case_seconds : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_lr, (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), alg_bc, alg_lr, (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), alg_bc, (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), alg_bc, (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), alg_bc, alg_bc]

def read_lowL : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_ideals)

def read_lowR : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_ideals)

def read_upperB : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_ideals)

def read_upperC : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_ideals)

def read_a0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_centered)

def read_a1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_centered)

def read_b0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_centered)

def read_b1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_centered)

def read_aOn : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_a0 read_a1) (ObeliskDictionary.changeNatLists read_a0 read_a1))

def read_bOn : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_b0 read_b1) (ObeliskDictionary.changeNatLists read_b0 read_b1))

def read_selected : List Nat := (ObeliskDictionary.otherNatLists read_aOn read_bOn)

def read_x : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_cube)

def read_y : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_cube)

def read_u : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_cube)

def read_v : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_cube)

def read_qLeft : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_x read_y) (ObeliskDictionary.changeNatLists read_x read_y))

def read_qRight : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_u read_v) (ObeliskDictionary.changeNatLists read_u read_v))

def read_quadratic : List Nat := (ObeliskDictionary.otherNatLists read_qLeft read_qRight)

def read_present : List Nat := (ObeliskDictionary.otherNatLists read_quadratic (ObeliskDictionary.changeNatLists read_qLeft read_qRight))

def read_sx : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_six)

def read_sy : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_six)

def read_su : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_six)

def read_sv : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_six)

def read_sixLeft : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_sx read_sy) (ObeliskDictionary.changeNatLists read_sx read_sy))

def read_sixRight : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_su read_sv) (ObeliskDictionary.changeNatLists read_su read_sv))

def read_x0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_firsts)

def read_y0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_firsts)

def read_u0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_firsts)

def read_v0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_firsts)

def read_x1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_seconds)

def read_y1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_seconds)

def read_u1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_seconds)

def read_v1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_seconds)

def read_dx : List Nat := (ObeliskDictionary.otherNatLists read_x0 read_x1)

def read_dy : List Nat := (ObeliskDictionary.otherNatLists read_y0 read_y1)

def read_du : List Nat := (ObeliskDictionary.otherNatLists read_u0 read_u1)

def read_dv : List Nat := (ObeliskDictionary.otherNatLists read_v0 read_v1)

def read_gapLeft : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_dx read_dy) (ObeliskDictionary.changeNatLists read_dx read_dy))

def read_gapRight : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_du read_dv) (ObeliskDictionary.changeNatLists read_du read_dv))

def read_gapQ : List Nat := (ObeliskDictionary.otherNatLists read_gapLeft read_gapRight)

def read_nonzero : List Nat := (ObeliskDictionary.otherNatLists read_gapQ (ObeliskDictionary.changeNatLists read_gapLeft read_gapRight))

def read_leftPolar : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_x0 read_y1) (ObeliskDictionary.changeNatLists read_y0 read_x1))

def read_rightPolar : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists read_u0 read_v1) (ObeliskDictionary.changeNatLists read_v0 read_u1))

def read_polar : List Nat := (ObeliskDictionary.otherNatLists read_leftPolar read_rightPolar)

def pr_0_list : List Nat := (ObeliskDictionary.packJointReadings [read_lowL, read_lowR, read_upperB, read_upperC] 7)
def pr_0 (i : Fin 7) : Nat := pr_0_list.getD i.1 0
def pid_0 (i : Fin 7) : Nat := i.1
theorem j_0_perp_checked : ObeliskUnified.Covers pr_0 pid_0 := (fibre_iff pr_0 pid_0).mp (checkFibre_sound rfl)

def pr_1_list : List Nat := (ObeliskDictionary.packJointReadings [read_a0, read_a1, read_b0, read_b1] 7)
def pr_1 (i : Fin 7) : Nat := pr_1_list.getD i.1 0
def pid_1 (i : Fin 7) : Nat := i.1
theorem j_1_perp_checked : ObeliskUnified.Covers pr_1 pid_1 := (fibre_iff pr_1 pid_1).mp (checkFibre_sound rfl)

def fw_2_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_origin case_centered)
def fw_2 (i : Fin 7) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.changeNatLists read_aOn read_bOn)
def fq_2 (i : Fin 7) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := read_selected
def fw_3 (i : Fin 7) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := read_aOn
def fq_3 (i : Fin 7) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 3) := by decide

def fw_4_list : List Nat := read_selected
def fw_4 (i : Fin 7) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := read_bOn
def fq_4 (i : Fin 7) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 3) := by decide

def pr_5_list : List Nat := (ObeliskDictionary.packJointReadings [read_x, read_y, read_u, read_v] 16)
def pr_5 (i : Fin 16) : Nat := pr_5_list.getD i.1 0
def pid_5 (i : Fin 16) : Nat := i.1
theorem j_5_perp_checked : ObeliskUnified.Covers pr_5 pid_5 := (fibre_iff pr_5 pid_5).mp (checkFibre_sound rfl)

def fw_6_list : List Nat := read_quadratic
def fw_6 (i : Fin 16) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := read_present
def fq_6 (i : Fin 16) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 1 fq_6 = (ObeliskDictionary.ForceVal.forcedTrue 1) := by decide

def fw_7_list : List Nat := read_quadratic
def fw_7 (i : Fin 16) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := (ObeliskDictionary.changeNatLists read_qLeft read_qRight)
def fq_7 (i : Fin 16) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def fw_8_list : List Nat := read_quadratic
def fw_8 (i : Fin 16) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := read_present
def fq_8 (i : Fin 16) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.free 0 5) := by decide

def pr_9_list : List Nat := (ObeliskDictionary.packJointReadings [read_sx, read_sy, read_su, read_sv] 6)
def pr_9 (i : Fin 6) : Nat := pr_9_list.getD i.1 0
def pid_9 (i : Fin 6) : Nat := i.1
theorem j_9_perp_checked : ObeliskUnified.Covers pr_9 pid_9 := (fibre_iff pr_9 pid_9).mp (checkFibre_sound rfl)

def fw_10_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_origin case_six)
def fw_10 (i : Fin 6) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_sixLeft read_sixRight)
def fq_10 (i : Fin 6) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def pr_11_list : List Nat := (ObeliskDictionary.packJointReadings [read_dx, read_dy, read_du, read_dv] 15)
def pr_11 (i : Fin 15) : Nat := pr_11_list.getD i.1 0
def pid_11 (i : Fin 15) : Nat := i.1
theorem j_11_perp_checked : ObeliskUnified.Covers pr_11 pid_11 := (fibre_iff pr_11 pid_11).mp (checkFibre_sound rfl)

def fw_12_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_origin case_firsts)
def fw_12 (i : Fin 15) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := read_nonzero
def fq_12 (i : Fin 15) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_13_list : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_origin case_firsts)
def fw_13 (i : Fin 15) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_polar read_gapQ)
def fq_13 (i : Fin 15) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_14_list : List Nat := read_polar
def fw_14 (i : Fin 15) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := (ObeliskDictionary.changeNatLists read_gapLeft read_gapRight)
def fq_14 (i : Fin 15) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedTrue 2) := by decide

def fw_15_list : List Nat := read_polar
def fw_15 (i : Fin 15) : Nat := fw_15_list.getD i.1 0
def fq_15_nat_list : List Nat := (ObeliskDictionary.changeNatLists read_gapLeft read_gapRight)
def fq_15 (i : Fin 15) : Bool := (fq_15_nat_list.getD i.1 0) != 0
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 1 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms modelD_valid
#print axioms alg_origin_verified
#print axioms alg_lr_verified
#print axioms alg_bc_verified
#print axioms alg_lrb_verified
#print axioms alg_lrc_verified
#print axioms alg_lrbc_verified
#print axioms j_0_perp_checked
#print axioms j_1_perp_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_perp_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_perp_checked
#print axioms j_10_force_checked
#print axioms j_11_perp_checked
#print axioms j_12_force_checked
#print axioms j_13_force_checked
#print axioms j_14_force_checked
#print axioms j_15_force_checked
end Cert_SixGaps
