import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Passage
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false], [true, false, false, false], [false, false, false, true], [false, false, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_zero : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_zero_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_zero) = [false, false, false, false] := by decide

def alg_linked : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_linked_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_linked) = [true, false, false, true] := by decide

def alg_h : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_h_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_h) = [true, true, false, false] := by decide

def alg_fastIn : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_zero]
theorem alg_fastIn_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_fastIn)) = [false, true, false, false] := by decide

def alg_fastPre : List (Fin 4 → Bool) := (ObeliskDictionary.braidWord modelD alg_fastIn [0, 1, 0])
theorem alg_fastPre_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_fastPre)) = [false, false, false, false] := by decide

def alg_fastMid : List (Fin 4 → Bool) := [alg_zero, alg_h, (ObeliskDictionary.turnProfile modelD alg_h (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))]
theorem alg_fastMid_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_fastMid)) = [false, false, false, false] := by decide

def alg_fastOut : List (Fin 4 → Bool) := (ObeliskDictionary.braidWord modelD alg_fastMid [0, 1])
theorem alg_fastOut_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_fastOut)) = [true, true, false, false] := by decide

def alg_want0 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_zero]
theorem alg_want0_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_want0)) = [true, true, false, false] := by decide

def alg_flatPre : List (Fin 4 → Bool) := (ObeliskDictionary.braidWord modelD [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))] [0, 1, 0])
theorem alg_flatPre_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_flatPre)) = [false, false, false, true] := by decide

def alg_flatOut : List (Fin 4 → Bool) := (ObeliskDictionary.braidWord modelD [(ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), alg_h, (ObeliskDictionary.turnProfile modelD alg_h (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))] [0, 1])
theorem alg_flatOut_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_flatOut)) = [true, true, false, false] := by decide

def alg_want1 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))]
theorem alg_want1_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_want1)) = [true, true, false, false] := by decide

def alg_coupled : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_linked]
theorem alg_coupled_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_coupled)) = [false, true, false, false] := by decide

def alg_badPre : List (Fin 4 → Bool) := (ObeliskDictionary.braidWord modelD alg_coupled [0, 1, 0])
theorem alg_badPre_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_badPre)) = [true, true, false, true] := by decide

def alg_badMid : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) alg_linked), alg_h, (ObeliskDictionary.turnProfile modelD alg_h (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))]
theorem alg_badMid_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_badMid)) = [true, true, false, true] := by decide

def alg_badOut : List (Fin 4 → Bool) := (ObeliskDictionary.braidWord modelD alg_badMid [0, 1])
theorem alg_badOut_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_badOut)) = [true, true, false, false] := by decide

def alg_want2 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_linked]
theorem alg_want2_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_want2)) = [true, true, false, false] := by decide

def alg_pre0 : List (Fin 4 → Bool) := (ObeliskDictionary.braidWord modelD alg_fastIn [0, 0, 1, 1, 1, 1, 1, 0])
theorem alg_pre0_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_pre0)) = [false, false, false, false] := by decide

def alg_pre1 : List (Fin 4 → Bool) := (ObeliskDictionary.braidWord modelD [(ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))] [0, 0, 1, 1, 1, 1, 1, 0])
theorem alg_pre1_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_pre1)) = [false, false, false, true] := by decide

def alg_pre2 : List (Fin 4 → Bool) := (ObeliskDictionary.braidWord modelD alg_coupled [0, 0, 1, 1, 1, 1, 1, 0])
theorem alg_pre2_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_pre2)) = [true, false, false, true] := by decide

def alg_r0 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_zero alg_h)
theorem alg_r0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r0) = [true, true, false, false] := by decide

def alg_r1 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_h)
theorem alg_r1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r1) = [true, true, false, false] := by decide

def alg_r2 : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD alg_linked alg_h)
theorem alg_r2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_r2) = [false, true, false, true] := by decide

def alg_a0 : Bool := (ObeliskDictionary.pairD modelD alg_zero (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_a0_verified : alg_a0 = false := by decide

def alg_a1 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_a1_verified : alg_a1 = false := by decide

def alg_a2 : Bool := (ObeliskDictionary.pairD modelD alg_linked (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_a2_verified : alg_a2 = false := by decide

def alg_b0 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_r0)
theorem alg_b0_verified : alg_b0 = true := by decide

def alg_b1 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_r1)
theorem alg_b1_verified : alg_b1 = true := by decide

def alg_b2 : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_r2)
theorem alg_b2_verified : alg_b2 = true := by decide

def alg_mid0 : List (Fin 4 → Bool) := [alg_zero, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_r0)]
theorem alg_mid0_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_mid0)) = [false, false, false, false] := by decide

