import Spectator
import ContactsLaw
open ObeliskDictionary Preservation Geometry Cert_Spectator Oriented
namespace LinksSpectator

abbrev a : P 4 := atomProfile 0
abbrev b : P 4 := atomProfile 1
abbrev c : P 4 := atomProfile 2
abbrev d : P 4 := atomProfile 3

theorem witness :
    case_applied = case_inputs.map (rot modelD a b) ∧
    case_direct = case_inputs.map (produceProfile modelD a) ∧
    case_localop = case_inputs.map (fun x => rot modelD a x a) ∧
    case_previous = case_inputs.map (fun _ => rot modelD a b a) ∧
    read_detect = [0,1] ∧ read_same = [0,1,0,0,0] ∧
    pairD modelD d (rot modelD a alg_bc a) ≠ pairD modelD d (rot modelD a b a) := by
  exact ⟨rfl,rfl,rfl,rfl,by decide⟩

def updates : List (P 4 → P 4) := [turnProfile modelD a, rot modelD a b,
    rot modelD a alg_bc, rot modelD a alg_bd, rot modelD a alg_bcd]

theorem five :
    case_edge = updates.map (fun U => U b) ∧ case_image = updates.map (fun U => U a) ∧
    (∀ i, case_edge.map (fun x => x i) = List.replicate 5 (alg_p i)) ∧
    (∀ i, case_image.map (fun x => x i) = [a i,b i,alg_bc i,alg_bd i,alg_bcd i]) := by
  exact ⟨rfl,rfl,by decide⟩

theorem collapse (U : P 4 → P 4) (k : Keeps modelD U) (w : Contact modelD a b U) :
    Same modelD U id := by
  have e := (sharp modelD modelD_valid.1 modelD_valid.2 (a:=a) (b:=b) (by decide)).mp ⟨k,w⟩
  exact e.resolve_right (fun bad => (show pairD modelD d c ≠ false by decide)
    (bad.1 c (by decide) (by decide) d))

end LinksSpectator
#print axioms LinksSpectator.witness
#print axioms LinksSpectator.five
#print axioms LinksSpectator.collapse
