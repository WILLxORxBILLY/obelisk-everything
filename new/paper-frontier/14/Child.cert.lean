import ForceDictionary
set_option autoImplicit false
namespace Cert_Child
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, false, false, false, false], [true, false, false, false, false, false], [false, false, false, true, false, false], [false, false, true, false, false, false], [false, false, false, false, false, true], [false, false, false, false, true, false]]
def modelD (i j : Fin 6) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_firstParent : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_firstParent_verified : ObeliskDictionary.SignedWord.eqWord alg_firstParent (⟨fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_actor0 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_actor0_verified : ObeliskDictionary.SignedWord.eqWord alg_actor0 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_actor1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_actor1_verified : ObeliskDictionary.SignedWord.eqWord alg_actor1 (⟨fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_actor2 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_actor2_verified : ObeliskDictionary.SignedWord.eqWord alg_actor2 (⟨fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_actor3 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_actor3_verified : ObeliskDictionary.SignedWord.eqWord alg_actor3 (⟨fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_actor4 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_actor4_verified : ObeliskDictionary.SignedWord.eqWord alg_actor4 (⟨fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_child : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)))
theorem alg_child_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_child) = [true, true, false, false, false, false] := by decide

def alg_leg0 : Fin 6 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) alg_child)
theorem alg_leg0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_leg0) = [false, true, false, false, false, false] := by decide

def alg_leg1 : Fin 6 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))) alg_leg0)
theorem alg_leg1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_leg1) = [true, true, false, true, false, false] := by decide

def alg_leg2 : Fin 6 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))) alg_leg1)
theorem alg_leg2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_leg2) = [false, true, false, true, false, true] := by decide

def alg_leg3 : Fin 6 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))) alg_leg2)
theorem alg_leg3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_leg3) = [true, true, false, false, false, false] := by decide

def alg_leg4 : Fin 6 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))) alg_leg3)
theorem alg_leg4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_leg4) = [false, true, false, true, false, true] := by decide

def alg_leg5 : Fin 6 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))) alg_leg4)
theorem alg_leg5_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_leg5) = [true, true, false, true, false, false] := by decide

def alg_leg6 : Fin 6 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6))) alg_leg5)
theorem alg_leg6_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_leg6) = [false, true, false, false, false, false] := by decide

def alg_leg7 : Fin 6 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)) alg_leg6)
theorem alg_leg7_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_leg7) = [true, true, false, false, false, false] := by decide

def alg_signedChild : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_firstParent alg_actor0)
theorem alg_signedChild_verified : ObeliskDictionary.SignedWord.eqWord alg_signedChild (⟨fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_reached0 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_signedChild alg_actor0) alg_actor1) alg_actor2) alg_actor3)
theorem alg_reached0_verified : ObeliskDictionary.SignedWord.eqWord alg_reached0 (⟨fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_relative0 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv alg_signedChild) alg_reached0)
theorem alg_relative0_verified : ObeliskDictionary.SignedWord.eqWord alg_relative0 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_undo0 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_reached0 (ObeliskDictionary.SignedWord.inv alg_actor3)) (ObeliskDictionary.SignedWord.inv alg_actor2)) (ObeliskDictionary.SignedWord.inv alg_actor1)) (ObeliskDictionary.SignedWord.inv alg_actor0))
theorem alg_undo0_verified : ObeliskDictionary.SignedWord.eqWord alg_undo0 (⟨fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_reached1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_signedChild alg_actor0) alg_actor1) alg_actor2) alg_actor4)
theorem alg_reached1_verified : ObeliskDictionary.SignedWord.eqWord alg_reached1 (⟨fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_relative1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv alg_signedChild) alg_reached1)
theorem alg_relative1_verified : ObeliskDictionary.SignedWord.eqWord alg_relative1 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_undo1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_reached1 (ObeliskDictionary.SignedWord.inv alg_actor4)) (ObeliskDictionary.SignedWord.inv alg_actor2)) (ObeliskDictionary.SignedWord.inv alg_actor1)) (ObeliskDictionary.SignedWord.inv alg_actor0))
theorem alg_undo1_verified : ObeliskDictionary.SignedWord.eqWord alg_undo1 (⟨fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_held0 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6)))
theorem alg_held0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_held0) = [true, true, false, false, false, false] := by decide

def alg_move0s0 : Fin 6 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6))) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)))
theorem alg_move0s0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_move0s0) = [true, false, false, false, false, false] := by decide

def alg_move0s1 : Fin 6 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))) alg_move0s0)
theorem alg_move0s1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_move0s1) = [false, true, false, false, false, true] := by decide

def alg_move0s2 : Fin 6 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))) alg_move0s1)
theorem alg_move0s2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_move0s2) = [true, false, false, false, false, false] := by decide

def alg_move0s3 : Fin 6 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 6))) alg_move0s2)
theorem alg_move0s3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_move0s3) = [false, true, false, false, false, false] := by decide

