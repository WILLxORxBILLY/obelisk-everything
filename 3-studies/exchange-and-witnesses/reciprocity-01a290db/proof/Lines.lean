import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Ordered
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, true, false], [true, false, true, false], [true, true, false, false], [false, false, false, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def case_boundary : List ObeliskDictionary.LineVal := [⟨3, 1, by decide⟩, ⟨1, 3, by decide⟩, ⟨3, 2, by decide⟩]

def case_sourceEnds : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))]

def read_atZ : List Nat := (ObeliskDictionary.compareLinePortCases 3 case_boundary)

def read_atM : List Nat := (ObeliskDictionary.compareLinePortCases 1 case_boundary)

def read_atF : List Nat := (ObeliskDictionary.compareLinePortCases 2 case_boundary)

def read_unordered : List Nat := (ObeliskDictionary.packJointReadings [read_atZ, read_atM, read_atF] 3)

def read_direction : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_sourceEnds)

def read_ordered : List Nat := (ObeliskDictionary.packJointReadings [read_atZ, read_atM, read_atF, read_direction] 3)

def cp_0 : Obelisk.ExteriorField.Port Int := ⟨1, -1⟩
def cq_0 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cr_0 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
theorem j_0_compose_checked : (ObeliskDictionary.mkLine 3 1).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_0 cr_0 * (Obelisk.ExteriorField.form ⟨cp_0, cq_0⟩ w * Obelisk.ExteriorField.form ⟨cq_0, cr_0⟩ w) = Obelisk.SharedPorts.cross ⟨cp_0, cq_0⟩ ⟨cq_0, cr_0⟩ w * Obelisk.ExteriorField.form ⟨cp_0, cr_0⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_0 cq_0 cr_0⟩

def cp_1 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
def cq_1 : Obelisk.ExteriorField.Port Int := ⟨1, 0⟩
def cr_1 : Obelisk.ExteriorField.Port Int := ⟨1, -1⟩
theorem j_1_compose_checked : (ObeliskDictionary.mkLine 1 3).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_1 cr_1 * (Obelisk.ExteriorField.form ⟨cp_1, cq_1⟩ w * Obelisk.ExteriorField.form ⟨cq_1, cr_1⟩ w) = Obelisk.SharedPorts.cross ⟨cp_1, cq_1⟩ ⟨cq_1, cr_1⟩ w * Obelisk.ExteriorField.form ⟨cp_1, cr_1⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_1 cq_1 cr_1⟩

theorem j_2_compose_checked : (0 : Nat) ≠ 1 := by decide

theorem j_3_compose_checked : (ObeliskDictionary.mkLine 3 3).isSome = false := by decide

def excC_4 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (0 : Int)⟩, ⟨(1 : Int), (1 : Int)⟩⟩
def excA_4 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (-1 : Int)⟩, ⟨(1 : Int), (0 : Int)⟩⟩
def excB_4 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (0 : Int)⟩, ⟨(0 : Int), (1 : Int)⟩⟩
theorem j_4_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_4) (Obelisk.Games.comm (Obelisk.Games.el excA_4) (Obelisk.Games.el excB_4))) = 0 := by decide

def excC_5 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (0 : Int)⟩, ⟨(1 : Int), (1 : Int)⟩⟩
def excA_5 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(0 : Int), (1 : Int)⟩, ⟨(1 : Int), (0 : Int)⟩⟩
def excB_5 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (0 : Int)⟩, ⟨(1 : Int), (-1 : Int)⟩⟩
theorem j_5_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_5) (Obelisk.Games.comm (Obelisk.Games.el excA_5) (Obelisk.Games.el excB_5))) = 0 := by decide

def excC_6 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (-1 : Int)⟩, ⟨(0 : Int), (1 : Int)⟩⟩
def excA_6 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (-1 : Int)⟩, ⟨(1 : Int), (0 : Int)⟩⟩
def excB_6 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (0 : Int)⟩, ⟨(0 : Int), (1 : Int)⟩⟩
theorem j_6_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_6) (Obelisk.Games.comm (Obelisk.Games.el excA_6) (Obelisk.Games.el excB_6))) = (64 : Int) ∧ (0 : Int) < (64 : Int) := by decide

def excC_7 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(0 : Int), (1 : Int)⟩, ⟨(1 : Int), (-1 : Int)⟩⟩
def excA_7 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(0 : Int), (1 : Int)⟩, ⟨(1 : Int), (0 : Int)⟩⟩
def excB_7 : Obelisk.ExteriorField.Excitation Int := ⟨⟨(1 : Int), (0 : Int)⟩, ⟨(1 : Int), (-1 : Int)⟩⟩
theorem j_7_witness_checked : ObeliskUnified.tlSq (Obelisk.Games.comm (Obelisk.Games.el excC_7) (Obelisk.Games.comm (Obelisk.Games.el excA_7) (Obelisk.Games.el excB_7))) = (64 : Int) ∧ (0 : Int) < (64 : Int) := by decide

