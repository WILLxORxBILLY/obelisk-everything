/- Ports made by firing with counts, by depth, and the best Bell number with them (both sides). -/
def det (a b : Nat × Nat) : Int := (a.1 : Int) * b.2 - a.2 * b.1
def g (a : Nat × Nat) : Nat × Nat := let d := Nat.gcd a.1 a.2; (a.1 / d, a.2 / d)
def dirf (a : Nat × Nat) : Float × Float := let u := a.1.toFloat; let v := a.2.toFloat; let n := u*u + v*v; ((u*u - v*v)/n, 2*u*v/n)
def main : IO Unit := do
  let mut w : List (Nat × Nat) := [(1,0),(0,1)]
  for n in [0:5] do
    let ports := (w.map g).eraseDups
    let ds := ports.map dirf
    -- best S = |a.(b+b')| + |a'.(b-b')| over directions and their opposites
    let mut best := 0.0
    for b in ds do for b' in ds do for s in [1.0, -1.0] do
      let p := (b.1 + s*b'.1, b.2 + s*b'.2); let m := (b.1 - s*b'.1, b.2 - s*b'.2)
      let x := ds.foldl (fun t a => max t (a.1*p.1 + a.2*p.2).abs) 0.0
      let y := ds.foldl (fun t a => max t (a.1*m.1 + a.2*m.2).abs) 0.0
      if x + y > best then best := x + y
    IO.println s!"depth {n}: counts {w.length}, ports {ports.length} {if n < 4 then toString ports else ""}, best S {best}"
    let new := (w.flatMap fun a => (w.filter fun b => (det a b) % 2 != 0).map fun b => (a.1+b.1, a.2+b.2)).eraseDups.filter (!w.contains ·)
    w := w ++ new
