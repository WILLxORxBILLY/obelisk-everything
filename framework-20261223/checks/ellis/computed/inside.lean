/- Past the edge. Shells of equal triangles follow each other in ticks. Each cell is a triangle with edge l and a length a along the tube. Only the store is given, with ticks counted with the opposite sign: area * gap at the lines of the places, and area * (change of the leaning) at the edges of the triangles. All angles are taken from the corners of the blocks. Each new shell: its ticks from one demand (a small change of a costs nothing), its a from another (a small change of the line of a place costs nothing). Then the third is tested (a small change of l).
v = triangles at a place; for v above 5 a mean, as in `shells.lean`. -/
def pi : Float := 3.141592653589793
structure V3 where (x : Float) (y : Float) (t : Float)
def sub (a b : V3) : V3 := ⟨a.x - b.x, a.y - b.y, a.t - b.t⟩
def dot (a b : V3) : Float := a.x * b.x + a.y * b.y - a.t * b.t     -- ticks with the opposite sign
def normal (a b : V3) : V3 :=                                        -- orthogonal to both, in that sense, length 1
  let c : V3 := ⟨a.y * b.t - a.t * b.y, a.t * b.x - a.x * b.t, -(a.x * b.y - a.y * b.x)⟩
  let n := Float.sqrt (dot c c); ⟨c.x / n, c.y / n, c.t / n⟩
def corner (l h : Float) (k : Nat) : V3 := let a := 2 * pi * Float.ofNat k / 3; ⟨l / Float.sqrt 3 * Float.cos a, l / Float.sqrt 3 * Float.sin a, h⟩
/-- a block from edge l to edge m, with the line of a place d ticks long: the angle between two walls, and the leaning of a wall -/
def angles (l m d : Float) : Float × Float :=
  let r := (m - l) / Float.sqrt 3; let h := Float.sqrt (d * d + r * r)
  let wall := fun (i j : Nat) => normal (sub (corner l 0 j) (corner l 0 i)) (sub (corner m h i) (corner l 0 i))
  let a := wall 0 1; let b := wall 1 2
  let out := dot a (sub (corner l 0 0) ⟨0, 0, 0⟩)
  (Float.acos (-(dot a b)), Float.asinh (if out > 0 then a.t else -a.t))
