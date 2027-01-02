/- Past the edge, with exact small changes. `inside.lean` takes them as differences of two stores that are almost alike. With many fine steps the rounding of numbers adds up there. Here the same store is used with the formulas for the angles (checked in `inside.lean` against the corners) and their exact slopes.
w = angle between two walls = 2 arcsin (1/√(4+3q²)), g = lean = arcsinh (q/√(4+3q²)), q = r/d = speed of shrinking. Store of a block, for each place: (a+b)/2 d (2π - v w) + v (b m - a l) g. -/
def pi : Float := 3.141592653589793
def w (q : Float) : Float := 2 * Float.asin (1 / Float.sqrt (4 + 3*q*q))
def g (q : Float) : Float := Float.asinh (q / Float.sqrt (4 + 3*q*q))
def w' (q : Float) : Float := -(6 * q) / ((4 + 3*q*q) * Float.sqrt (3 + 3*q*q))
def g' (q : Float) : Float := 2 / ((4 + 3*q*q) * Float.sqrt (1 + q*q))
def full : Float := Float.asinh (1 / Float.sqrt 3)      -- the lean where the lines of the places are light
def main (args : List String) : IO Unit := do
  let n := args.head!.toNat!; let step := 1.0 / n.toFloat
  IO.println s!"slopes against differences: {w' 0.7 - (w 0.70001 - w 0.69999) / 0.00002} {g' 0.7 - (g 0.70001 - g 0.69999) / 0.00002}"
  for v in [3.0, 4.0, 5.0, 5.9, 5.99] do
    let w0 := Float.sqrt ((4 * Float.cos (2*pi/v) - 2) / (3 * (Float.cos (2*pi/v) - 1)))
    -- the demand for a at shell l1: (d0 gap0 + d1 gap1) / 2 = v l1 (g1 - g0)
    let mut l1 := 1.0; let mut r0 := step * step / Float.sqrt 3; let mut d0 := r0 / (0.01 * w0); let mut a1 := 1.0
    l1 := 1 - step * step
    let mut k := 0; let mut lg0 := 0.0; let mut s0 := 0.0; let mut lgw := 0.0; let mut rw := 0.0; let mut going := true; let mut own := 0.0
    let lend := l1 * (2 * pi - v * w (0.01 * w0)) / (2 * pi)
    while going && k < 400000 do
      let q0 := r0 / d0
      let gap0 := 2 * pi - v * w q0
      let r := step * (l1 - lend) * (min ((k + 1).toFloat / n.toFloat) 1) / Float.sqrt 3; let l2 := l1 - r * Float.sqrt 3
      if l1 - lend < 1e-3 * lend then going := false else
        let rule := fun (q : Float) => (d0 * gap0 + r / q * (2 * pi - v * w q)) / 2 - v * l1 * (g q - g q0)   -- falls with q
        let mut lo := q0 * 0.5; let mut hi := q0 * 3
        for _ in [0:60] do let m := (lo + hi) / 2; if rule m > 0 then lo := m else hi := m
        let q := (lo + hi) / 2; let d := r / q
        -- the demand for the line of a place: slope of the store with d, at fixed r: q' = -q/d
        let p := fun (x y : Float) => (x + y) / 2 * (2 * pi - v * w q + v * q * w' q) - v * (y * l2 - x * l1) * g' q * q / d
        let a2 := -a1 * p 1 0 / p 0 1
        let lg := (l1 + l2) / 2 * (2 * pi - v * w q); let s := (a1 + a2) / 2 / q
        if k == 2 then lg0 := lg; s0 := s
        if k > 2 then lgw := max lgw (lg / lg0 - 1).abs; rw := max rw (s / s0 - 1).abs
        own := own + d; l1 := l2; r0 := r; d0 := d; a1 := a2; k := k + 1
    IO.println s!"v = {v}: {k} shells. length * gap changes by at most {lgw * 1e6} in a million; a / speed by {rw * 1e6} in a million"
  -- even steps, not fine: at which shell is there no next one?
  let v := 5.0; let ge := 2 * pi - v * pi / 3; let w0 := Float.sqrt ((4 * Float.cos (2*pi/v) - 2) / (3 * (Float.cos (2*pi/v) - 1)))
  for s in [0.1, 0.03, 0.01, 0.001, 0.0001] do
    let r := s / Float.sqrt 3; let mut l := 1 - s; let mut own := 0.0; let mut k := 1; let mut stop := false
    -- first block: from the edge, where the lean is nothing: d gap / 2 = v l g
    let f0 := fun (q : Float) => r / q * (2 * pi - v * w q) / 2 - v * 1 * g q
    let mut lo := 1e-6; let mut hi := 1e6
    for _ in [0:100] do let m := Float.sqrt (lo * hi); if f0 m > 0 then lo := m else hi := m
    let mut q0 := lo; own := r / q0
    while !stop do
      let left := v * l * (full - g q0) - r / q0 * (2 * pi - v * w q0) / 2     -- what is left for the next block; it needs more than nothing
      if left ≤ 0 then stop := true else
        let rule := fun (q : Float) => (r / q0 * (2 * pi - v * w q0) + r / q * (2 * pi - v * w q)) / 2 - v * l * (g q - g q0)
        lo := q0 * 0.1; hi := 1e9
        for _ in [0:110] do let m := Float.sqrt (lo * hi); if rule m > 0 then lo := m else hi := m
        q0 := lo; own := own + r / q0; l := l - s; k := k + 1
    -- scan: the rule for a next shell never reaches nothing, for any speed
    let mut least := 1e9; let mut q := 1e-4
    while q < 1e12 do let x := (r / q0 * (2 * pi - v * w q0) + r / q * (2 * pi - v * w q)) / 2 - v * l * (g q - g q0); least := min least x; q := q * 1.05
    IO.println s!"steps of {s} of the edge, 12 places: {k} shells, then no next one. Last shell {l} (C/2π = {ge / (2*pi)}); lean {g q0} of {full}; least of the rule over all speeds {least} > 0; own ticks {own}, bound {v * full / ge}"
  IO.println s!"far count for each factor 10 in the tick, 12 places: {2 * Float.log 10 * (v * 0.375 / Float.sqrt 0.75 * w0 * w0 / ge) / (Float.sqrt 3 * w0)}"
