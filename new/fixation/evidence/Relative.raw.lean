import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Relative
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_p : Fin 2 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, true] := by decide

def alg_fromA : Fin 2 → Bool := (ObeliskDictionary.produceProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_fromA_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_fromA) = [true, false] := by decide

def alg_fromB : Fin 2 → Bool := (ObeliskDictionary.produceProfile modelD alg_p (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_fromB_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_fromB) = [false, true] := by decide

def case_t0 : List (Fin 2 → Bool) := [alg_fromB, alg_fromB, alg_fromB, alg_fromB, alg_fromB, alg_fromB, alg_fromB, alg_fromB, alg_fromA, alg_fromA, alg_fromA, alg_fromA, alg_fromA, alg_fromA, alg_fromA, alg_fromA]

def case_t1 : List (Fin 2 → Bool) := [alg_fromB, alg_fromB, alg_fromB, alg_fromB, alg_fromA, alg_fromA, alg_fromA, alg_fromA, alg_fromA, alg_fromA, alg_fromA, alg_fromA, alg_fromB, alg_fromB, alg_fromB, alg_fromB]

def case_t2 : List (Fin 2 → Bool) := [alg_fromB, alg_fromB, alg_fromA, alg_fromA, alg_fromB, alg_fromB, alg_fromA, alg_fromA, alg_fromA, alg_fromA, alg_fromB, alg_fromB, alg_fromA, alg_fromA, alg_fromB, alg_fromB]

def case_t3 : List (Fin 2 → Bool) := [alg_fromB, alg_fromA, alg_fromB, alg_fromA, alg_fromB, alg_fromA, alg_fromB, alg_fromA, alg_fromA, alg_fromB, alg_fromA, alg_fromB, alg_fromA, alg_fromB, alg_fromA, alg_fromB]

def case_roles1 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]

def case_roles2 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]

def case_roles3 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]

def read_initial : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_t0)

def read_first : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_t1)

def read_second : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_t2)

def read_third : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_t3)

def read_c1 : List Nat := (ObeliskDictionary.otherNatLists read_initial read_first)

def read_c2 : List Nat := (ObeliskDictionary.otherNatLists read_first read_second)

def read_c3 : List Nat := (ObeliskDictionary.otherNatLists read_second read_third)

def read_local : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD alg_p case_t0), (ObeliskDictionary.compareProfileCases modelD alg_p case_t1), (ObeliskDictionary.compareProfileCases modelD alg_p case_t2), (ObeliskDictionary.compareProfileCases modelD alg_p case_t3)] 16)

def read_r1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_roles1)

def read_r2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_roles2)

def read_r3 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_roles3)

def pr_0_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_c1, read_c2, read_c3] 16)
def pr_0 (i : Fin 16) : Nat := pr_0_list.getD i.1 0
def pid_0 (i : Fin 16) : Nat := i.1
theorem j_0_perp_checked : ObeliskUnified.Covers pr_0 pid_0 := (fibre_iff pr_0 pid_0).mp (checkFibre_sound rfl)

def r_1_list : List Nat := (ObeliskDictionary.packJointReadings [read_c1, read_c2, read_c3] 16)
def r_1 (i : Fin 16) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := (ObeliskDictionary.packJointReadings [read_r1, read_r2, read_r3] 16)
def q_1 (i : Fin 16) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def r_2_list : List Nat := (ObeliskDictionary.packJointReadings [read_r1, read_r2, read_r3] 16)
def r_2 (i : Fin 16) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := (ObeliskDictionary.packJointReadings [read_c1, read_c2, read_c3] 16)
def q_2 (i : Fin 16) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

def r_3_list : List Nat := (ObeliskDictionary.packJointReadings [read_c1, read_c2, read_c3] 16)
def r_3 (i : Fin 16) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := read_initial
def q_3 (i : Fin 16) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_refuted : ¬ ObeliskUnified.Covers r_3 q_3 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨8, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_3 q_3).mpr h)

