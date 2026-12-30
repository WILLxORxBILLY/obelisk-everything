/- Empty cells that hold something. The space of 600 equal cells (`blocks.lean`), with matter in the middle of the cells. The store of one block of ticks: area * gap - L * content - matter * its line. Units: the matter is such that Friedmann's A is 1; L = 1, so the smooth law is a'² = 1/a + a²/3 - 1.
First: it grows from a = 0.3 by the rule for the ticks. Then: the rule in which only such changes are compared that leave the content of each block as it is. L is not in that rule. The start alone is given, and the number L that comes out is read off as the run goes on. -/
def pi : Float := 3.141592653589793
def C : Float := 600
def N : Float := 720
/-- the angle between two walls, and the lean of a wall, for a block that grows by x per tick (`Expand.wall_angle`, checked there from the corners) -/
def angles (x : Float) : Float × Float := (Float.acos ((8 + x * x) / (24 - x * x)), Float.atanh (x / Float.sqrt 24))
def store (l0 l1 t : Float) : Float :=
  let x := (l1 - l0) / t; let (th, ph) := angles x
  let strip := (l0 + l1) / 2 * Float.sqrt (t * t - (l1 - l0) * (l1 - l0) / 8)
  2 * pi * N * strip - C * (6 * strip * th + Float.sqrt 3 * (l1 * l1 - l0 * l0) * ph)
def content (l0 l1 t : Float) : Float := C * Float.sqrt 2 / 12 * t * (l0*l0*l0 + l0*l0*l1 + l0*l1*l1 + l1*l1*l1) / 4
def radius : Float := Float.pow (C / (6 * Float.sqrt 2 * 2 * pi * pi)) (1/3)
def M : Float := 6 * pi * pi
def smooth (L a : Float) : Float := Float.sqrt (1 / a + L * a * a / 3 - 1)
def main (args : List String) : IO Unit := do
  let t := 1.0 / Float.ofNat args.head!.toNat!; let h := 1e-5
  let e := 1e-3 * t   -- the small change of an edge, small beside a tick
  let dt := fun (f : Float → Float → Float → Float) (l0 l1 : Float) => (f l0 l1 (t * (1 + h)) - f l0 l1 (t * (1 - h))) / (2 * h * t)
  let next := fun (L l : Float) => Id.run do   -- the rule for the ticks: area * gap - L content = matter
    let f := fun (x : Float) => dt store l (l + x * t) - L * dt content l (l + x * t) - M
    let mut a := 0.0; let mut b := Float.sqrt (8.0/3.0) * 0.9999
    for _ in [0:60] do let c := (a + b) / 2; if f c < 0 then a := c else b := c
    return l + (a + b) / 2 * t
  IO.println "1. Empty cells hold L = 1. How fast the radius changes (beside: the smooth law), and whether that goes up or down:"
  let mut l := 0.3 / radius; let mut out := ""; let mut at_ := [0.5, 0.8, 1.0, 1.145, 1.5, 2.0, 2.5, 3.0]; let mut on := true; let mut old := 0.0
  while on do
    let nl := next 1 l; let v := (nl - l) / t * radius
    match at_ with
    | m :: rest => if l * radius > m then at_ := rest; out := out ++ s!" {m}: {v} ({smooth 1 m}) {if v > old then "up" else "down"};"
    | [] => on := false
    old := v; l := nl
  IO.println out
  IO.println "2. Only changes that leave each content as it is. The number L that comes out, at the sizes 0.31, 0.5, 1, 1.5, 2, 2.5:"
  for start in [0.0, 0.5, 1.0, 2.0] do
    let mut l0 := 0.3 / radius; let mut l1 := next start l0; let mut line := ""; let mut marks := [0.31, 0.5, 1.0, 1.5, 2.0, 2.5]; let mut going := true; let mut k := 0
    while going && k < 40 * args.head!.toNat! do
      k := k + 1
      -- the store with matter; its change with l at fixed content
      let full := fun (a b : Float) => store a b t - M * t
      let up := (full l0 (l1 + e) - full l0 (l1 - e)) / (2 * e) - (dt store l0 l1 - M) / dt content l0 l1 * (content l0 (l1 + e) t - content l0 (l1 - e) t) / (2 * e)
      let g := fun (l2 : Float) => up + (full (l1 + e) l2 - full (l1 - e) l2) / (2 * e) - (dt store l1 l2 - M) / dt content l1 l2 * (content (l1 + e) l2 t - content (l1 - e) l2 t) / (2 * e)
      let d := l1 - l0; let mut a := l1 + d - 30 * t * t; let mut b := l1 + d + 30 * t * t
      let ga := g a
      for _ in [0:50] do let c := (a + b) / 2; if ga * g c > 0 then a := c else b := c
      let l2 := (a + b) / 2
      if l2 < l1 then going := false; line := line ++ s!" (turns at {l1 * radius})"
      match marks with
      | m :: rest => if l1 * radius > m then marks := rest; line := line ++ s!" {(dt store l1 l2 - M) / dt content l1 l2};"
      | [] => going := false
      l0 := l1; l1 := l2
    IO.println s!"  start with the speed of L = {start}: {line}"
