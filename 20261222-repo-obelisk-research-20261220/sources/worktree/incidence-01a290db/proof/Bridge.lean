import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Incidence
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, true, false, false], [true, false, true, false, true, false], [false, true, false, false, false, true], [true, false, false, false, false, false], [false, true, false, false, false, false], [false, false, true, false, false, false]]
def modelD (i j : Fin 6) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_delta : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))
theorem alg_delta_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_delta) = [false, false, false, true, false, true] := by decide

def alg_eps : Fin 6 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)))
theorem alg_eps_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_eps) = [true, false, true, false, false, false] := by decide

def alg_joint : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_delta alg_eps)
theorem alg_joint_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_joint) = [true, false, true, true, false, true] := by decide

def alg_out0 : Fin 6 → Bool := (ObeliskDictionary.turnProfile modelD alg_joint (ObeliskDictionary.turnProfile modelD alg_eps (ObeliskDictionary.turnProfile modelD alg_delta (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)))))
theorem alg_out0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_out0) = [false, true, false, false, false, true] := by decide

def alg_diff0 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_out0 (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))
theorem alg_diff0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_diff0) = [false, false, false, false, false, false] := by decide

def alg_g0q0 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) alg_diff0)
theorem alg_g0q0_verified : alg_g0q0 = false := by decide

def alg_g0q1 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) alg_diff0)
theorem alg_g0q1_verified : alg_g0q1 = false := by decide

def alg_g0q2 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) alg_diff0)
theorem alg_g0q2_verified : alg_g0q2 = false := by decide

def alg_g0q3 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) alg_diff0)
theorem alg_g0q3_verified : alg_g0q3 = false := by decide

def alg_g0q4 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) alg_diff0)
theorem alg_g0q4_verified : alg_g0q4 = false := by decide

def alg_g0q5 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) alg_diff0)
theorem alg_g0q5_verified : alg_g0q5 = false := by decide

def alg_out1 : Fin 6 → Bool := (ObeliskDictionary.turnProfile modelD alg_joint (ObeliskDictionary.turnProfile modelD alg_eps (ObeliskDictionary.turnProfile modelD alg_delta (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)))))
theorem alg_out1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_out1) = [true, false, true, false, true, false] := by decide

def alg_diff1 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_out1 (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)))
theorem alg_diff1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_diff1) = [false, false, false, false, false, false] := by decide

def alg_g1q0 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) alg_diff1)
theorem alg_g1q0_verified : alg_g1q0 = false := by decide

def alg_g1q1 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) alg_diff1)
theorem alg_g1q1_verified : alg_g1q1 = false := by decide

def alg_g1q2 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) alg_diff1)
theorem alg_g1q2_verified : alg_g1q2 = false := by decide

def alg_g1q3 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) alg_diff1)
theorem alg_g1q3_verified : alg_g1q3 = false := by decide

def alg_g1q4 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) alg_diff1)
theorem alg_g1q4_verified : alg_g1q4 = false := by decide

def alg_g1q5 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) alg_diff1)
theorem alg_g1q5_verified : alg_g1q5 = false := by decide

def alg_out2 : Fin 6 → Bool := (ObeliskDictionary.turnProfile modelD alg_joint (ObeliskDictionary.turnProfile modelD alg_eps (ObeliskDictionary.turnProfile modelD alg_delta (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))))
theorem alg_out2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_out2) = [false, true, false, true, false, false] := by decide

def alg_diff2 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_out2 (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)))
theorem alg_diff2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_diff2) = [false, false, false, false, false, false] := by decide

def alg_g2q0 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) alg_diff2)
theorem alg_g2q0_verified : alg_g2q0 = false := by decide

def alg_g2q1 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) alg_diff2)
theorem alg_g2q1_verified : alg_g2q1 = false := by decide

def alg_g2q2 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) alg_diff2)
theorem alg_g2q2_verified : alg_g2q2 = false := by decide

def alg_g2q3 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) alg_diff2)
theorem alg_g2q3_verified : alg_g2q3 = false := by decide

def alg_g2q4 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) alg_diff2)
theorem alg_g2q4_verified : alg_g2q4 = false := by decide

def alg_g2q5 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) alg_diff2)
theorem alg_g2q5_verified : alg_g2q5 = false := by decide

def alg_out3 : Fin 6 → Bool := (ObeliskDictionary.turnProfile modelD alg_joint (ObeliskDictionary.turnProfile modelD alg_eps (ObeliskDictionary.turnProfile modelD alg_delta (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)))))
theorem alg_out3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_out3) = [false, false, true, false, false, false] := by decide

