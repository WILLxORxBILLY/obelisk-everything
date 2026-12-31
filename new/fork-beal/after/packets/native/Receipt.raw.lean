import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Receipt
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, true], [false, false, false, true], [false, true, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_on : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_on_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_on) = [true, true, false, true] := by decide

def alg_back : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_on)
theorem alg_back_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_back) = [true, false, false, true] := by decide

def alg_bypass : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))))
theorem alg_bypass_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bypass) = [true, false, false, true] := by decide

def case_midA : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_bypass, alg_bypass, alg_bypass, alg_bypass, alg_on, alg_on, alg_on, alg_on]

def case_midB : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_bypass, alg_on, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_bypass, alg_on, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_bypass, alg_on, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_bypass, alg_on]

def case_ends : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_bypass, alg_bypass, alg_bypass, alg_bypass, alg_back, alg_back, alg_back, alg_back]

def case_endsB : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_bypass, alg_back, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_bypass, alg_back, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_bypass, alg_back, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_bypass, alg_back]

def read_first : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_midA)

def read_second : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_midB)

def read_privateBit : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_ends)

def read_terminalB : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_endsB)

def read_odd : List Nat := (ObeliskDictionary.otherNatLists read_first read_second)

def read_both : List Nat := (ObeliskDictionary.changeNatLists read_first read_second)

def read_anyHit : List Nat := (ObeliskDictionary.otherNatLists read_odd read_both)

def fw_0_list : List Nat := read_privateBit
def fw_0 (i : Fin 16) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_terminalB
def fq_0 (i : Fin 16) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 1 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := read_privateBit
def fw_1 (i : Fin 16) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_1 (i : Fin 16) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := read_privateBit
def fw_2 (i : Fin 16) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
def fq_2 (i : Fin 16) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_3_list : List Nat := read_privateBit
def fw_3 (i : Fin 16) : Nat := fw_3_list.getD i.1 0
def fq_3_nat_list : List Nat := read_first
def fq_3 (i : Fin 16) : Bool := (fq_3_nat_list.getD i.1 0) != 0
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 1 fq_3 = (ObeliskDictionary.ForceVal.free 0 12) := by decide

def fw_4_list : List Nat := read_privateBit
def fw_4 (i : Fin 16) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := read_first
def fq_4 (i : Fin 16) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = ObeliskDictionary.ForceVal.infeasible ∧ (∀ i : Fin 16, fw_4 i ≠ 0) :=
  ⟨by decide, (ObeliskDictionary.evalForce_infeasible_iff fw_4 0 fq_4).mp (by decide)⟩

def fw_5_list : List Nat := read_odd
def fw_5 (i : Fin 16) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := read_anyHit
def fq_5 (i : Fin 16) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.free 0 15) := by decide

def fw_6_list : List Nat := read_both
def fw_6 (i : Fin 16) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := read_anyHit
def fq_6 (i : Fin 16) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 1 fq_6 = (ObeliskDictionary.ForceVal.forcedTrue 15) := by decide

def r_7_list : List Nat := (ObeliskDictionary.packJointReadings [read_odd, read_second] 16)
def r_7 (i : Fin 16) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := read_first
def q_7 (i : Fin 16) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_proved : ObeliskUnified.Covers r_7 q_7 := (fibre_iff r_7 q_7).mp (checkFibre_sound rfl)

def r_8_list : List Nat := (ObeliskDictionary.packJointReadings [read_first, read_second] 16)
def r_8 (i : Fin 16) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := read_anyHit
def q_8 (i : Fin 16) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_proved : ObeliskUnified.Covers r_8 q_8 := (fibre_iff r_8 q_8).mp (checkFibre_sound rfl)

def r_9_list : List Nat := (ObeliskDictionary.packJointReadings [read_odd] 16)
def r_9 (i : Fin 16) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := read_first
def q_9 (i : Fin 16) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_refuted : ¬ ObeliskUnified.Covers r_9 q_9 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨15, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_9 q_9).mpr h)

def r_10_list : List Nat := (ObeliskDictionary.packJointReadings [read_odd] 16)
def r_10 (i : Fin 16) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := read_anyHit
def q_10 (i : Fin 16) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_refuted : ¬ ObeliskUnified.Covers r_10 q_10 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨15, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_10 q_10).mpr h)

def r_11_list : List Nat := [0, 0, 1, 1, 0, 0, 1, 1, 2, 2, 3, 3, 2, 2, 3, 3]
def r_11 (i : Fin 16) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := read_first
def q_11 (i : Fin 16) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_refuted : ¬ ObeliskUnified.Covers r_11 q_11 := fun h =>
  collision_refutes (x := (⟨8, by decide⟩ : Fin 16)) (y := (⟨12, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_11 q_11).mpr h)

def w_12_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true]
def w_12_0 (i : Fin 16) : Bool := w_12_0_list.getD i.1 false
def w_12_1_list : List Bool := [false, false, false, true, false, false, false, true, false, false, false, true, false, false, false, true]
def w_12_1 (i : Fin 16) : Bool := w_12_1_list.getD i.1 false
def w_12_2_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def w_12_2 (i : Fin 16) : Bool := w_12_2_list.getD i.1 false
def w_12_3 (x : Fin 16) : Bool := (xor true (w_12_0 x)) && (xor true (w_12_1 x))
def tgt_12_0_list : List Bool := [false, false, false, true, false, false, false, true, false, false, false, true, true, true, true, true]
def tgt_12_0 (i : Fin 16) : Bool := tgt_12_0_list.getD i.1 false
def out_12_0 (x : Fin 16) : Bool := (xor true (w_12_3 x))
theorem j_12_build_target_0 : out_12_0 = tgt_12_0 := checkBoolEq_sound rfl

def bw_13_0_list : List Bool := [false, false, false, false, false, false, false, false, false, false, false, false, true, true, true, true]
def bw_13_0 (i : Fin 16) : Bool := bw_13_0_list.getD i.1 false
def bw_13_1_list : List Bool := [false, false, false, true, false, false, false, true, false, false, false, true, false, false, false, true]
def bw_13_1 (i : Fin 16) : Bool := bw_13_1_list.getD i.1 false
def bw_13_2_list : List Bool := [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
def bw_13_2 (i : Fin 16) : Bool := bw_13_2_list.getD i.1 false
def ftgt_13_list : List Bool := [false, false, false, true, false, false, false, true, false, false, false, true, true, true, true, true]
def ftgt_13 (i : Fin 16) : Bool := ftgt_13_list.getD i.1 false
inductive Bank_13 : (Fin 16 → Bool) → Prop where
  | w0 : Bank_13 bw_13_0
  | w1 : Bank_13 bw_13_1
  | w2 : Bank_13 bw_13_2
def cancelS_13 : List (Fin 16) := [(⟨0, by decide⟩ : Fin 16), (⟨3, by decide⟩ : Fin 16), (⟨12, by decide⟩ : Fin 16), (⟨15, by decide⟩ : Fin 16)]
theorem j_13_build0_refuted : ¬ InAffine Bank_13 ftgt_13 := by
  apply cancellation_refutes_free_build cancelS_13 rfl
  · intro v hv; cases hv <;> rfl
  · rfl

#print axioms modelD_valid
#print axioms alg_on_verified
#print axioms alg_back_verified
#print axioms alg_bypass_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_covers_proved
#print axioms j_8_covers_proved
#print axioms j_9_covers_refuted
#print axioms j_10_covers_refuted
#print axioms j_11_covers_refuted
#print axioms j_12_build_target_0
#print axioms j_13_build0_refuted
end Cert_Receipt
