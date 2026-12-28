import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Paired
open ObeliskFundamental

def case_start : List ObeliskDictionary.LineVal := [⟨0, 1, by decide⟩, ⟨0, 2, by decide⟩, ⟨0, 3, by decide⟩, ⟨0, 4, by decide⟩]

def case_paired : List ObeliskDictionary.LineVal := [⟨0, 2, by decide⟩, ⟨0, 1, by decide⟩, ⟨0, 4, by decide⟩, ⟨0, 3, by decide⟩]

def case_cycle : List ObeliskDictionary.LineVal := [⟨0, 2, by decide⟩, ⟨0, 3, by decide⟩, ⟨0, 4, by decide⟩, ⟨0, 1, by decide⟩]

def case_twice : List ObeliskDictionary.LineVal := [⟨0, 1, by decide⟩, ⟨0, 2, by decide⟩, ⟨0, 3, by decide⟩, ⟨0, 4, by decide⟩, ⟨0, 1, by decide⟩, ⟨0, 2, by decide⟩, ⟨0, 3, by decide⟩, ⟨0, 4, by decide⟩]

def case_firstPair : List ObeliskDictionary.LineVal := [⟨0, 1, by decide⟩, ⟨0, 2, by decide⟩, ⟨0, 3, by decide⟩, ⟨0, 4, by decide⟩, ⟨0, 2, by decide⟩, ⟨0, 1, by decide⟩, ⟨0, 4, by decide⟩, ⟨0, 3, by decide⟩]

def case_firstCycle : List ObeliskDictionary.LineVal := [⟨0, 1, by decide⟩, ⟨0, 2, by decide⟩, ⟨0, 3, by decide⟩, ⟨0, 4, by decide⟩, ⟨0, 2, by decide⟩, ⟨0, 3, by decide⟩, ⟨0, 4, by decide⟩, ⟨0, 1, by decide⟩]

def read_b : List Nat := (ObeliskDictionary.compareLinePortCases 1 case_start)

def read_c : List Nat := (ObeliskDictionary.compareLinePortCases 2 case_start)

def read_d : List Nat := (ObeliskDictionary.compareLinePortCases 3 case_start)

def read_e : List Nat := (ObeliskDictionary.compareLinePortCases 4 case_start)

def read_full : List Nat := (ObeliskDictionary.packJointReadings [read_b, read_c, read_d, read_e] 4)

def read_q : List Nat := (ObeliskDictionary.otherNatLists read_b read_c)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_q read_q)

def read_sameGroup : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareLinePortCases 1 case_paired) (ObeliskDictionary.compareLinePortCases 2 case_paired))

def read_required : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareLinePortCases 1 case_twice) (ObeliskDictionary.compareLinePortCases 2 case_twice))

def en_fns_0 : List (Nat → Bool) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨1, 3, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨1, 4, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨2, 1, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨2, 3, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨2, 4, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨3, 1, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨3, 2, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨3, 4, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨4, 1, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨4, 2, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨4, 3, by decide⟩ : ObeliskDictionary.LineVal)).2)]
def tr_fns_0 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨1, 3, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨1, 4, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨2, 1, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨2, 3, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨2, 4, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨3, 1, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨3, 2, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨3, 4, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨4, 1, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨4, 2, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨4, 3, by decide⟩ : ObeliskDictionary.LineVal)).1)]
def mach_0 : Machine (Fin 4) (Fin 12) where
  enabled s a := (en_fns_0.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_0.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_0_list : List Nat := read_full
def rec_0 (i : Fin 4) : Nat := rec_0_list.getD i.1 0
def lab_0_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11]
def lab_0 (i : Fin 12) : Nat := lab_0_list.getD i.1 0
theorem j_0_reuse_proved : Reusable mach_0 rec_0 lab_0 := checkReusable_sound rfl

def pr_1_list : List Nat := (ObeliskDictionary.packJointReadings [read_full] 4)
def pr_1 (i : Fin 4) : Nat := pr_1_list.getD i.1 0
def pid_1 (i : Fin 4) : Nat := i.1
theorem j_1_perp_checked : ObeliskUnified.Covers pr_1 pid_1 := (fibre_iff pr_1 pid_1).mp (checkFibre_sound rfl)

