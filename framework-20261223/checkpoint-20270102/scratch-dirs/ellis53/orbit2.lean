/- A thing goes round a heavy body. Ticks are shorter by F = g / r there, and lengths longer by as much. From two places in a row the next one is found by one demand only: a small change of the place in between costs nothing. The length of a piece from x to y, with T ticks: sqrt ((1 - F)² T² - (1 + F)² |y - x|²), F the mean of both ends. With b: a tick is as long as 1 - F + b F².
Printed: how far the nearest point moves on in each round, in parts of 2 pi g / p. Einstein's law: 3. -/
structure V where (x : Float) (y : Float)
def sub (a b : V) : V := ⟨a.x - b.x, a.y - b.y⟩
def n2 (a : V) : Float := a.x * a.x + a.y * a.y
def len (g T k q : Float) (a b : V) : Float :=   -- k = how much lengths stretch, in parts of F
  let f := (g / Float.sqrt (n2 a) + g / Float.sqrt (n2 b)) / 2
  let t := 1 - f + q * f * f   -- q = the number b
  Float.sqrt (t * t * T * T - (1 + k * f) * (1 + k * f) * n2 (sub b a))
def next (g T k q : Float) (a b : V) : V := Id.run do
  let r := Float.sqrt (n2 b); let s := -g / (r * r * r)     -- slope of F at b = s * b
  let fa := g / Float.sqrt (n2 a); let fb := g / r
  let f := (fa + fb) / 2; let L := len g T k q a b; let d := sub b a
  let c := -((1 - f + q * f * f) * (1 - 2 * q * f) * T * T + k * (1 + k * f) * n2 d) / 2 / L
  let w := (1 + k * f) * (1 + k * f) / L
  -- what the piece a b gives, for a small change of b
  let px := c * s * b.x - w * d.x; let py := c * s * b.y - w * d.y
  let mut y : V := ⟨2 * b.x - a.x, 2 * b.y - a.y⟩
  for _ in [0:12] do
    let fy := g / Float.sqrt (n2 y); let f := (fb + fy) / 2; let L := len g T k q b y; let e := sub y b
    let c := -((1 - f + q * f * f) * (1 - 2 * q * f) * T * T + k * (1 + k * f) * n2 e) / 2 / L
    let w := (1 + k * f) * (1 + k * f) / L
    y := ⟨b.x - (px + c * s * b.x) / w, b.y - (py + c * s * b.y) / w⟩
  return y
def main (args : List String) : IO Unit := do
  let g := 1.0; let T := args.head!.toNat!.toFloat; let pi := 3.141592653589793
  for (rp, ecc) in [(1000.0, 0.2), (3000.0, 0.2)] do
    for (k, bb) in [(1.0, 0.0), (1.0, 0.5), (0.0, 0.0)] do
      let p := rp * (1 + ecc)
      let v := Float.sqrt (g * (1 + ecc) / rp)
      let mut a : V := ⟨rp, 0⟩
      let mut b : V := ⟨rp - T * T * g / (rp * rp) / 2, v * T⟩
      let mut ang := 0.0; let mut rounds := 0; let mut first := 0.0; let mut last := 0.0; let mut rl := 0.0; let mut worst := 0.0; let mut steps := 0
      while rounds < 4 do
        let c := next g T k bb a b
        -- does a small change of b cost nothing? (checked now and then)
        if steps % 1000 == 7 then
          let h := 0.01
          let q := fun (u : V) => len g T k bb a u + len g T k bb u c
          worst := max worst (max ((q ⟨b.x + h, b.y⟩ - q ⟨b.x - h, b.y⟩) / (2 * h)).abs ((q ⟨b.x, b.y + h⟩ - q ⟨b.x, b.y - h⟩) / (2 * h)).abs)
        let da := Float.atan2 (a.x * b.y - a.y * b.x) (a.x * b.x + a.y * b.y)
        let ra := Float.sqrt (n2 a); let rb := Float.sqrt (n2 b); let rc := Float.sqrt (n2 c)
        ang := ang + da
        if rb <= ra && rb < rc && steps > 10 then
          -- the nearest point, between the steps: a parabola through three r
          let off := (ra - rc) / (2 * (ra - 2 * rb + rc))
          let at_ := ang + off * da
          if rounds == 0 then first := at_
          last := at_; rounds := rounds + 1; rl := rb
        a := b; b := c; steps := steps + 1
      let adv := (last - first) / 3 - 2 * pi
      IO.println s!"nearest {rp}, lengths stretch by {k} F, b = {bb}: {steps} steps; nearest again {rl}; moves on by {adv} in each round = {adv / (2 * pi * g / p)} parts of 2 pi g / p. A small change costs at most {worst}"
  -- a thing let go at rest
  let mut a : V := ⟨1000, 0⟩; let mut b : V := ⟨1000 - T * T / 2 / 1e6, 0⟩; let mut n := 1
  while b.x > 500 do
    let c := next g T 1 0 a b; a := b; b := c; n := n + 1
  let r0 := 1000.0; let newton := Float.sqrt (r0 * r0 * r0 / (2 * g)) * (Float.acos (Float.sqrt 0.5) + 0.5)
  IO.println s!"let go at rest at 1000: at 500 after {n.toFloat * T} ticks (Newton: {newton})"