def alg_left0 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_left0_verified : ObeliskDictionary.SignedWord.eqWord alg_left0 (⟨fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_right0 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_right0_verified : ObeliskDictionary.SignedWord.eqWord alg_right0 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_axis0 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_axis0_verified : ObeliskDictionary.SignedWord.eqWord alg_axis0 (⟨fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_birth0 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_left0 alg_right0)
theorem alg_birth0_verified : ObeliskDictionary.SignedWord.eqWord alg_birth0 (⟨fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_mate0s0 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_mate0s0_verified : ObeliskDictionary.SignedWord.eqWord alg_mate0s0 (⟨fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([true, false, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_returned0s0 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_left0 alg_axis0) alg_mate0s0)
theorem alg_returned0s0_verified : ObeliskDictionary.SignedWord.eqWord alg_returned0s0 (⟨fun (i : Fin 3) => ([true, false, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_defect0s0 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv alg_birth0) (ObeliskDictionary.SignedWord.mul alg_returned0s0 alg_right0))
theorem alg_defect0s0_verified : ObeliskDictionary.SignedWord.eqWord alg_defect0s0 (⟨fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_held1 : Fin 6 → Bool := (ObeliskDictionary.produceProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6)))
theorem alg_held1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_held1) = [false, false, true, true, false, false] := by decide

def alg_move1s0 : Fin 6 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6))) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)))
theorem alg_move1s0_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_move1s0) = [false, false, true, false, false, false] := by decide

def alg_move1s1 : Fin 6 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))) alg_move1s0)
theorem alg_move1s1_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_move1s1) = [false, false, false, true, false, true] := by decide

def alg_move1s2 : Fin 6 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6))) (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 6))) alg_move1s1)
theorem alg_move1s2_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_move1s2) = [false, false, true, false, false, false] := by decide

def alg_move1s3 : Fin 6 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 6)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 6))) alg_move1s2)
theorem alg_move1s3_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_move1s3) = [false, false, false, true, false, false] := by decide

