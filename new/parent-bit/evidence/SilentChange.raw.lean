import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_SilentChange
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_p : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true, false, false] := by decide

def alg_ad : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_ad_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ad) = [false, true, true, false] := by decide

def alg_bd : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_bd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bd) = [true, false, true, false] := by decide

def alg_pd : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_p (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_pd_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pd) = [true, true, true, false] := by decide

def alg_ac : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_ac_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ac) = [false, true, false, true] := by decide

def alg_bc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_bc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bc) = [true, false, false, true] := by decide

def alg_pc : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_p (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_pc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pc) = [true, true, false, true] := by decide

def alg_dc : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_dc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_dc) = [false, false, true, true] := by decide

def alg_adc : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_ad (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_adc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_adc) = [false, true, true, true] := by decide

def alg_bdc : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_bd (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_bdc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bdc) = [true, false, true, true] := by decide

def alg_pdc : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_pd (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_pdc_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pdc) = [true, true, true, true] := by decide

def case_first : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_p, (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), alg_ad, alg_bd, alg_pd]

def case_imagesA : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.produceProfile modelD alg_ac (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_ac)) (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.produceProfile modelD alg_bc (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_bc)) (ObeliskDictionary.turnProfile modelD alg_bc (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.produceProfile modelD alg_pc (ObeliskDictionary.produceProfile modelD alg_p alg_pc)) (ObeliskDictionary.turnProfile modelD alg_pc (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.produceProfile modelD alg_dc (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_dc)) (ObeliskDictionary.turnProfile modelD alg_dc (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.produceProfile modelD alg_adc (ObeliskDictionary.produceProfile modelD alg_ad alg_adc)) (ObeliskDictionary.turnProfile modelD alg_adc (ObeliskDictionary.turnProfile modelD alg_ad (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.produceProfile modelD alg_bdc (ObeliskDictionary.produceProfile modelD alg_bd alg_bdc)) (ObeliskDictionary.turnProfile modelD alg_bdc (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.produceProfile modelD alg_pdc (ObeliskDictionary.produceProfile modelD alg_pd alg_pdc)) (ObeliskDictionary.turnProfile modelD alg_pdc (ObeliskDictionary.turnProfile modelD alg_pd (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))))]

def case_imagesB : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.produceProfile modelD alg_ac (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_ac)) (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.produceProfile modelD alg_bc (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_bc)) (ObeliskDictionary.turnProfile modelD alg_bc (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.produceProfile modelD alg_pc (ObeliskDictionary.produceProfile modelD alg_p alg_pc)) (ObeliskDictionary.turnProfile modelD alg_pc (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.produceProfile modelD alg_dc (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_dc)) (ObeliskDictionary.turnProfile modelD alg_dc (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.produceProfile modelD alg_adc (ObeliskDictionary.produceProfile modelD alg_ad alg_adc)) (ObeliskDictionary.turnProfile modelD alg_adc (ObeliskDictionary.turnProfile modelD alg_ad (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.produceProfile modelD alg_bdc (ObeliskDictionary.produceProfile modelD alg_bd alg_bdc)) (ObeliskDictionary.turnProfile modelD alg_bdc (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.produceProfile modelD alg_pdc (ObeliskDictionary.produceProfile modelD alg_pd alg_pdc)) (ObeliskDictionary.turnProfile modelD alg_pdc (ObeliskDictionary.turnProfile modelD alg_pd (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))))]

def case_imagesD : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.produceProfile modelD alg_ac (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_ac)) (ObeliskDictionary.turnProfile modelD alg_ac (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.produceProfile modelD alg_bc (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_bc)) (ObeliskDictionary.turnProfile modelD alg_bc (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.produceProfile modelD alg_pc (ObeliskDictionary.produceProfile modelD alg_p alg_pc)) (ObeliskDictionary.turnProfile modelD alg_pc (ObeliskDictionary.turnProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.produceProfile modelD alg_dc (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_dc)) (ObeliskDictionary.turnProfile modelD alg_dc (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.produceProfile modelD alg_adc (ObeliskDictionary.produceProfile modelD alg_ad alg_adc)) (ObeliskDictionary.turnProfile modelD alg_adc (ObeliskDictionary.turnProfile modelD alg_ad (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.produceProfile modelD alg_bdc (ObeliskDictionary.produceProfile modelD alg_bd alg_bdc)) (ObeliskDictionary.turnProfile modelD alg_bdc (ObeliskDictionary.turnProfile modelD alg_bd (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.produceProfile modelD alg_pdc (ObeliskDictionary.produceProfile modelD alg_pd alg_pdc)) (ObeliskDictionary.turnProfile modelD alg_pdc (ObeliskDictionary.turnProfile modelD alg_pd (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))))]

def case_plainA : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_ac) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_bc) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile alg_p alg_pc) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_dc) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile alg_ad alg_adc) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile alg_bd alg_bdc) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile alg_pd alg_pdc) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))]

def case_plainB : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_ac) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_bc) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile alg_p alg_pc) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_dc) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile alg_ad alg_adc) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile alg_bd alg_bdc) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile alg_pd alg_pdc) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))]

