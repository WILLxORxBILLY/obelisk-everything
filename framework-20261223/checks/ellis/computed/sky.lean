/- How much does the way of a ray through the net matter? A ray at nearly the speed of long waves sheds news in a very narrow cone, so only the lag along its own way n counts: 1 - k² f(n) in the square of the speed, with f = Σ n_i⁴ / 12 - 1/36. The mean of f is 1/45, along a link it is 1/18, from corner to corner 0.
   1. Which part of the sky has which f?  2. Many rays: if N rays come from all over the sky, how small can the greatest f be?  3. What that makes of the limit for a link and of the end of the rays.  4. Long links: the number C of trace.lean for single ways. -/
def pi : Float := 3.141592653589793
def ways (n : Nat) : List (Float × Float × Float) := (List.range n).map fun i => let z := 1 - (2 * i.toFloat + 1) / n.toFloat; let r := Float.sqrt (1 - z*z); let p := 2.399963229728653 * i.toFloat; (r * Float.cos p, r * Float.sin p, z)
def f (n : Float × Float × Float) : Float := let q := fun (x : Float) => x*x*x*x; (q n.1 + q n.2.1 + q n.2.2) / 12 - 1/36
def pace (x y z : Float) : Float := 2 * Float.asin (Float.sqrt ((Float.sin (x/2) ^ 2 + Float.sin (y/2) ^ 2 + Float.sin (z/2) ^ 2) / 3))
def main : IO Unit := do
  let N := 200000; let a := ((ways N).map f).toArray.qsort (· < ·); let mean := a.foldl (· + ·) 0 / N.toFloat
  IO.println s!"mean of 45 f: {45 * mean}"
  -- limit for b goes as 1 / √f, the end of the rays as f^(-1/3.5); both beside the mean
  for q in [0.01, 0.05, 0.1, 0.25, 0.5, 0.75, 0.9, 0.99] do
    let x := a[(q * N.toFloat).toUInt64.toNat]!
    IO.println s!"{q} of the sky has 45 f below {45 * x}: limit {16.38 / Float.sqrt (45 * x)} Planck lengths; rays end at {Float.pow (45 * x) (-1/3.5)} of the mean end"
  for n in [1.0, 2.0, 5.0, 28.0] do
    let q := Float.pow 0.05 (1/n); let x := a[(q * N.toFloat).toUInt64.toNat]!
    IO.println s!"{n} rays from anywhere: 19 times out of 20 one of them has 45 f above {45 * x}: limit {16.38 / Float.sqrt (45 * x)} Planck lengths"
  let r3 := Float.sqrt 3
  for (name, d) in [("along a link", (1.0, 0.0, 0.0)), ("across a face", (1.0, 1.0, 0.0)), ("corner to corner", (1.0, 1.0, 1.0))] do
    let l := Float.sqrt (d.1*d.1 + d.2.1*d.2.1 + d.2.2*d.2.2); let (u, v, w) := (d.1/l, d.2.1/l, d.2.2/l)
    let n := 160; let e := 0.05; let h := 2 * pi / n.toFloat; let mut c := 0.0
    for i in [0:n] do for j in [0:n] do for k in [0:n] do
      let x := -pi + (i.toFloat + 0.5) * h; let y := -pi + (j.toFloat + 0.5) * h; let z := -pi + (k.toFloat + 0.5) * h
      let t := x*u + y*v + z*w
      if (t - r3 * pace x y z).abs < e then let s := 1 - t*t/(x*x + y*y + z*z); c := c + s*s / (2*e)
    IO.println s!"long links, {name}: C = {c * h*h*h / (2*pi)}"
