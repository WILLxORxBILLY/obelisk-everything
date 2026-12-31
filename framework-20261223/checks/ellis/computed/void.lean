/- The share of the empty cells, h = 1: half a pace for each swing. -/
def pi : Float := 3.141592653589793
def main : IO Unit := do
  -- 1. the plain net in three directions: mean pace of a swing, for each place, link 1
  let mut line := ""
  for n in [20, 40, 80] do
    let mut s := 0.0
    let q := (List.range n).map fun i => let y := Float.sin (pi * (i.toFloat + 0.5) / n.toFloat / 2); y * y
    for a in q do for b in q do for c in q do s := s + 2 * Float.sqrt (a + b + c)
    line := line ++ s!" {s / (n*n*n).toFloat}"
  IO.println s!"mean pace in three directions, for grids of 20, 40, 80:{line}. Half of it is the share of a cell."
  -- 2. that net grows, and the places stay: energy of all swings × the link
  let n := 12; let dt := 0.02
  let mut out := ""
  let mut tot0 := 0.0; let mut tot := [0.0, 0.0, 0.0]
  for i in [0:n] do for j in [i:n] do for k in [j:n] do
    let f := fun (i : Nat) => let y := Float.sin (pi * (i.toFloat + 0.5) / n.toFloat / 2); y * y
    let many := if i == j && j == k then 1.0 else if i == j || j == k then 3.0 else 6.0
    let w := 2 * Float.sqrt (f i + f j + f k)
    let mut p1 := 1 / Float.sqrt (2*w); let mut q1 := 0.0; let mut p2 := 0.0; let mut q2 := Float.sqrt (w/2)
    tot0 := tot0 + many * w / 2
    let mut res : List Float := []
    for s in [0:15000] do
      let t := s.toFloat * dt; let a := 1 + 0.01 * t; let am := a + 0.005 * dt
      if s % 5000 == 4999 then res := res ++ [((q1*q1 + q2*q2) / (2*a*a*a) + a*w*w*(p1*p1 + p2*p2) / 2) * a * many]
      q1 := q1 - dt/2*a*w*w*p1; q2 := q2 - dt/2*a*w*w*p2
      p1 := p1 + dt*q1/(am*am*am); p2 := p2 + dt*q2/(am*am*am)
      let b := a + 0.01 * dt; q1 := q1 - dt/2*b*w*w*p1; q2 := q2 - dt/2*b*w*w*p2
    tot := (tot.zip res).map fun (x, y) => x + y
  for (x, a) in tot.zip [2.0, 3.0, 4.0] do out := out ++ s!" link {a}: {x / tot0};"
  IO.println s!"places stay, space grows: (energy of all swings × link), beside the start:{out}"
  -- 3. a row between two walls: what is left when the part for each link and the part for the ends are taken off
  for n in [9, 99, 999] do
    let x := pi / (2 * (n.toFloat + 1)); let s := (List.range n).foldl (fun s j => s + Float.sin ((j.toFloat + 1) * x)) 0
    let L := n.toFloat + 1
    IO.println s!"row of {L} links: energy {s}; less 2/π for each link and 1/2 for the ends, times the length: {(s - 2 / pi * L + 0.5) * L}; -π/24 = {-pi / 24}"
  -- 4. nature: how long a link must be, if places stay. Extra light may be at most 0.3 kinds of neutrino (0.3 × 0.227 of the light of the sky, 4.17e-14 J/m³)
  let hc := 3.1615e-26; let most := 0.3 * 0.2271 * 4.17e-14
  IO.println s!"places stay: link at least {Float.sqrt (Float.sqrt (1.194 * hc / most))} m, for one kind of swing"