def alg_left1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.X, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_left1_verified : ObeliskDictionary.SignedWord.eqWord alg_left1 (⟨fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_right1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.Z, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I))
theorem alg_right1_verified : ObeliskDictionary.SignedWord.eqWord alg_right1 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_axis1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.I] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_axis1_verified : ObeliskDictionary.SignedWord.eqWord alg_axis1 (⟨fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_birth1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_left1 alg_right1)
theorem alg_birth1_verified : ObeliskDictionary.SignedWord.eqWord alg_birth1 (⟨fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_mate1s0 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_mate1s0_verified : ObeliskDictionary.SignedWord.eqWord alg_mate1s0 (⟨fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, ⟨1, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_returned1s0 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_left1 alg_axis1) alg_mate1s0)
theorem alg_returned1s0_verified : ObeliskDictionary.SignedWord.eqWord alg_returned1s0 (⟨fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_defect1s0 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv alg_birth1) (ObeliskDictionary.SignedWord.mul alg_returned1s0 alg_right1))
theorem alg_defect1s0_verified : ObeliskDictionary.SignedWord.eqWord alg_defect1s0 (⟨fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_mate1s1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (⟨fun _ => false, fun _ => false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) (ObeliskDictionary.SignedWord.ofTokens (fun (i : Fin 3) => ([ObeliskDictionary.WordToken.I, ObeliskDictionary.WordToken.J, ObeliskDictionary.WordToken.X] : List ObeliskDictionary.WordToken).getD i.1 ObeliskDictionary.WordToken.I)))
theorem alg_mate1s1_verified : ObeliskDictionary.SignedWord.eqWord alg_mate1s1 (⟨fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, true, false] : List Bool).getD i.1 false, ⟨3, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_returned1s1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.mul alg_left1 alg_axis1) alg_mate1s1)
theorem alg_returned1s1_verified : ObeliskDictionary.SignedWord.eqWord alg_returned1s1 (⟨fun (i : Fin 3) => ([false, true, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_defect1s1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul (ObeliskDictionary.SignedWord.inv alg_birth1) (ObeliskDictionary.SignedWord.mul alg_returned1s1 alg_right1))
theorem alg_defect1s1_verified : ObeliskDictionary.SignedWord.eqWord alg_defect1s1 (⟨fun (i : Fin 3) => ([false, false, true] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_joint0 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_defect0s0 alg_defect1s0)
theorem alg_joint0_verified : ObeliskDictionary.SignedWord.eqWord alg_joint0 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨0, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def alg_joint1 : ObeliskDictionary.SignedWord 3 := (ObeliskDictionary.SignedWord.mul alg_defect0s0 alg_defect1s1)
theorem alg_joint1_verified : ObeliskDictionary.SignedWord.eqWord alg_joint1 (⟨fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, fun (i : Fin 3) => ([false, false, false] : List Bool).getD i.1 false, ⟨2, by decide⟩⟩ : ObeliskDictionary.SignedWord 3) = true := by decide

def case_orbit : List (ObeliskDictionary.SignedWord 3) := [alg_signedChild, (ObeliskDictionary.SignedWord.mul alg_signedChild alg_joint1)]

def fw_0_list : List Nat := [0, 0]
def fw_0 (i : Fin 2) : Nat := fw_0_list.getD i.1 0
def fq_0_list : List Bool := [true, true]
def fq_0 (i : Fin 2) : Bool := fq_0_list.getD i.1 false
theorem j_0_force_checked : ObeliskDictionary.evalForce fw_0 0 fq_0 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_1_list : List Nat := [0, 0]
def fw_1 (i : Fin 2) : Nat := fw_1_list.getD i.1 0
def fq_1_list : List Bool := [true, true]
def fq_1 (i : Fin 2) : Bool := fq_1_list.getD i.1 false
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_2_list : List Nat := [0, 0]
def fw_2 (i : Fin 2) : Nat := fw_2_list.getD i.1 0
def fq_2_list : List Bool := [true, true]
def fq_2 (i : Fin 2) : Bool := fq_2_list.getD i.1 false
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 0 fq_2 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_3_list : List Nat := [0, 0]
def fw_3 (i : Fin 2) : Nat := fw_3_list.getD i.1 0
def fq_3_list : List Bool := [true, true]
def fq_3 (i : Fin 2) : Bool := fq_3_list.getD i.1 false
theorem j_3_force_checked : ObeliskDictionary.evalForce fw_3 0 fq_3 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_4_list : List Nat := [0, 0]
def fw_4 (i : Fin 2) : Nat := fw_4_list.getD i.1 0
def fq_4_list : List Bool := [true, true]
def fq_4 (i : Fin 2) : Bool := fq_4_list.getD i.1 false
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_5_list : List Nat := [0, 0]
def fw_5 (i : Fin 2) : Nat := fw_5_list.getD i.1 0
def fq_5_list : List Bool := [false, false]
def fq_5 (i : Fin 2) : Bool := fq_5_list.getD i.1 false
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 0 fq_5 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_6_list : List Nat := [0, 0]
def fw_6 (i : Fin 2) : Nat := fw_6_list.getD i.1 0
def fq_6_list : List Bool := [false, false]
def fq_6 (i : Fin 2) : Bool := fq_6_list.getD i.1 false
theorem j_6_force_checked : ObeliskDictionary.evalForce fw_6 0 fq_6 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_7_list : List Nat := [0, 0]
def fw_7 (i : Fin 2) : Nat := fw_7_list.getD i.1 0
def fq_7_list : List Bool := [false, false]
def fq_7 (i : Fin 2) : Bool := fq_7_list.getD i.1 false
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_8_list : List Nat := [0, 0]
def fw_8 (i : Fin 2) : Nat := fw_8_list.getD i.1 0
def fq_8_list : List Bool := [false, false]
def fq_8 (i : Fin 2) : Bool := fq_8_list.getD i.1 false
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 0 fq_8 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_9_list : List Nat := [0, 0]
def fw_9 (i : Fin 2) : Nat := fw_9_list.getD i.1 0
def fq_9_list : List Bool := [false, false]
def fq_9 (i : Fin 2) : Bool := fq_9_list.getD i.1 false
theorem j_9_force_checked : ObeliskDictionary.evalForce fw_9 0 fq_9 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_10_list : List Nat := [0, 0]
def fw_10 (i : Fin 2) : Nat := fw_10_list.getD i.1 0
def fq_10_list : List Bool := [false, false]
def fq_10 (i : Fin 2) : Bool := fq_10_list.getD i.1 false
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_11_list : List Nat := [0, 0]
def fw_11 (i : Fin 2) : Nat := fw_11_list.getD i.1 0
def fq_11_list : List Bool := [true, true]
def fq_11 (i : Fin 2) : Bool := fq_11_list.getD i.1 false
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 0 fq_11 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_12_list : List Nat := [0, 0]
def fw_12 (i : Fin 2) : Nat := fw_12_list.getD i.1 0
def fq_12_list : List Bool := [true, true]
def fq_12 (i : Fin 2) : Bool := fq_12_list.getD i.1 false
theorem j_12_force_checked : ObeliskDictionary.evalForce fw_12 0 fq_12 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_13_list : List Nat := [0, 0]
def fw_13 (i : Fin 2) : Nat := fw_13_list.getD i.1 0
def fq_13_list : List Bool := [true, true]
def fq_13 (i : Fin 2) : Bool := fq_13_list.getD i.1 false
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_14_list : List Nat := [0, 0]
def fw_14 (i : Fin 2) : Nat := fw_14_list.getD i.1 0
def fq_14_list : List Bool := [true, true]
def fq_14 (i : Fin 2) : Bool := fq_14_list.getD i.1 false
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 0 fq_14 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_15_list : List Nat := [0, 0]
def fw_15 (i : Fin 2) : Nat := fw_15_list.getD i.1 0
def fq_15_list : List Bool := [false, false]
def fq_15 (i : Fin 2) : Bool := fq_15_list.getD i.1 false
theorem j_15_force_checked : ObeliskDictionary.evalForce fw_15 0 fq_15 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_16_list : List Nat := [0, 0]
def fw_16 (i : Fin 2) : Nat := fw_16_list.getD i.1 0
def fq_16_list : List Bool := [false, false]
def fq_16 (i : Fin 2) : Bool := fq_16_list.getD i.1 false
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_17_list : List Nat := [0, 0]
def fw_17 (i : Fin 2) : Nat := fw_17_list.getD i.1 0
def fq_17_list : List Bool := [false, false]
def fq_17 (i : Fin 2) : Bool := fq_17_list.getD i.1 false
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 0 fq_17 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_18_list : List Nat := [0, 0]
def fw_18 (i : Fin 2) : Nat := fw_18_list.getD i.1 0
def fq_18_list : List Bool := [false, false]
def fq_18 (i : Fin 2) : Bool := fq_18_list.getD i.1 false
theorem j_18_force_checked : ObeliskDictionary.evalForce fw_18 0 fq_18 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_19_list : List Nat := [0, 0]
def fw_19 (i : Fin 2) : Nat := fw_19_list.getD i.1 0
def fq_19_list : List Bool := [false, false]
def fq_19 (i : Fin 2) : Bool := fq_19_list.getD i.1 false
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 0 fq_19 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_20_list : List Nat := [0, 0]
def fw_20 (i : Fin 2) : Nat := fw_20_list.getD i.1 0
def fq_20_list : List Bool := [false, false]
def fq_20 (i : Fin 2) : Bool := fq_20_list.getD i.1 false
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 0 fq_20 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_21_list : List Nat := [0, 0]
def fw_21 (i : Fin 2) : Nat := fw_21_list.getD i.1 0
def fq_21_list : List Bool := [false, false]
def fq_21 (i : Fin 2) : Bool := fq_21_list.getD i.1 false
theorem j_21_force_checked : ObeliskDictionary.evalForce fw_21 0 fq_21 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_22_list : List Nat := [0, 0]
def fw_22 (i : Fin 2) : Nat := fw_22_list.getD i.1 0
def fq_22_list : List Bool := [false, false]
def fq_22 (i : Fin 2) : Bool := fq_22_list.getD i.1 false
theorem j_22_force_checked : ObeliskDictionary.evalForce fw_22 0 fq_22 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_23_list : List Nat := [0, 0]
def fw_23 (i : Fin 2) : Nat := fw_23_list.getD i.1 0
def fq_23_list : List Bool := [true, true]
def fq_23 (i : Fin 2) : Bool := fq_23_list.getD i.1 false
theorem j_23_force_checked : ObeliskDictionary.evalForce fw_23 0 fq_23 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_24_list : List Nat := [0, 0]
def fw_24 (i : Fin 2) : Nat := fw_24_list.getD i.1 0
def fq_24_list : List Bool := [false, false]
def fq_24 (i : Fin 2) : Bool := fq_24_list.getD i.1 false
theorem j_24_force_checked : ObeliskDictionary.evalForce fw_24 0 fq_24 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_25_list : List Nat := [0, 0]
def fw_25 (i : Fin 2) : Nat := fw_25_list.getD i.1 0
def fq_25_list : List Bool := [true, true]
def fq_25 (i : Fin 2) : Bool := fq_25_list.getD i.1 false
theorem j_25_force_checked : ObeliskDictionary.evalForce fw_25 0 fq_25 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_26_list : List Nat := [0, 0]
def fw_26 (i : Fin 2) : Nat := fw_26_list.getD i.1 0
def fq_26_list : List Bool := [true, true]
def fq_26 (i : Fin 2) : Bool := fq_26_list.getD i.1 false
theorem j_26_force_checked : ObeliskDictionary.evalForce fw_26 0 fq_26 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_27_list : List Nat := [0, 0]
def fw_27 (i : Fin 2) : Nat := fw_27_list.getD i.1 0
def fq_27_list : List Bool := [true, true]
def fq_27 (i : Fin 2) : Bool := fq_27_list.getD i.1 false
theorem j_27_force_checked : ObeliskDictionary.evalForce fw_27 0 fq_27 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_28_list : List Nat := [0, 0]
def fw_28 (i : Fin 2) : Nat := fw_28_list.getD i.1 0
def fq_28_list : List Bool := [false, false]
def fq_28 (i : Fin 2) : Bool := fq_28_list.getD i.1 false
theorem j_28_force_checked : ObeliskDictionary.evalForce fw_28 0 fq_28 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_29_list : List Nat := [0, 0]
def fw_29 (i : Fin 2) : Nat := fw_29_list.getD i.1 0
def fq_29_list : List Bool := [false, false]
def fq_29 (i : Fin 2) : Bool := fq_29_list.getD i.1 false
theorem j_29_force_checked : ObeliskDictionary.evalForce fw_29 0 fq_29 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_30_list : List Nat := [0, 0]
def fw_30 (i : Fin 2) : Nat := fw_30_list.getD i.1 0
def fq_30_list : List Bool := [false, false]
def fq_30 (i : Fin 2) : Bool := fq_30_list.getD i.1 false
theorem j_30_force_checked : ObeliskDictionary.evalForce fw_30 0 fq_30 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_31_list : List Nat := [0, 0]
def fw_31 (i : Fin 2) : Nat := fw_31_list.getD i.1 0
def fq_31_list : List Bool := [false, false]
def fq_31 (i : Fin 2) : Bool := fq_31_list.getD i.1 false
theorem j_31_force_checked : ObeliskDictionary.evalForce fw_31 0 fq_31 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_32_list : List Nat := [0, 0]
def fw_32 (i : Fin 2) : Nat := fw_32_list.getD i.1 0
def fq_32_list : List Bool := [false, false]
def fq_32 (i : Fin 2) : Bool := fq_32_list.getD i.1 false
theorem j_32_force_checked : ObeliskDictionary.evalForce fw_32 0 fq_32 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_33_list : List Nat := [0, 0]
def fw_33 (i : Fin 2) : Nat := fw_33_list.getD i.1 0
def fq_33_list : List Bool := [false, false]
def fq_33 (i : Fin 2) : Bool := fq_33_list.getD i.1 false
theorem j_33_force_checked : ObeliskDictionary.evalForce fw_33 0 fq_33 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_34_list : List Nat := [0, 0]
def fw_34 (i : Fin 2) : Nat := fw_34_list.getD i.1 0
def fq_34_list : List Bool := [true, true]
def fq_34 (i : Fin 2) : Bool := fq_34_list.getD i.1 false
theorem j_34_force_checked : ObeliskDictionary.evalForce fw_34 0 fq_34 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_35_list : List Nat := [0, 0]
def fw_35 (i : Fin 2) : Nat := fw_35_list.getD i.1 0
def fq_35_list : List Bool := [true, true]
def fq_35 (i : Fin 2) : Bool := fq_35_list.getD i.1 false
theorem j_35_force_checked : ObeliskDictionary.evalForce fw_35 0 fq_35 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_36_list : List Nat := [0, 0]
def fw_36 (i : Fin 2) : Nat := fw_36_list.getD i.1 0
def fq_36_list : List Bool := [false, false]
def fq_36 (i : Fin 2) : Bool := fq_36_list.getD i.1 false
theorem j_36_force_checked : ObeliskDictionary.evalForce fw_36 0 fq_36 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_37_list : List Nat := [0, 0]
def fw_37 (i : Fin 2) : Nat := fw_37_list.getD i.1 0
def fq_37_list : List Bool := [false, false]
def fq_37 (i : Fin 2) : Bool := fq_37_list.getD i.1 false
theorem j_37_force_checked : ObeliskDictionary.evalForce fw_37 0 fq_37 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_38_list : List Nat := [0, 0]
def fw_38 (i : Fin 2) : Nat := fw_38_list.getD i.1 0
def fq_38_list : List Bool := [false, false]
def fq_38 (i : Fin 2) : Bool := fq_38_list.getD i.1 false
theorem j_38_force_checked : ObeliskDictionary.evalForce fw_38 0 fq_38 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_39_list : List Nat := [0, 0]
def fw_39 (i : Fin 2) : Nat := fw_39_list.getD i.1 0
def fq_39_list : List Bool := [false, false]
def fq_39 (i : Fin 2) : Bool := fq_39_list.getD i.1 false
theorem j_39_force_checked : ObeliskDictionary.evalForce fw_39 0 fq_39 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_40_list : List Nat := [0, 0]
def fw_40 (i : Fin 2) : Nat := fw_40_list.getD i.1 0
def fq_40_list : List Bool := [false, false]
def fq_40 (i : Fin 2) : Bool := fq_40_list.getD i.1 false
theorem j_40_force_checked : ObeliskDictionary.evalForce fw_40 0 fq_40 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_41_list : List Nat := [0, 0]
def fw_41 (i : Fin 2) : Nat := fw_41_list.getD i.1 0
def fq_41_list : List Bool := [false, false]
def fq_41 (i : Fin 2) : Bool := fq_41_list.getD i.1 false
theorem j_41_force_checked : ObeliskDictionary.evalForce fw_41 0 fq_41 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_42_list : List Nat := [0, 0]
def fw_42 (i : Fin 2) : Nat := fw_42_list.getD i.1 0
def fq_42_list : List Bool := [false, false]
def fq_42 (i : Fin 2) : Bool := fq_42_list.getD i.1 false
theorem j_42_force_checked : ObeliskDictionary.evalForce fw_42 0 fq_42 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_43_list : List Nat := [0, 0]
def fw_43 (i : Fin 2) : Nat := fw_43_list.getD i.1 0
def fq_43_list : List Bool := [true, true]
def fq_43 (i : Fin 2) : Bool := fq_43_list.getD i.1 false
theorem j_43_force_checked : ObeliskDictionary.evalForce fw_43 0 fq_43 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_44_list : List Nat := [0, 0]
def fw_44 (i : Fin 2) : Nat := fw_44_list.getD i.1 0
def fq_44_list : List Bool := [true, true]
def fq_44 (i : Fin 2) : Bool := fq_44_list.getD i.1 false
theorem j_44_force_checked : ObeliskDictionary.evalForce fw_44 0 fq_44 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_45_list : List Nat := [0, 0]
def fw_45 (i : Fin 2) : Nat := fw_45_list.getD i.1 0
def fq_45_list : List Bool := [true, true]
def fq_45 (i : Fin 2) : Bool := fq_45_list.getD i.1 false
theorem j_45_force_checked : ObeliskDictionary.evalForce fw_45 0 fq_45 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_46_list : List Nat := [0, 0]
def fw_46 (i : Fin 2) : Nat := fw_46_list.getD i.1 0
def fq_46_list : List Bool := [false, false]
def fq_46 (i : Fin 2) : Bool := fq_46_list.getD i.1 false
theorem j_46_force_checked : ObeliskDictionary.evalForce fw_46 0 fq_46 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_47_list : List Nat := [0, 0]
def fw_47 (i : Fin 2) : Nat := fw_47_list.getD i.1 0
def fq_47_list : List Bool := [false, false]
def fq_47 (i : Fin 2) : Bool := fq_47_list.getD i.1 false
theorem j_47_force_checked : ObeliskDictionary.evalForce fw_47 0 fq_47 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_48_list : List Nat := [0, 0]
def fw_48 (i : Fin 2) : Nat := fw_48_list.getD i.1 0
def fq_48_list : List Bool := [false, false]
def fq_48 (i : Fin 2) : Bool := fq_48_list.getD i.1 false
theorem j_48_force_checked : ObeliskDictionary.evalForce fw_48 0 fq_48 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_49_list : List Nat := [0, 0]
def fw_49 (i : Fin 2) : Nat := fw_49_list.getD i.1 0
def fq_49_list : List Bool := [false, false]
def fq_49 (i : Fin 2) : Bool := fq_49_list.getD i.1 false
theorem j_49_force_checked : ObeliskDictionary.evalForce fw_49 0 fq_49 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_50_list : List Nat := [0, 0]
def fw_50 (i : Fin 2) : Nat := fw_50_list.getD i.1 0
def fq_50_list : List Bool := [false, false]
def fq_50 (i : Fin 2) : Bool := fq_50_list.getD i.1 false
theorem j_50_force_checked : ObeliskDictionary.evalForce fw_50 0 fq_50 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_51_list : List Nat := [0, 0]
def fw_51 (i : Fin 2) : Nat := fw_51_list.getD i.1 0
def fq_51_list : List Bool := [false, false]
def fq_51 (i : Fin 2) : Bool := fq_51_list.getD i.1 false
theorem j_51_force_checked : ObeliskDictionary.evalForce fw_51 0 fq_51 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_52_list : List Nat := [0, 0]
def fw_52 (i : Fin 2) : Nat := fw_52_list.getD i.1 0
def fq_52_list : List Bool := [true, true]
def fq_52 (i : Fin 2) : Bool := fq_52_list.getD i.1 false
theorem j_52_force_checked : ObeliskDictionary.evalForce fw_52 0 fq_52 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_53_list : List Nat := [0, 0]
def fw_53 (i : Fin 2) : Nat := fw_53_list.getD i.1 0
def fq_53_list : List Bool := [true, true]
def fq_53 (i : Fin 2) : Bool := fq_53_list.getD i.1 false
theorem j_53_force_checked : ObeliskDictionary.evalForce fw_53 0 fq_53 = (ObeliskDictionary.ForceVal.forcedTrue 0) := by decide

def fw_54_list : List Nat := [0, 0]
def fw_54 (i : Fin 2) : Nat := fw_54_list.getD i.1 0
def fq_54_list : List Bool := [false, false]
def fq_54 (i : Fin 2) : Bool := fq_54_list.getD i.1 false
theorem j_54_force_checked : ObeliskDictionary.evalForce fw_54 0 fq_54 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_55_list : List Nat := [0, 0]
def fw_55 (i : Fin 2) : Nat := fw_55_list.getD i.1 0
def fq_55_list : List Bool := [false, false]
def fq_55 (i : Fin 2) : Bool := fq_55_list.getD i.1 false
theorem j_55_force_checked : ObeliskDictionary.evalForce fw_55 0 fq_55 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_56_list : List Nat := [0, 0]
def fw_56 (i : Fin 2) : Nat := fw_56_list.getD i.1 0
def fq_56_list : List Bool := [false, false]
def fq_56 (i : Fin 2) : Bool := fq_56_list.getD i.1 false
theorem j_56_force_checked : ObeliskDictionary.evalForce fw_56 0 fq_56 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_57_list : List Nat := [0, 0]
def fw_57 (i : Fin 2) : Nat := fw_57_list.getD i.1 0
def fq_57_list : List Bool := [false, false]
def fq_57 (i : Fin 2) : Bool := fq_57_list.getD i.1 false
theorem j_57_force_checked : ObeliskDictionary.evalForce fw_57 0 fq_57 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_58_list : List Nat := [0, 0]
def fw_58 (i : Fin 2) : Nat := fw_58_list.getD i.1 0
def fq_58_list : List Bool := [false, false]
def fq_58 (i : Fin 2) : Bool := fq_58_list.getD i.1 false
theorem j_58_force_checked : ObeliskDictionary.evalForce fw_58 0 fq_58 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_59_list : List Nat := [0, 0]
def fw_59 (i : Fin 2) : Nat := fw_59_list.getD i.1 0
def fq_59_list : List Bool := [false, false]
def fq_59 (i : Fin 2) : Bool := fq_59_list.getD i.1 false
theorem j_59_force_checked : ObeliskDictionary.evalForce fw_59 0 fq_59 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_60_list : List Nat := [0, 0]
def fw_60 (i : Fin 2) : Nat := fw_60_list.getD i.1 0
def fq_60_list : List Bool := [false, false]
def fq_60 (i : Fin 2) : Bool := fq_60_list.getD i.1 false
theorem j_60_force_checked : ObeliskDictionary.evalForce fw_60 0 fq_60 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_61_list : List Nat := [0, 0]
def fw_61 (i : Fin 2) : Nat := fw_61_list.getD i.1 0
def fq_61_list : List Bool := [false, false]
def fq_61 (i : Fin 2) : Bool := fq_61_list.getD i.1 false
theorem j_61_force_checked : ObeliskDictionary.evalForce fw_61 0 fq_61 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def r_62_list : List Nat := [1, 1]
def r_62 (i : Fin 2) : Nat := r_62_list.getD i.1 0
def q_62_list : List Nat := [0, 1]
def q_62 (i : Fin 2) : Nat := q_62_list.getD i.1 0
theorem j_62_covers_refuted : ¬ ObeliskUnified.Covers r_62 q_62 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_62 q_62).mpr h)

def fw_63_list : List Nat := [1, 1]
def fw_63 (i : Fin 2) : Nat := fw_63_list.getD i.1 0
def fq_63_list : List Bool := [false, true]
def fq_63 (i : Fin 2) : Bool := fq_63_list.getD i.1 false
theorem j_63_force_checked : ObeliskDictionary.evalForce fw_63 1 fq_63 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def fw_64_list : List Nat := [1, 1]
def fw_64 (i : Fin 2) : Nat := fw_64_list.getD i.1 0
def fq_64_list : List Bool := [false, true]
def fq_64 (i : Fin 2) : Bool := fq_64_list.getD i.1 false
theorem j_64_force_checked : ObeliskDictionary.evalForce fw_64 1 fq_64 = (ObeliskDictionary.ForceVal.free 0 1) := by decide

def pr_65_list : List Nat := [0, 0]
def pr_65 (i : Fin 2) : Nat := pr_65_list.getD i.1 0
def pid_65 (i : Fin 2) : Nat := i.1
theorem j_65_perp_checked : ¬ ObeliskUnified.Covers pr_65 pid_65 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff pr_65 pid_65).mpr h)

