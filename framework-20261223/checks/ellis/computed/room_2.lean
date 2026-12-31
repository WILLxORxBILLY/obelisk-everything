/- Births by room. All old places are alike, one new place between each two. The way from old to old grows as L = e^(H t) from 1 to 2. The new place takes the content u = (t / T)^p of it, T = log 2 / H, and the old one the rest, L - u. h = 1. How much energy is left for each new place in the end, beside the least share? The new place begins with the content u0. -/
def pi : Float := 3.141592653589793
def run (H p u0 : Float) : Float := Id.run do
  let T := Float.log 2 / H; let ks := 24; let mut sum := 0.0
  for kk in [0:ks] do
    let c := Float.cos (pi * (kk.toFloat + 0.5) / ks.toFloat / 2)
    let u := fun (t : Float) => (t / T) ^ p
    let least := fun (s m1 m2 : Float) => -- pace² of the two swings, and their forms (weights taken in)
      let a := 2*s/m1; let d := 2*s/m2; let b := -2*s*c/Float.sqrt (m1*m2); let h := (a + d)/2; let r := Float.sqrt ((a - d)*(a - d)/4 + b*b)
      let w1 := h + r; let w2 := (a*d - b*b)/w1
      let nrm := Float.sqrt (b*b + (w1 - a)*(w1 - a)); (w1, w2, b/nrm, (w1 - a)/nrm)
    let t0 := T * u0 ^ (1/p); let L0 := Float.exp (H*t0); let m1 := L0 - u0; let (w1, w2, e1, e2) := least (2/L0) m1 u0
    let mut en := 0.0
    for sol in [0, 1, 2, 3] do
      let w := Float.sqrt (if sol < 2 then w1 else w2); let (x, y) := if sol < 2 then (e1, e2) else (-e2, e1)
      let mut f1 := if sol % 2 == 0 then x / Float.sqrt m1 / Float.sqrt (2*w) else 0; let mut f2 := if sol % 2 == 0 then y / Float.sqrt u0 / Float.sqrt (2*w) else 0
      let mut p1 := if sol % 2 == 1 then x * Float.sqrt m1 * Float.sqrt (w/2) else 0; let mut p2 := if sol % 2 == 1 then y * Float.sqrt u0 * Float.sqrt (w/2) else 0
      let mut t := t0
      while t < T do
        let dt := min (0.05 * Float.sqrt (u t) ) (T - t + 1e-12)
        let s := 2 / Float.exp (H*t); p1 := p1 - dt/2*2*s*(f1 - c*f2); p2 := p2 - dt/2*2*s*(f2 - c*f1)
        let tm := t + dt/2; let um := u tm; f1 := f1 + dt*p1/(Float.exp (H*tm) - um); f2 := f2 + dt*p2/um
        t := t + dt
        let s := 2 / Float.exp (H*t); p1 := p1 - dt/2*2*s*(f1 - c*f2); p2 := p2 - dt/2*2*s*(f2 - c*f1)
      en := en + p1*p1/2 + p2*p2/2 + (f1*f1 + f2*f2 - 2*c*f1*f2)
    let (w1, w2, _, _) := least 1 1 1
    sum := sum + en - (Float.sqrt w1 + Float.sqrt w2)/2
  return sum / ks.toFloat
def main : IO Unit := do
  for p in [1.0, 2.0, 3.0, 4.0] do for u0 in [1e-2, 1e-3, 1e-4] do
    let mut line := ""
    for H in [0.3, 0.1, 0.03, 0.01] do line := line ++ s!" H = {H}: {run H p u0};"
    IO.println s!"content as time^{p}, from {u0}:{line}"
