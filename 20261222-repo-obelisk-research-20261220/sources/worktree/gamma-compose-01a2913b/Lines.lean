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

def read_whole : List Nat := (ObeliskDictionary.compileNerodeClasses 6 (ObeliskDictionary.packJointReadings [read_blank, ((List.range 6).map (fun s => if (ObeliskDictionary.composeLineIdx case_lines s (⟨0, 1, by decide⟩ : ObeliskDictionary.LineVal)).2 then 1 else 0)), ((List.range 6).map (fun s => if (ObeliskDictionary.composeLineIdx case_lines s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).2 then 1 else 0)), ((List.range 6).map (fun s => if (ObeliskDictionary.composeLineIdx case_lines s (⟨2, 0, by decide⟩ : ObeliskDictionary.LineVal)).2 then 1 else 0)), ((List.range 6).map (fun s => if (ObeliskDictionary.composeLineIdx case_lines s (⟨0, 2, by decide⟩ : ObeliskDictionary.LineVal)).2 then 1 else 0)), ((List.range 6).map (fun s => if (ObeliskDictionary.composeLineIdx case_lines s (⟨2, 1, by decide⟩ : ObeliskDictionary.LineVal)).2 then 1 else 0)), ((List.range 6).map (fun s => if (ObeliskDictionary.composeLineIdx case_lines s (⟨1, 0, by decide⟩ : ObeliskDictionary.LineVal)).2 then 1 else 0))] 6) [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨0, 1, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨2, 0, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨0, 2, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨2, 1, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨1, 0, by decide⟩ : ObeliskDictionary.LineVal)).1)])

def read_one : List Nat := (ObeliskDictionary.compileNerodeClasses 6 (ObeliskDictionary.packJointReadings [read_blank, ((List.range 6).map (fun s => if (ObeliskDictionary.composeLineIdx case_lines s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).2 then 1 else 0))] 6) [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).1)])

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

def ccls_5_list : List Nat := (ObeliskDictionary.compileNerodeClasses 6 (ObeliskDictionary.packJointReadings [read_blank, ((List.range 6).map (fun s => if (ObeliskDictionary.composeLineIdx case_lines s (⟨0, 1, by decide⟩ : ObeliskDictionary.LineVal)).2 then 1 else 0)), ((List.range 6).map (fun s => if (ObeliskDictionary.composeLineIdx case_lines s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).2 then 1 else 0)), ((List.range 6).map (fun s => if (ObeliskDictionary.composeLineIdx case_lines s (⟨2, 0, by decide⟩ : ObeliskDictionary.LineVal)).2 then 1 else 0)), ((List.range 6).map (fun s => if (ObeliskDictionary.composeLineIdx case_lines s (⟨0, 2, by decide⟩ : ObeliskDictionary.LineVal)).2 then 1 else 0)), ((List.range 6).map (fun s => if (ObeliskDictionary.composeLineIdx case_lines s (⟨2, 1, by decide⟩ : ObeliskDictionary.LineVal)).2 then 1 else 0)), ((List.range 6).map (fun s => if (ObeliskDictionary.composeLineIdx case_lines s (⟨1, 0, by decide⟩ : ObeliskDictionary.LineVal)).2 then 1 else 0))] 6) [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨0, 1, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨2, 0, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨0, 2, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨2, 1, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨1, 0, by decide⟩ : ObeliskDictionary.LineVal)).1)])
def ccls_5 (i : Fin 6) : Nat := ccls_5_list.getD i.1 0
def cview_5_list : List Nat := read_blank
def cview_5 (i : Fin 6) : Nat := cview_5_list.getD i.1 0
def en_fns_cm_5 : List (Nat → Bool) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨0, 1, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨2, 0, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨0, 2, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨2, 1, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨1, 0, by decide⟩ : ObeliskDictionary.LineVal)).2)]
def tr_fns_cm_5 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨0, 1, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨2, 0, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨0, 2, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨2, 1, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨1, 0, by decide⟩ : ObeliskDictionary.LineVal)).1)]
def mach_cm_5 : Machine (Fin 6) (Fin 6) where
  enabled s a := (en_fns_cm_5.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_5.getD a.1 (fun x => x)) s.1) % 6, Nat.mod_lt _ (by decide)⟩
