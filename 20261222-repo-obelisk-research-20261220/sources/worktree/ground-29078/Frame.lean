import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Frame
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_empty : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_empty_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_empty) = [false, false] := by decide

def alg_bothAB : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_bothAB_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_bothAB) = [true, true] := by decide

def alg_compareAtemptyOnempty : Bool := (ObeliskDictionary.pairD modelD alg_empty alg_empty)
theorem alg_compareAtemptyOnempty_verified : alg_compareAtemptyOnempty = false := by decide

def alg_turnAtemptyOnempty : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_empty alg_empty)
theorem alg_turnAtemptyOnempty_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_turnAtemptyOnempty) = [false, false] := by decide

def alg_produceAtemptyOnempty : Fin 2 → Bool := (ObeliskDictionary.produceProfile modelD alg_empty alg_empty)
theorem alg_produceAtemptyOnempty_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_produceAtemptyOnempty) = [false, false] := by decide

def alg_compareAtemptyOnA : Bool := (ObeliskDictionary.pairD modelD alg_empty (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_compareAtemptyOnA_verified : alg_compareAtemptyOnA = false := by decide

def alg_turnAtemptyOnA : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_empty (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_turnAtemptyOnA_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_turnAtemptyOnA) = [false, true] := by decide

def alg_produceAtemptyOnA : Fin 2 → Bool := (ObeliskDictionary.produceProfile modelD alg_empty (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_produceAtemptyOnA_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_produceAtemptyOnA) = [false, false] := by decide

def alg_compareAtemptyOnB : Bool := (ObeliskDictionary.pairD modelD alg_empty (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_compareAtemptyOnB_verified : alg_compareAtemptyOnB = false := by decide

def alg_turnAtemptyOnB : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_empty (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_turnAtemptyOnB_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_turnAtemptyOnB) = [true, false] := by decide

def alg_produceAtemptyOnB : Fin 2 → Bool := (ObeliskDictionary.produceProfile modelD alg_empty (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_produceAtemptyOnB_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_produceAtemptyOnB) = [false, false] := by decide

def alg_compareAtemptyOnbothAB : Bool := (ObeliskDictionary.pairD modelD alg_empty alg_bothAB)
theorem alg_compareAtemptyOnbothAB_verified : alg_compareAtemptyOnbothAB = false := by decide

def alg_turnAtemptyOnbothAB : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_empty alg_bothAB)
theorem alg_turnAtemptyOnbothAB_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_turnAtemptyOnbothAB) = [true, true] := by decide

def alg_produceAtemptyOnbothAB : Fin 2 → Bool := (ObeliskDictionary.produceProfile modelD alg_empty alg_bothAB)
theorem alg_produceAtemptyOnbothAB_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_produceAtemptyOnbothAB) = [false, false] := by decide

def alg_compareAtAOnempty : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_empty)
theorem alg_compareAtAOnempty_verified : alg_compareAtAOnempty = false := by decide

def alg_turnAtAOnempty : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_empty)
theorem alg_turnAtAOnempty_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_turnAtAOnempty) = [false, false] := by decide

def alg_produceAtAOnempty : Fin 2 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_empty)
theorem alg_produceAtAOnempty_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_produceAtAOnempty) = [false, false] := by decide

def alg_compareAtAOnA : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_compareAtAOnA_verified : alg_compareAtAOnA = false := by decide

def alg_turnAtAOnA : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_turnAtAOnA_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_turnAtAOnA) = [false, true] := by decide

def alg_produceAtAOnA : Fin 2 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_produceAtAOnA_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_produceAtAOnA) = [false, false] := by decide

def alg_compareAtAOnB : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_compareAtAOnB_verified : alg_compareAtAOnB = true := by decide

def alg_turnAtAOnB : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_turnAtAOnB_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_turnAtAOnB) = [true, true] := by decide

def alg_produceAtAOnB : Fin 2 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_produceAtAOnB_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_produceAtAOnB) = [true, true] := by decide

