import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_BoundaryEnds
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false], [true, false, false], [false, false, false]]
def modelD (i j : Fin 3) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def case_lines : List ObeliskDictionary.LineVal := [⟨0, 1, by decide⟩, ⟨1, 2, by decide⟩, ⟨2, 0, by decide⟩, ⟨0, 2, by decide⟩, ⟨2, 1, by decide⟩, ⟨1, 0, by decide⟩]

def read_at_b : List Nat := (ObeliskDictionary.compareLinePortCases 1 case_lines)

def read_blank : List Nat := (ObeliskDictionary.otherNatLists read_at_b read_at_b)

def cp_0 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_0 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
def cr_0 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
theorem j_0_compose_checked : (ObeliskDictionary.mkLine 0 2).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_0 cr_0 * (Obelisk.ExteriorField.form ⟨cp_0, cq_0⟩ w * Obelisk.ExteriorField.form ⟨cq_0, cr_0⟩ w) = Obelisk.SharedPorts.cross ⟨cp_0, cq_0⟩ ⟨cq_0, cr_0⟩ w * Obelisk.ExteriorField.form ⟨cp_0, cr_0⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_0 cq_0 cr_0⟩

theorem j_1_compose_checked : (2 : Nat) ≠ 0 := by decide

theorem j_2_compose_checked : (ObeliskDictionary.mkLine 0 0).isSome = false := by decide

theorem j_3_compose_checked : (ObeliskDictionary.mkLine 1 1).isSome = false := by decide

def en_fns_4 : List (Nat → Bool) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).2)]
def tr_fns_4 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).1)]
def mach_4 : Machine (Fin 6) (Fin 1) where
  enabled s a := (en_fns_4.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_4.getD a.1 (fun x => x)) s.1) % 6, Nat.mod_lt _ (by decide)⟩
def rec_4_list : List Nat := read_at_b
def rec_4 (i : Fin 6) : Nat := rec_4_list.getD i.1 0
def lab_4_list : List Nat := [0]
def lab_4 (i : Fin 1) : Nat := lab_4_list.getD i.1 0
theorem j_4_reuse_refuted : ¬ Reusable mach_4 rec_4 lab_4 :=
  reusable_not_of_witness ⟨0, by decide⟩ ⟨1, by decide⟩ ⟨0, by decide⟩ ⟨0, by decide⟩ rfl rfl rfl

def en_fns_5 : List (Nat → Bool) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).2)]
def tr_fns_5 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).1)]
def mach_5 : Machine (Fin 6) (Fin 1) where
  enabled s a := (en_fns_5.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_5.getD a.1 (fun x => x)) s.1) % 6, Nat.mod_lt _ (by decide)⟩
def rec_5_list : List Nat := read_blank
def rec_5 (i : Fin 6) : Nat := rec_5_list.getD i.1 0
def lab_5_list : List Nat := [0]
def lab_5 (i : Fin 1) : Nat := lab_5_list.getD i.1 0
theorem j_5_reuse_refuted : ¬ Reusable mach_5 rec_5 lab_5 :=
  reusable_not_of_witness ⟨0, by decide⟩ ⟨1, by decide⟩ ⟨0, by decide⟩ ⟨0, by decide⟩ rfl rfl rfl

def en_fns_6 : List (Nat → Bool) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).2)]
def tr_fns_6 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).1)]
def mach_6 : Machine (Fin 6) (Fin 1) where
  enabled s a := (en_fns_6.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_6.getD a.1 (fun x => x)) s.1) % 6, Nat.mod_lt _ (by decide)⟩
def rec_6_list : List Nat := [1, 0, 0, 0, 0, 0]
def rec_6 (i : Fin 6) : Nat := rec_6_list.getD i.1 0
def lab_6_list : List Nat := [0]
def lab_6 (i : Fin 1) : Nat := lab_6_list.getD i.1 0
theorem j_6_reuse_proved : Reusable mach_6 rec_6 lab_6 := checkReusable_sound rfl

#print axioms modelD_valid
#print axioms j_0_compose_checked
#print axioms j_1_compose_checked
#print axioms j_2_compose_checked
#print axioms j_3_compose_checked
#print axioms j_4_reuse_refuted
#print axioms j_5_reuse_refuted
#print axioms j_6_reuse_proved
end Cert_BoundaryEnds
