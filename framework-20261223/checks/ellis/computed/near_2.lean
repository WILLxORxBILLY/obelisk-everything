/- Is there a sum of near places, other than none, that all far places are silent to? Near: the two ends of a link and all places that are next to both. For the plain net of cubes cut into six cells each (every place next to 14), on a closed box of 6 × 6 × 6, and for the three kinds of links. -/
def L : Nat := 6
def id3 (x y z : Nat) : Nat := (x % L) + L * ((y % L) + L * (z % L))
def next (a b : Nat) : Bool := Id.run do
  if a == b then return false
  let d := fun (s : Nat) => (b / s % L + L - a / s % L) % L
  let (x, y, z) := (d 1, d L, d (L*L))
  return (x ≤ 1 && y ≤ 1 && z ≤ 1) || ((x == 0 || x == L-1) && (y == 0 || y == L-1) && (z == 0 || z == L-1))
def main : IO Unit := do
  let n := L*L*L
  for (name, c) in [("edge of a cube", id3 1 0 0), ("across a face", id3 1 1 0), ("through the cube", id3 1 1 1)] do
    let ring := (List.range n).filter fun r => next 0 r && next c r; let near := [0, c] ++ ring
    let m := near.length; let mut quiet := 0
    for w in [1 : 1 <<< m] do
      let set := (List.range m).filterMap fun i => if (w >>> i) % 2 == 1 then near[i]? else none
      if (List.range n).all fun f => near.contains f || (set.filter (next f)).length % 2 == 0 then quiet := quiet + 1
    IO.println s!"link {name}: next {next 0 c}, ring of {ring.length}; sums of near places that all far places are silent to: {quiet} of {(1 <<< m) - 1}"