def r_4_list : List Nat := (ObeliskDictionary.packJointReadings [read_c1, read_c2, read_c3] 16)
def r_4 (i : Fin 16) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := read_third
def q_4 (i : Fin 16) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨8, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def r_5_list : List Nat := read_local
def r_5 (i : Fin 16) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := (ObeliskDictionary.packJointReadings [read_c1, read_c2, read_c3] 16)
def q_5 (i : Fin 16) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_refuted : ¬ ObeliskUnified.Covers r_5 q_5 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨1, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_5 q_5).mpr h)

def r_6_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_third] 16)
def r_6 (i : Fin 16) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := (ObeliskDictionary.packJointReadings [read_c1, read_c2, read_c3] 16)
def q_6 (i : Fin 16) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_refuted : ¬ ObeliskUnified.Covers r_6 q_6 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨2, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_6 q_6).mpr h)

def r_7_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_c1, read_c2, read_c3] 16)
def r_7 (i : Fin 16) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := (ObeliskDictionary.packJointReadings [read_first, read_second, read_third] 16)
def q_7 (i : Fin 16) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_proved : ObeliskUnified.Covers r_7 q_7 := (fibre_iff r_7 q_7).mp (checkFibre_sound rfl)

def r_8_list : List Nat := (ObeliskDictionary.packJointReadings [read_third, read_c1, read_c2, read_c3] 16)
def r_8 (i : Fin 16) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_first, read_second] 16)
def q_8 (i : Fin 16) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_proved : ObeliskUnified.Covers r_8 q_8 := (fibre_iff r_8 q_8).mp (checkFibre_sound rfl)

def r_9_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_third] 16)
def r_9 (i : Fin 16) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_c1 read_c2) read_c3)
def q_9 (i : Fin 16) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_proved : ObeliskUnified.Covers r_9 q_9 := (fibre_iff r_9 q_9).mp (checkFibre_sound rfl)

def r_10_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists read_c1 read_c2) read_c3)
def r_10 (i : Fin 16) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := (ObeliskDictionary.otherNatLists read_initial read_third)
def q_10 (i : Fin 16) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_proved : ObeliskUnified.Covers r_10 q_10 := (fibre_iff r_10 q_10).mp (checkFibre_sound rfl)

def r_11_list : List Nat := (ObeliskDictionary.packJointReadings [read_c1, read_c2] 16)
def r_11 (i : Fin 16) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := (ObeliskDictionary.packJointReadings [read_r1, read_r2, read_r3] 16)
def q_11 (i : Fin 16) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_refuted : ¬ ObeliskUnified.Covers r_11 q_11 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨1, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_11 q_11).mpr h)

def r_12_list : List Nat := (ObeliskDictionary.packJointReadings [read_c1, read_c3] 16)
def r_12 (i : Fin 16) : Nat := r_12_list.getD i.1 0
def q_12_list : List Nat := (ObeliskDictionary.packJointReadings [read_r1, read_r2, read_r3] 16)
def q_12 (i : Fin 16) : Nat := q_12_list.getD i.1 0
theorem j_12_covers_refuted : ¬ ObeliskUnified.Covers r_12 q_12 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨3, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_12 q_12).mpr h)

def r_13_list : List Nat := (ObeliskDictionary.packJointReadings [read_c2, read_c3] 16)
def r_13 (i : Fin 16) : Nat := r_13_list.getD i.1 0
def q_13_list : List Nat := (ObeliskDictionary.packJointReadings [read_r1, read_r2, read_r3] 16)
def q_13 (i : Fin 16) : Nat := q_13_list.getD i.1 0
theorem j_13_covers_refuted : ¬ ObeliskUnified.Covers r_13 q_13 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨7, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_13 q_13).mpr h)

#print axioms modelD_valid
#print axioms alg_p_verified
#print axioms alg_fromA_verified
#print axioms alg_fromB_verified
#print axioms j_0_perp_checked
#print axioms j_1_covers_proved
#print axioms j_2_covers_proved
#print axioms j_3_covers_refuted
#print axioms j_4_covers_refuted
#print axioms j_5_covers_refuted
#print axioms j_6_covers_refuted
#print axioms j_7_covers_proved
#print axioms j_8_covers_proved
#print axioms j_9_covers_proved
#print axioms j_10_covers_proved
#print axioms j_11_covers_refuted
#print axioms j_12_covers_refuted
#print axioms j_13_covers_refuted
end Cert_Relative