def cp_8 : Obelisk.ExteriorField.Port Int := ⟨1, -1⟩
def cq_8 : Obelisk.ExteriorField.Port Int := ⟨0, 1⟩
def cr_8 : Obelisk.ExteriorField.Port Int := ⟨1, 1⟩
theorem j_8_compose_checked : (ObeliskDictionary.mkLine 3 2).isSome = true ∧ (∀ w : Obelisk.ExteriorField.Port Int, 2 * Obelisk.ExteriorField.bracket cp_8 cr_8 * (Obelisk.ExteriorField.form ⟨cp_8, cq_8⟩ w * Obelisk.ExteriorField.form ⟨cq_8, cr_8⟩ w) = Obelisk.SharedPorts.cross ⟨cp_8, cq_8⟩ ⟨cq_8, cr_8⟩ w * Obelisk.ExteriorField.form ⟨cp_8, cr_8⟩ w) :=
  ⟨by decide, ObeliskUnified.quadratic_port_compilation cp_8 cq_8 cr_8⟩

theorem j_9_compose_checked : (3 : Nat) ≠ 1 := by decide

def en_fns_10 : List (Nat → Bool) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_boundary s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).2)]
def tr_fns_10 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_boundary s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).1)]
def mach_10 : Machine (Fin 3) (Fin 1) where
  enabled s a := (en_fns_10.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_10.getD a.1 (fun x => x)) s.1) % 3, Nat.mod_lt _ (by decide)⟩
def rec_10_list : List Nat := read_unordered
def rec_10 (i : Fin 3) : Nat := rec_10_list.getD i.1 0
def lab_10_list : List Nat := [0]
def lab_10 (i : Fin 1) : Nat := lab_10_list.getD i.1 0
theorem j_10_reuse_refuted : ¬ Reusable mach_10 rec_10 lab_10 :=
  reusable_not_of_witness ⟨0, by decide⟩ ⟨1, by decide⟩ ⟨0, by decide⟩ ⟨0, by decide⟩ rfl rfl rfl

def en_fns_11 : List (Nat → Bool) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_boundary s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).2)]
def tr_fns_11 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.composeLineIdx case_boundary s (⟨1, 2, by decide⟩ : ObeliskDictionary.LineVal)).1)]
def mach_11 : Machine (Fin 3) (Fin 1) where
  enabled s a := (en_fns_11.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_11.getD a.1 (fun x => x)) s.1) % 3, Nat.mod_lt _ (by decide)⟩
def rec_11_list : List Nat := read_ordered
def rec_11 (i : Fin 3) : Nat := rec_11_list.getD i.1 0
def lab_11_list : List Nat := [0]
def lab_11 (i : Fin 1) : Nat := lab_11_list.getD i.1 0
theorem j_11_reuse_proved : Reusable mach_11 rec_11 lab_11 := checkReusable_sound rfl

def r_12_list : List Nat := read_unordered
def r_12 (i : Fin 3) : Nat := r_12_list.getD i.1 0
def q_12_list : List Nat := read_direction
def q_12 (i : Fin 3) : Nat := q_12_list.getD i.1 0
theorem j_12_covers_refuted : ¬ ObeliskUnified.Covers r_12 q_12 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 3)) (y := (⟨1, by decide⟩ : Fin 3)) rfl (by decide) ((fibre_iff r_12 q_12).mpr h)

def r_13_list : List Nat := read_ordered
def r_13 (i : Fin 3) : Nat := r_13_list.getD i.1 0
def q_13_list : List Nat := read_direction
def q_13 (i : Fin 3) : Nat := q_13_list.getD i.1 0
theorem j_13_covers_proved : ObeliskUnified.Covers r_13 q_13 := (fibre_iff r_13 q_13).mp (checkFibre_sound rfl)

#print axioms modelD_valid
#print axioms j_0_compose_checked
#print axioms j_1_compose_checked
#print axioms j_2_compose_checked
#print axioms j_3_compose_checked
#print axioms j_4_witness_checked
#print axioms j_5_witness_checked
#print axioms j_6_witness_checked
#print axioms j_7_witness_checked
#print axioms j_8_compose_checked
#print axioms j_9_compose_checked
#print axioms j_10_reuse_refuted
#print axioms j_11_reuse_proved
#print axioms j_12_covers_refuted
#print axioms j_13_covers_proved
end Cert_Ordered
