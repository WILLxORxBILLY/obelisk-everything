import Contribution
open Continuation Continuation.Eight Endogenous Interference Support Contribution
namespace Adjacency

def B (x y : Nat) := vertices.foldl (fun b i =>
  b != (x.testBit i && vertices.foldl (fun c j =>
    c != (y.testBit j && linked seed i j)) false)) false

-- If B(x,y)=1 exactly one of z and z+y is silent to x.
theorem localChoice (xz : Bool) : (xz != true) = !xz := by cases xz <;> decide

abbrev Event := Nat × Nat × Nat
def record : List Nat → List Edge → List Event
  | _, [] => []
  | v, (a,b)::es =>
    let x := v.getD a 0
    let y := v.getD b 0
    let z := x ^^^ y
    (x,min y z,max y z)::record (v.set b z) es
def original := record (charges []) (repeatWord lap 3)
def deck := original.mergeSort (fun e f => e.1 ≤ f.1)
def actors := deck.map Prod.fst
def candidates := deck.flatMap fun e => [(e.1,e.2.1),(e.1,e.2.2)]
def compatible (e f : Edge) := e.2 == f.1 && !B e.1 f.2
def pruneBoth (v : List Edge) := v.filter fun e =>
  v.any (fun f => compatible f e) && v.any (fun f => compatible e f)
def pool : Nat → List Edge
  | 0 => candidates
  | n+1 => pruneBoth (pool n)
def intended :=
  let a := original.map Prod.fst
  a.zip (a.drop 1 ++ a.take 1)
theorem incidence : (actors.eraseDups.length == 72 && candidates.eraseDups.length == 144 &&
    deck.all (fun e => B e.1 e.2.1 && B e.1 e.2.2 &&
      actors.contains e.2.1 && actors.contains e.2.2) &&
    candidates.all (fun e => (candidates.filter (compatible e)).length == 1)) = true := by
  native_decide
theorem reconstruct : (((List.range 8).map fun i => (pool i).length) ==
    [144,132,120,108,96,84,72,72] &&
    (pool 6).all (fun e => intended.contains e) &&
    intended.all (fun e => (pool 6).contains e)) = true := by native_decide

-- Requiring the old deletion tests to point back to one another.
def hits (w : List Edge) (i : Nat) :=
  let pre := w.take i
  let post := w.drop (i+1)
  let e := w.getD i (8,8)
  let g := update startState pre
  let h := exchange g e.1 e.2
  let v := post ++ pre
  let d := firstFailure g v
  let r := firstFailure h v.reverse
  (if d < w.length then [(i+d)%w.length] else []) ++
  (if r < w.length then [(i+w.length-r)%w.length] else [])
def reciprocal (w : List Edge) :=
  let links := (List.range w.length).map (hits w)
  (List.range w.length).flatMap fun i => ((links.getD i []).filter fun j =>
    decide (i < j) && (links.getD j []).contains i).map fun j => (i,j)
theorem deletion : (reciprocal lap == [] && reciprocal mixed ==
    [(3,9),(4,12),(9,13),(14,26)]) = true := by native_decide

-- Compare against every basis charge. By linearity these determine all profiles.
def profile (x : Nat) := vertices.map fun i => B x (1 <<< i)
def readEvent (i : Nat) :=
  let e := original.getD i (0,0,0)
  (profile e.1, (([profile e.2.1,profile e.2.2]).mergeSort))
def obs (b : Bool) := readEvent (if b then 3 else 39)
def want (b : Bool) := readEvent (if b then 4 else 40)
theorem collision : ¬ Recovers obs want := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro h
  exact (by native_decide : want true ≠ want false) (h true false (by native_decide))
theorem minimum {Y : Type} (r : Bool → Y) :
    Recovers (fun b => (obs b,r b)) want ↔ r true ≠ r false := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    exact (by native_decide : want true ≠ want false)
      (h true false (Prod.ext (by change obs true = obs false; native_decide) e))
  · intro h p q e
    have eq := congrArg Prod.snd e
    change r p = r q at eq
    cases p <;> cases q <;> simp_all

-- Alternate cyclic list by exchanging two segments of the original actor word.
def xs := original.map Prod.fst
def ys := xs.take 3 ++ ((xs.drop 39).take 19) ++ ((xs.drop 22).take 17) ++
  ((xs.drop 3).take 19) ++ xs.drop 58
def shift (w : List Nat) := w.drop 1 ++ w.take 1
def inputs (w : List Nat) := (w.zip (shift w)).map fun e => e.1 ^^^ e.2
def triples (w : List Nat) :=
  ((w.zip (shift w)).zip (inputs w)).map fun e => [e.1.1,e.1.2,e.2].mergeSort
def fits (w : List Nat) :=
  w.length == 72 && w.eraseDups.length == 72 &&
  (inputs w).mergeSort == w.mergeSort &&
  (triples w).eraseDups.length == 72 &&
  (w.zip (shift w)).all (fun e => B e.1 e.2) &&
  (w.zip (shift (shift w))).all (fun e => !B e.1 e.2)
def lines := actors.flatMap fun x =>
  (actors.filter fun y => x < y && y < (x ^^^ y) && B x y && actors.contains (x ^^^ y)).map
    fun y => [x,y,x ^^^ y]
def series (b : Bool) := if b then xs else ys
def inventory (b : Bool) := (series b).mergeSort
def link (b : Bool) := ((series b).getD 2 0,(series b).getD 3 0)
theorem alternatives : (lines.length == 228 && fits xs && fits ys &&
    xs.take 3 == ys.take 3 && link true == (7,15) && link false == (7,241) &&
    ((triples xs).filter fun t => !(triples ys).contains t).length == 4) = true := by
  native_decide
theorem sameInventory : ¬ Recovers inventory link := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro h
  exact (by native_decide : link true ≠ link false) (h true false (by native_decide))
theorem inventoryRepair {Y : Type} (r : Bool → Y) :
    Recovers (fun b => (inventory b,r b)) link ↔ r true ≠ r false := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    exact (by native_decide : link true ≠ link false)
      (h true false (Prod.ext (by change inventory true = inventory false; native_decide) e))
  · intro h p q e
    have eq := congrArg Prod.snd e
    change r p = r q at eq
    cases p <;> cases q <;> simp_all
theorem oneLine : Recovers (fun b => (triples (series b)).contains [7,8,15]) link := by
  rw [Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro a b
  cases a <;> cases b <;> native_decide
end Adjacency
