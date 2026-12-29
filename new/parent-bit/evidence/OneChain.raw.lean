import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_OneChain
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_base : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_base_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_base) = [true, true, false, false] := by decide

def alg_p : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_p_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_p) = [true, false, false, true] := by decide

def alg_r : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_r_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r) = [false, true, true, true] := by decide

def alg_t : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_t_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_t) = [false, true, true, false] := by decide

def alg_x : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_p alg_base)
theorem alg_x_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_x) = [false, true, false, true] := by decide

def alg_k : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_p alg_x)
theorem alg_k_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_k) = [true, true, false, false] := by decide

def alg_q : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_k)
theorem alg_q_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_q) = [false, true, false, false] := by decide

def alg_l : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_q)
theorem alg_l_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_l) = [true, true, false, false] := by decide

def alg_u : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_r alg_l)
theorem alg_u_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_u) = [true, false, true, true] := by decide

def alg_m : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_r alg_u)
theorem alg_m_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_m) = [true, true, false, false] := by decide

def alg_v : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_t alg_m)
theorem alg_v_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_v) = [true, false, true, false] := by decide

def alg_n : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_t alg_v)
theorem alg_n_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_n) = [true, true, false, false] := by decide

def alg_z : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_x alg_q)
theorem alg_z_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_z) = [false, false, false, true] := by decide

def alg_zz : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_u alg_v)
theorem alg_zz_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_zz) = [false, false, false, true] := by decide

def alg_s : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_x)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_q)))
theorem alg_s_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_s) = [false, true, false, true] := by decide

def alg_ss : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_u)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_v)))
theorem alg_ss_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ss) = [true, false, true, true] := by decide

def alg_gate : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_x alg_q)
theorem alg_gate_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_gate) = [false, false, false, false] := by decide

def alg_gateTwo : Fin 4 → Bool := (ObeliskDictionary.produceProfile modelD alg_u alg_v)
theorem alg_gateTwo_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_gateTwo) = [false, false, false, true] := by decide

def alg_h : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_s (ObeliskDictionary.produceProfile modelD alg_gate (ObeliskDictionary.produceProfile modelD alg_gate (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))))
theorem alg_h_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_h) = [false, true, false, true] := by decide

def alg_j : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_ss (ObeliskDictionary.produceProfile modelD alg_gateTwo (ObeliskDictionary.produceProfile modelD alg_gateTwo (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))))
theorem alg_j_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_j) = [true, false, false, true] := by decide

def alg_sx : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_h (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_sx_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sx) = [false, true, true, true] := by decide

def alg_sy : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_z alg_sx)
theorem alg_sy_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sy) = [false, true, true, false] := by decide

def alg_sz : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_h alg_sy)
theorem alg_sz_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sz) = [false, false, true, true] := by decide

def alg_px : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_j (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_px_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_px) = [true, false, true, true] := by decide

def alg_py : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_zz alg_px)
theorem alg_py_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_py) = [true, false, true, false] := by decide

def alg_pz : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_j alg_py)
theorem alg_pz_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_pz) = [false, false, true, true] := by decide

def case_parents : List (Fin 4 → Bool) := [alg_x, alg_u]

def case_partners : List (Fin 4 → Bool) := [alg_q, alg_v]

def case_sums : List (Fin 4 → Bool) := [alg_z, alg_zz]

def case_chosen : List (Fin 4 → Bool) := [alg_s, alg_ss]

def case_first : List (Fin 4 → Bool) := [alg_sx, alg_px]

def case_second : List (Fin 4 → Bool) := [alg_sy, alg_py]

def case_final : List (Fin 4 → Bool) := [alg_sz, alg_pz]

def case_held : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_z alg_base), (ObeliskDictionary.turnProfile modelD alg_zz alg_base)]

def case_later : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_base (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_sz)), (ObeliskDictionary.turnProfile modelD alg_base (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_pz))]

def read_left : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_parents)

def read_right : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_partners)

def read_parentBit : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_parents) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_partners)) (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_parents) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_partners))) (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_parents) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_partners)) (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_parents) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_partners))))

