/- Cells with ticks. The closed net of `cells.lean` (27 places, 3 x 3 x 3 cubes) stands still, and each place has a tick to its next self. So there are four directions, and 648 cells of five places. All is said by lengths: the ticks T p = 1 - F p, and the edges. The four-direction store is the sum over all triangles of area * gap, for one tick. It is set beside the store of `RATIO.md`: the sum over the edges of (1 - F) * length * gap, with F at an edge = the mean of its ends. Squares of ticks count with + here, so that all angles are plain angles; at rest the sign does not matter (`Tick.at_rest`).
The argument n: F is at most 1 / n. -/
def pi : Float := 3.141592653589793
def vid (x y z : Nat) : Nat := (x % 3) + 3 * ((y % 3) + 3 * (z % 3))
/-- the place reached from v by the step with the bits t (1, 2, 4 = the three directions; 8 = one tick) -/
def add (v t : Nat) : Nat := vid (v % 3 + t % 2) (v / 3 % 3 + t / 2 % 2) (v / 9 + t / 4 % 2)
def perms : List (List Nat) := (List.range 4).flatMap fun a => (List.range 4).flatMap fun b => (List.range 4).flatMap fun c => (List.range 4).filterMap fun d => if a != b && a != c && a != d && b != c && b != d && c != d then some [2^a, 2^b, 2^c, 2^d] else none
/-- the store in four directions. l = the 189 edges (across, at the middle of a tick), T = the ticks -/
def store4 (l T : FloatArray) : Float := Id.run do
  let mut total := 0.0; let mut seen : Array Bool := Array.mkArray (27 * 256) false
  for v in [0:27] do for P in perms do
    let c := (P.foldl (fun (a : Array Nat) x => a.push (a.back! + x)) #[0])   -- the five places of the cell, as bits
    let dist := fun (i j : Nat) =>   -- the squared length between two of them, i < j
      let p := add v (c[i]! % 8); let q := add v (c[j]! % 8); let d := (c[j]! - c[i]!) % 8
      let time := fun (k r : Nat) => (if c[k]! ≥ 8 then 0.5 else -0.5) * T.get! r
      let x := if d == 0 then 0.0 else l.get! (7 * p + d - 1); let t := time j q - time i p; x * x + t * t
    let D := (Array.range 5).map fun i => (Array.range 5).map fun j => if i < j then dist i j else if j < i then dist j i else 0.0
    for i in [0:5] do for j in [i+1:5] do for k in [j+1:5] do
      let rest := (List.range 5).filter fun x => x != i && x != j && x != k; let m := rest[0]!; let n := rest[1]!
      let g := fun (x y : Nat) => (D[i]![x]! + D[i]![y]! - D[x]![y]!) / 2
      let det := g j j * g k k - g j k * g j k
      let s := fun (x y : Nat) => g x y - (g x j * (g k k * g y j - g j k * g y k) + g x k * (g j j * g y k - g j k * g y j)) / det
      let area := Float.sqrt det / 2
      total := total - area * Float.acos (s m n / Float.sqrt (s m m * s n n))
      let name := (add v (c[i]! % 8)) * 256 + (c[j]! - c[i]!) * 16 + (c[k]! - c[j]!)
      if !seen[name]! then seen := seen.set! name true; total := total + 2 * pi * area
  return total
/-- the store of `RATIO.md`: from the six cells of four places in each cube -/
def store3 (l T : FloatArray) : Float := Id.run do
  let mut gap : FloatArray := ⟨Array.mkArray 189 (2 * pi)⟩
  for v in [0:27] do for P in [[1,2,4],[1,4,2],[2,1,4],[2,4,1],[4,1,2],[4,2,1]] do
    let c := (P.foldl (fun (a : Array Nat) x => a.push (a.back! + x)) #[0])
    let e := fun (i j : Nat) => 7 * add v c[i]! + (c[j]! - c[i]!) - 1
    let D := (Array.range 4).map fun i => (Array.range 4).map fun j => if i == j then 0.0 else let x := l.get! (if i < j then e i j else e j i); x * x
    for i in [0:4] do for j in [i+1:4] do
      let rest := (List.range 4).filter fun x => x != i && x != j; let m := rest[0]!; let n := rest[1]!
      let g := fun (x y : Nat) => (D[i]![x]! + D[i]![y]! - D[x]![y]!) / 2
      let s := fun (x y : Nat) => g x y - g x j * g y j / g j j
      gap := gap.set! (e i j) (gap.get! (e i j) - Float.acos (s m n / Float.sqrt (s m m * s n n)))
  return (List.range 189).foldl (fun t i => t + (T.get! (i / 7) + T.get! (add (i / 7) (i % 7 + 1))) / 2 * l.get! i * gap.get! i) 0
def main (args : List String) : IO Unit := do
  let size := 1.0 / Float.ofNat (args.head!.toNat!)
  let flat := (Array.range 189).map fun i => let t := i % 7 + 1; Float.sqrt (Float.ofNat (t % 2 + t / 2 % 2 + t / 4))
  let mut g := mkStdGen 4; let mut P : Array Float := #[]; let mut X : Array Float := #[]
  for _ in [0:27] do let (r, g') := randNat g 0 2000; g := g'; P := P.push (size * (Float.ofNat r / 1000 - 1))
  for _ in [0:189] do let (r, g') := randNat g 0 2000; g := g'; X := X.push (size * (Float.ofNat r / 1000 - 1))
  let ticks := fun (P : Array Float) => (⟨P.map fun f => 1 - f⟩ : FloatArray)
  let edges := fun (P X : Array Float) (s x : Float) => (⟨(Array.range 189).map fun (i : Nat) => (flat[i]! : Float) * ((1.0 : Float) + s * (P[i / 7]! + P[add (i / 7) (i % 7 + 1)]!) / 2 + x * X[i]!)⟩ : FloatArray)
  let T := ticks P
  IO.println s!"F at most {size}. Flat, no F: store {store4 (edges P X 0 0) ⟨Array.mkArray 27 1.0⟩}. All in parts of {size}²:"
  for (s, x) in [(0.0, 0.0), (1.0, 0.0), (0.0, 1.0), (1.0, 1.0)] do
    let l := edges P X s x
    IO.println s!"  edges stretched by {s} F and by {x} times chance: with ticks {store4 l T / (size * size)}, by RATIO.md {store3 l T / (size * size)}"
  let d := 1e-4
  let slope := fun (s : Float) => (Array.range 189).map fun f => let l := edges P X s 0; (store4 (l.set! f (l.get! f + d)) T - store4 (l.set! f (l.get! f - d)) T) / (2 * d) / size
  if args.length > 1 then
    let far := [0.0, 0.5, 0.9, 1.0, 1.1].map fun s => (s, (slope s).foldl (fun m x => max m x.abs) 0)
    IO.println s!"farthest from rest, edges stretched by s F: {far}"
    let zero := Array.mkArray 27 0.0; let h := 0.01
    let at' := fun (p : Nat) (a : Float) (q : Nat) (b : Float) => let Q := (zero.set! p a); let Q := Q.set! q (Q[q]! + b); - store4 (edges Q X 1 0) (ticks Q)
    let rule := fun (q : Nat) => (at' 0 h q h - at' 0 h q (-h) - at' 0 (-h) q h + at' 0 (-h) q (-h)) / (4 * h * h)
    IO.println s!"the rule left for F: the place itself {rule 0}; a neighbour along a direction {rule 1}, {rule 3}, {rule 9}; across a square {rule 4}, {rule 10}; across a cube {rule 13}; two steps apart as (1,2) {rule 7}"
