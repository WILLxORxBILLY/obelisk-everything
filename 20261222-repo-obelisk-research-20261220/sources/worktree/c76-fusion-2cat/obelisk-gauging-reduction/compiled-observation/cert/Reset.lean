import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Reset
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_z : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z) = [false, false, false, false] := by decide

def alg_ac : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_ac_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ac) = [false, true, false, true] := by decide

def alg_d0 : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_z)
theorem alg_d0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d0) = [false, false, false, false] := by decide

def alg_d1 : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_d1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d1) = [false, false, false, false] := by decide

def alg_d2 : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_d2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d2) = [false, false, false, false] := by decide

def alg_d3 : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_ac)
theorem alg_d3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_d3) = [false, false, false, false] := by decide

def case_deficits : List (Fin 4 → Bool) := [alg_z, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), alg_ac]

def read_low : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_deficits)

def read_high : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_deficits)

def read_both : List Nat := (ObeliskDictionary.changeNatLists read_low read_high)

def read_rankCode : List Nat := (ObeliskDictionary.packJointReadings [read_low, read_high] 4)

def ccls_0_list : List Nat := [0, 1, 2, 3]
def ccls_0 (i : Fin 4) : Nat := ccls_0_list.getD i.1 0
def cview_0_list : List Nat := [0, 1, 2, 3]
def cview_0 (i : Fin 4) : Nat := cview_0_list.getD i.1 0
def en_fns_cm_0 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_0 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_deficits (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_deficits.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_0 : Machine (Fin 4) (Fin 1) where
  enabled s a := (en_fns_cm_0.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_0.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_cm_0_list : List Nat := [0, 1, 2, 3]
def rec_cm_0 (i : Fin 4) : Nat := rec_cm_0_list.getD i.1 0
def lab_cm_0_list : List Nat := [0]
def lab_cm_0 (i : Fin 1) : Nat := lab_cm_0_list.getD i.1 0
theorem j_0_compile_checked : ObeliskDictionary.countDistinctNat ccls_0_list = 4 ∧ ObeliskUnified.Covers ccls_0 cview_0 ∧ Reusable mach_cm_0 rec_cm_0 lab_cm_0 :=
  ⟨by decide, ⟨(fibre_iff ccls_0 cview_0).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def r_1_list : List Nat := [0, 1, 2, 3]
def r_1 (i : Fin 4) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := read_rankCode
def q_1 (i : Fin 4) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def r_2_list : List Nat := read_rankCode
def r_2 (i : Fin 4) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [0, 1, 2, 3]
def q_2 (i : Fin 4) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

def en_fns_3 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_3 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_deficits (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_deficits.getD s (fun (_ : Fin 4) => false)))))]
def mach_3 : Machine (Fin 4) (Fin 1) where
  enabled s a := (en_fns_3.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_3.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_3_list : List Nat := [0, 1, 2, 3]
def rec_3 (i : Fin 4) : Nat := rec_3_list.getD i.1 0
def lab_3_list : List Nat := [0]
def lab_3 (i : Fin 1) : Nat := lab_3_list.getD i.1 0
theorem j_3_reuse_proved : Reusable mach_3 rec_3 lab_3 := checkReusable_sound rfl

def rw_4_list : List Nat := [0, 1, 2, 3]
def rw_4 (i : Fin 4) : Nat := rw_4_list.getD i.1 0
def rview_4_list : List Nat := [0, 1, 2, 3]
def rview_4 (i : Fin 4) : Nat := rview_4_list.getD i.1 0
def rtr_fns_4 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_deficits (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_deficits.getD s (fun (_ : Fin 4) => false)))))]
def rstep_4 (s : Fin 4) (a : Fin 1) : Fin 4 := ⟨((rtr_fns_4.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
theorem j_4_reversible_refuted : ¬ (ObeliskUnified.Covers rw_4 rview_4 ∧ ∀ act x y, rw_4 x = rw_4 y ↔ rw_4 (rstep_4 x act) = rw_4 (rstep_4 y act)) := by
  unfold ObeliskUnified.Covers; decide

def ccls_5_list : List Nat := [0, 1, 1, 1]
def ccls_5 (i : Fin 4) : Nat := ccls_5_list.getD i.1 0
def cview_5_list : List Nat := [1, 0, 0, 0]
def cview_5 (i : Fin 4) : Nat := cview_5_list.getD i.1 0
def en_fns_cm_5 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_5 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_deficits (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (case_deficits.getD s (fun (_ : Fin 4) => false)))))]
def mach_cm_5 : Machine (Fin 4) (Fin 1) where
  enabled s a := (en_fns_cm_5.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_5.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_cm_5_list : List Nat := [0, 1, 1, 1]
def rec_cm_5 (i : Fin 4) : Nat := rec_cm_5_list.getD i.1 0
def lab_cm_5_list : List Nat := [0]
def lab_cm_5 (i : Fin 1) : Nat := lab_cm_5_list.getD i.1 0
theorem j_5_compile_checked : ObeliskDictionary.countDistinctNat ccls_5_list = 2 ∧ ObeliskUnified.Covers ccls_5 cview_5 ∧ Reusable mach_cm_5 rec_cm_5 lab_cm_5 :=
  ⟨by decide, ⟨(fibre_iff ccls_5 cview_5).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def r_6_list : List Nat := [1, 0, 0, 0]
def r_6 (i : Fin 4) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := [0, 1, 2, 3]
def q_6 (i : Fin 4) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_refuted : ¬ ObeliskUnified.Covers r_6 q_6 := fun h =>
  collision_refutes (x := (⟨1, by decide⟩ : Fin 4)) (y := (⟨2, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_6 q_6).mpr h)

#print axioms modelD_valid
#print axioms alg_z_verified
#print axioms alg_ac_verified
#print axioms alg_d0_verified
#print axioms alg_d1_verified
#print axioms alg_d2_verified
#print axioms alg_d3_verified
#print axioms j_0_compile_checked
#print axioms j_1_covers_proved
#print axioms j_2_covers_proved
#print axioms j_3_reuse_proved
#print axioms j_4_reversible_refuted
#print axioms j_5_compile_checked
#print axioms j_6_covers_refuted
end Cert_Reset
