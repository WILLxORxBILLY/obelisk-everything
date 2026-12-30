/- A closed space of equal cells grows, tick after tick, by one rule: the store area * gap in four directions, with the ticks counted with the opposite sign, less matter M times the length of its line.
Between two ticks each cell is a block: the cell with edges l0 below, l1 above, t higher. All angles are taken from the corners of the block, by the normals of its walls. Matter sits at the squared distance q l² from the middle of a cell: q = 0 the middle, q = 3/8 the places.
For each new tick l1 is found from the rule for the tick alone (a small change of t costs nothing). Then it is tested whether the rule for the edges holds as well (a small change of the l in between costs nothing). -/
def pi : Float := 3.141592653589793
/-- corners of the cell with edge 1, about its middle -/
def corner (i : Nat) : Float × Float × Float := let s := 1 / Float.sqrt 8; match i with | 0 => (s, s, s) | 1 => (s, -s, -s) | 2 => (-s, s, -s) | _ => (-s, -s, s)
/-- the normal of the wall through the places i, j, k, from three of its corners below and one above; the last number is the one along the ticks; length 1 with the opposite sign for ticks -/
def normal (i j k : Nat) (l0 l1 t : Float) : Array Float := Id.run do
  let p := fun (i : Nat) (l h : Float) => let (x, y, z) := corner i; #[l * x, l * y, l * z, h]
  let a := p i l0 0; let d := fun (b : Array Float) => (Array.range 4).map fun m => b[m]! - a[m]!
  let u := d (p j l0 0); let v := d (p k l0 0); let w := d (p i l1 t)
  let det := fun (r : List Nat) => let x := r[0]!; let y := r[1]!; let z := r[2]!
    u[x]! * (v[y]! * w[z]! - v[z]! * w[y]!) - u[y]! * (v[x]! * w[z]! - v[z]! * w[x]!) + u[z]! * (v[x]! * w[y]! - v[y]! * w[x]!)
  let n := #[det [1,2,3], - det [0,2,3], det [0,1,3], det [0,1,2]]   -- the sign of the last one turned: ticks count with the opposite sign
  let len := Float.sqrt (n[0]! * n[0]! + n[1]! * n[1]! + n[2]! * n[2]! - n[3]! * n[3]!)
  let out := n[0]! * a[0]! + n[1]! * a[1]! + n[2]! * a[2]!
  let s := (if out > 0 then 1 else -1) / len
  return n.map (· * s)
/-- the angle at the edge 2-3 between the walls 1,2,3 and 0,2,3; and how far a wall leans over (its angle with the upright, as a boost) -/
def angles (l0 l1 t : Float) : Float × Float :=
  let a := normal 1 2 3 l0 l1 t; let b := normal 0 2 3 l0 l1 t
  (Float.acos (-(a[0]! * b[0]! + a[1]! * b[1]! + a[2]! * b[2]! - a[3]! * b[3]!)), Float.asinh a[3]!)
/-- the store of one block of ticks, for the space with C cells, N edges, n cells round an edge. No matter yet. -/
def store (C N : Float) (l0 l1 t : Float) : Float :=
  let (th, ph) := angles l0 l1 t
  let strip := (l0 + l1) / 2 * Float.sqrt (t * t - (l1 - l0) * (l1 - l0) / 8)
  let tri := Float.sqrt 3 / 4 * (l1 * l1 - l0 * l0)
  2 * pi * N * strip - C * (6 * strip * th + 4 * tri * ph)
def main (args : List String) : IO Unit := do
  let h := 1e-5
  let th0 := Float.acos (1/3)
  let (a, b) := angles 1 1.03 0.1; let x := 0.3
  IO.println s!"one block, x = 0.3: angle from the corners {a}, by the formula {Float.acos ((8 + x*x) / (24 - x*x))}; lean {b}, by the formula {Float.atanh (x / Float.sqrt 24)}"
  let steps := args.head!.toNat!
  for (C, N, n) in [(5.0, 10.0, 3.0), (16.0, 24.0, 4.0), (600.0, 720.0, 5.0)] do
    let M := N * (2 * pi - n * th0)     -- so that the largest edge is 1
    let ds := fun (l0 l1 t : Float) => (store C N l0 l1 (t * (1 + h)) - store C N l0 l1 (t * (1 - h))) / (2 * h * t)
    let test := (ds 1 1.03 0.1) / (N * (2 * pi - n * a) * 1.015 * 0.1 / Float.sqrt (0.01 - 0.0009 / 8))
    IO.println s!"{C} cells: rule for the tick against edges * gap * change of the strip: {test}"
    let ar := (Float.pow (C / (6 * Float.sqrt 2 * 2 * pi * pi)) (1/3))    -- the radius of the sphere with the same content, for edge 1
    for (q, name) in [(0.0, "in the middle of the cells"), (0.375, "at the places")] do
      let t := 1.0 / Float.ofNat steps
      let rule := fun (l0 l1 : Float) => ds l0 l1 t - M * t / Float.sqrt (t * t - q * (l1 - l0) * (l1 - l0))
      let full := fun (l0 l1 : Float) => store C N l0 l1 t - M * Float.sqrt (t * t - q * (l1 - l0) * (l1 - l0))
      let mut l := 1.0; let mut worst := 0.0; let mut worst2 := 0.0; let mut before := 1.0; let mut k := 0; let mut going := true; let mut line := ""
      let mut marks := [0.95, 0.9, 0.7, 0.5, 0.3, 0.2]
      let mut lo := l; let mut speed := 0.0
      while going && k < 20 * steps do
        -- find the next l below: the rule for the tick changes sign
        let top := Float.sqrt (8.0/3.0) * t * 0.999999   -- faster than this the lines of the places are no ticks any more
        let f0 := rule l (l - speed * t * 0.999); let mut a := speed * t * 0.999; let mut b := a; let mut found := false
        if k == 0 then a := 1e-9
        let fa := if k == 0 then rule l (l - a) else f0
        for i in [1:201] do if !found then
          let c := a + (top - a) * (Float.ofNat i / 200) * (Float.ofNat i / 200)
          if fa * rule l (l - c) < 0 then b := c; found := true
        if !found then going := false else
          for _ in [0:60] do let c := (a + b) / 2; if fa * rule l (l - c) < 0 then b := c else a := c
          let nl := l - (a + b) / 2
          if k > 0 then
            let r := ((full before (l + h) - full before (l - h)) + (full (l + h) nl - full (l - h) nl)) / (2 * h) / (M * t)
            if l > 0.7 then worst := max worst r.abs else if l > 0.4 then worst2 := max worst2 r.abs
          before := l; speed := (l - nl) / t; l := nl; k := k + 1; lo := l
          match marks with
          | m :: rest => if l < m then
              marks := rest
              line := line ++ s!" {m}: {ar * speed / Float.sqrt (1 - q * speed * speed)} ({Float.sqrt (1 / m - 1)});"
          | [] => going := false
      IO.println s!"  matter {name}: smallest edge reached {lo} of the largest, after {k} ticks. Rule for the edges broken by at most {worst} down to size 0.7, {worst2} from there to 0.4. How fast the radius changes at size (beside: Friedmann):{line}"