def en_fns_2 : List (Nat → Bool) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨1, 3, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨1, 4, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨2, 1, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨2, 3, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨2, 4, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨3, 1, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨3, 2, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨3, 4, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨4, 1, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨4, 2, by decide⟩ : ObeliskDictionary.LineVal)).2), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨4, 3, by decide⟩ : ObeliskDictionary.LineVal)).2)]
def tr_fns_2 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨1, 3, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨1, 4, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨2, 1, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨2, 3, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨2, 4, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨3, 1, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨3, 2, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨3, 4, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨4, 1, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨4, 2, by decide⟩ : ObeliskDictionary.LineVal)).1), (fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_start s (⟨4, 3, by decide⟩ : ObeliskDictionary.LineVal)).1)]
def mach_2 : Machine (Fin 4) (Fin 12) where
  enabled s a := (en_fns_2.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_2.getD a.1 (fun x => x)) s.1) % 4, Nat.mod_lt _ (by decide)⟩
def rec_2_list : List Nat := read_q
def rec_2 (i : Fin 4) : Nat := rec_2_list.getD i.1 0
def lab_2_list : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11]
def lab_2 (i : Fin 12) : Nat := lab_2_list.getD i.1 0
theorem j_2_reuse_refuted : ¬ Reusable mach_2 rec_2 lab_2 :=
  reusable_not_of_witness ⟨0, by decide⟩ ⟨1, by decide⟩ ⟨0, by decide⟩ ⟨0, by decide⟩ rfl rfl rfl

def cp_3 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_3 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
def cr_3 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
theorem j_3_compose_checked : (ObeliskDictionary.mkLine 0 2).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_3 cr_3 * (Obelisk.ExteriorField.form ⟨cp_3, cq_3⟩ w * Obelisk.ExteriorField.form ⟨cq_3, cr_3⟩ w) = Obelisk.SharedPorts.cross ⟨cp_3, cq_3⟩ ⟨cq_3, cr_3⟩ w * Obelisk.ExteriorField.form ⟨cp_3, cr_3⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_3 cq_3 cr_3⟩

def cp_4 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_4 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
def cr_4 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
theorem j_4_compose_checked : (ObeliskDictionary.mkLine 0 1).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_4 cr_4 * (Obelisk.ExteriorField.form ⟨cp_4, cq_4⟩ w * Obelisk.ExteriorField.form ⟨cq_4, cr_4⟩ w) = Obelisk.SharedPorts.cross ⟨cp_4, cq_4⟩ ⟨cq_4, cr_4⟩ w * Obelisk.ExteriorField.form ⟨cp_4, cr_4⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_4 cq_4 cr_4⟩

def cp_5 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_5 : Obelisk.ExteriorField.Port Int := ⟨1, -1⟩
def cr_5 : Obelisk.ExteriorField.Port Int := ⟨1, 2⟩
theorem j_5_compose_checked : (ObeliskDictionary.mkLine 0 4).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_5 cr_5 * (Obelisk.ExteriorField.form ⟨cp_5, cq_5⟩ w * Obelisk.ExteriorField.form ⟨cq_5, cr_5⟩ w) = Obelisk.SharedPorts.cross ⟨cp_5, cq_5⟩ ⟨cq_5, cr_5⟩ w * Obelisk.ExteriorField.form ⟨cp_5, cr_5⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_5 cq_5 cr_5⟩

def cp_6 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cq_6 : Obelisk.ExteriorField.Port Int := ⟨1, 2⟩
def cr_6 : Obelisk.ExteriorField.Port Int := ⟨1, -1⟩
theorem j_6_compose_checked : (ObeliskDictionary.mkLine 0 3).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_6 cr_6 * (Obelisk.ExteriorField.form ⟨cp_6, cq_6⟩ w * Obelisk.ExteriorField.form ⟨cq_6, cr_6⟩ w) = Obelisk.SharedPorts.cross ⟨cp_6, cq_6⟩ ⟨cq_6, cr_6⟩ w * Obelisk.ExteriorField.form ⟨cp_6, cr_6⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_6 cq_6 cr_6⟩