def alg_compareAtAOnbothAB : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_bothAB)
theorem alg_compareAtAOnbothAB_verified : alg_compareAtAOnbothAB = true := by decide

def alg_turnAtAOnbothAB : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_bothAB)
theorem alg_turnAtAOnbothAB_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_turnAtAOnbothAB) = [true, false] := by decide

def alg_produceAtAOnbothAB : Fin 2 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_bothAB)
theorem alg_produceAtAOnbothAB_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_produceAtAOnbothAB) = [true, false] := by decide

def alg_compareAtBOnempty : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_empty)
theorem alg_compareAtBOnempty_verified : alg_compareAtBOnempty = false := by decide

def alg_turnAtBOnempty : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_empty)
theorem alg_turnAtBOnempty_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_turnAtBOnempty) = [false, false] := by decide

def alg_produceAtBOnempty : Fin 2 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_empty)
theorem alg_produceAtBOnempty_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_produceAtBOnempty) = [false, false] := by decide

def alg_compareAtBOnA : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_compareAtBOnA_verified : alg_compareAtBOnA = true := by decide

def alg_turnAtBOnA : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_turnAtBOnA_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_turnAtBOnA) = [true, true] := by decide

def alg_produceAtBOnA : Fin 2 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_produceAtBOnA_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_produceAtBOnA) = [true, true] := by decide

def alg_compareAtBOnB : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_compareAtBOnB_verified : alg_compareAtBOnB = false := by decide

def alg_turnAtBOnB : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_turnAtBOnB_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_turnAtBOnB) = [true, false] := by decide

def alg_produceAtBOnB : Fin 2 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_produceAtBOnB_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_produceAtBOnB) = [false, false] := by decide

def alg_compareAtBOnbothAB : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_bothAB)
theorem alg_compareAtBOnbothAB_verified : alg_compareAtBOnbothAB = true := by decide

def alg_turnAtBOnbothAB : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_bothAB)
theorem alg_turnAtBOnbothAB_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_turnAtBOnbothAB) = [false, true] := by decide

def alg_produceAtBOnbothAB : Fin 2 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) alg_bothAB)
theorem alg_produceAtBOnbothAB_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_produceAtBOnbothAB) = [false, true] := by decide

def alg_compareAtbothABOnempty : Bool := (ObeliskDictionary.pairD modelD alg_bothAB alg_empty)
theorem alg_compareAtbothABOnempty_verified : alg_compareAtbothABOnempty = false := by decide

def alg_turnAtbothABOnempty : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_bothAB alg_empty)
theorem alg_turnAtbothABOnempty_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_turnAtbothABOnempty) = [false, false] := by decide

def alg_produceAtbothABOnempty : Fin 2 → Bool := (ObeliskDictionary.produceProfile modelD alg_bothAB alg_empty)
theorem alg_produceAtbothABOnempty_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_produceAtbothABOnempty) = [false, false] := by decide

