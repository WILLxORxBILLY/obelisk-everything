import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Direction
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_p : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true] := by decide

def alg_r : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]
theorem alg_r_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_r)) = [false, true] := by decide

def alg_s : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))]
theorem alg_s_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_s)) = [true, false] := by decide

def alg_r1 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_r [0])
theorem alg_r1_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_r1)) = [true, true] := by decide

def alg_r2 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_r1 [0])
theorem alg_r2_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_r2)) = [true, false] := by decide

def alg_s1 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_s [0])
theorem alg_s1_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_s1)) = [true, true] := by decide

def alg_s2 : List (Fin 2 → Bool) := (ObeliskDictionary.braidWord modelD alg_s1 [0])
theorem alg_s2_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_s2)) = [false, true] := by decide

def case_pairs : List (List (Fin 2 → Bool)) := [alg_r, alg_r1, alg_r2, alg_s, alg_s1, alg_s2]

def case_forward : List (List (Fin 2 → Bool)) := [alg_r1, alg_r2, (ObeliskDictionary.braidWord modelD alg_r2 [0]), alg_s1, alg_s2, (ObeliskDictionary.braidWord modelD alg_s2 [0])]

def case_reverse : List (List (Fin 2 → Bool)) := [alg_r2, (ObeliskDictionary.braidWord modelD alg_r2 [0]), (ObeliskDictionary.braidWord modelD alg_r2 [0, 0]), alg_s2, (ObeliskDictionary.braidWord modelD alg_s2 [0]), (ObeliskDictionary.braidWord modelD alg_s2 [0, 0])]

def case_heads : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_p, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))]

def case_tails : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_p, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_p]

def case_imageA : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))))]

def case_imageB : List (Fin 2 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))))]

def read_r : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))] 2)

def read_s : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))] 2)

def read_orient : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_imageA)

def read_record : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_imageA), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_imageA), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_imageB), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_imageB)] 6)

def read_directions : List Nat := (ObeliskDictionary.compileNerodeClasses 6 read_orient [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_pairs (ObeliskDictionary.braidWord modelD (case_pairs.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_pairs (ObeliskDictionary.braidWord modelD (case_pairs.getD s []) [0, 0])))])

def fw_0_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_0 (i : Fin 6) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [true, true, true, true, true, true]
def fq_0 (i : Fin 6) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_1 (i : Fin 6) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, false, false, false, false, false]
def fq_1 (i : Fin 6) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_2 (i : Fin 6) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false, false, false, false, false]
def fq_2 (i : Fin 6) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_3 (i : Fin 6) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [false, false, false, false, false, false]
def fq_3 (i : Fin 6) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_4_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_4 (i : Fin 6) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [false, false, false, false, false, false]
def fq_4 (i : Fin 6) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_5_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_5 (i : Fin 6) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, false, false, false, false, false]
def fq_5 (i : Fin 6) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_6 (i : Fin 6) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [false, false, false, false, false, false]
def fq_6 (i : Fin 6) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_7 (i : Fin 6) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [true, true, true, true, true, true]
def fq_7 (i : Fin 6) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_8_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_8 (i : Fin 6) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [false, false, false, false, false, false]
def fq_8 (i : Fin 6) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_9_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_9 (i : Fin 6) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := read_orient
def fq_9 (i : Fin 6) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.free 0 3) := by decide

def r_10_list : List Nat := read_orient
def r_10 (i : Fin 6) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := read_record
def q_10 (i : Fin 6) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_proved : ObeliskUnified.Covers r_10 q_10 := (fibre_iff r_10 q_10).mp (checkFibre_sound rfl)

def r_11_list : List Nat := read_record
def r_11 (i : Fin 6) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := read_orient
def q_11 (i : Fin 6) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_proved : ObeliskUnified.Covers r_11 q_11 := (fibre_iff r_11 q_11).mp (checkFibre_sound rfl)

