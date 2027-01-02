import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Gamma
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_c : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_c_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_c) = [true, true] := by decide

def alg_z : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z) = [false, false] := by decide

def alg_v0 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]
theorem alg_v0_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_v0)) = [false, true] := by decide

def alg_v1 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_c, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))]
theorem alg_v1_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_v1)) = [false, true] := by decide

def alg_v2 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))]
theorem alg_v2_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_v2)) = [true, false] := by decide

def alg_v3 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_c]
theorem alg_v3_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_v3)) = [false, true] := by decide

def alg_v4 : List (Fin 2 → Bool) := [alg_c, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))]
theorem alg_v4_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_v4)) = [true, true] := by decide

def alg_v5 : List (Fin 2 → Bool) := [alg_c, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), alg_c]
theorem alg_v5_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_v5)) = [true, true] := by decide

def alg_v6 : List (Fin 2 → Bool) := [alg_c, alg_c, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))]
theorem alg_v6_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_v6)) = [true, true] := by decide

def alg_v7 : List (Fin 2 → Bool) := [(ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_c, alg_c]
theorem alg_v7_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_v7)) = [true, false] := by decide

def case_active : List (List (Fin 2 → Bool)) := [alg_v0, alg_v1, alg_v2, alg_v3, alg_v4, alg_v5, alg_v6, alg_v7]

def read_v0 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))] 2)

def read_v1 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD alg_c), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))] 2)

def read_v2 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))] 2)

def read_v3 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD alg_c)] 2)

def read_v4 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD alg_c), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))] 2)

def read_v5 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD alg_c), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD alg_c)] 2)

def read_v6 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD alg_c), (ObeliskDictionary.profileToNatList modelD alg_c), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))] 2)

def read_v7 : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.profileToNatList modelD alg_c), (ObeliskDictionary.profileToNatList modelD alg_c)] 2)

def ccls_0_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7]
def ccls_0 (i : Fin 8) : Nat := ccls_0_list.getD i.1 0
def cview_0_list : List Nat := [0, 0, 1, 0, 1, 1, 1, 1]
def cview_0 (i : Fin 8) : Nat := cview_0_list.getD i.1 0
def en_fns_cm_0 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_0 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_active (ObeliskDictionary.braidWord modelD (case_active.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_active (ObeliskDictionary.braidWord modelD (case_active.getD s []) [1])))]
def mach_cm_0 : Machine (Fin 8) (Fin 2) where
  enabled s a := (en_fns_cm_0.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_0.getD a.1 (fun x => x)) s.1) % 8, Nat.mod_lt _ (by decide)⟩
def rec_cm_0_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7]
def rec_cm_0 (i : Fin 8) : Nat := rec_cm_0_list.getD i.1 0
def lab_cm_0_list : List Nat := [0, 1]
def lab_cm_0 (i : Fin 2) : Nat := lab_cm_0_list.getD i.1 0
theorem j_0_compile_checked : ObeliskDictionary.countDistinctNat ccls_0_list = 8 ∧ ObeliskUnified.Covers ccls_0 cview_0 ∧ Reusable mach_cm_0 rec_cm_0 lab_cm_0 :=
  ⟨by decide, ⟨(fibre_iff ccls_0 cview_0).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def en_fns_1 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_1 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_active (ObeliskDictionary.braidWord modelD (case_active.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_active (ObeliskDictionary.braidWord modelD (case_active.getD s []) [1])))]
def mach_1 : Machine (Fin 8) (Fin 2) where
  enabled s a := (en_fns_1.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_1.getD a.1 (fun x => x)) s.1) % 8, Nat.mod_lt _ (by decide)⟩
def rec_1_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7]
def rec_1 (i : Fin 8) : Nat := rec_1_list.getD i.1 0
def lab_1_list : List Nat := [0, 1]
def lab_1 (i : Fin 2) : Nat := lab_1_list.getD i.1 0
theorem j_1_reuse_proved : Reusable mach_1 rec_1 lab_1 := checkReusable_sound rfl

def rw_2_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7]
def rw_2 (i : Fin 8) : Nat := rw_2_list.getD i.1 0
def rview_2_list : List Nat := [0, 0, 1, 0, 1, 1, 1, 1]
def rview_2 (i : Fin 8) : Nat := rview_2_list.getD i.1 0
def rtr_fns_2 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_active (ObeliskDictionary.braidWord modelD (case_active.getD s []) [0]))), (fun (s : Nat) => (ObeliskDictionary.findTupleIdx modelD case_active (ObeliskDictionary.braidWord modelD (case_active.getD s []) [1])))]
def rstep_2 (s : Fin 8) (a : Fin 2) : Fin 8 := ⟨((rtr_fns_2.getD a.1 (fun x => x)) s.1) % 8, Nat.mod_lt _ (by decide)⟩
theorem j_2_reversible_proved : ObeliskUnified.Covers rw_2 (ObeliskUnified.futureView rstep_2 rview_2) ∧ (∀ act x y, ObeliskUnified.Covers rw_2 (fun h => rw_2 (rstep_2 h act)) ∧ (rw_2 (rstep_2 x act) = rw_2 (rstep_2 y act) → rw_2 x = rw_2 y)) :=
  (ObeliskUnified.zero_record_reversible_iff rstep_2 rview_2 rw_2).mpr (by unfold ObeliskUnified.Covers; decide)

#print axioms modelD_valid
#print axioms alg_c_verified
#print axioms alg_z_verified
#print axioms alg_v0_verified
#print axioms alg_v1_verified
#print axioms alg_v2_verified
#print axioms alg_v3_verified
#print axioms alg_v4_verified
#print axioms alg_v5_verified
#print axioms alg_v6_verified
#print axioms alg_v7_verified
#print axioms j_0_compile_checked
#print axioms j_1_reuse_proved
#print axioms j_2_reversible_proved
end Cert_Gamma