def alg_diff3 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_out3 (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)))
theorem alg_diff3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_diff3) = [false, false, false, false, false, false] := by decide

def alg_g3q0 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) alg_diff3)
theorem alg_g3q0_verified : alg_g3q0 = false := by decide

def alg_g3q1 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) alg_diff3)
theorem alg_g3q1_verified : alg_g3q1 = false := by decide

def alg_g3q2 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) alg_diff3)
theorem alg_g3q2_verified : alg_g3q2 = false := by decide

def alg_g3q3 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) alg_diff3)
theorem alg_g3q3_verified : alg_g3q3 = false := by decide

def alg_g3q4 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) alg_diff3)
theorem alg_g3q4_verified : alg_g3q4 = false := by decide

def alg_g3q5 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) alg_diff3)
theorem alg_g3q5_verified : alg_g3q5 = false := by decide

def alg_out4 : Fin 6 → Bool := (ObeliskDictionary.turnProfile modelD alg_joint (ObeliskDictionary.turnProfile modelD alg_eps (ObeliskDictionary.turnProfile modelD alg_delta (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)))))
theorem alg_out4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_out4) = [false, true, false, false, false, false] := by decide

def alg_diff4 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_out4 (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)))
theorem alg_diff4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_diff4) = [false, false, false, false, false, false] := by decide

def alg_g4q0 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) alg_diff4)
theorem alg_g4q0_verified : alg_g4q0 = false := by decide

def alg_g4q1 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) alg_diff4)
theorem alg_g4q1_verified : alg_g4q1 = false := by decide

def alg_g4q2 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) alg_diff4)
theorem alg_g4q2_verified : alg_g4q2 = false := by decide

def alg_g4q3 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) alg_diff4)
theorem alg_g4q3_verified : alg_g4q3 = false := by decide

def alg_g4q4 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) alg_diff4)
theorem alg_g4q4_verified : alg_g4q4 = false := by decide

def alg_g4q5 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) alg_diff4)
theorem alg_g4q5_verified : alg_g4q5 = false := by decide

def alg_out5 : Fin 6 → Bool := (ObeliskDictionary.turnProfile modelD alg_joint (ObeliskDictionary.turnProfile modelD alg_eps (ObeliskDictionary.turnProfile modelD alg_delta (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)))))
theorem alg_out5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_out5) = [true, false, false, false, false, false] := by decide

def alg_diff5 : Fin 6 → Bool := (ObeliskDictionary.otherProfile alg_out5 (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)))
theorem alg_diff5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_diff5) = [false, false, false, false, false, false] := by decide

def alg_g5q0 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) alg_diff5)
theorem alg_g5q0_verified : alg_g5q0 = false := by decide

def alg_g5q1 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) alg_diff5)
theorem alg_g5q1_verified : alg_g5q1 = false := by decide

def alg_g5q2 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) alg_diff5)
theorem alg_g5q2_verified : alg_g5q2 = false := by decide

def alg_g5q3 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)) alg_diff5)
theorem alg_g5q3_verified : alg_g5q3 = false := by decide

def alg_g5q4 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6)) alg_diff5)
theorem alg_g5q4_verified : alg_g5q4 = false := by decide

def alg_g5q5 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) alg_diff5)
theorem alg_g5q5_verified : alg_g5q5 = false := by decide

def alg_before : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)))
theorem alg_before_verified : alg_before = false := by decide

def alg_after : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 6)) alg_out0)
theorem alg_after_verified : alg_after = true := by decide

def read_zero0 : List Nat := (ObeliskDictionary.otherNatLists [(if alg_g0q0 then 1 else 0), (if alg_g0q1 then 1 else 0), (if alg_g0q2 then 1 else 0), (if alg_g0q3 then 1 else 0), (if alg_g0q4 then 1 else 0), (if alg_g0q5 then 1 else 0)] [(if alg_g0q0 then 1 else 0), (if alg_g0q1 then 1 else 0), (if alg_g0q2 then 1 else 0), (if alg_g0q3 then 1 else 0), (if alg_g0q4 then 1 else 0), (if alg_g0q5 then 1 else 0)])

def read_zero1 : List Nat := (ObeliskDictionary.otherNatLists [(if alg_g1q0 then 1 else 0), (if alg_g1q1 then 1 else 0), (if alg_g1q2 then 1 else 0), (if alg_g1q3 then 1 else 0), (if alg_g1q4 then 1 else 0), (if alg_g1q5 then 1 else 0)] [(if alg_g1q0 then 1 else 0), (if alg_g1q1 then 1 else 0), (if alg_g1q2 then 1 else 0), (if alg_g1q3 then 1 else 0), (if alg_g1q4 then 1 else 0), (if alg_g1q5 then 1 else 0)])

