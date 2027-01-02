/- The room inside the edge. For each far tick a cut along the tube at the shell l gains one row of cells: triangles × (area of a triangle) × a. l × gap is the same at every shell, and a = speed of shrinking beside the widening in flat space (`EDGE.md`). Sizes beside the edge; room beside (area of the edge) × (one far tick). -/
def pi : Float := 3.141592653589793
def main : IO Unit := do
  IO.println s!"smooth: {9.0 / 16 / Float.sqrt 3}, at 0.75 of the edge"
  for v in [3.0, 4.0, 5.0, 5.9, 5.99, 5.999] do
    let co := Float.cos (2 * pi / v); let w0 := Float.sqrt ((4 * co - 2) / (3 * (co - 1)))
    let ge := 2 * pi - v * pi / 3
    let room := fun (x : Float) =>  -- x = l beside the edge; gap = ge / x
      let th := (2 * pi - ge / x) / v; let c := Float.cos th   -- c = (2 + 3 q²) / (4 + 3 q²)
      let q := Float.sqrt ((4 * c - 2) / (3 * (1 - c))); x * x * q / w0
    let last := 1 - v / 6
    let mut best := 0.0; let mut at_ := 1.0; let mut going := true; let mut x := 0.9999
    while going && x > last * 1.0001 do
      let r := room x
      if r > best then best := r; at_ := x else going := false
      x := x - 1e-4 * (x - last)
    let least := if going then "it grows all the way to the end" else s!"first top {best} at {at_} of the edge"
    IO.println s!"v = {v}: last shell {last}; room at 3/4 of the edge {if last < 0.75 then room 0.75 else 0}; {least}; at 1.001 of the last shell {room (last * 1.001)}"
  -- nature: 27 Ωm² ΩΛ / (4 |Ωk|³), 1 is the border
  for k in [0.001, 0.005, 0.01, 0.1, 0.5] do IO.println s!"curving {k}: {27 * 0.31^(2:Float) * 0.69 / (4 * k^(3:Float))}"