def fw_7_list : List Nat := read_zero
def fw_7 (i : Fin 4) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_q read_sameGroup)
def fq_7 (i : Fin 4) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def pr_8_list : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareLinePortCases 1 case_paired), (ObeliskDictionary.compareLinePortCases 2 case_paired), (ObeliskDictionary.compareLinePortCases 3 case_paired), (ObeliskDictionary.compareLinePortCases 4 case_paired)] 4)
def pr_8 (i : Fin 4) : Nat := pr_8_list.getD i.1 0
def pid_8 (i : Fin 4) : Nat := i.1
theorem j_8_perp_checked : ObeliskUnified.Covers pr_8 pid_8 := (fibre_iff pr_8 pid_8).mp (checkFibre_sound rfl)

def pr_9_list : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareLinePortCases 1 case_cycle), (ObeliskDictionary.compareLinePortCases 2 case_cycle), (ObeliskDictionary.compareLinePortCases 3 case_cycle), (ObeliskDictionary.compareLinePortCases 4 case_cycle)] 4)
def pr_9 (i : Fin 4) : Nat := pr_9_list.getD i.1 0
def pid_9 (i : Fin 4) : Nat := i.1
theorem j_9_perp_checked : ObeliskUnified.Covers pr_9 pid_9 := (fibre_iff pr_9 pid_9).mp (checkFibre_sound rfl)

def r_10_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareLinePortCases 1 case_cycle) (ObeliskDictionary.compareLinePortCases 2 case_cycle))
def r_10 (i : Fin 4) : Nat := r_10_list.getD i.1 0
def q_10_list : List Nat := read_q
def q_10 (i : Fin 4) : Nat := q_10_list.getD i.1 0
theorem j_10_covers_refuted : ¬ ObeliskUnified.Covers r_10 q_10 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 4)) (y := (⟨3, by decide⟩ : Fin 4)) rfl (by decide) ((fibre_iff r_10 q_10).mpr h)

def r_11_list : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.compareLinePortCases 1 case_firstPair) (ObeliskDictionary.compareLinePortCases 2 case_firstPair))
def r_11 (i : Fin 8) : Nat := r_11_list.getD i.1 0
def q_11_list : List Nat := read_required
def q_11 (i : Fin 8) : Nat := q_11_list.getD i.1 0
theorem j_11_covers_proved : ObeliskUnified.Covers r_11 q_11 := (fibre_iff r_11 q_11).mp (checkFibre_sound rfl)

def r_12_list : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareLinePortCases 1 case_firstCycle), (ObeliskDictionary.compareLinePortCases 2 case_firstCycle), (ObeliskDictionary.compareLinePortCases 3 case_firstCycle), (ObeliskDictionary.compareLinePortCases 4 case_firstCycle)] 8)
def r_12 (i : Fin 8) : Nat := r_12_list.getD i.1 0
def q_12_list : List Nat := read_required
def q_12 (i : Fin 8) : Nat := q_12_list.getD i.1 0
theorem j_12_covers_refuted : ¬ ObeliskUnified.Covers r_12 q_12 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 8)) (y := (⟨7, by decide⟩ : Fin 8)) rfl (by decide) ((fibre_iff r_12 q_12).mpr h)

#print axioms j_0_reuse_proved
#print axioms j_1_perp_checked
#print axioms j_2_reuse_refuted
#print axioms j_3_compose_checked
#print axioms j_4_compose_checked
#print axioms j_5_compose_checked
#print axioms j_6_compose_checked
#print axioms j_7_force_checked
#print axioms j_8_perp_checked
#print axioms j_9_perp_checked
#print axioms j_10_covers_refuted
#print axioms j_11_covers_proved
#print axioms j_12_covers_refuted
end Cert_Paired
