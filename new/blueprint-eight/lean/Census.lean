import Opening

namespace Eight
set_option maxHeartbeats 10000000
set_option maxRecDepth 8000

abbrev Route := List Nat

def axis : Nat → G | 0 => 36 | 1 => 96 | 2 => 67 | 3 => 99 | _ => 100
def options := [0,1,2,3]

-- Build only paid prefixes. The fifth attempt, inserted after four
-- successes, must be a genuine comparison refusal in the grade model.
def extend (x : G) (acc : Route) : Nat → List Route
  | 0 => if x == 128 then [acc.reverse] else []
  | k+1 =>
    if k == 3 && B x (axis 4) then []
    else options.flatMap fun i =>
      if acc.count i < 2 && B x (axis i)
      then extend (x ^^^ axis i) (i::acc) k else []

def routes := extend 128 [] 8
def strict (w : Route) := (w.take 4).eraseDups.length == 4
def inversion : Route → Bool
  | [] => false
  | i :: w => ((w.filter (fun j => j < i)).length % 2 == 1) ^^ inversion w

def summary (ws : List Route) :=
  let ds := ws.filter strict
  [ws.length,(ws.filter inversion).length,ds.length,(ds.filter inversion).length]

theorem counts : summary routes = [44,16,16,8] := by decide +kernel

def service (u : Bool) (x : W) : Route → W × List Bool
  | [] => (x,[])
  | i :: w =>
    let a := actor u i
    let ok := B x.1 a.1
    let t := service u (if ok then mul x a else x) w
    (t.1, ok :: t.2)
def issue (w : Route) := w.take 4 ++ [4] ++ w.drop 4
def expected := [true,true,true,true,false,true,true,true,true]
def normal (u : Bool) (w : Route) :=
  let t := service u (target u) (issue w)
  options.all (fun i => w.count i == 2) && t.2 == expected &&
  t.1 == twist (target u) (inversion w)

theorem normalE : routes.all (normal false) = true := by decide +kernel
theorem normalU : routes.all (normal true) = true := by decide +kernel

def readCuts (u : Bool) (w : Route) :=
  let cut := fun k => B (atSlot (holding u) 4).1 (service u (target u) (w.take k)).1.1
  cut 2 ^^ cut 6

theorem cuts : [true,false].all (fun u =>
    (routes.filter strict).all (fun w => readCuts u w == inversion w)) = true := by
  decide +kernel

theorem sixHits (u : Bool) (s : Bool) :
    service u (twist (target u) s) [0,1,2,0,1,2] =
      (twist (target u) (!s), [true,true,true,true,true,true]) := by
  cases u <;> cases s <;> decide +kernel
end Eight
#print axioms Eight.counts
#print axioms Eight.normalE
#print axioms Eight.normalU
#print axioms Eight.cuts
#print axioms Eight.sixHits