def fw_12_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_12 (i : Fin 6) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [false, false, false, false, false, false]
def fq_12 (i : Fin 6) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_13_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_13 (i : Fin 6) : Nat := fw_13_list.getD i.1 0
def fq_13_list : List Bool := [false, false, false, false, false, false]
def fq_13 (i : Fin 6) : Bool := fq_13_list.getD i.1 false
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_14_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_14 (i : Fin 6) : Nat := fw_14_list.getD i.1 0
def fq_14_list : List Bool := [true, true, true, true, true, true]
def fq_14 (i : Fin 6) : Bool := fq_14_list.getD i.1 false
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_15_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_15 (i : Fin 6) : Nat := fw_15_list.getD i.1 0
def fq_15_list : List Bool := [true, true, true, true, true, true]
def fq_15 (i : Fin 6) : Bool := fq_15_list.getD i.1 false
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_16_list : List Nat := [0, 0, 0, 0, 0, 0]
def fw_16 (i : Fin 6) : Nat := fw_16_list.getD i.1 0
def fq_16_list : List Bool := [true, true, true, true, true, true]
def fq_16 (i : Fin 6) : Bool := fq_16_list.getD i.1 false
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def ccls_17_list : List Nat := (ObeliskDictionary.compileNerodeClasses 6 read_orient [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_pairs (ObeliskDictionary.braidWord modelD (case_pairs.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_pairs (ObeliskDictionary.braidWord modelD (case_pairs.getD s []) [0, 0])))])
def ccls_17 (i : Fin 6) : Nat := ccls_17_list.getD i.1 0
def cview_17_list : List Nat := read_orient
def cview_17 (i : Fin 6) : Nat := cview_17_list.getD i.1 0
def en_fns_cm_17 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_17 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_pairs (ObeliskDictionary.braidWord modelD (case_pairs.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_pairs (ObeliskDictionary.braidWord modelD (case_pairs.getD s []) [0, 0])))]
def mach_cm_17 : Machine (Fin 6) (Fin 2) where
  enabled s a := (en_fns_cm_17.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_17.getD a.1 (fun x => x)) s.1) % 6, Nat.mod_lt _ (by decide)⟩
def rec_cm_17_list : List Nat := (ObeliskDictionary.compileNerodeClasses 6 read_orient [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_pairs (ObeliskDictionary.braidWord modelD (case_pairs.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_pairs (ObeliskDictionary.braidWord modelD (case_pairs.getD s []) [0, 0])))])
def rec_cm_17 (i : Fin 6) : Nat := rec_cm_17_list.getD i.1 0
def lab_cm_17_list : List Nat := [0, 1]
def lab_cm_17 (i : Fin 2) : Nat := lab_cm_17_list.getD i.1 0
theorem j_17_compile_checked : ObeliskDictionary.countDistinctNat ccls_17_list = 2 ∧ ObeliskUnified.Covers ccls_17 cview_17 ∧ Reusable mach_cm_17 rec_cm_17 lab_cm_17 :=
  ⟨by decide, ⟨(fibre_iff ccls_17 cview_17).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def ccls_18_list : List Nat := [0, 1, 2, 3, 4, 5]
def ccls_18 (i : Fin 6) : Nat := ccls_18_list.getD i.1 0
def cview_18_list : List Nat := [0, 1, 2, 2, 1, 0]
def cview_18 (i : Fin 6) : Nat := cview_18_list.getD i.1 0
def en_fns_cm_18 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_18 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_pairs (ObeliskDictionary.braidWord modelD (case_pairs.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_pairs (ObeliskDictionary.braidWord modelD (case_pairs.getD s []) [0, 0])))]
def mach_cm_18 : Machine (Fin 6) (Fin 2) where
  enabled s a := (en_fns_cm_18.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_18.getD a.1 (fun x => x)) s.1) % 6, Nat.mod_lt _ (by decide)⟩
def rec_cm_18_list : List Nat := [0, 1, 2, 3, 4, 5]
def rec_cm_18 (i : Fin 6) : Nat := rec_cm_18_list.getD i.1 0
def lab_cm_18_list : List Nat := [0, 1]
def lab_cm_18 (i : Fin 2) : Nat := lab_cm_18_list.getD i.1 0
theorem j_18_compile_checked : ObeliskDictionary.countDistinctNat ccls_18_list = 6 ∧ ObeliskUnified.Covers ccls_18 cview_18 ∧ Reusable mach_cm_18 rec_cm_18 lab_cm_18 :=
  ⟨by decide, ⟨(fibre_iff ccls_18 cview_18).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def r_19_list : List Nat := read_orient
def r_19 (i : Fin 6) : Nat := r_19_list.getD i.1 0
def q_19_list : List Nat := read_directions
def q_19 (i : Fin 6) : Nat := q_19_list.getD i.1 0
theorem j_19_covers_proved : ObeliskUnified.Covers r_19 q_19 := (fibre_iff r_19 q_19).mp (checkFibre_sound rfl)