def dreads_mat_66 : List (List Bool) := [[true], [true]]
def dreads_66 (x : Fin 2) (r : Fin 1) : Bool := (dreads_mat_66.getD x.1 []).getD r.1 false
def dtgt_66_list : List Bool := [false, true]
def dtgt_66 (i : Fin 2) : Bool := dtgt_66_list.getD i.1 false
theorem j_66_derive_refuted : (∀ r : Fin 1, dreads_66 ⟨0, by decide⟩ r = dreads_66 ⟨1, by decide⟩ r) ∧ dtgt_66 ⟨0, by decide⟩ ≠ dtgt_66 ⟨1, by decide⟩ := by decide

def dreads_mat_67 : List (List Bool) := [[false], [true]]
def dreads_67 (x : Fin 2) (r : Fin 1) : Bool := (dreads_mat_67.getD x.1 []).getD r.1 false
def dtgt_67_list : List Bool := [false, true]
def dtgt_67 (i : Fin 2) : Bool := dtgt_67_list.getD i.1 false
def dform_67 : ObeliskDictionary.Formula 1 := (ObeliskDictionary.Formula.read (⟨0, by decide⟩ : Fin 1))
theorem j_67_derive_proved : ∀ x : Fin 2, dform_67.eval (dreads_67 x) = dtgt_67 x := by decide