def case_atFirst : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_p), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ad), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_bd), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_pd)]

def read_e : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_first)

def read_nilBit : List Nat := (ObeliskDictionary.otherNatLists read_e read_e)

def read_selfA : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_imagesA)

def read_selfB : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_imagesB)

def read_selfD : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_imagesD)

def read_deltaA : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_imagesA)

def read_deltaB : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_imagesB)

def read_moves : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_deltaA read_deltaB) (ObeliskDictionary.changeNatLists read_deltaA read_deltaB))

def read_single : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_plainA), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_plainB)] 7)

def fw_0_list : List Nat := read_nilBit
def fw_0 (i : Fin 7) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_selfA
def fq_0 (i : Fin 7) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_1_list : List Nat := read_nilBit
def fw_1 (i : Fin 7) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := read_selfB
def fq_1 (i : Fin 7) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := read_nilBit
def fw_2 (i : Fin 7) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := read_selfD
def fq_2 (i : Fin 7) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def r_3_list : List Nat := (ObeliskDictionary.packJointReadings [read_selfA, read_selfB, read_selfD] 7)
def r_3 (i : Fin 7) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := read_e
def q_3 (i : Fin 7) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_refuted : ¬ ObeliskUnified.Covers r_3 q_3 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 7)) (y := (⟨3, by decide⟩ : Fin 7)) rfl (by decide) ((fibre_iff r_3 q_3).mpr h)

def r_4_list : List Nat := (ObeliskDictionary.packJointReadings [read_single, read_selfD] 7)
def r_4 (i : Fin 7) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := read_e
def q_4 (i : Fin 7) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 7)) (y := (⟨3, by decide⟩ : Fin 7)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def r_5_list : List Nat := read_deltaA
def r_5 (i : Fin 7) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := read_e
def q_5 (i : Fin 7) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 7)) (y := (⟨3, by decide⟩ : Fin 7)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def r_6_list : List Nat := read_deltaB
def r_6 (i : Fin 7) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := read_e
def q_6 (i : Fin 7) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_refuted : ¬ ObeliskUnified.Covers r_6 q_6 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 7)) (y := (⟨3, by decide⟩ : Fin 7)) rfl (by decide) ((fibre_iff r_6 q_6).mpr h)

def fw_7_list : List Nat := read_moves
def fw_7 (i : Fin 7) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := read_e
def fq_7 (i : Fin 7) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := read_moves
def fw_8 (i : Fin 7) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := read_e
def fq_8 (i : Fin 7) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedTrue 3) := by decide

def fw_9_list : List Nat := read_nilBit
def fw_9 (i : Fin 7) : Nat := fw_9_list.getD i.1 0
def fq_9_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_e read_moves)
def fq_9 (i : Fin 7) : Bool := (fq_9_nat_list.getD i.1 0) != 0
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def r_10_list : List Nat := (ObeliskDictionary.packJointReadings [read_deltaA, read_deltaB] 7)
def r_10 (i : Fin 7) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := read_e
def q_10 (i : Fin 7) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_proved : ObeliskUnified.Covers r_10 q_10 := (fibre_iff r_10 q_10).mp (checkFibre_sound rfl)

def dreads_cols_11 : List (List Nat) := [read_deltaA, read_deltaB, read_selfD]
def dreads_11 (x : Fin 7) (r : Fin 3) : Bool := ((dreads_cols_11.getD r.1 []).getD x.1 0) != 0
def dtgt_11_nat_list : List Nat := read_e
def dtgt_11 (i : Fin 7) : Bool := (dtgt_11_nat_list.getD i.1 0) != 0
def dform_11 : ObeliskDictionary.Formula 3 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3))))) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 3)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.read (⟨2, by decide⟩ : Fin 3))))))))
theorem j_11_derive_proved : ∀ x : Fin 7, dform_11.eval (dreads_11 x) = dtgt_11 x := by decide

def fw_12_list : List Nat := read_nilBit
def fw_12 (i : Fin 7) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_deltaA (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_imagesD))
def fq_12 (i : Fin 7) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_13_list : List Nat := read_nilBit
def fw_13 (i : Fin 7) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_deltaB (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_imagesD))
def fq_13 (i : Fin 7) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_14_list : List Nat := read_nilBit
def fw_14 (i : Fin 7) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_e (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_atFirst))
def fq_14 (i : Fin 7) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms modelD_valid
#print axioms alg_p_verified
#print axioms alg_ad_verified
#print axioms alg_bd_verified
#print axioms alg_pd_verified
#print axioms alg_ac_verified
#print axioms alg_bc_verified
#print axioms alg_pc_verified
#print axioms alg_dc_verified
#print axioms alg_adc_verified
#print axioms alg_bdc_verified
#print axioms alg_pdc_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_covers_refuted
#print axioms j_4_covers_refuted
#print axioms j_5_covers_refuted
#print axioms j_6_covers_refuted
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_force_checked
#print axioms j_10_covers_proved
#print axioms j_11_derive_proved
#print axioms j_12_force_checked
#print axioms j_13_force_checked
#print axioms j_14_force_checked
end Cert_SilentChange