def alg_mid1 : List (Fin 4 → Bool) := [(ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_r1)]
theorem alg_mid1_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_mid1)) = [false, false, false, true] := by decide

def alg_mid2 : List (Fin 4 → Bool) := [alg_linked, (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_r2)]
theorem alg_mid2_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_mid2)) = [true, false, false, true] := by decide

def alg_out0 : List (Fin 4 → Bool) := (ObeliskDictionary.braidWord modelD alg_mid0 [0, 1, 0])
theorem alg_out0_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_out0)) = [true, true, false, false] := by decide

def alg_out1 : List (Fin 4 → Bool) := (ObeliskDictionary.braidWord modelD alg_mid1 [0, 1, 0])
theorem alg_out1_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_out1)) = [true, true, false, false] := by decide

def alg_out2 : List (Fin 4 → Bool) := (ObeliskDictionary.braidWord modelD alg_mid2 [0, 1, 0])
theorem alg_out2_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_out2)) = [true, true, false, false] := by decide

def alg_xy : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))))
theorem alg_xy_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xy) = [true, false, false, false] := by decide

def alg_yx : Fin 4 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))))
theorem alg_yx_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yx) = [true, true, false, false] := by decide

def alg_before : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_xy)
theorem alg_before_verified : alg_before = false := by decide

def alg_after : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_yx)
theorem alg_after_verified : alg_after = true := by decide

def read_fastIn : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))), (ObeliskDictionary.profileToNatList modelD alg_zero)] 4)

def read_coupled : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))), (ObeliskDictionary.profileToNatList modelD alg_linked)] 4)

def fw_0_list : List Nat := [(if alg_a0 then 1 else 0), (if alg_a1 then 1 else 0), (if alg_a2 then 1 else 0)]
def fw_0 (i : Fin 3) : Nat := fw_0_list.getD i.1 0
def fq_0_nat_list : List Nat := [(if alg_b0 then 1 else 0), (if alg_b1 then 1 else 0), (if alg_b2 then 1 else 0)]
def fq_0 (i : Fin 3) : Bool := (fq_0_nat_list.getD i.1 0) != 0
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := [(if alg_b0 then 1 else 0), (if alg_b1 then 1 else 0), (if alg_b2 then 1 else 0)]
def fw_1 (i : Fin 3) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := [(if alg_a0 then 1 else 0), (if alg_a1 then 1 else 0), (if alg_a2 then 1 else 0)]
def fq_1 (i : Fin 3) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 1 fq_1 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

#print axioms modelD_valid
#print axioms alg_zero_verified
#print axioms alg_linked_verified
#print axioms alg_h_verified
#print axioms alg_fastIn_verified
#print axioms alg_fastPre_verified
#print axioms alg_fastMid_verified
#print axioms alg_fastOut_verified
#print axioms alg_want0_verified
#print axioms alg_flatPre_verified
#print axioms alg_flatOut_verified
#print axioms alg_want1_verified
#print axioms alg_coupled_verified
#print axioms alg_badPre_verified
#print axioms alg_badMid_verified
#print axioms alg_badOut_verified
#print axioms alg_want2_verified
#print axioms alg_pre0_verified
#print axioms alg_pre1_verified
#print axioms alg_pre2_verified
#print axioms alg_r0_verified
#print axioms alg_r1_verified
#print axioms alg_r2_verified
#print axioms alg_a0_verified
#print axioms alg_a1_verified
#print axioms alg_a2_verified
#print axioms alg_b0_verified
#print axioms alg_b1_verified
#print axioms alg_b2_verified
#print axioms alg_mid0_verified
#print axioms alg_mid1_verified
#print axioms alg_mid2_verified
#print axioms alg_out0_verified
#print axioms alg_out1_verified
#print axioms alg_out2_verified
#print axioms alg_xy_verified
#print axioms alg_yx_verified
#print axioms alg_before_verified
#print axioms alg_after_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
end Cert_Passage