def read_nilBit : List Nat := (ObeliskDictionary.otherNatLists read_left read_left)

def read_same : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_sums), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_sums), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_sums), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_sums)] 2)

def read_checkpoint : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_first)

def read_endpoint : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_final), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_final), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_final), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_final)] 2)

def read_fixedProbe : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_held), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_held), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_held), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_held)] 2)

def read_stepA : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_first)

def read_stepB : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_first) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_second)) (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_first) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_second))) (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_first) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_second)) (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_first) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_second))))

def read_stepC : List Nat := (ObeliskDictionary.otherNatLists (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_second) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_final)) (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_second) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_final))) (ObeliskDictionary.otherNatLists (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_second) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_final)) (ObeliskDictionary.changeNatLists (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_second) (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_final))))

def read_future : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_later), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_later), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) case_later), (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_later)] 2)

def fw_0_list : List Nat := read_nilBit
def fw_0 (i : Fin 2) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := read_parentBit
def fq_0 (i : Fin 2) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_1_list : List Nat := read_nilBit
def fw_1 (i : Fin 2) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_parentBit read_left)
def fq_1 (i : Fin 2) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_2_list : List Nat := read_nilBit
def fw_2 (i : Fin 2) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := (ObeliskDictionary.otherNatLists read_parentBit read_right)
def fq_2 (i : Fin 2) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_3_list : List Nat := read_same
def r_3 (i : Fin 2) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := read_parentBit
def q_3 (i : Fin 2) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_refuted : ¬ ObeliskUnified.Covers r_3 q_3 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_3 q_3).mpr h)

def r_4_list : List Nat := (ObeliskDictionary.packJointReadings [read_same, read_endpoint, read_fixedProbe] 2)
def r_4 (i : Fin 2) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := read_parentBit
def q_4 (i : Fin 2) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_refuted : ¬ ObeliskUnified.Covers r_4 q_4 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_4 q_4).mpr h)

def dreads_cols_5 : List (List Nat) := [read_same, read_endpoint, read_fixedProbe]
def dreads_5 (x : Fin 2) (r : Fin 3) : Bool := ((dreads_cols_5.getD r.1 []).getD x.1 0) != 0
def dtgt_5_nat_list : List Nat := read_parentBit
def dtgt_5 (i : Fin 2) : Bool := (dtgt_5_nat_list.getD i.1 0) != 0
theorem j_5_derive_refuted : (∀ r : Fin 3, dreads_5 ⟨0, by decide⟩ r = dreads_5 ⟨1, by decide⟩ r) ∧ dtgt_5 ⟨0, by decide⟩ ≠ dtgt_5 ⟨1, by decide⟩ := by decide

def fw_6_list : List Nat := read_parentBit
def fw_6 (i : Fin 2) : Nat := fw_6_list.getD i.1 0
def fq_6_nat_list : List Nat := read_checkpoint
def fq_6 (i : Fin 2) : Bool := (fq_6_nat_list.getD i.1 0) != 0
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_7_list : List Nat := read_parentBit
def fw_7 (i : Fin 2) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := read_checkpoint
def fq_7 (i : Fin 2) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 1 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def r_8_list : List Nat := read_checkpoint
def r_8 (i : Fin 2) : Nat := r_8_list.getD i.1 0
def q_8_list : List Nat := read_parentBit
def q_8 (i : Fin 2) : Nat := q_8_list.getD i.1 0
theorem j_8_covers_proved : ObeliskUnified.Covers r_8 q_8 := (fibre_iff r_8 q_8).mp (checkFibre_sound rfl)

