import Choices
open ObeliskDictionary ObeliskBridge Preservation
namespace Links

-- Two mixed tuple/profile columns are emitted as literals by certify.
-- Independently compute their semantics from the native tuple head.
open Cert_Operands in
theorem displayed :
    let xs := [headProfile alg_pair,alg_p]
    fq_8_list = compareProfileCasesBool modelD (atomProfile 0) xs ∧
    fq_9_list = compareProfileCasesBool modelD (atomProfile 1) xs ∧
    read_value = [1,1] ∧ read_l = [0,1] ∧ read_r = [1,0] ∧
    read_u = [0,1,0,1] ∧ read_v = [0,1,1,0] ∧ read_w = [0,0,1,1] := by decide

-- Confirm the variable-probe column encoded in Fibres.obl using
-- the native pairing directly on each pair of emitted values.
open Cert_Fibres in
theorem variable_probe :
    let test := fun (p : P 2 × P 2) => (pairD modelD p.1 p.2).toNat
    read_atY = (case_summed.zip case_second).map test ∧
    read_atY = (case_made.zip case_second).map test ∧
    read_atA = read_d ∧ read_d = read_atY ∧ read_d = [0,0,1,1] := by decide

open Cert_Compound in
theorem generated :
    read_seen = [1,1] ∧ read_hitU = [0,1,0,1] ∧ read_hitV = [0,1,1,0] ∧
    read_diff = read_hitP ∧ read_hitP = [0,0,1,1] ∧
    (∀ i, alg_p i = otherProfile alg_u alg_v i) ∧
    (∀ i, alg_p i = produceProfile modelD alg_u alg_v i) := by decide

open Cert_Selecting in
theorem two_calls :
    (∀ (i j : Fin 2), mach_cm_7.enabled i j = true ∧
       mach_cm_7.step i j ≠ i) ∧
    rec_cm_7_list = [0,0] ∧ rec_cm_8_list = [0,1] ∧
    read_aa = [1,0] ∧ read_bb = [0,1] := by decide

open Cert_Selecting in
theorem no_order_by_value :
    ¬ ∃ f : Nat → Bool, ∀ i : Fin 2,
      f (read_self.getD i.val 0) = (read_target.getD i.val 0 == 1) := by
  rintro ⟨f,g⟩
  have a : f 1 = false := g 0
  have b : f 1 = true := g 1
  exact Bool.noConfusion (a.symm.trans b)

open WhatIsCounted Suffix Bridge in
theorem same_witness :
    let a := Item.start 0
    let b := Item.start 1
    let root : Act := (a,b)
    let D := Cert_Selecting.modelD
    let policy := positive D Exhibits.anchor
    let h := [root]
    Allowed Exhibits.start policy h ∧ left root ∉ h ∧ right root ∉ h ∧
    (∀ t, (∀ q ∈ t, Child root q) →
       Allowed Exhibits.start policy (h ++ t) ∧
       Projection.domain D Exhibits.anchor Exhibits.start h =
       Projection.domain D Exhibits.anchor Exhibits.start (h ++ t)) := by
  intro a b root D policy h
  have r : Allowed Exhibits.start policy h := Exhibits.actual.1
  have v := Cert_Selecting.modelD_valid
  refine ⟨r,by unfold h root left result a b; decide,by unfold h root right result a b; decide,?_⟩
  intro t only
  obtain ⟨l,e⟩ := any_word D v.1 v.2 Exhibits.anchor r t
    (fun q m => ⟨root,List.mem_cons_self,only q m⟩)
  exact ⟨l,Projection.all_words _ _ _ e⟩
end Links
#print axioms Links.displayed
#print axioms Links.variable_probe
#print axioms Links.generated
#print axioms Links.two_calls
#print axioms Links.no_order_by_value
#print axioms Links.same_witness
