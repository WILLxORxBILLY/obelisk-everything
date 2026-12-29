import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Fork
open ObeliskFundamental

def case_paths : List ObeliskDictionary.LineVal := [⟨0, 2, by decide⟩, ⟨0, 3, by decide⟩, ⟨0, 4, by decide⟩, ⟨0, 5, by decide⟩, ⟨1, 2, by decide⟩, ⟨1, 3, by decide⟩, ⟨1, 4, by decide⟩, ⟨1, 5, by decide⟩, ⟨1, 0, by decide⟩]

def case_ring : List ObeliskDictionary.LineVal := [⟨0, 2, by decide⟩, ⟨0, 3, by decide⟩, ⟨1, 2, by decide⟩, ⟨1, 3, by decide⟩]

def case_origin : List ObeliskDictionary.LineVal := [⟨0, 2, by decide⟩, ⟨1, 2, by decide⟩]

def case_returned : List ObeliskDictionary.LineVal := [⟨0, 2, by decide⟩, ⟨1, 2, by decide⟩]

def case_exit1 : List ObeliskDictionary.LineVal := [⟨0, 4, by decide⟩, ⟨1, 4, by decide⟩]

def case_exit2 : List ObeliskDictionary.LineVal := [⟨0, 5, by decide⟩, ⟨1, 5, by decide⟩]

def read_atQ : List Nat := (ObeliskDictionary.compareLinePortCases 2 case_paths)

def read_atC : List Nat := (ObeliskDictionary.compareLinePortCases 3 case_paths)

def read_atD : List Nat := (ObeliskDictionary.compareLinePortCases 4 case_paths)

def read_atE : List Nat := (ObeliskDictionary.compareLinePortCases 5 case_paths)

def read_atB : List Nat := (ObeliskDictionary.compareLinePortCases 1 case_paths)

def read_beOnly : List Nat := (ObeliskDictionary.changeNatLists read_atB read_atE)

def read_bdOnly : List Nat := (ObeliskDictionary.changeNatLists read_atB read_atD)

def read_bqOnly : List Nat := (ObeliskDictionary.changeNatLists read_atB read_atQ)

def read_bcOnly : List Nat := (ObeliskDictionary.changeNatLists read_atB read_atC)

def read_target : List Nat := (ObeliskDictionary.compareLinePortCases 1 case_origin)

def en_fns_0 : List (Nat → Bool) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨2, 3, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨2, 4, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨3, 2, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨4, 5, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨5, 0, by decide⟩ : ObeliskDictionary.LineVal)).2)]
def tr_fns_0 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨2, 3, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨2, 4, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨3, 2, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨4, 5, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨5, 0, by decide⟩ : ObeliskDictionary.LineVal)).1)]
def mach_0 : Machine (Fin 9) (Fin 5) where
  enabled s a := (en_fns_0.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_0.getD a.1 (fun x => x)) s.1) % 9, Nat.mod_lt _ (by decide)⟩
def rec_0_list : List Nat := (ObeliskDictionary.packJointReadings [read_atQ, read_atC, read_atD, read_beOnly, read_bdOnly, read_bqOnly, read_bcOnly] 9)
def rec_0 (i : Fin 9) : Nat := rec_0_list.getD i.1 0
def lab_0_list : List Nat := [0, 1, 2, 3, 4]
def lab_0 (i : Fin 5) : Nat := lab_0_list.getD i.1 0
theorem j_0_reuse_proved : Reusable mach_0 rec_0 lab_0 := checkReusable_sound rfl

def en_fns_1 : List (Nat → Bool) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨2, 3, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨2, 4, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨3, 2, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨4, 5, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨5, 0, by decide⟩ : ObeliskDictionary.LineVal)).2)]
def tr_fns_1 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨2, 3, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨2, 4, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨3, 2, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨4, 5, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨5, 0, by decide⟩ : ObeliskDictionary.LineVal)).1)]
def mach_1 : Machine (Fin 9) (Fin 5) where
  enabled s a := (en_fns_1.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_1.getD a.1 (fun x => x)) s.1) % 9, Nat.mod_lt _ (by decide)⟩