def dreads_cols_9 : List (List Nat) := [read_checkpoint, (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_sums)]
def dreads_9 (x : Fin 2) (r : Fin 2) : Bool := ((dreads_cols_9.getD r.1 []).getD x.1 0) != 0
def dtgt_9_nat_list : List Nat := read_parentBit
def dtgt_9 (i : Fin 2) : Bool := (dtgt_9_nat_list.getD i.1 0) != 0
def dform_9 : ObeliskDictionary.Formula 2 := (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.change (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 2)) (ObeliskDictionary.Formula.other (ObeliskDictionary.Formula.bit false) (ObeliskDictionary.Formula.read (⟨1, by decide⟩ : Fin 2)))))
theorem j_9_derive_proved : ∀ x : Fin 2, dform_9.eval (dreads_9 x) = dtgt_9 x := by decide

def fw_10_list : List Nat := read_nilBit
def fw_10 (i : Fin 2) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_final)
def fq_10 (i : Fin 2) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_11_list : List Nat := read_nilBit
def fw_11 (i : Fin 2) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) case_final)
def fq_11 (i : Fin 2) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_12_list : List Nat := read_nilBit
def fw_12 (i : Fin 2) : Nat := fw_12_list.getD i.1 0
def fq_12_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_chosen)
def fq_12 (i : Fin 2) : Bool := (fq_12_nat_list.getD i.1 0) != 0
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_13_list : List Nat := read_nilBit
def fw_13 (i : Fin 2) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) case_partners)
def fq_13 (i : Fin 2) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_14_list : List Nat := read_nilBit
def fw_14 (i : Fin 2) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := read_stepA
def fq_14 (i : Fin 2) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_15_list : List Nat := read_nilBit
def fw_15 (i : Fin 2) : Nat := fw_15_list.getD i.1 0
def fq_15_nat_list : List Nat := read_stepB
def fq_15 (i : Fin 2) : Bool := (fq_15_nat_list.getD i.1 0) != 0
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_16_list : List Nat := read_nilBit
def fw_16 (i : Fin 2) : Nat := fw_16_list.getD i.1 0
def fq_16_nat_list : List Nat := read_stepC
def fq_16 (i : Fin 2) : Bool := (fq_16_nat_list.getD i.1 0) != 0
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def r_17_list : List Nat := read_future
def r_17 (i : Fin 2) : Nat := r_17_list.getD i.1 0
def q_17_list : List Nat := read_parentBit
def q_17 (i : Fin 2) : Nat := q_17_list.getD i.1 0
theorem j_17_covers_refuted : ¬ ObeliskUnified.Covers r_17 q_17 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_17 q_17).mpr h)

def r_18_list : List Nat := read_endpoint
def r_18 (i : Fin 2) : Nat := r_18_list.getD i.1 0
def q_18_list : List Nat := read_future
def q_18 (i : Fin 2) : Nat := q_18_list.getD i.1 0
theorem j_18_covers_proved : ObeliskUnified.Covers r_18 q_18 := (fibre_iff r_18 q_18).mp (checkFibre_sound rfl)

#print axioms modelD_valid
#print axioms alg_base_verified
#print axioms alg_p_verified
#print axioms alg_r_verified
#print axioms alg_t_verified
#print axioms alg_x_verified
#print axioms alg_k_verified
#print axioms alg_q_verified
#print axioms alg_l_verified
#print axioms alg_u_verified
#print axioms alg_m_verified
#print axioms alg_v_verified
#print axioms alg_n_verified
#print axioms alg_z_verified
#print axioms alg_zz_verified
#print axioms alg_s_verified
#print axioms alg_ss_verified
#print axioms alg_gate_verified
#print axioms alg_gateTwo_verified
#print axioms alg_h_verified
#print axioms alg_j_verified
#print axioms alg_sx_verified
#print axioms alg_sy_verified
#print axioms alg_sz_verified
#print axioms alg_px_verified
#print axioms alg_py_verified
#print axioms alg_pz_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_covers_refuted
#print axioms j_4_covers_refuted
#print axioms j_5_derive_refuted
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_covers_proved
#print axioms j_9_derive_proved
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_force_checked
#print axioms j_13_force_checked
#print axioms j_14_force_checked
#print axioms j_15_force_checked
#print axioms j_16_force_checked
#print axioms j_17_covers_refuted
#print axioms j_18_covers_proved
end Cert_OneChain
