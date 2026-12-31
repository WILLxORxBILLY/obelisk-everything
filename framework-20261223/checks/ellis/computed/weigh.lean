/- What a body weighs, from the store of `shells.lean`: flat inside, matter m at each place of one shell l, and the next block found from the demand for the tick (change of the store = m). Is C = length × gap outside equal to √3 w0 m? -/
def pi : Float := 3.141592653589793
def ang (l m d : Float) : Float × Float × Float :=  -- at a lower edge, an upper edge, an edge outward
  let r := (m - l) / Float.sqrt 3; let w := r / d; let s := Float.asin ((m - l) / (2 * Float.sqrt 3) / Float.sqrt (d * d - (m - l) * (m - l) / 4))
  (pi / 2 + s, pi / 2 - s, Float.acos ((2 - 3*w*w) / (4 - 3*w*w)))
def main : IO Unit := do
  for v in [3.0, 4.0, 5.0, 5.9] do
    let co := Float.cos (2 * pi / v); let w0 := Float.sqrt ((4 * co - 2) / (3 * (co - 1)))
    let e := 1e-3; let flat := e / Float.sqrt 3 / w0
    let rule := fun (d : Float) => let (_, b0, c0) := ang (1 - e) 1 flat; let (a1, _, c1) := ang 1 (1 + e) d; v / 2 * (2 * pi - 2 * b0 - 2 * a1) + flat / 2 * (2 * pi - v * c0) + d / 2 * (2 * pi - v * c1)
    let mut out := ""
    for m in [0.01, 0.001] do
      let mut lo := flat * 0.9; let mut hi := flat * 1.5
      for _ in [0:60] do let c := (lo + hi) / 2; if rule c < m then lo := c else hi := c
      let (_, _, c1) := ang 1 (1 + e) lo
      out := out ++ s!" m = {m}: C / (√3 w0 m) = {(2 * pi - v * c1) / (Float.sqrt 3 * w0 * m)};"
    IO.println s!"v = {v}: rule in flat space {rule flat};{out}"