def rec_1_list : List Nat := read_atQ
def rec_1 (i : Fin 9) : Nat := rec_1_list.getD i.1 0
def lab_1_list : List Nat := [0, 1, 2, 3, 4]
def lab_1 (i : Fin 5) : Nat := lab_1_list.getD i.1 0
theorem j_1_reuse_refuted : ¬ Reusable mach_1 rec_1 lab_1 :=
  reusable_not_of_witness ⟨1, by decide⟩ ⟨2, by decide⟩ ⟨2, by decide⟩ ⟨2, by decide⟩ rfl rfl rfl

def en_fns_2 : List (Nat → Bool) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨2, 3, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨2, 4, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨3, 2, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨4, 5, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨5, 0, by decide⟩ : ObeliskDictionary.LineVal)).2)]
def tr_fns_2 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨2, 3, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨2, 4, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨3, 2, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨4, 5, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨5, 0, by decide⟩ : ObeliskDictionary.LineVal)).1)]
def mach_2 : Machine (Fin 9) (Fin 5) where
  enabled s a := (en_fns_2.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_2.getD a.1 (fun x => x)) s.1) % 9, Nat.mod_lt _ (by decide)⟩
def rec_2_list : List Nat := (ObeliskDictionary.packJointReadings [read_atQ, read_atC, read_atD, read_beOnly] 9)
def rec_2 (i : Fin 9) : Nat := rec_2_list.getD i.1 0
def lab_2_list : List Nat := [0, 1, 2, 3, 4]
def lab_2 (i : Fin 5) : Nat := lab_2_list.getD i.1 0
theorem j_2_reuse_refuted : ¬ Reusable mach_2 rec_2 lab_2 :=
  reusable_not_of_witness ⟨2, by decide⟩ ⟨6, by decide⟩ ⟨3, by decide⟩ ⟨3, by decide⟩ rfl rfl rfl

def en_fns_3 : List (Nat → Bool) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨2, 3, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨2, 4, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨3, 2, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨4, 5, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨5, 0, by decide⟩ : ObeliskDictionary.LineVal)).2)]
def tr_fns_3 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨2, 3, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨2, 4, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨3, 2, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨4, 5, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨5, 0, by decide⟩ : ObeliskDictionary.LineVal)).1)]
def mach_3 : Machine (Fin 9) (Fin 5) where
  enabled s a := (en_fns_3.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_3.getD a.1 (fun x => x)) s.1) % 9, Nat.mod_lt _ (by decide)⟩
def rec_3_list : List Nat := (ObeliskDictionary.packJointReadings [read_atQ, read_atC, read_atD, read_beOnly, read_bdOnly] 9)
def rec_3 (i : Fin 9) : Nat := rec_3_list.getD i.1 0
def lab_3_list : List Nat := [0, 1, 2, 3, 4]
def lab_3 (i : Fin 5) : Nat := lab_3_list.getD i.1 0
theorem j_3_reuse_refuted : ¬ Reusable mach_3 rec_3 lab_3 :=
  reusable_not_of_witness ⟨0, by decide⟩ ⟨4, by decide⟩ ⟨1, by decide⟩ ⟨1, by decide⟩ rfl rfl rfl

def en_fns_4 : List (Nat → Bool) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨2, 3, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨2, 4, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨3, 2, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨4, 5, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨5, 0, by decide⟩ : ObeliskDictionary.LineVal)).2)]
def tr_fns_4 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨2, 3, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨2, 4, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨3, 2, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨4, 5, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_paths s (⟨5, 0, by decide⟩ : ObeliskDictionary.LineVal)).1)]
def mach_4 : Machine (Fin 9) (Fin 5) where
  enabled s a := (en_fns_4.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_4.getD a.1 (fun x => x)) s.1) % 9, Nat.mod_lt _ (by decide)⟩
def rec_4_list : List Nat := (ObeliskDictionary.packJointReadings [read_atQ, read_atC, read_atD, read_beOnly, read_bdOnly, read_bqOnly] 9)
def rec_4 (i : Fin 9) : Nat := rec_4_list.getD i.1 0
def lab_4_list : List Nat := [0, 1, 2, 3, 4]
def lab_4 (i : Fin 5) : Nat := lab_4_list.getD i.1 0
theorem j_4_reuse_refuted : ¬ Reusable mach_4 rec_4 lab_4 :=
  reusable_not_of_witness ⟨1, by decide⟩ ⟨5, by decide⟩ ⟨2, by decide⟩ ⟨2, by decide⟩ rfl rfl rfl

