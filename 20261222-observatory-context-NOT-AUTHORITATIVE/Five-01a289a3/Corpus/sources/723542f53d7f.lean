import SourceRivals

/-! A finite search of injective assignments of outgoing labels. Split the sources by the central C2 coordinate and prune repeat destinations. The two lists are generated from the product, with no supplied policies. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Source
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 18000000
set_option maxRecDepth 8000
set_option synthInstance.maxSize 4096

abbrev Choice := G → Key
def dest (f : Choice) (g : G) := gmul (mark (f g)) g
def fill : List G → List G → List Choice
  | [], _ => [fun _ => 0]
  | x::xs, used => (List.finRange 3).flatMap fun j =>
    let v := gmul (mark j) x
    if v ∈ used then [] else
    (fill xs (v::used)).map fun f g => if g = x then j else f g

def low : List G := [0,1,2,3,4,5,6,7]
def high : List G := [8,9,10,11,12,13,14,15]
def merge (f h : Choice) (g : G) := if aa g = 0 then f g else h g
def noRepeat (f : Choice) := (List.finRange 16).all fun g => f g != f (dest f g)
def assigned (f : Choice) (g : G) :=
  address (f g) (f (dest f g)) (phase (dest f g))
def allowed : List Rule := (fun _ => false) :: (fun _ => true) :: modes.map gate
def cert (f : Choice) :=
  !noRepeat f || allowed.any fun r =>
    (List.finRange 16).all fun g => r (dest f g) == assigned f g

theorem census :
    (fill low []).length = 33 ∧ (fill high []).length = 33 ∧
    ((fill low []).all fun f => (fill high []).all fun h => cert (merge f h)) = true :=
  by decide +kernel

#print axioms census
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Source
