import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Own
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_p : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true] := by decide

def alg_o : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_o_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_o) = [false, false] := by decide

def alg_r0 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]
theorem alg_r0_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_r0)) = [false, true] := by decide

def alg_r1 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_r0 [0])
theorem alg_r1_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_r1)) = [true, true] := by decide

def alg_r2 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_r1 [0])
theorem alg_r2_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_r2)) = [true, false] := by decide

def alg_r3 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_r2 [0])
theorem alg_r3_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_r3)) = [false, true] := by decide

def alg_s0 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))]
theorem alg_s0_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_s0)) = [true, false] := by decide

def alg_s1 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_s0 [0])
theorem alg_s1_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_s1)) = [true, true] := by decide

def alg_s2 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_s1 [0])
theorem alg_s2_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_s2)) = [false, true] := by decide

def case_bank : List (Fin 2 → Bool) := [alg_o, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p]

def case_cycle : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_p, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))]

def case_ab : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_o)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_p))]

def case_pa : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_o)), (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_p))]

def case_bp : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_p alg_o)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_p alg_p))]

def case_ba : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_o)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_p))]

def case_rotation : List (Fin 2 → Bool) := [alg_o, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))]

def case_factors : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]

def case_self : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))))]

def case_back : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))))]

def case_bpFactors : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p]

def case_paFactors : List (Fin 2 → Bool) := [alg_p, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))]

def case_pairs : List (List (Fin 2 → Bool)) := [alg_r0, alg_r1, alg_r2, alg_s0, alg_s1, alg_s2]

def case_later : List (List (Fin 2 → Bool)) := [alg_r1, alg_r2, alg_r0, alg_s1, alg_s2, alg_s0]

def case_later2 : List (List (Fin 2 → Bool)) := [alg_r2, alg_r0, alg_r1, alg_s2, alg_s0, alg_s1]

def read_oldA : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_bank)

def read_oldB : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_bank)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_oldA read_oldA)

def read_r0 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))] 2)

def read_ma : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_ab)

def read_mb : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_ab)

def read_none : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_factors) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_factors))

def read_s0 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))] 2)

def fw_0_list : List Nat := read_zero
def fw_0 (i : Fin 4) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [false, false, false, false]
def fq_0 (i : Fin 4) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := read_zero
def fw_1 (i : Fin 4) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, false, false, false]
def fq_1 (i : Fin 4) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := read_zero
def fw_2 (i : Fin 4) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_ma (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_pa))
def fq_2 (i : Fin 4) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := read_zero
def fw_3 (i : Fin 4) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_mb (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_pa))
def fq_3 (i : Fin 4) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := read_zero
def fw_4 (i : Fin 4) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_ma (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_bp))
def fq_4 (i : Fin 4) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := read_zero
def fw_5 (i : Fin 4) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_mb (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_bp))
def fq_5 (i : Fin 4) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := read_zero
def fw_6 (i : Fin 4) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_ma (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_rotation))
def fq_6 (i : Fin 4) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := read_zero
def fw_7 (i : Fin 4) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_mb (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_rotation))
def fq_7 (i : Fin 4) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := read_zero
def fw_8 (i : Fin 4) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_ma (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_ba))
def fq_8 (i : Fin 4) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.free 0 2) := by decide

def r_9_list : List Nat := (ObeliskDictionary.packJointReadings [read_ma, read_mb] 4)
def r_9 (i : Fin 4) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := (ObeliskDictionary.packJointReadings [read_oldA, read_oldB] 4)
def q_9 (i : Fin 4) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_proved : ObeliskUnified.Covers r_9 q_9 := (fibre_iff r_9 q_9).mp (checkFibre_sound rfl)

def fw_10_list : List Nat := read_none
def fw_10 (i : Fin 2) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_self) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_bpFactors))
def fq_10 (i : Fin 2) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := read_none
def fw_11 (i : Fin 2) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_self) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_bpFactors))
def fq_11 (i : Fin 2) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := read_none
def fw_12 (i : Fin 2) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_back) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_paFactors))
def fq_12 (i : Fin 2) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_13_list : List Nat := read_none
def fw_13 (i : Fin 2) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_back) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_paFactors))
def fq_13 (i : Fin 2) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_14_list : List Nat := read_zero
def fw_14 (i : Fin 4) : Nat := fw_14_list.getD i.1 0
def fq_14_list : List Bool := [true, true, true, true]
def fq_14 (i : Fin 4) : Bool := fq_14_list.getD i.1 false
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_15_list : List Nat := read_none
def fw_15 (i : Fin 2) : Nat := fw_15_list.getD i.1 0
def fq_15_list : List Bool := [false, false]
def fq_15 (i : Fin 2) : Bool := fq_15_list.getD i.1 false
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def ccls_16_list : List Nat := [0, 1, 2, 1, 2, 0]
def ccls_16 (i : Fin 6) : Nat := ccls_16_list.getD i.1 0
def cview_16_list : List Nat := [0, 1, 1, 1, 1, 0]
def cview_16 (i : Fin 6) : Nat := cview_16_list.getD i.1 0
def en_fns_cm_16 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_16 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_pairs (ObeliskDictionary.braidWord modelD (case_pairs.getD s []) [0])))]
def mach_cm_16 : Machine (Fin 6) (Fin 1) where
  enabled s a := (en_fns_cm_16.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_16.getD a.1 (fun x => x)) s.1) % 6, Nat.mod_lt _ (by decide)⟩