def r_20_list : List Nat := read_directions
def r_20 (i : Fin 6) : Nat := r_20_list.getD i.1 0
def q_20_list : List Nat := read_orient
def q_20 (i : Fin 6) : Nat := q_20_list.getD i.1 0
theorem j_20_covers_proved : ObeliskUnified.Covers r_20 q_20 := (fibre_iff r_20 q_20).mp (checkFibre_sound rfl)

def en_fns_21 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_21 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_pairs (ObeliskDictionary.braidWord modelD (case_pairs.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_pairs (ObeliskDictionary.braidWord modelD (case_pairs.getD s []) [0, 0])))]
def mach_21 : Machine (Fin 6) (Fin 2) where
  enabled s a := (en_fns_21.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_21.getD a.1 (fun x => x)) s.1) % 6, Nat.mod_lt _ (by decide)⟩
def rec_21_list : List Nat := read_orient
def rec_21 (i : Fin 6) : Nat := rec_21_list.getD i.1 0
def lab_21_list : List Nat := [0, 1]
def lab_21 (i : Fin 2) : Nat := lab_21_list.getD i.1 0
theorem j_21_reuse_proved : Reusable mach_21 rec_21 lab_21 := checkReusable_sound rfl

def en_fns_22 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_22 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_pairs (ObeliskDictionary.braidWord modelD (case_pairs.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_pairs (ObeliskDictionary.braidWord modelD (case_pairs.getD s []) [0, 0])))]
def mach_22 : Machine (Fin 6) (Fin 2) where
  enabled s a := (en_fns_22.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_22.getD a.1 (fun x => x)) s.1) % 6, Nat.mod_lt _ (by decide)⟩
def rec_22_list : List Nat := [0, 1, 2, 2, 1, 0]
def rec_22 (i : Fin 6) : Nat := rec_22_list.getD i.1 0
def lab_22_list : List Nat := [0, 1]
def lab_22 (i : Fin 2) : Nat := lab_22_list.getD i.1 0
theorem j_22_reuse_refuted : ¬ Reusable mach_22 rec_22 lab_22 :=
  reusable_not_of_witness ⟨0, by decide⟩ ⟨5, by decide⟩ ⟨0, by decide⟩ ⟨0, by decide⟩ rfl rfl rfl

def r_23_list : List Nat := [0, 1, 2, 3, 4, 5]
def r_23 (i : Fin 6) : Nat := r_23_list.getD i.1 0
def q_23_list : List Nat := [0, 1, 2, 3, 4, 5]
def q_23 (i : Fin 6) : Nat := q_23_list.getD i.1 0
theorem j_23_covers_proved : ObeliskUnified.Covers r_23 q_23 := (fibre_iff r_23 q_23).mp (checkFibre_sound rfl)

def r_24_list : List Nat := [0, 1, 2, 3, 4, 5]
def r_24 (i : Fin 6) : Nat := r_24_list.getD i.1 0
def q_24_list : List Nat := [0, 1, 2, 3, 4, 5]
def q_24 (i : Fin 6) : Nat := q_24_list.getD i.1 0
theorem j_24_covers_proved : ObeliskUnified.Covers r_24 q_24 := (fibre_iff r_24 q_24).mp (checkFibre_sound rfl)

def r_25_list : List Nat := read_orient
def r_25 (i : Fin 6) : Nat := r_25_list.getD i.1 0
def q_25_list : List Nat := [0, 1, 2, 3, 4, 5]
def q_25 (i : Fin 6) : Nat := q_25_list.getD i.1 0
theorem j_25_covers_refuted : ¬ ObeliskUnified.Covers r_25 q_25 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 6)) (y := (⟨1, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_25 q_25).mpr h)

def r_26_list : List Nat := [0, 1, 2, 2, 1, 0]
def r_26 (i : Fin 6) : Nat := r_26_list.getD i.1 0
def q_26_list : List Nat := read_orient
def q_26 (i : Fin 6) : Nat := q_26_list.getD i.1 0
theorem j_26_covers_refuted : ¬ ObeliskUnified.Covers r_26 q_26 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 6)) (y := (⟨5, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_26 q_26).mpr h)

