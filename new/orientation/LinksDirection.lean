import Direction
import Contacts

open ObeliskDictionary
namespace LinksDirection
abbrev V := Fin 2 → Bool
abbrev Slots := List V

-- The native tuple comparator exposes the head only. Check full tuples,
-- both controls and the finite lookup used by the generated machine.
def masks (ts : List Slots) := ts.map (fun t => t.map (fun x => List.ofFn x))

section
open Cert_Direction

theorem tuples :
    masks case_pairs = masks (List.zipWith (fun x y => [x,y]) case_heads case_tails) ∧
    masks case_forward = masks (case_pairs.map (fun t => braidWord modelD t [0])) ∧
    masks case_reverse = masks (case_pairs.map (fun t => braidWord modelD t [0,0])) ∧
    (∀ (i : Fin 6) (j : Fin 2),
      let t := case_pairs.getD i.val []
      let w := if j.val = 0 then [0] else [0,0]
      let k := rstep_31 i j
      k = mach_cm_17.step i j ∧ k = mach_cm_18.step i j ∧
      eqTupleProfile modelD (case_pairs.getD k.val []) (braidWord modelD t w) = true ∧
      i ≠ k ∧ read_orient.getD i.val 0 = read_orient.getD k.val 0) := by decide

def act (x : V) (t : Slots) :=
  turnProfile modelD (headProfile t) (turnProfile modelD (headProfile t.tail) x)

def bit (t : Slots) : Nat := if pairD modelD (atomProfile 1) (act (atomProfile 0) t) then 1 else 0

theorem ordered_images :
    masks [case_imageA, case_imageB] = masks [case_pairs.map (act (atomProfile 0)),
      case_pairs.map (act (atomProfile 1))] ∧
    case_pairs.map bit = read_orient ∧ read_orient = [0,0,0,1,1,1] ∧
    case_forward.map bit = read_orient ∧ case_reverse.map bit = read_orient ∧
    case_pairs.map (fun t => bit t.reverse) = [1,1,1,0,0,0] := by decide

-- Reconstruct head readings and their finite classes where the generated
-- certificate recorded snapshots. Each step is the native braid action.
def heads (ts : List Slots) :=
  let xs := ts.map headProfile
  packJointReadings [compareProfileCases modelD (atomProfile 0) xs,
    compareProfileCases modelD (atomProfile 1) xs] ts.length

theorem compiled :
    heads case_pairs = cview_18_list ∧ heads case_pairs = rview_31_list ∧
    heads case_pairs = rec_22_list ∧ heads case_pairs = r_26_list ∧
    heads case_reverse = r_27_list ∧ heads case_forward = r_28_list ∧
    compileNerodeClasses 6 (heads case_pairs) tr_fns_cm_18 = ccls_18_list ∧
    ccls_18_list = rw_31_list ∧ rw_31_list = [0,1,2,3,4,5] ∧
    read_record = read_orient ∧ read_directions = read_orient ∧
    packJointReadings [heads case_pairs,read_orient] 6 = rw_31_list ∧
    packJointReadings [heads case_forward,read_orient] 6 = rw_31_list ∧
    packJointReadings [heads case_reverse,read_orient] 6 = rw_31_list := by decide

end

section
open Cert_Contacts

theorem contacts :
    case_output = List.zipWith (produceProfile modelD) case_actor case_target ∧
    case_imageA = List.zipWith (fun u v => turnProfile modelD u (turnProfile modelD v
      (atomProfile 0))) case_actor case_target ∧
    case_imageB = List.zipWith (fun u v => turnProfile modelD u (turnProfile modelD v
      (atomProfile 1))) case_actor case_target ∧
    read_flipped = [0,1,1,0] ∧ read_firstP = [1,1,0,0] ∧ read_leavesB = [1,0,1,0] ∧
    (List.zipWith (pairD modelD) case_actor case_target) = [true,true,true,true] := by
  exact ⟨rfl,rfl,rfl,by decide⟩

end
end LinksDirection
#print axioms LinksDirection.tuples
#print axioms LinksDirection.ordered_images
#print axioms LinksDirection.compiled
#print axioms LinksDirection.contacts