def r_68_list : List Nat := [0, 1]
def r_68 (i : Fin 2) : Nat := r_68_list.getD i.1 0
def q_68_list : List Nat := [0, 1]
def q_68 (i : Fin 2) : Nat := q_68_list.getD i.1 0
theorem j_68_covers_proved : ObeliskUnified.Covers r_68 q_68 := (fibre_iff r_68 q_68).mp (checkFibre_sound rfl)

def r_69_list : List Nat := [0, 1]
def r_69 (i : Fin 2) : Nat := r_69_list.getD i.1 0
def q_69_list : List Nat := [0, 1]
def q_69 (i : Fin 2) : Nat := q_69_list.getD i.1 0
theorem j_69_covers_proved : ObeliskUnified.Covers r_69 q_69 := (fibre_iff r_69 q_69).mp (checkFibre_sound rfl)

def pr_70_list : List Nat := [0, 1]
def pr_70 (i : Fin 2) : Nat := pr_70_list.getD i.1 0
def pid_70 (i : Fin 2) : Nat := i.1
theorem j_70_perp_checked : ObeliskUnified.Covers pr_70 pid_70 := (fibre_iff pr_70 pid_70).mp (checkFibre_sound rfl)

def r_71_list : List Nat := [1, 1]
def r_71 (i : Fin 2) : Nat := r_71_list.getD i.1 0
def q_71_list : List Nat := [1, 0]
def q_71 (i : Fin 2) : Nat := q_71_list.getD i.1 0
theorem j_71_covers_refuted : ¬ ObeliskUnified.Covers r_71 q_71 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 2)) (y := (⟨1, by decide⟩ : Fin 2)) rfl (by decide) ((fibre_iff r_71 q_71).mpr h)

