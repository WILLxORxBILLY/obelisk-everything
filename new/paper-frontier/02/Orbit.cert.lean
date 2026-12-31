import ForceDictionary
set_option autoImplicit false
namespace Cert_Orbit
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_c : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_c_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_c) = [true, true] := by decide

def alg_base0 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]
theorem alg_base0_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_base0)) = [false, true] := by decide

def alg_base1 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_c, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))]
theorem alg_base1_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_base1)) = [false, true] := by decide

def alg_base2 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))]
theorem alg_base2_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_base2)) = [true, false] := by decide

def alg_base3 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_c]
theorem alg_base3_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_base3)) = [false, true] := by decide

def alg_base4 : List (Fin 2 → Bool) := [alg_c, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))]
theorem alg_base4_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_base4)) = [true, true] := by decide

def alg_base5 : List (Fin 2 → Bool) := [alg_c, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_c]
theorem alg_base5_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_base5)) = [true, true] := by decide

def alg_base6 : List (Fin 2 → Bool) := [alg_c, alg_c, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]
theorem alg_base6_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_base6)) = [true, true] := by decide

def alg_base7 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_c, alg_c]
theorem alg_base7_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_base7)) = [true, false] := by decide

def read_base0 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))] 2)

def read_base1 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD alg_c), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))] 2)

def read_base2 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))] 2)

def read_base3 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD alg_c)] 2)

def read_base4 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD alg_c), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))] 2)

def read_base5 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD alg_c), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD alg_c)] 2)

def read_base6 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD alg_c), (ObeliskDictionary.profileToNatList modelD alg_c), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))] 2)

def read_base7 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD alg_c), (ObeliskDictionary.profileToNatList modelD alg_c)] 2)

def r_0_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7]
def r_0 (i : Fin 8) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7]
def q_0 (i : Fin 8) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_proved : ObeliskUnified.Covers r_0 q_0 := (fibre_iff r_0 q_0).mp (checkFibre_sound rfl)

def r_1_list : List Nat := [0, 1, 2, 1, 3, 2, 4, 3]
def r_1 (i : Fin 8) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7]
def q_1 (i : Fin 8) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 8)) (y := (⟨3, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

def r_2_list : List Nat := [0, 0, 1, 0, 1, 1, 1, 1]
def r_2 (i : Fin 8) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [1, 1, 1, 1, 0, 0, 0, 1]
def q_2 (i : Fin 8) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨2, by decide⟩ : Fin 8)) (y := (⟨4, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_2 q_2).mpr h)

def r_3_list : List Nat := [0, 0, 1, 0, 1, 1, 1, 1]
def r_3 (i : Fin 8) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [0, 0, 1, 0, 1, 1, 1, 1]
def q_3 (i : Fin 8) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_proved : ObeliskUnified.Covers r_3 q_3 := (fibre_iff r_3 q_3).mp (checkFibre_sound rfl)

def r_4_list : List Nat := [0, 0, 1, 0, 1, 1, 1, 1]
def r_4 (i : Fin 8) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [0, 0, 1, 0, 1, 1, 1, 1]
def q_4 (i : Fin 8) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_proved : ObeliskUnified.Covers r_4 q_4 := (fibre_iff r_4 q_4).mp (checkFibre_sound rfl)

#print axioms modelD_valid
#print axioms alg_c_verified
#print axioms alg_base0_verified
#print axioms alg_base1_verified
#print axioms alg_base2_verified
#print axioms alg_base3_verified
#print axioms alg_base4_verified
#print axioms alg_base5_verified
#print axioms alg_base6_verified
#print axioms alg_base7_verified
#print axioms j_0_covers_proved
#print axioms j_1_covers_refuted
#print axioms j_2_covers_refuted
#print axioms j_3_covers_proved
#print axioms j_4_covers_proved
end Cert_Orbit