def alg_compareAtbothABOnA : Bool := (ObeliskDictionary.pairD modelD alg_bothAB (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_compareAtbothABOnA_verified : alg_compareAtbothABOnA = true := by decide

def alg_turnAtbothABOnA : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_bothAB (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_turnAtbothABOnA_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_turnAtbothABOnA) = [true, false] := by decide

def alg_produceAtbothABOnA : Fin 2 → Bool := (ObeliskDictionary.produceProfile modelD alg_bothAB (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_produceAtbothABOnA_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_produceAtbothABOnA) = [true, false] := by decide

def alg_compareAtbothABOnB : Bool := (ObeliskDictionary.pairD modelD alg_bothAB (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_compareAtbothABOnB_verified : alg_compareAtbothABOnB = true := by decide

def alg_turnAtbothABOnB : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_bothAB (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_turnAtbothABOnB_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_turnAtbothABOnB) = [false, true] := by decide

def alg_produceAtbothABOnB : Fin 2 → Bool := (ObeliskDictionary.produceProfile modelD alg_bothAB (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_produceAtbothABOnB_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_produceAtbothABOnB) = [false, true] := by decide

def alg_compareAtbothABOnbothAB : Bool := (ObeliskDictionary.pairD modelD alg_bothAB alg_bothAB)
theorem alg_compareAtbothABOnbothAB_verified : alg_compareAtbothABOnbothAB = false := by decide

def alg_turnAtbothABOnbothAB : Fin 2 → Bool := (ObeliskDictionary.turnProfile modelD alg_bothAB alg_bothAB)
theorem alg_turnAtbothABOnbothAB_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_turnAtbothABOnbothAB) = [true, true] := by decide

def alg_produceAtbothABOnbothAB : Fin 2 → Bool := (ObeliskDictionary.produceProfile modelD alg_bothAB alg_bothAB)
theorem alg_produceAtbothABOnbothAB_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_produceAtbothABOnbothAB) = [false, false] := by decide

def case_profiles : List (Fin 2 → Bool) := [alg_empty, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_bothAB]

def read_leftSide : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_profiles)

def read_rightSide : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_profiles)

def read_joint : List Nat := (ObeliskDictionary.changeNatLists read_leftSide read_rightSide)

def read_afterB : List Nat := (ObeliskDictionary.otherNatLists read_rightSide read_leftSide)

def read_future : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_joint [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_profiles.getD s (fun (_ : Fin 2) => false)))))])

def en_fns_0 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_0 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_profiles.getD s (fun (_ : Fin 2) => false)))))]
def mach_0 : Machine (Fin 4) (Fin 1) where
  enabled s a := (en_fns_0.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_0.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_0_list : List Nat := read_joint
def rec_0 (i : Fin 4) : Nat := rec_0_list.getD i.1 0
def lab_0_list : List Nat := [0]
def lab_0 (i : Fin 1) : Nat := lab_0_list.getD i.1 0
theorem j_0_reuse_refuted : ¬ Reusable mach_0 rec_0 lab_0 :=
  reusable_not_of_witness ⟨0, by decide⟩ ⟨2, by decide⟩ ⟨0, by decide⟩ ⟨0, by decide⟩ rfl rfl rfl

def en_fns_1 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_1 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_profiles.getD s (fun (_ : Fin 2) => false)))))]
def mach_1 : Machine (Fin 4) (Fin 1) where
  enabled s a := (en_fns_1.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_1.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_1_list : List Nat := read_future
def rec_1 (i : Fin 4) : Nat := rec_1_list.getD i.1 0
def lab_1_list : List Nat := [0]
def lab_1 (i : Fin 1) : Nat := lab_1_list.getD i.1 0
theorem j_1_reuse_proved : Reusable mach_1 rec_1 lab_1 := checkReusable_sound rfl

def rw_2_list : List Nat := read_future
def rw_2 (i : Fin 4) : Nat := rw_2_list.getD i.1 0
def rview_2_list : List Nat := read_joint
def rview_2 (i : Fin 4) : Nat := rview_2_list.getD i.1 0
def rtr_fns_2 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_profiles.getD s (fun (_ : Fin 2) => false)))))]
def rstep_2 (s : Fin 4) (a : Fin 1) : Fin 4 := ⟨((rtr_fns_2.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
theorem j_2_reversible_proved : ObeliskUnified.Covers rw_2 (ObeliskUnified.futureView rstep_2 rview_2) ∧ (∀ act x y, ObeliskUnified.Covers rw_2 (fun h => rw_2 (rstep_2 h act)) ∧ (rw_2 (rstep_2 x act) = rw_2 (rstep_2 y act) → rw_2 x = rw_2 y)) :=
  (ObeliskUnified.zero_record_reversible_iff rstep_2 rview_2 rw_2).mpr (by unfold ObeliskUnified.Covers; decide)

def ccls_3_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_joint [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_profiles.getD s (fun (_ : Fin 2) => false)))))])
def ccls_3 (i : Fin 4) : Nat := ccls_3_list.getD i.1 0
def cview_3_list : List Nat := read_joint
def cview_3 (i : Fin 4) : Nat := cview_3_list.getD i.1 0
def en_fns_cm_3 : List (Nat → Bool) := [(fun (_ : Nat) => true)]
def tr_fns_cm_3 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_profiles.getD s (fun (_ : Fin 2) => false)))))]
def mach_cm_3 : Machine (Fin 4) (Fin 1) where
  enabled s a := (en_fns_cm_3.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_3.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_cm_3_list : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_joint [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_profiles (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_profiles.getD s (fun (_ : Fin 2) => false)))))])