def rec_cm_5_list : List Nat := (ObeliskDictionary.compileNerodeClasses 6 (ObeliskDictionary.packJointReadings [read_blank, ((List.range 6).map (fun s => if (ObeliskDictionary.composeLineIdx case_lines s (⟨0, 1, by decide⟩ : ObeliskDictionary.LineVal)).2 then 1 else 0)), ((List.range 6).map (fun s => if (ObeliskDictionary.composeLineIdx case_lines s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).2 then 1 else 0)), ((List.range 6).map (fun s => if (ObeliskDictionary.composeLineIdx case_lines s (⟨2, 0, by decide⟩ : ObeliskDictionary.LineVal)).2 then 1 else 0)), ((List.range 6).map (fun s => if (ObeliskDictionary.composeLineIdx case_lines s (⟨0, 2, by decide⟩ : ObeliskDictionary.LineVal)).2 then 1 else 0)), ((List.range 6).map (fun s => if (ObeliskDictionary.composeLineIdx case_lines s (⟨2, 1, by decide⟩ : ObeliskDictionary.LineVal)).2 then 1 else 0)), ((List.range 6).map (fun s => if (ObeliskDictionary.composeLineIdx case_lines s (⟨1, 0, by decide⟩ : ObeliskDictionary.LineVal)).2 then 1 else 0))] 6) [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨0, 1, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨2, 0, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨0, 2, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨2, 1, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨1, 0, by decide⟩ : ObeliskDictionary.LineVal)).1)])
def rec_cm_5 (i : Fin 6) : Nat := rec_cm_5_list.getD i.1 0
def lab_cm_5_list : List Nat := [0, 1, 2, 3, 4, 5]
def lab_cm_5 (i : Fin 6) : Nat := lab_cm_5_list.getD i.1 0
theorem j_5_compile_checked : ObeliskDictionary.countDistinctNat ccls_5_list = 6 ∧ ObeliskUnified.Covers ccls_5 cview_5 ∧ Reusable mach_cm_5 rec_cm_5 lab_cm_5 :=
  ⟨by decide, ⟨(fibre_iff ccls_5 cview_5).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def ccls_6_list : List Nat := (ObeliskDictionary.compileNerodeClasses 6 (ObeliskDictionary.packJointReadings [read_blank, ((List.range 6).map (fun s => if (ObeliskDictionary.composeLineIdx case_lines s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).2 then 1 else 0))] 6) [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).1)])
def ccls_6 (i : Fin 6) : Nat := ccls_6_list.getD i.1 0
def cview_6_list : List Nat := read_blank
def cview_6 (i : Fin 6) : Nat := cview_6_list.getD i.1 0
def en_fns_cm_6 : List (Nat → Bool) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).2)]
def tr_fns_cm_6 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).1)]
def mach_cm_6 : Machine (Fin 6) (Fin 1) where
  enabled s a := (en_fns_cm_6.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_6.getD a.1 (fun x => x)) s.1) % 6, Nat.mod_lt _ (by decide)⟩
def rec_cm_6_list : List Nat := (ObeliskDictionary.compileNerodeClasses 6 (ObeliskDictionary.packJointReadings [read_blank, ((List.range 6).map (fun s => if (ObeliskDictionary.composeLineIdx case_lines s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).2 then 1 else 0))] 6) [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).1)])
def rec_cm_6 (i : Fin 6) : Nat := rec_cm_6_list.getD i.1 0
def lab_cm_6_list : List Nat := [0]
def lab_cm_6 (i : Fin 1) : Nat := lab_cm_6_list.getD i.1 0
theorem j_6_compile_checked : ObeliskDictionary.countDistinctNat ccls_6_list = 2 ∧ ObeliskUnified.Covers ccls_6 cview_6 ∧ Reusable mach_cm_6 rec_cm_6 lab_cm_6 :=
  ⟨by decide, ⟨(fibre_iff ccls_6 cview_6).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

def en_fns_7 : List (Nat → Bool) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨0, 1, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨2, 0, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨0, 2, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨2, 1, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨1, 0, by decide⟩ : ObeliskDictionary.LineVal)).2)]
def tr_fns_7 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨0, 1, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨2, 0, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨0, 2, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨2, 1, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨1, 0, by decide⟩ : ObeliskDictionary.LineVal)).1)]
def mach_7 : Machine (Fin 6) (Fin 6) where
  enabled s a := (en_fns_7.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_7.getD a.1 (fun x => x)) s.1) % 6, Nat.mod_lt _ (by decide)⟩
def rec_7_list : List Nat := read_whole
def rec_7 (i : Fin 6) : Nat := rec_7_list.getD i.1 0
def lab_7_list : List Nat := [0, 1, 2, 3, 4, 5]
def lab_7 (i : Fin 6) : Nat := lab_7_list.getD i.1 0
theorem j_7_reuse_proved : Reusable mach_7 rec_7 lab_7 := checkReusable_sound rfl

def en_fns_8 : List (Nat → Bool) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).2)]
def tr_fns_8 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_lines s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).1)]
def mach_8 : Machine (Fin 6) (Fin 1) where
  enabled s a := (en_fns_8.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_8.getD a.1 (fun x => x)) s.1) % 6, Nat.mod_lt _ (by decide)⟩
def rec_8_list : List Nat := read_one
def rec_8 (i : Fin 6) : Nat := rec_8_list.getD i.1 0
def lab_8_list : List Nat := [0]
def lab_8 (i : Fin 1) : Nat := lab_8_list.getD i.1 0
theorem j_8_reuse_proved : Reusable mach_8 rec_8 lab_8 := checkReusable_sound rfl

#print axioms modelD_valid
#print axioms j_0_compose_checked
#print axioms j_1_compose_checked
#print axioms j_2_compose_checked
#print axioms j_3_compose_checked
#print axioms j_4_reuse_refuted
#print axioms j_5_compile_checked
#print axioms j_6_compile_checked
#print axioms j_7_reuse_proved
#print axioms j_8_reuse_proved
end Cert_BoundaryEnds
