/- The trace of the finest net. b = the length of a link. The news: 3 cos w = cos k1 + cos k2 + cos k3 (k for each link, w for each tick). Speeds are given in parts of the speed of long waves.
   1. How fast is a wave along a link, across a face, from corner to corner, and in the mean over all directions?
   2. A thing at the speed of long waves outruns the short ones and sheds news: loss = C G E² / (c³ b²) if the net itself sets the shortest wave. The number C is a mean over directions of (1 / 2π) ∫ d³q sin⁴ (angle) δ (q . n - √3 w (q)), q within the net's own waves (-π to π). This is the rule of Moore and Nelson (2001), with the net's own waves in it.
   3. What nature then says of b. -/
def pi : Float := 3.141592653589793
def pace (x y z : Float) : Float := 2 * Float.asin (Float.sqrt ((Float.sin (x/2) ^ 2 + Float.sin (y/2) ^ 2 + Float.sin (z/2) ^ 2) / 3))
def ways (n : Nat) : List (Float × Float × Float) := (List.range n).map fun i => let z := 1 - (2 * i.toFloat + 1) / n.toFloat; let r := Float.sqrt (1 - z*z); let p := 2.399963229728653 * i.toFloat; (r * Float.cos p, r * Float.sin p, z)
def main : IO Unit := do
  let r3 := Float.sqrt 3
  for (name, k) in [("20 links", 2*pi/20), ("10 links", 2*pi/10), ("4 links", pi/2), ("2 links", pi)] do
    let v := fun (a b c : Float) => let l := Float.sqrt (a*a + b*b + c*c); r3 * pace (k*a/l) (k*b/l) (k*c/l) / k
    let m := (ways 2000).foldl (fun s (a, b, c) => s + v a b c) (0:Float) / 2000
    IO.println s!"wave of {name}: along a link {v 1 0 0}, across a face {v 1 1 0}, corner to corner {v 1 1 1}, mean {m}; 1 - mean, beside k²/90: {1 - m}, {k*k/90}"
  -- C
  for (n, e) in [(48, 0.10), (64, 0.08)] do
    let mut c := 0.0; let dirs := ways 40; let h := 2 * pi / n.toFloat
    for i in [0:n] do for j in [0:n] do for l in [0:n] do
      let x := -pi + (i.toFloat + 0.5) * h; let y := -pi + (j.toFloat + 0.5) * h; let z := -pi + (l.toFloat + 0.5) * h
      let q2 := x*x + y*y + z*z; let w := r3 * pace x y z
      for (a, b, d) in dirs do
        let t := x*a + y*b + z*d
        if (t - w).abs < e then let s := 1 - t*t/q2; c := c + s*s / (2*e)
    IO.println s!"C = {c * h*h*h / (2*pi) / 40} (grid {n}, width {e})"
  -- nature. SI units
  let c := 2.998e8; let G := 6.674e-11; let hc := 1.9733e-16  -- GeV m
  let lP := 1.616e-35; let Mpc := 3.0857e22; let GeV := 1.602e-10
  -- light, if it is a number at the places: speed of a packet 1 - 3/2 (E/E2)², on the net in the mean 1 - k² b² / 30
  let E2 := 6.9e11; IO.println s!"light as a number at the places: b below {Float.sqrt 45 * hc / E2 * 1e27} × 10^-27 m"
  -- the news from 2017: slower than light by less than 3e-15, at 100 waves a second
  let k := 2 * pi * 100 / c; IO.println s!"news of 2017: b below {Float.sqrt (30 * 3e-15) / k} m"
  -- cosmic rays, if the size of one act sets the shortest wave (Kiyota and Yamamoto 2015, their rule 18): - A p² below 4e-16 (1e11 GeV / p)^(3/2) (1 Mpc / way)^(1/2), with A = - b²/45
  for (what, p, way) in [("whole", 1e11, 1.0), ("a tenth of it", 1e10, 1.0)] do
    IO.println s!"cosmic ray of 1e11 GeV, {way} Mpc, shedding as {what}: b below {Float.sqrt (45 * 4e-16 * Float.pow (1e11 / p) 1.5 / Float.sqrt way) / p * hc * 1e34} × 10^-34 m = {Float.sqrt (45 * 4e-16 * Float.pow (1e11 / p) 1.5 / Float.sqrt way) / p * hc / lP} Planck lengths"
  for way in [1.0, 100.0] do
    let b := lP / hc; let p := Float.pow (45 * 4e-16 * Float.pow 1e11 1.5 / Float.sqrt way / (b*b)) (1/3.5)
    IO.println s!"if b is Planck's length: rays that shed as a whole and came {way} Mpc end at {p / 1e11} × 10^20 eV"
  -- the other side: long links. The net sets the shortest wave
  for C in [0.14, 0.28, 0.56] do IO.println s!"C = {C}: a ray of 1e11 GeV over 1 Mpc arrives if b is above {Float.sqrt (C * G * (1e11 * GeV) * (Mpc / c) / (c*c*c)) * 1e11} × 10^-11 m"