/-- the store of one block, for each place of a shell -/
def store (v l m d a b : Float) : Float := let (w, f) := angles l m d; (a + b) / 2 * d * (2 * pi - v * w) - v * (b * m - a * l) * f
def main (args : List String) : IO Unit := do
  let step := 1.0 / args.head!.toNat!.toFloat
  let (w, f) := angles 1 0.8 0.3; let q := 0.2 / Float.sqrt 3 / 0.3
  IO.println s!"one block: angle from the corners {w}, by the formula {Float.acos ((2 + 3*q*q) / (4 + 3*q*q))}; leaning {f}, by the formula {-(Float.asinh (q / Float.sqrt (4 + 3*q*q)))}"
  for v in [3.0, 4.0, 5.0, 5.9, 5.99] do
    let w0 := Float.sqrt ((4 * Float.cos (2*pi/v) - 2) / (3 * (Float.cos (2*pi/v) - 1)))
    let q0 := 0.01 * w0   -- start close by the edge: shells shrink at 1/100 of the speed that they widen with in flat space
    let mut l0 := 1.0; let mut l1 := 1 - step * step; let mut d0 := (l0 - l1) / Float.sqrt 3 / q0
    let mut a0 := 1.0; let mut a1 := 1.0
    let mut k := 0; let mut lg0 := 0.0; let mut r0 := 0.0; let mut lgw := 0.0; let mut rw := 0.0; let mut third := 0.0; let mut own := 0.0; let mut going := true; let mut lastq := q0; let mut lasta := 1.0
    while going && k < 200000 do
      -- the next shell: smaller by a part that shrinks with the distance to the end
      let (w0, _) := angles l0 l1 d0; let c := (l0 + l1) / 2 * (2 * pi - v * w0)
      let lend := c / (2 * pi)
      let l2 := l1 - step * (l1 - lend) * (min (Float.ofNat (k + 1) / 200) 1)
      if l1 - lend < 1e-3 * lend then going := false else
        let rule := fun (d1 : Float) => (store v l0 l1 d0 a0 1 - store v l0 l1 d0 a0 0) + (store v l1 l2 d1 1 0 - store v l1 l2 d1 0 0)
        let r := (l1 - l2) / Float.sqrt 3
        let mut lo := r / (lastq * 3); let mut hi := r / (lastq * 0.3)
        let rl := rule lo
        for _ in [0:55] do let m := (lo + hi) / 2; if rl * rule m > 0 then lo := m else hi := m
        let d1 := (lo + hi) / 2; let h := 1e-4 * d1
        let p := fun (x y : Float) => (store v l1 l2 (d1 + h) x y - store v l1 l2 (d1 - h) x y) / (2 * h)
        let a2 := -a1 * p 1 0 / p 0 1
        let q := r / d1
        if k > 0 then
          let e := 1e-4 * (l1 - l2)
          let g := fun (x : Float) => store v l0 x d0 a0 a1 + store v x l2 d1 a1 a2
          third := max third ((g (l1 + e) - g (l1 - e)) / (2 * e) / (v * a1 * 2 * pi)).abs
        let (w1, _) := angles l1 l2 d1
        let lg := (l1 + l2) / 2 * (2 * pi - v * w1); let ra := (a1 + a2) / 2 / q
        if k == 2 then lg0 := lg; r0 := ra
        if k > 2 then lgw := max lgw (lg / lg0 - 1).abs; rw := max rw (ra / r0 - 1).abs
        own := own + d1; lastq := q; lasta := a2
        l0 := l1; l1 := l2; d0 := d1; a0 := a1; a1 := a2; k := k + 1
    let c := lg0; let edge := c / (2 * pi - v * pi / 3); let R := edge / Float.sqrt 3 / w0   -- the size of the edge, from the middle to a place, as flat space has it
    IO.println s!"v = {v}: {k} shells past the edge. length * gap changes by at most {lgw}; a / speed by {rw}; third demand off by {third}. Last shell: {l1 / edge} of the edge (end by the law: {1 - v / 6}); a is {lasta / a0 * lasta} and speed {lastq}; own ticks from the edge on, beside its size: {own / R}"
  -- a thing let go at rest at the shell l = 4 edge, v = 5: own ticks and far ticks till the tick there is n
  let v := 5.0; let w0 := Float.sqrt ((4 * Float.cos (2*pi/v) - 2) / (3 * (Float.cos (2*pi/v) - 1)))
  let c := 2 * pi - v * pi / 3      -- edge at l = 1
  let tick := fun (l : Float) => Id.run do   -- n from length * gap = c
    let mut lo := 0.0; let mut hi := 1.0
    for _ in [0:60] do let m := (lo + hi) / 2; let u := m * m * w0 * w0; if l * (2 * pi - v * Float.acos ((2 - 3*u) / (4 - 3*u))) > c then lo := m else hi := m
    return (lo + hi) / 2
  let e := tick 4; let mut out := ""
  let mut own := 0.0; let mut far := 0.0; let mut s := 1.0; let mut marks := [0.1, 0.01, 0.001, 0.0001]
  -- l = 1 + 3 s², s from 1 down
  let ds := 1e-4
  let mut y := 1.0
  for i in [0:200000] do
    let _ := i
    -- l - 1 = 3 y² (1) near the start use the root as well
    let y2 := y * (1 - ds)
    let l := 1 + 3 * ((y + y2) / 2) ^ (2 : Float); let dl := 3 * (y * y - y2 * y2)
    let n := tick l
    if n < e then
      let dt := dl / Float.sqrt 3 / w0 / Float.sqrt (e * e - n * n)
      own := own + dt; far := far + dt * e / (n * n)
    y := y2; s := n
    match marks with
    | m :: rest => if n < m then marks := rest; out := out ++ s!" tick {m}: own {own}, far {far};"
    | [] => break
  let _ := s
  IO.println s!"let go at rest at 4 times the edge (tick {e} there), 12 places on a shell:{out}"
