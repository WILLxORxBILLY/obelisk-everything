/- When does closed space fall back? The 600 cells of `hold.lean` (run 48): store, content and matter are copied from there. L = what an empty cell holds. From size 0.3 on, each step follows from the rule for the ticks alone. Argument: ticks for each unit of length. -/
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
  let dt := fun (f : Float → Float → Float → Float) (l0 l1 : Float) => (f l0 l1 (t * (1 + h)) - f l0 l1 (t * (1 - h))) / (2 * h * t)
  let rule := fun (L l x : Float) => dt store l (l + x * t) - L * dt content l (l + x * t) - M   -- nothing at the speed x that the rule asks for
  let run := fun (L : Float) => Id.run do   -- the size where it can go no further, or 0 if it passes size 6
    let mut l := 0.3 / radius
    while l * radius < 6 do
      if rule L l 0 ≥ 0 then return l * radius
      let mut a := 0.0; let mut b := Float.sqrt (8.0/3.0) * 0.9999
      for _ in [0:45] do let c := (a + b) / 2; if rule L l c < 0 then a := c else b := c
      l := l + (a + b) / 2 * t
    return 0.0
  for L in [0.0, 0.2, 0.4, 0.44, 0.45, 0.5, 1.0] do
    let r := run L; IO.println s!"L = {L}: {if r > 0 then s!"stops at size {r}" else "goes on past size 6"}"
  let mut lo := 0.3; let mut hi := 0.6
  for _ in [0:12] do let c := (lo + hi) / 2; if run c > 0 then lo := c else hi := c
  IO.println s!"border: {(lo + hi) / 2}; by the smooth law 1/(9 m²) with 2m = 1: {4.0 / 9}"