def read_zero2 : List Nat := (ObeliskDictionary.otherNatLists [(if alg_g2q0 then 1 else 0), (if alg_g2q1 then 1 else 0), (if alg_g2q2 then 1 else 0), (if alg_g2q3 then 1 else 0), (if alg_g2q4 then 1 else 0), (if alg_g2q5 then 1 else 0)] [(if alg_g2q0 then 1 else 0), (if alg_g2q1 then 1 else 0), (if alg_g2q2 then 1 else 0), (if alg_g2q3 then 1 else 0), (if alg_g2q4 then 1 else 0), (if alg_g2q5 then 1 else 0)])

def read_zero3 : List Nat := (ObeliskDictionary.otherNatLists [(if alg_g3q0 then 1 else 0), (if alg_g3q1 then 1 else 0), (if alg_g3q2 then 1 else 0), (if alg_g3q3 then 1 else 0), (if alg_g3q4 then 1 else 0), (if alg_g3q5 then 1 else 0)] [(if alg_g3q0 then 1 else 0), (if alg_g3q1 then 1 else 0), (if alg_g3q2 then 1 else 0), (if alg_g3q3 then 1 else 0), (if alg_g3q4 then 1 else 0), (if alg_g3q5 then 1 else 0)])

def read_zero4 : List Nat := (ObeliskDictionary.otherNatLists [(if alg_g4q0 then 1 else 0), (if alg_g4q1 then 1 else 0), (if alg_g4q2 then 1 else 0), (if alg_g4q3 then 1 else 0), (if alg_g4q4 then 1 else 0), (if alg_g4q5 then 1 else 0)] [(if alg_g4q0 then 1 else 0), (if alg_g4q1 then 1 else 0), (if alg_g4q2 then 1 else 0), (if alg_g4q3 then 1 else 0), (if alg_g4q4 then 1 else 0), (if alg_g4q5 then 1 else 0)])

def read_zero5 : List Nat := (ObeliskDictionary.otherNatLists [(if alg_g5q0 then 1 else 0), (if alg_g5q1 then 1 else 0), (if alg_g5q2 then 1 else 0), (if alg_g5q3 then 1 else 0), (if alg_g5q4 then 1 else 0), (if alg_g5q5 then 1 else 0)] [(if alg_g5q0 then 1 else 0), (if alg_g5q1 then 1 else 0), (if alg_g5q2 then 1 else 0), (if alg_g5q3 then 1 else 0), (if alg_g5q4 then 1 else 0), (if alg_g5q5 then 1 else 0)])

def r_0_list : List Nat := read_zero0
def r_0 (i : Fin 6) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := [(if alg_g0q0 then 1 else 0), (if alg_g0q1 then 1 else 0), (if alg_g0q2 then 1 else 0), (if alg_g0q3 then 1 else 0), (if alg_g0q4 then 1 else 0), (if alg_g0q5 then 1 else 0)]
def q_0 (i : Fin 6) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_proved : ObeliskUnified.Covers r_0 q_0 := (fibre_iff r_0 q_0).mp (checkFibre_sound rfl)

def r_1_list : List Nat := read_zero1
def r_1 (i : Fin 6) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := [(if alg_g1q0 then 1 else 0), (if alg_g1q1 then 1 else 0), (if alg_g1q2 then 1 else 0), (if alg_g1q3 then 1 else 0), (if alg_g1q4 then 1 else 0), (if alg_g1q5 then 1 else 0)]
def q_1 (i : Fin 6) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_proved : ObeliskUnified.Covers r_1 q_1 := (fibre_iff r_1 q_1).mp (checkFibre_sound rfl)

def r_2_list : List Nat := read_zero2
def r_2 (i : Fin 6) : Nat := r_2_list.getD i.1 0
def q_2_list : List Nat := [(if alg_g2q0 then 1 else 0), (if alg_g2q1 then 1 else 0), (if alg_g2q2 then 1 else 0), (if alg_g2q3 then 1 else 0), (if alg_g2q4 then 1 else 0), (if alg_g2q5 then 1 else 0)]
def q_2 (i : Fin 6) : Nat := q_2_list.getD i.1 0
theorem j_2_covers_proved : ObeliskUnified.Covers r_2 q_2 := (fibre_iff r_2 q_2).mp (checkFibre_sound rfl)

