/- How many numbers of a wave are unseen, how many carry a store above nothing, how many below? For k directions: h has k (k + 1) / 2 numbers. The store of `Stretch.lean` with a = 1, for a wave with steps chosen by chance, as a table over these numbers. Its own values are found by turning (Jacobi), and sorted by sign. All own values are printed in parts of K². -/
def main : IO Unit := do
  let mut g := mkStdGen 5
  for k in [2, 3, 4, 5] do for trial in [0, 1, 2] do
    let mut K : Array Float := #[]
    for _ in [0:k] do let (r, g') := randNat g 1 1000; g := g'; K := K.push (2.0 * Float.sin (Float.ofNat r / 1000.0 * 1.5))
    let K2 := K.foldl (fun t x => t + x * x) 0
    let idx := (List.range k).flatMap fun i => (List.range k).filterMap fun j => if i ≤ j then some (i, j) else none
    let I := idx.toArray; let n := I.size
    let h := fun (t : Nat) (i j : Nat) => let (a, b) := I[t]!; if a == b then (if i == a && j == a then 1.0 else 0.0) else (if (i == a && j == b) || (i == b && j == a) then 1.0 / Float.sqrt 2 else (0.0 : Float))
    let sum := fun (f : Nat → Float) => (List.range k).foldl (fun t i => t + f i) 0
    let form := fun (s t : Nat) =>
      let hh := sum fun i => sum fun j => h s i j * h t i j
      let kk := sum fun j => (sum fun i => K[i]! * h s i j) * (sum fun i => K[i]! * h t i j)
      let kh := fun u => sum fun i => sum fun j => K[i]! * h u i j * K[j]!
      let tr := fun u => sum fun i => h u i i
      K2 * hh - 2 * kk + (kh s * tr t + kh t * tr s) - K2 * tr s * tr t
    let mut A : Array (Array Float) := (Array.range n).map fun s => (Array.range n).map fun t => form s t
    for _ in [0:60] do for p in [0:n] do for q in [p+1:n] do
      let apq := A[p]![q]!
      if Float.abs apq > 1e-14 then
        let th := 0.5 * Float.atan2 (2 * apq) (A[q]![q]! - A[p]![p]!); let c := Float.cos th; let s := Float.sin th
        for r in [0:n] do
          let x := A[r]![p]!; let y := A[r]![q]!; A := A.set! r ((A[r]!.set! p (c * x - s * y)).set! q (s * x + c * y))
        let rp := A[p]!; let rq := A[q]!
        A := A.set! p ((Array.range n).map fun r => c * rp[r]! - s * rq[r]!); A := A.set! q ((Array.range n).map fun r => s * rp[r]! + c * rq[r]!)
    let ev := (List.range n).map fun i => A[i]![i]! / K2
    let cnt := fun (f : Float → Bool) => (ev.filter f).length
    if trial == 0 then IO.println s!"  own values for {k}: {ev}"
    IO.println s!"{k} directions, {n} numbers: unseen or without store {cnt fun x => Float.abs x < 1e-9}, above nothing {cnt fun x => x > 1e-9}, below nothing {cnt fun x => x < -1e-9}"
