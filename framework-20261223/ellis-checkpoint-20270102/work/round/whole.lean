/- Whole-number rules in two directions, with two values at each place. F(t+1) = M F(t), M = a 2 × 2 matrix whose entries are whole-number sums over the place itself and its four neighbours, each weight -1, 0 or 1, with one step kind in each entry at most two terms. Keep the rules that stay bounded, and ask: do their waves all go with one speed for each kind (w = k.v + const), or is there any other? Bounded for all k means both eigenvalues have size 1 at each k. -/
def pi : Float := 3.141592653589793
structure C where (r : Float) (i : Float)
deriving Inhabited
def mul (a b : C) : C := ⟨a.r*b.r - a.i*b.i, a.r*b.i + a.i*b.r⟩
def add (a b : C) : C := ⟨a.r + b.r, a.i + b.i⟩
def sub (a b : C) : C := ⟨a.r - b.r, a.i - b.i⟩
def norm (a : C) : Float := Float.sqrt (a.r*a.r + a.i*a.i)
def root (a : C) : C := let n := norm a; let r := Float.sqrt (max 0 ((n + a.r)/2)); let i := Float.sqrt (max 0 ((n - a.r)/2)); ⟨r, if a.i < 0 then -i else i⟩
def steps : List (Int × Int) := [(0,0), (1,0), (-1,0), (0,1), (0,-1)]
/-- entries: nothing, one term, or two terms -/
def entries : List (List (Int × Int × Int)) :=
  let one := steps.flatMap fun (x, y) => [[(1, x, y)], [(-1, x, y)]]
  let two := (List.range 5).flatMap fun a => (List.range a).flatMap fun b => [(1,1), (1,-1), (-1,1), (-1,-1)].map fun (s, t) => [(s, steps[a]!), (t, steps[b]!)]
  [[]] ++ one ++ two
def val (e : List (Int × Int × Int)) (kx ky : Float) : C := e.foldl (fun s (c, x, y) => let p := kx * Float.ofInt x + ky * Float.ofInt y; add s ⟨Float.ofInt c * Float.cos p, Float.ofInt c * Float.sin p⟩) ⟨0, 0⟩
def ks : List (Float × Float) := [(0.31, 0.77), (1.13, 2.41), (2.9, 0.53), (0.05, 0.09), (3.0, 3.1), (1.7, -2.2), (0.0, 0.0), (3.14159265, 0.0), (2.2, 1.9)]
/-- trace and determinant; both eigenvalues of size 1: |det| = 1 and trace² / det is real and between 0 and 4 -/
def bounded (tr det : Float × Float → C) : Bool := ks.all fun k =>
  let t := tr k; let d := det k
  if (norm d - 1).abs > 1e-9 then false else let q := mul (mul t t) ⟨d.r, -d.i⟩; q.i.abs < 1e-9 && q.r > -1e-9 && q.r < 4 + 1e-9
def main : IO Unit := do
  let es := entries.toArray; let vals := es.map fun e => (ks.map fun (x, y) => val e x y).toArray
  let n := es.size; let mut good := 0; let mut straight := 0; let mut odd := 0
  -- det must have size 1 at every k; go through a, d and then b, c
  for a in [0:n] do for d in [0:n] do for b in [0:n] do for c in [0:n] do
    let mut ok := true; let mut qs : Array Float := #[]
    for k in [0:ks.length] do
      if ok then
        let det := sub (mul vals[a]![k]! vals[d]![k]!) (mul vals[b]![k]! vals[c]![k]!)
        if (norm det - 1).abs > 1e-9 then ok := false else
          let t := add vals[a]![k]! vals[d]![k]!; let q := mul (mul t t) ⟨det.r, -det.i⟩
          if q.i.abs > 1e-9 || q.r < -1e-9 || q.r > 4 + 1e-9 then ok := false else qs := qs.push q.r
    if ok then
      good := good + 1
      -- straight: half the difference of the two paces is a whole step times k (over 2) plus a fixed turn: test 4 cos² of it against all such
      let mut is := false
      for x in [0:9] do for y in [0:9] do for m in [0:12] do
        if !is then
          let fx := x.toFloat - 4; let fy := y.toFloat - 4
          is := ((List.range ks.length).all fun j => let (kx, ky) := ks[j]!; let z := Float.cos ((fx*kx + fy*ky)/2 + pi * m.toFloat / 12); (4*z*z - qs[j]!).abs < 1e-6)
      if is then straight := straight + 1 else odd := odd + 1
  IO.println s!"{n}^4 rules; bounded {good}; of these with straight waves only {straight}, others {odd}"