def r_3_list : List Nat := read_zero3
def r_3 (i : Fin 6) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := [(if alg_g3q0 then 1 else 0), (if alg_g3q1 then 1 else 0), (if alg_g3q2 then 1 else 0), (if alg_g3q3 then 1 else 0), (if alg_g3q4 then 1 else 0), (if alg_g3q5 then 1 else 0)]
def q_3 (i : Fin 6) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_proved : ObeliskUnified.Covers r_3 q_3 := (fibre_iff r_3 q_3).mp (checkFibre_sound rfl)

def r_4_list : List Nat := read_zero4
def r_4 (i : Fin 6) : Nat := r_4_list.getD i.1 0
def q_4_list : List Nat := [(if alg_g4q0 then 1 else 0), (if alg_g4q1 then 1 else 0), (if alg_g4q2 then 1 else 0), (if alg_g4q3 then 1 else 0), (if alg_g4q4 then 1 else 0), (if alg_g4q5 then 1 else 0)]
def q_4 (i : Fin 6) : Nat := q_4_list.getD i.1 0
theorem j_4_covers_proved : ObeliskUnified.Covers r_4 q_4 := (fibre_iff r_4 q_4).mp (checkFibre_sound rfl)

def r_5_list : List Nat := read_zero5
def r_5 (i : Fin 6) : Nat := r_5_list.getD i.1 0
def q_5_list : List Nat := [(if alg_g5q0 then 1 else 0), (if alg_g5q1 then 1 else 0), (if alg_g5q2 then 1 else 0), (if alg_g5q3 then 1 else 0), (if alg_g5q4 then 1 else 0), (if alg_g5q5 then 1 else 0)]
def q_5 (i : Fin 6) : Nat := q_5_list.getD i.1 0
theorem j_5_covers_proved : ObeliskUnified.Covers r_5 q_5 := (fibre_iff r_5 q_5).mp (checkFibre_sound rfl)

def r_6_list : List Nat := [(if alg_before then 1 else 0), (if alg_before then 1 else 0)]
def r_6 (i : Fin 2) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := [(if alg_before then 1 else 0), (if alg_after then 1 else 0)]
def q_6 (i : Fin 2) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_refuted : ¬ ObeliskUnified.Covers r_6 q_6 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_6 q_6).mpr h)

#print axioms modelD_valid
#print axioms alg_delta_verified
#print axioms alg_eps_verified
#print axioms alg_joint_verified
#print axioms alg_out0_verified
#print axioms alg_diff0_verified
#print axioms alg_g0q0_verified
#print axioms alg_g0q1_verified
#print axioms alg_g0q2_verified
#print axioms alg_g0q3_verified
#print axioms alg_g0q4_verified
#print axioms alg_g0q5_verified
#print axioms alg_out1_verified
#print axioms alg_diff1_verified
#print axioms alg_g1q0_verified
#print axioms alg_g1q1_verified
#print axioms alg_g1q2_verified
#print axioms alg_g1q3_verified
#print axioms alg_g1q4_verified
#print axioms alg_g1q5_verified
#print axioms alg_out2_verified
#print axioms alg_diff2_verified
#print axioms alg_g2q0_verified
#print axioms alg_g2q1_verified
#print axioms alg_g2q2_verified
#print axioms alg_g2q3_verified
#print axioms alg_g2q4_verified
#print axioms alg_g2q5_verified
#print axioms alg_out3_verified
#print axioms alg_diff3_verified
#print axioms alg_g3q0_verified
#print axioms alg_g3q1_verified
#print axioms alg_g3q2_verified
#print axioms alg_g3q3_verified
#print axioms alg_g3q4_verified
#print axioms alg_g3q5_verified
#print axioms alg_out4_verified
#print axioms alg_diff4_verified
#print axioms alg_g4q0_verified
#print axioms alg_g4q1_verified
#print axioms alg_g4q2_verified
#print axioms alg_g4q3_verified
#print axioms alg_g4q4_verified
#print axioms alg_g4q5_verified
#print axioms alg_out5_verified
#print axioms alg_diff5_verified
#print axioms alg_g5q0_verified
#print axioms alg_g5q1_verified
#print axioms alg_g5q2_verified
#print axioms alg_g5q3_verified
#print axioms alg_g5q4_verified
#print axioms alg_g5q5_verified
#print axioms alg_before_verified
#print axioms alg_after_verified
#print axioms j_0_covers_proved
#print axioms j_1_covers_proved
#print axioms j_2_covers_proved
#print axioms j_3_covers_proved
#print axioms j_4_covers_proved
#print axioms j_5_covers_proved
#print axioms j_6_covers_refuted
end Cert_Incidence
