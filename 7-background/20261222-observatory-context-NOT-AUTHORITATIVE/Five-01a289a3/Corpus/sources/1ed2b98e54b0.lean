import SourcePair

/-! Every strict tour is checked by branching on both replacements. The table of graph tests appears only in the comparison after enumeration. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Source
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 18000000
set_option maxRecDepth 8000
set_option synthInstance.maxSize 4096

def bits (r : Rule) (x : State) : Nat → List Bool
  | 0 => []
  | k+1 => r x.1 :: bits r (tick r x) k

def tours (start : State) : Nat → State → List G → List (List Bool)
  | 0, x, _ => if x = start then [[]] else []
  | k+1, x, used =>
    if x.1 ∈ used then [] else
      (tours start k (go x false) (x.1::used)).map (false :: ·) ++
      (tours start k (go x true) (x.1::used)).map (true :: ·)

def schedules (s : Key) :=
  (modes.filter fun p => orbit (gate p) (seed s) 16 == seed s).map
    (fun p => bits (gate p) (seed s) 16)

def check (s : Key) :=
  let ts := tours (seed s) 16 (seed s) []
  ts.length == 4 && ts.all (fun ds => (schedules s).contains ds)

theorem exhaust : ∀ s, check s = true := by decide +kernel

#print axioms exhaust
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference.Source