def en_fns_72 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_72 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findWordIdx case_orbit (ObeliskDictionary.SignedWord.mul (case_orbit.getD s (ObeliskDictionary.SignedWord.one 3)) alg_joint0))), (fun (s : Nat) => (ObeliskDictionary.findWordIdx case_orbit (ObeliskDictionary.SignedWord.mul (case_orbit.getD s (ObeliskDictionary.SignedWord.one 3)) alg_joint1)))]
def mach_72 : Machine (Fin 2) (Fin 2) where
  enabled s a := (en_fns_72.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_72.getD a.1 (fun x => x)) s.1) % 2, Nat.mod_lt _ (by decide)⟩
def rec_72_list : List Nat := [0, 1]
def rec_72 (i : Fin 2) : Nat := rec_72_list.getD i.1 0
def lab_72_list : List Nat := [0, 1]
def lab_72 (i : Fin 2) : Nat := lab_72_list.getD i.1 0
theorem j_72_reuse_proved : Reusable mach_72 rec_72 lab_72 := checkReusable_sound rfl

def rw_73_list : List Nat := [0, 1]
def rw_73 (i : Fin 2) : Nat := rw_73_list.getD i.1 0
def rview_73_list : List Nat := [0, 1]
def rview_73 (i : Fin 2) : Nat := rview_73_list.getD i.1 0
def rtr_fns_73 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findWordIdx case_orbit (ObeliskDictionary.SignedWord.mul (case_orbit.getD s (ObeliskDictionary.SignedWord.one 3)) alg_joint0))), (fun (s : Nat) => (ObeliskDictionary.findWordIdx case_orbit (ObeliskDictionary.SignedWord.mul (case_orbit.getD s (ObeliskDictionary.SignedWord.one 3)) alg_joint1)))]
def rstep_73 (s : Fin 2) (a : Fin 2) : Fin 2 := ⟨((rtr_fns_73.getD a.1 (fun x => x)) s.1) % 2, Nat.mod_lt _ (by decide)⟩
theorem j_73_reversible_proved : ObeliskUnified.Covers rw_73 (ObeliskUnified.futureView rstep_73 rview_73) ∧ (∀ act x y, ObeliskUnified.Covers rw_73 (fun h => rw_73 (rstep_73 h act)) ∧ (rw_73 (rstep_73 x act) = rw_73 (rstep_73 y act) → rw_73 x = rw_73 y)) :=
  (ObeliskUnified.zero_record_reversible_iff rstep_73 rview_73 rw_73).mpr (by unfold ObeliskUnified.Covers; decide)

