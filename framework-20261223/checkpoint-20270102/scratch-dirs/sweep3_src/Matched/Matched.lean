import Overlap
namespace Matched
open Autonomous Overlap
open Persistent (V F)
open ObeliskV6.Bridges.ExchangeSelectors.Return (Reads X)
set_option maxHeartbeats 8000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096

-- Two slots on each side. A fixed schedule picks the current pair.
abbrev Four := X × X × X × X
def start : Four := (slot 1, slot 0, slot 2, slot 0)
def finish : Four := (slot 0, slot 3, slot 0, slot 1)
-- Reorder coordinates to put the two participating slots first on each side.
def orient (l r : Bool) (s : Four) : Four :=
  let (a,b,e,f) := s
  (if l then b else a, if l then a else b, if r then f else e, if r then e else f)
def front (l r : Bool) (s : Four) :=
  let (a,_,e,_) := orient l r s
  (a.1,e.1)
def move (l r left : Bool) (s : Four) :=
  let (a,b,e,f) := orient l r s
  orient l r (if left then ((send a b e).1,(send a b e).2,e,f)
    else (a,b,(send e f a).1,(send e f a).2))

-- Trace is for the proof. Only the fold into p is stored.
def path : List Bool → Bool → Bool → Four → List (V × V) × Four
  | [], _, _, s => ([],s)
  | m::ms,l,r,s =>
    let tail := path ms (l ^^ m) (r ^^ (!m)) (move l r m s)
    (front l r s :: tail.1,tail.2)
def routeA := [true,false,true,true]
def routeB := [false,false,true,false]
def trial (b : Bool) := path (if b then routeB else routeA) false false start
def out (p : X) (b : Bool) :=
  ((trial b).2, ((trial b).1.map (fun q => F q.1 q.2)).foldl put p)
def event (b : Bool) := decide ((1,3) ∈ (trial b).1)
theorem traces :
    trial false = ([(1,2),(3,2),(3,1),(2,1)],finish) ∧
    trial true = ([(1,2),(1,3),(1,2),(3,2)],finish) := by decide +kernel
theorem merge (p : X) : out p false = out p true := by
  simp only [out,traces.1,traces.2,List.map_cons,List.map_nil,List.foldl_cons,List.foldl_nil]
  exact Prod.ext rfl ((by decide +kernel : ∀ i j : V,
    put (put (put (put (i,j) 3) 1) 2) 3 = put (put (put (put (i,j) 3) 2) 3) 1) p.1 p.2)

theorem lostEvent (p : X) :
    ¬ Reads (out p) event ∧
    Reads (fun b => (out p b,event b)) event ∧
    ∀ (Y : Type) (tag : Bool → Y), Reads (fun b => (out p b,tag b)) event → tag false ≠ tag true := by
  have ne : event false ≠ event true := by decide +kernel
  refine ⟨fun h => ne ((Obelisk.recovery_iff_constant_on_fibres (out p) event).mp
    h _ _ (merge p)),(Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    (fun _ _ e => congrArg Prod.snd e),fun Y tag h e => ?_⟩
  exact ne ((Obelisk.recovery_iff_constant_on_fibres
    (fun b => (out p b,tag b)) event).mp h _ _ (Prod.ext (merge p) e))
end Matched
#print axioms Matched.traces
#print axioms Matched.merge
#print axioms Matched.lostEvent