def r_27_list : List Nat := [0, 1, 2, 1, 0, 2]
def r_27 (i : Fin 6) : Nat := r_27_list.getD i.1 0
def q_27_list : List Nat := read_orient
def q_27 (i : Fin 6) : Nat := q_27_list.getD i.1 0
theorem j_27_covers_refuted : ¬ ObeliskUnified.Covers r_27 q_27 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 6)) (y := (⟨4, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_27 q_27).mpr h)

def r_28_list : List Nat := [0, 1, 2, 0, 2, 1]
def r_28 (i : Fin 6) : Nat := r_28_list.getD i.1 0
def q_28_list : List Nat := read_orient
def q_28 (i : Fin 6) : Nat := q_28_list.getD i.1 0
theorem j_28_covers_refuted : ¬ ObeliskUnified.Covers r_28 q_28 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 6)) (y := (⟨3, by decide⟩ : Fin 6)) rfl (by decide) ((fibre_iff r_28 q_28).mpr h)

def r_29_list : List Nat := [0, 1, 2, 3, 4, 5]
def r_29 (i : Fin 6) : Nat := r_29_list.getD i.1 0
def q_29_list : List Nat := [0, 1, 2, 3, 4, 5]
def q_29 (i : Fin 6) : Nat := q_29_list.getD i.1 0
theorem j_29_covers_proved : ObeliskUnified.Covers r_29 q_29 := (fibre_iff r_29 q_29).mp (checkFibre_sound rfl)

def r_30_list : List Nat := [0, 1, 2, 3, 4, 5]
def r_30 (i : Fin 6) : Nat := r_30_list.getD i.1 0
def q_30_list : List Nat := [0, 1, 2, 3, 4, 5]
def q_30 (i : Fin 6) : Nat := q_30_list.getD i.1 0
theorem j_30_covers_proved : ObeliskUnified.Covers r_30 q_30 := (fibre_iff r_30 q_30).mp (checkFibre_sound rfl)

def rw_31_list : List Nat := [0, 1, 2, 3, 4, 5]
def rw_31 (i : Fin 6) : Nat := rw_31_list.getD i.1 0
def rview_31_list : List Nat := [0, 1, 2, 2, 1, 0]
def rview_31 (i : Fin 6) : Nat := rview_31_list.getD i.1 0
def rtr_fns_31 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_pairs (ObeliskDictionary.braidWord modelD (case_pairs.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_pairs (ObeliskDictionary.braidWord modelD (case_pairs.getD s []) [0, 0])))]
def rstep_31 (s : Fin 6) (a : Fin 2) : Fin 6 := ⟨((rtr_fns_31.getD a.1 (fun x => x)) s.1) % 6, Nat.mod_lt _ (by decide)⟩
theorem j_31_reversible_proved : ObeliskUnified.Covers rw_31 (ObeliskUnified.futureView rstep_31 rview_31) ∧ (∀ act x y, ObeliskUnified.Covers rw_31 (fun h => rw_31 (rstep_31 h act)) ∧ (rw_31 (rstep_31 x act) = rw_31 (rstep_31 y act) → rw_31 x = rw_31 y)) :=
  (ObeliskUnified.zero_record_reversible_iff rstep_31 rview_31 rw_31).mpr (by unfold ObeliskUnified.Covers; decide)

#print axioms modelD_valid
#print axioms alg_p_verified
#print axioms alg_r_verified
#print axioms alg_s_verified
#print axioms alg_r1_verified
#print axioms alg_r2_verified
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
#print axioms j_9_force_checked
#print axioms j_10_covers_proved
#print axioms j_11_covers_proved
#print axioms j_12_force_checked
#print axioms j_13_force_checked
#print axioms j_14_force_checked
#print axioms j_15_force_checked
#print axioms j_16_force_checked
#print axioms j_17_compile_checked
#print axioms j_18_compile_checked
#print axioms j_19_covers_proved
#print axioms j_20_covers_proved
#print axioms j_21_reuse_proved
#print axioms j_22_reuse_refuted
#print axioms j_23_covers_proved
#print axioms j_24_covers_proved
#print axioms j_25_covers_refuted
#print axioms j_26_covers_refuted
#print axioms j_27_covers_refuted
#print axioms j_28_covers_refuted
#print axioms j_29_covers_proved
#print axioms j_30_covers_proved
#print axioms j_31_reversible_proved
end Cert_Direction