def rec_cm_3 (i : Fin 4) : Nat := rec_cm_3_list.getD i.1 0
def lab_cm_3_list : List Nat := [0]
def lab_cm_3 (i : Fin 1) : Nat := lab_cm_3_list.getD i.1 0
theorem j_3_compile_checked : ObeliskDictionary.countDistinctNat ccls_3_list = 3 ∧ ObeliskUnified.Covers ccls_3 cview_3 ∧ Reusable mach_cm_3 rec_cm_3 lab_cm_3 :=
  ⟨by decide, ⟨(fibre_iff ccls_3 cview_3).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

#print axioms modelD_valid
#print axioms alg_empty_verified
#print axioms alg_bothAB_verified
#print axioms alg_compareAtemptyOnempty_verified
#print axioms alg_turnAtemptyOnempty_verified
#print axioms alg_produceAtemptyOnempty_verified
#print axioms alg_compareAtemptyOnA_verified
#print axioms alg_turnAtemptyOnA_verified
#print axioms alg_produceAtemptyOnA_verified
#print axioms alg_compareAtemptyOnB_verified
#print axioms alg_turnAtemptyOnB_verified
#print axioms alg_produceAtemptyOnB_verified
#print axioms alg_compareAtemptyOnbothAB_verified
#print axioms alg_turnAtemptyOnbothAB_verified
#print axioms alg_produceAtemptyOnbothAB_verified
#print axioms alg_compareAtAOnempty_verified
#print axioms alg_turnAtAOnempty_verified
#print axioms alg_produceAtAOnempty_verified
#print axioms alg_compareAtAOnA_verified
#print axioms alg_turnAtAOnA_verified
#print axioms alg_produceAtAOnA_verified
#print axioms alg_compareAtAOnB_verified
#print axioms alg_turnAtAOnB_verified
#print axioms alg_produceAtAOnB_verified
#print axioms alg_compareAtAOnbothAB_verified
#print axioms alg_turnAtAOnbothAB_verified
#print axioms alg_produceAtAOnbothAB_verified
#print axioms alg_compareAtBOnempty_verified
#print axioms alg_turnAtBOnempty_verified
#print axioms alg_produceAtBOnempty_verified
#print axioms alg_compareAtBOnA_verified
#print axioms alg_turnAtBOnA_verified
#print axioms alg_produceAtBOnA_verified
#print axioms alg_compareAtBOnB_verified
#print axioms alg_turnAtBOnB_verified
#print axioms alg_produceAtBOnB_verified
#print axioms alg_compareAtBOnbothAB_verified
#print axioms alg_turnAtBOnbothAB_verified
#print axioms alg_produceAtBOnbothAB_verified
#print axioms alg_compareAtbothABOnempty_verified
#print axioms alg_turnAtbothABOnempty_verified
#print axioms alg_produceAtbothABOnempty_verified
#print axioms alg_compareAtbothABOnA_verified
#print axioms alg_turnAtbothABOnA_verified
#print axioms alg_produceAtbothABOnA_verified
#print axioms alg_compareAtbothABOnB_verified
#print axioms alg_turnAtbothABOnB_verified
#print axioms alg_produceAtbothABOnB_verified
#print axioms alg_compareAtbothABOnbothAB_verified
#print axioms alg_turnAtbothABOnbothAB_verified
#print axioms alg_produceAtbothABOnbothAB_verified
#print axioms j_0_reuse_refuted
#print axioms j_1_reuse_proved
#print axioms j_2_reversible_proved
#print axioms j_3_compile_checked
end Cert_Frame
