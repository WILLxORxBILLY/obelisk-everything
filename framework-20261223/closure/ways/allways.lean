/- All ways, counted one by one, on a small net of six links: s-u, u-t, s-v, v-w, w-t, u-w. T is told at s and taken out at t; at every other place what comes in goes out. Each link's reading is a count of N pieces, + 1 or - 1.
   allways.bin : for some N and T the mean of all ways, the commonest way, the way with the least squares, and how far a single way strays from the mean. -/
def lf (n : Nat) : Float := Id.run do { let mut s := 0.0; for i in [1:n+1] do { s := s + Float.log i.toFloat }; return s }
def main : IO Unit := do
  -- with a = s-u, b = u-w free: u-t = a - b, s-v = v-w = T - a, w-t = T - a + b
  for (N, T) in ([(4, 2), (10, 2), (10, 6), (40, 4), (40, 24), (200, 20), (200, 120), (1000, 100), (1000, 600)] : List (Nat × Int)) do
    let F := (Array.range (N+1)).map lf; let lc := fun (g : Int) => if g.natAbs > N || (g + N) % 2 != 0 then none else let k := ((g + N)/2).toNat; some (F[N]! - F[k]! - F[N-k]!)
    let T' : Int := T; let mut Z := 0.0; let mut m := Array.mkArray 6 0.0; let mut sq := Array.mkArray 6 0.0; let mut top := -1e300; let mut best : Array Int := #[]; let top0 := 6 * (F[N]! - 2 * F[N/2]!)
    for i in [0:N+1] do for j in [0:N+1] do
      let a : Int := 2*i - N; let b : Int := 2*j - N; let g : Array Int := #[a, a-b, T'-a, T'-a, T'-a+b, b]
      let l := g.foldl (fun (s : Option Float) x => match s, lc x with | some s, some y => some (s + y) | _, _ => none) (some 0.0)
      match l with
      | none => pure ()
      | some l => if l > top + 1e-9 then { top := l; best := g }
                  let w := Float.exp (l - top0); Z := Z + w; for q in [0:6] do { let x := Float.ofInt g[q]!; m := m.modify q (· + w*x); sq := sq.modify q (· + w*x*x) }
    let mean := m.map (· / Z); let sd := (Array.range 6).map fun q => Float.sqrt (sq[q]!/Z - mean[q]!*mean[q]!)
    -- least squares: minimise a^2 + (a-b)^2 + 2 (T-a)^2 + (T-a+b)^2 + b^2 : 5a - 2b = 3T, -2a + 3b = -T
    let t := (Float.ofInt T); let a := (9*t - 2*t)/11; let b := (-5*t + 6*t)/11; let ls := #[a, a-b, t-a, t-a, t-a+b, b]
    let r := fun (x : Float) => Float.round (x*1000) / 1000
    let off := (Array.range 6).foldl (fun (s : Float) q => max s ((mean[q]! - ls[q]!).abs)) 0
    IO.println s!"N {N}, told {T}: least squares {ls.map r}; mean of all ways {mean.map r}; commonest {best}; mean off by at most {Float.round (off/t*1e6)/1e4} % of what is told; a single way strays by {(sd.map r)}"
