/- Halve only a part. In the closed plain net of 6 × 6 × 6 places (each next to 14) the inner 2 × 2 × 2 places become blocks of eight. All others stay whole. A new place is next to an old one that stayed whole if some new place would be next to it, had all been halved. How many pairs across the face read as before? -/
def next (n : Nat) (a b : Nat × Nat × Nat) : Bool := Id.run do
  let x := (b.1 + n - a.1) % n; let y := (b.2.1 + n - a.2.1) % n; let z := (b.2.2 + n - a.2.2) % n
  if x == 0 && y == 0 && z == 0 then return false
  return (x ≤ 1 && y ≤ 1 && z ≤ 1) || ((x == 0 || x + 1 == n) && (y == 0 || y + 1 == n) && (z == 0 || z + 1 == n))
def main : IO Unit := do
  let six := (List.range 6).flatMap fun x => (List.range 6).flatMap fun y => (List.range 6).map fun z => (x, y, z)
  let eight := fun (p : Nat × Nat × Nat) => [0,1].flatMap fun i => [0,1].flatMap fun j => [0,1].map fun k => (2*p.1+i, 2*p.2.1+j, 2*p.2.2+k)
  let inner := fun (p : Nat × Nat × Nat) => p.1 / 2 == 1 && p.2.1 / 2 == 1 && p.2.2 / 2 == 1
  let mut good := 0; let mut all := 0; let mut inside := 0; let mut allIn := 0
  for p in six do if inner p then for q in six do if p != q && next 6 p q then
    if inner q then
      let c := (eight p).foldl (fun s u => s + ((eight q).filter (next 12 u)).length) 0; allIn := allIn + 1; if c % 2 == 1 then inside := inside + 1
    else
      let c := ((eight p).filter fun u => (eight q).any (next 12 u)).length; all := all + 1; if c % 2 == 1 then good := good + 1
  IO.println s!"links inside the halved part that read right: {inside} of {allIn}; links across its face: {good} of {all}"