def rec_cm_16_list : List Nat := [0, 1, 2, 1, 2, 0]
def rec_cm_16 (i : Fin 6) : Nat := rec_cm_16_list.getD i.1 0
def lab_cm_16_list : List Nat := [0]
def lab_cm_16 (i : Fin 1) : Nat := lab_cm_16_list.getD i.1 0
theorem j_16_compile_checked : ObeliskDictionary.countDistinctNat ccls_16_list = 3 ∧ ObeliskUnified.Covers ccls_16 cview_16 ∧ Reusable mach_cm_16 rec_cm_16 lab_cm_16 :=
  ⟨by decide, ⟨(fibre_iff ccls_16 cview_16).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def r_17_list : List Nat := [0, 1, 1, 1, 1, 0]
def r_17 (i : Fin 6) : Nat := r_17_list.getD i.1 0
def q_17_list : List Nat := [0, 1, 2, 1, 2, 0]
def q_17 (i : Fin 6) : Nat := q_17_list.getD i.1 0
theorem j_17_covers_refuted : ¬ ObeliskUnified.Covers r_17 q_17 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 6)) (y := (⟨2, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_17 q_17).mpr h)

def r_18_list : List Nat := [0, 1, 2, 1, 2, 0]
def r_18 (i : Fin 6) : Nat := r_18_list.getD i.1 0
def q_18_list : List Nat := [0, 1, 2, 1, 2, 0]
def q_18 (i : Fin 6) : Nat := q_18_list.getD i.1 0
theorem j_18_covers_proved : ObeliskUnified.Covers r_18 q_18 := (fibre_iff r_18 q_18).mp (checkFibre_sound rfl)

def r_19_list : List Nat := [0, 1, 2, 1, 2, 0]
def r_19 (i : Fin 6) : Nat := r_19_list.getD i.1 0
def q_19_list : List Nat := [0, 1, 2, 1, 2, 0]
def q_19 (i : Fin 6) : Nat := q_19_list.getD i.1 0
theorem j_19_covers_proved : ObeliskUnified.Covers r_19 q_19 := (fibre_iff r_19 q_19).mp (checkFibre_sound rfl)

def fw_20_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_20 (i : Fin 6) : Nat := fw_20_list.getD i.1 0
def fq_20_list : List Bool := [false, false, false, false, false, false]
def fq_20 (i : Fin 6) : Bool := fq_20_list.getD i.1 false
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 0 fq_20 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def en_fns_21 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_21 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_pairs (ObeliskDictionary.braidWord modelD (case_pairs.getD s []) [0])))]
def mach_21 : Machine (Fin 6) (Fin 1) where
  enabled s a := (en_fns_21.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_21.getD a.1 (fun x => x)) s.1) % 6, Nat.mod_lt _ (by decide)⟩
def rec_21_list : List Nat := [0, 1, 1, 1, 1, 0]
def rec_21 (i : Fin 6) : Nat := rec_21_list.getD i.1 0
def lab_21_list : List Nat := [0]
def lab_21 (i : Fin 1) : Nat := lab_21_list.getD i.1 0
theorem j_21_reuse_refuted : ¬ Reusable mach_21 rec_21 lab_21 :=
  reusable_not_of_witness ⟨1, by decide⟩ ⟨2, by decide⟩ ⟨0, by decide⟩ ⟨0, by decide⟩ rfl rfl rfl

def en_fns_22 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_22 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_pairs (ObeliskDictionary.braidWord modelD (case_pairs.getD s []) [0])))]
def mach_22 : Machine (Fin 6) (Fin 1) where
  enabled s a := (en_fns_22.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_22.getD a.1 (fun x => x)) s.1) % 6, Nat.mod_lt _ (by decide)⟩
def rec_22_list : List Nat := [0, 1, 2, 1, 2, 0]
def rec_22 (i : Fin 6) : Nat := rec_22_list.getD i.1 0
def lab_22_list : List Nat := [0]
def lab_22 (i : Fin 1) : Nat := lab_22_list.getD i.1 0
theorem j_22_reuse_proved : Reusable mach_22 rec_22 lab_22 := checkReusable_sound rfl