def ccls_74_list : List Nat := [0, 1]
def ccls_74 (i : Fin 2) : Nat := ccls_74_list.getD i.1 0
def cview_74_list : List Nat := [0, 1]
def cview_74 (i : Fin 2) : Nat := cview_74_list.getD i.1 0
def en_fns_cm_74 : List (Nat → Bool) := [(fun (_ : Nat) => true), (fun (_ : Nat) => true)]
def tr_fns_cm_74 : List (Nat → Nat) := [(fun (s : Nat) => (ObeliskDictionary.findWordIdx case_orbit (ObeliskDictionary.SignedWord.mul (case_orbit.getD s (ObeliskDictionary.SignedWord.one 3)) alg_joint0))), (fun (s : Nat) => (ObeliskDictionary.findWordIdx case_orbit (ObeliskDictionary.SignedWord.mul (case_orbit.getD s (ObeliskDictionary.SignedWord.one 3)) alg_joint1)))]
def mach_cm_74 : Machine (Fin 2) (Fin 2) where
  enabled s a := (en_fns_cm_74.getD a.1 (fun _ => false)) s.1
  step s a := ⟨((tr_fns_cm_74.getD a.1 (fun x => x)) s.1) % 2, Nat.mod_lt _ (by decide)⟩
def rec_cm_74_list : List Nat := [0, 1]
def rec_cm_74 (i : Fin 2) : Nat := rec_cm_74_list.getD i.1 0
def lab_cm_74_list : List Nat := [0, 1]
def lab_cm_74 (i : Fin 2) : Nat := lab_cm_74_list.getD i.1 0
theorem j_74_compile_checked : ObeliskDictionary.countDistinctNat ccls_74_list = 2 ∧ ObeliskUnified.Covers ccls_74 cview_74 ∧ Reusable mach_cm_74 rec_cm_74 lab_cm_74 :=
  ⟨by decide, ⟨(fibre_iff ccls_74 cview_74).mp (checkFibre_sound rfl), checkReusable_sound rfl⟩⟩

