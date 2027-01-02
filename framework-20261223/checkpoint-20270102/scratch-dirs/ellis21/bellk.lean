/- Bell's number if a bracket counts to the power k and each port is brought to the whole by itself. Best over directions, a grid of angles. -/
def E' (k t : Float) : Float := let c := (Float.cos t).abs.pow k; let s := (Float.sin t).abs.pow k; (c - s) / (c + s)
def main : IO Unit := do
  let N := 360; let pi := 3.14159265358979
  for k in [1.0, 1.5, 1.998, 2.0, 2.002, 3.0, 4.0] do
    let at' := 4.0 * E' k (pi / 8)
    let mut best := 0.0
    -- a at 0; a', b, b' on the grid
    for i in [0:N/4] do for j in [0:N/4] do for l in [0:N/4] do
      let A := i.toFloat * pi / (N.toFloat / 4) ; let b := j.toFloat * pi / (N.toFloat / 4); let c := l.toFloat * pi / (N.toFloat / 4)
      let s := E' k b + E' k c + E' k (A - b) - E' k (A - c)
      if s > best then best := s
    IO.println s!"power {k}: S at the usual directions {at'}, best on the grid {best}"
