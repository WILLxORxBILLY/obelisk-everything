import ForceDictionary
set_option autoImplicit false
namespace Cert_Arrow
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true], [true, false]]
def modelD (i j : Fin 2) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_o : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)))
theorem alg_o_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_o) = [false, false] := by decide

def alg_ab : Fin 2 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)))
theorem alg_ab_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ab) = [true, true] := by decide

def case_states : List (Fin 2 → Bool) := [alg_o, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)), alg_ab]

def case_after : List (Fin 2 → Bool) := [(ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_o), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2))), (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) alg_ab)]

def read_to_a : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_states)

def read_to_b : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_states)

def read_by_turn : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_to_b [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_states (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_states.getD s (fun (_ : Fin 2) => false)))))])

def read_by_produce : List Nat := (ObeliskDictionary.compileNerodeClasses 4 read_to_b [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_states (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_states.getD s (fun (_ : Fin 2) => false)))))])

def read_left_a : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) case_after)

def read_left_b : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 2)) case_after)

def rw_0_list : List Nat := read_by_turn
def rw_0 (i : Fin 4) : Nat := rw_0_list.getD i.1 0
def rview_0_list : List Nat := read_to_b
def rview_0 (i : Fin 4) : Nat := rview_0_list.getD i.1 0
def rtr_fns_0 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_states (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_states.getD s (fun (_ : Fin 2) => false)))))]
def rstep_0 (s : Fin 4) (a : Fin 1) : Fin 4 := ⟨((rtr_fns_0.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
theorem j_0_reversible_proved : ObeliskUnified.Covers rw_0 (ObeliskUnified.futureView rstep_0 rview_0) ∧ (∀ act x y, ObeliskUnified.Covers rw_0 (fun h => rw_0 (rstep_0 h act)) ∧ (rw_0 (rstep_0 x act) = rw_0 (rstep_0 y act) → rw_0 x = rw_0 y)) :=
  (ObeliskUnified.zero_record_reversible_iff rstep_0 rview_0 rw_0).mpr (by unfold ObeliskUnified.Covers; decide)

def rw_1_list : List Nat := read_by_produce
def rw_1 (i : Fin 4) : Nat := rw_1_list.getD i.1 0
def rview_1_list : List Nat := read_to_b
def rview_1 (i : Fin 4) : Nat := rview_1_list.getD i.1 0
def rtr_fns_1 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findProfileIdx modelD case_states (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 2)) (case_states.getD s (fun (_ : Fin 2) => false)))))]
def rstep_1 (s : Fin 4) (a : Fin 1) : Fin 4 := ⟨((rtr_fns_1.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
theorem j_1_reversible_refuted : ¬ (ObeliskUnified.Covers rw_1 rview_1 ∧ ∀ act x y, rw_1 x = rw_1 y ↔ rw_1 (rstep_1 x act) = rw_1 (rstep_1 y act)) := by
  unfold ObeliskUnified.Covers; decide

def r_2_list : List Nat := (ObeliskDictionary.packJointReadings [read_left_a, read_left_b] 4)
def r_2 (i : Fin 4) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := read_to_b
def q_2 (i : Fin 4) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_refuted : ¬ ObeliskUnified.Covers r_2 q_2 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨1, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_2 q_2).mpr h)

#print axioms modelD_valid
#print axioms alg_o_verified
#print axioms alg_ab_verified
#print axioms j_0_reversible_proved
#print axioms j_1_reversible_refuted
#print axioms j_2_covers_refuted
end Cert_Arrow