#print axioms modelD_valid
#print axioms alg_firstParent_verified
#print axioms alg_actor0_verified
#print axioms alg_actor1_verified
#print axioms alg_actor2_verified
#print axioms alg_actor3_verified
#print axioms alg_actor4_verified
#print axioms alg_child_verified
#print axioms alg_leg0_verified
#print axioms alg_leg1_verified
#print axioms alg_leg2_verified
#print axioms alg_leg3_verified
#print axioms alg_leg4_verified
#print axioms alg_leg5_verified
#print axioms alg_leg6_verified
#print axioms alg_leg7_verified
#print axioms alg_signedChild_verified
#print axioms alg_reached0_verified
#print axioms alg_relative0_verified
#print axioms alg_undo0_verified
#print axioms alg_reached1_verified
#print axioms alg_relative1_verified
#print axioms alg_undo1_verified
#print axioms alg_held0_verified
#print axioms alg_move0s0_verified
#print axioms alg_move0s1_verified
#print axioms alg_move0s2_verified
#print axioms alg_move0s3_verified
#print axioms alg_left0_verified
#print axioms alg_right0_verified
#print axioms alg_axis0_verified
#print axioms alg_birth0_verified
#print axioms alg_mate0s0_verified
#print axioms alg_returned0s0_verified
#print axioms alg_defect0s0_verified
#print axioms alg_held1_verified
#print axioms alg_move1s0_verified
#print axioms alg_move1s1_verified
#print axioms alg_move1s2_verified
#print axioms alg_move1s3_verified
#print axioms alg_left1_verified
#print axioms alg_right1_verified
#print axioms alg_axis1_verified
#print axioms alg_birth1_verified
#print axioms alg_mate1s0_verified
#print axioms alg_returned1s0_verified
#print axioms alg_defect1s0_verified
#print axioms alg_mate1s1_verified
#print axioms alg_returned1s1_verified
#print axioms alg_defect1s1_verified
#print axioms alg_joint0_verified
#print axioms alg_joint1_verified
#print axioms j_0_force_checked
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_force_checked
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_force_checked
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_force_checked
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_force_checked
#print axioms j_13_force_checked
#print axioms j_14_force_checked
#print axioms j_15_force_checked
#print axioms j_16_force_checked
#print axioms j_17_force_checked
#print axioms j_18_force_checked
#print axioms j_19_force_checked
#print axioms j_20_force_checked
#print axioms j_21_force_checked
#print axioms j_22_force_checked
#print axioms j_23_force_checked
#print axioms j_24_force_checked
#print axioms j_25_force_checked
#print axioms j_26_force_checked
#print axioms j_27_force_checked
#print axioms j_28_force_checked
#print axioms j_29_force_checked
#print axioms j_30_force_checked
#print axioms j_31_force_checked
#print axioms j_32_force_checked
#print axioms j_33_force_checked
#print axioms j_34_force_checked
#print axioms j_35_force_checked
#print axioms j_36_force_checked
#print axioms j_37_force_checked
#print axioms j_38_force_checked
#print axioms j_39_force_checked
#print axioms j_40_force_checked
#print axioms j_41_force_checked
#print axioms j_42_force_checked
#print axioms j_43_force_checked
#print axioms j_44_force_checked
#print axioms j_45_force_checked
#print axioms j_46_force_checked
#print axioms j_47_force_checked
#print axioms j_48_force_checked
#print axioms j_49_force_checked
#print axioms j_50_force_checked
#print axioms j_51_force_checked
#print axioms j_52_force_checked
#print axioms j_53_force_checked
#print axioms j_54_force_checked
#print axioms j_55_force_checked
#print axioms j_56_force_checked
#print axioms j_57_force_checked
#print axioms j_58_force_checked
#print axioms j_59_force_checked
#print axioms j_60_force_checked
#print axioms j_61_force_checked
#print axioms j_62_covers_refuted
#print axioms j_63_force_checked
#print axioms j_64_force_checked
#print axioms j_65_perp_checked
#print axioms j_66_derive_refuted
#print axioms j_67_derive_proved
#print axioms j_68_covers_proved
#print axioms j_69_covers_proved
#print axioms j_70_perp_checked
#print axioms j_71_covers_refuted
#print axioms j_72_reuse_proved
#print axioms j_73_reversible_proved
#print axioms j_74_compile_checked
end Cert_Child
