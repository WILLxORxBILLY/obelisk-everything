/- How many acts stand between two acts, for clocks that move at different speeds? The plain net: each act is made of its neighbours one tick before (and of the old one two ticks before).
On a row: the count against (own time)² / 4. In three directions: the count against (own time)⁴, set to 1 for a clock at rest. Own time² = ticks² - 3 links² (waves go 1/√3 link in each tick). -/
def iabs (a : Int) : Int := Int.ofNat a.natAbs
def between3 (T x1 x2 x3 : Int) : Nat := Id.run do
  let mut n := 0
  for s in [0:T.toNat + 1] do
    let s : Int := s; let r := T - s
    for a in [0:(2 * s + 1).toNat] do
      let a : Int := (a : Int) - s
      let p := s - iabs a; let q := r - iabs (x1 - a)
      if q >= 0 then
        for b in [0:(2 * p + 1).toNat] do
          let b : Int := (b : Int) - p
          let c := p - iabs b; let d := q - iabs (x2 - b)
          if d >= 0 then
            let lo := max (-c) (x3 - d); let hi := min c (x3 + d)
            if hi >= lo then n := n + ((hi - lo) / 2 + 1).toNat
  return n
def between1 (T x : Int) : Nat := Id.run do
  let mut n := 0
  for s in [0:T.toNat + 1] do
    let s : Int := s; let r := T - s
    let lo := max (-s) (x - r); let hi := min s (x + r)
    if hi >= lo then n := n + ((hi - lo) / 2 + 1).toNat
  return n
def F (a : Int) : Float := Float.ofInt a
def main (args : List String) : IO Unit := do
  let T : Int := args.head!.toNat!
  IO.println s!"{T} ticks. On a row, count / (own time² / 4):"
  for x in [0, T/5*2/2*2, T*3/5/2*2, T*4/5/2*2, T*9/10/2*2] do
    IO.println s!"  {F x / F T} of the speed of light: {F (between1 T x)  / (F (T*T - x*x) / 4)}"
  let rest := F (between3 T 0 0 0) / Float.pow (F T) 4
  IO.println s!"Three directions, at rest: count / ticks⁴ = {rest} (what the net reaches: {1.0/48}; what light reaches: {3.141592653589793 / (144 * Float.sqrt 3)})"
  for (name, d1, d2, d3) in [("along an edge line", 1, 0, 0), ("along a diagonal", 1, 1, 1)] do
    let mut out := ""
    for k in [2, 4, 6, 8, 9] do
      -- the speed k/10 of light
      let v := F k / 10 * F T / 3 * (if d2 == 0 then Float.sqrt 3 else 1)
      let j : Int := Int.ofNat (Float.toUInt64 (v / 2 + 0.5)).toNat * 2
      let own2 := T * T - 3 * j * j * (d1 + d2 + d3)
      out := out ++ s!" {Float.sqrt (1 - F own2 / F (T*T))}: {F (between3 T (j*d1) (j*d2) (j*d3)) / (F own2 * F own2) / rest};"
    IO.println s!"  {name}, speed (in parts of light) and count / own time⁴, at rest = 1:{out}"
  let e : Int := T / 5 * 3 / 2 * 2
  IO.println s!"  {e} links along an edge line in {T} ticks: light needs {F e * Float.sqrt 3} ticks. Acts between: {between3 T e 0 0}"