def rw_23_list : List Nat := [0, 1, 2, 1, 2, 0]
def rw_23 (i : Fin 6) : Nat := rw_23_list.getD i.1 0
def rview_23_list : List Nat := [0, 1, 1, 1, 1, 0]
def rview_23 (i : Fin 6) : Nat := rview_23_list.getD i.1 0
def rtr_fns_23 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_pairs (ObeliskDictionary.braidWord modelD (case_pairs.getD s []) [0])))]
def rstep_23 (s : Fin 6) (a : Fin 1) : Fin 6 := ⟨((rtr_fns_23.getD a.1 (fun x => x)) s.1) % 6, Nat.mod_lt _ (by decide)⟩
theorem j_23_reversible_proved : ObeliskUnified.Covers rw_23 (ObeliskUnified.futureView rstep_23 rview_23) ∧ (∀ act x y, ObeliskUnified.Covers rw_23 (fun h => rw_23 (rstep_23 h act)) ∧ (rw_23 (rstep_23 x act) = rw_23 (rstep_23 y act) → rw_23 x = rw_23 y)) :=
  (ObeliskUnified.zero_record_reversible_iff rstep_23 rview_23 rw_23).mpr (by unfold ObeliskUnified.Covers; decide)

def ccls_24_list : List Nat := [0, 1, 2, 3, 4, 5]
def ccls_24 (i : Fin 6) : Nat := ccls_24_list.getD i.1 0
def cview_24_list : List Nat := [0, 1, 2, 2, 1, 0]
def cview_24 (i : Fin 6) : Nat := cview_24_list.getD i.1 0
def en_fns_cm_24 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_24 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_pairs (ObeliskDictionary.braidWord modelD (case_pairs.getD s []) [0])))]
def mach_cm_24 : Machine (Fin 6) (Fin 1) where
  enabled s a := (en_fns_cm_24.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_24.getD a.1 (fun x => x)) s.1) % 6, Nat.mod_lt _ (by decide)⟩
def rec_cm_24_list : List Nat := [0, 1, 2, 3, 4, 5]
def rec_cm_24 (i : Fin 6) : Nat := rec_cm_24_list.getD i.1 0
def lab_cm_24_list : List Nat := [0]
def lab_cm_24 (i : Fin 1) : Nat := lab_cm_24_list.getD i.1 0
theorem j_24_compile_checked : ObeliskDictionary.countDistinctNat ccls_24_list = 6 ∧ ObeliskUnified.Covers ccls_24 cview_24 ∧ Reusable mach_cm_24 rec_cm_24 lab_cm_24 :=
  ⟨by decide, ⟨(fibre_iff ccls_24 cview_24).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def r_25_list : List Nat := [0, 1, 2, 2, 1, 0]
def r_25 (i : Fin 6) : Nat := r_25_list.getD i.1 0
def q_25_list : List Nat := [0, 1, 2, 3, 4, 5]
def q_25 (i : Fin 6) : Nat := q_25_list.getD i.1 0
theorem j_25_covers_refuted : ¬ ObeliskUnified.Covers r_25 q_25 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 6)) (y := (⟨5, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_25 q_25).mpr h)

def r_26_list : List Nat := [0, 1, 2, 3, 4, 5]
def r_26 (i : Fin 6) : Nat := r_26_list.getD i.1 0
def q_26_list : List Nat := [0, 1, 2, 3, 4, 5]
def q_26 (i : Fin 6) : Nat := q_26_list.getD i.1 0
theorem j_26_covers_proved : ObeliskUnified.Covers r_26 q_26 := (fibre_iff r_26 q_26).mp (checkFibre_sound rfl)

#print axioms modelD_valid
#print axioms alg_p_verified
#print axioms alg_o_verified
#print axioms alg_r0_verified
#print axioms alg_r1_verified
#print axioms alg_r2_verified
#print axioms alg_r3_verified
#print axioms alg_s0_verified
#print axioms alg_s1_verified
#print axioms alg_s2_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_covers_proved
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_force_checked
#print axioms j_13_force_checked
#print axioms j_14_force_checked
#print axioms j_15_force_checked
#print axioms j_16_compile_checked
#print axioms j_17_covers_refuted
#print axioms j_18_covers_proved
#print axioms j_19_covers_proved
#print axioms j_20_force_checked
#print axioms j_21_reuse_refuted
#print axioms j_22_reuse_proved
#print axioms j_23_reversible_proved
#print axioms j_24_compile_checked
#print axioms j_25_covers_refuted
#print axioms j_26_covers_proved
end Cert_Own