def en_fns_5 : List (Nat → Bool) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_ring s (⟨2, 3, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_ring s (⟨3, 2, by decide⟩ : ObeliskDictionary.LineVal)).2)]
def tr_fns_5 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_ring s (⟨2, 3, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_ring s (⟨3, 2, by decide⟩ : ObeliskDictionary.LineVal)).1)]
def mach_5 : Machine (Fin 4) (Fin 2) where
  enabled s a := (en_fns_5.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_5.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_5_list : List Nat := (ObeliskDictionary.compareLinePortCases 2 case_ring)
def rec_5 (i : Fin 4) : Nat := rec_5_list.getD i.1 0
def lab_5_list : List Nat := [0, 1]
def lab_5 (i : Fin 2) : Nat := lab_5_list.getD i.1 0
theorem j_5_reuse_proved : Reusable mach_5 rec_5 lab_5 := checkReusable_sound rfl

def r_6_list : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareLinePortCases 2 case_origin), (ObeliskDictionary.compareLinePortCases 2 case_returned), (ObeliskDictionary.compareLinePortCases 2 case_exit1), (ObeliskDictionary.compareLinePortCases 2 case_exit2)] 2)
def r_6 (i : Fin 2) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := read_target
def q_6 (i : Fin 2) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_refuted : ¬ ObeliskUnified.Covers r_6 q_6 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_6 q_6).mpr h)

def r_7_list : List Nat := (ObeliskDictionary.compareLinePortCases 1 case_returned)
def r_7 (i : Fin 2) : Nat := r_7_list.getD i.1 0
def q_7_list : List Nat := read_target
def q_7 (i : Fin 2) : Nat := q_7_list.getD i.1 0
theorem j_7_covers_proved : ObeliskUnified.Covers r_7 q_7 := (fibre_iff r_7 q_7).mp (checkFibre_sound rfl)

theorem j_8_compose_checked : (ObeliskDictionary.mkLine 0 0).isSome = false := by decide

def cp_9 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
def cq_9 : Obelisk.ExteriorField.Port Int := ⟨1, 2⟩
def cr_9 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
theorem j_9_compose_checked : (ObeliskDictionary.mkLine 1 0).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_9 cr_9 * (Obelisk.ExteriorField.form ⟨cp_9, cq_9⟩ w * Obelisk.ExteriorField.form ⟨cq_9, cr_9⟩ w) = Obelisk.SharedPorts.cross ⟨cp_9, cq_9⟩ ⟨cq_9, cr_9⟩ w * Obelisk.ExteriorField.form ⟨cp_9, cr_9⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_9 cq_9 cr_9⟩

theorem j_10_compose_checked : (5 : Nat) ≠ 2 := by decide

theorem j_11_compose_checked : (5 : Nat) ≠ 2 := by decide

theorem j_12_compose_checked : (5 : Nat) ≠ 3 := by decide

theorem j_13_compose_checked : (5 : Nat) ≠ 4 := by decide

def cp_14 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_14 : Obelisk.ExteriorField.Port Int := ⟨1, 2⟩
def cr_14 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
theorem j_14_compose_checked : (ObeliskDictionary.mkLine 0 2).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_14 cr_14 * (Obelisk.ExteriorField.form ⟨cp_14, cq_14⟩ w * Obelisk.ExteriorField.form ⟨cq_14, cr_14⟩ w) = Obelisk.SharedPorts.cross ⟨cp_14, cq_14⟩ ⟨cq_14, cr_14⟩ w * Obelisk.ExteriorField.form ⟨cp_14, cr_14⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_14 cq_14 cr_14⟩

#print axioms j_0_reuse_proved
#print axioms j_1_reuse_refuted
#print axioms j_2_reuse_refuted
#print axioms j_3_reuse_refuted
#print axioms j_4_reuse_refuted
#print axioms j_5_reuse_proved
#print axioms j_6_covers_refuted
#print axioms j_7_covers_proved
#print axioms j_8_compose_checked
#print axioms j_9_compose_checked
#print axioms j_10_compose_checked
#print axioms j_11_compose_checked
#print axioms j_12_compose_checked
#print axioms j_13_compose_checked
#print axioms j_14_compose_checked
end Cert_Fork
