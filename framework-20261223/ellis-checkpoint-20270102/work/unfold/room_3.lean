/- Births by room that open and close gently. As room.lean, but the new place takes the content u = e^(H (t - T)) s(t / T), s = 10 x^3 - 15 x^4 + 6 x^5. So it begins gently, and in the end it grows just as the old places do. How much energy is left for each new place? (In a row that grows evenly no energy is made, so what is left at T is there for good, but that it thins out.) -/
def pi : Float := 3.141592653589793
def run (H p step : Float) : Float := Id.run do
  let T := Float.log 2 / H; let ks := 24; let mut sum := 0.0
  for kk in [0:ks] do
    let c := Float.cos (pi * (kk.toFloat + 0.5) / ks.toFloat / 2)
    let u := fun (t : Float) => let x := t / T; Float.exp (H*(t - T)) * x*x*x*(10 - 15*x + 6*x*x)
    let least := fun (s m1 m2 : Float) => -- pace² of the two swings, and their forms (weights taken in)
      let a := 2*s/m1; let d := 2*s/m2; let b := -2*s*c/Float.sqrt (m1*m2); let h := (a + d)/2; let r := Float.sqrt ((a - d)*(a - d)/4 + b*b)
      let w1 := h + r; let w2 := (a*d - b*b)/w1
      let nrm := Float.sqrt (b*b + (w1 - a)*(w1 - a)); (w1, w2, b/nrm, (w1 - a)/nrm)
    let t0 := T * p; let L0 := Float.exp (H*t0); let u0 := u t0; let m1 := L0 - u0; let (w1, w2, e1, e2) := least (2/L0) m1 u0
    let mut en := 0.0
    for sol in [0, 1, 2, 3] do
      let w := Float.sqrt (if sol < 2 then w1 else w2); let (x, y) := if sol < 2 then (e1, e2) else (-e2, e1)
      let mut f1 := if sol % 2 == 0 then x / Float.sqrt m1 / Float.sqrt (2*w) else 0; let mut f2 := if sol % 2 == 0 then y / Float.sqrt u0 / Float.sqrt (2*w) else 0
      let mut p1 := if sol % 2 == 1 then x * Float.sqrt m1 * Float.sqrt (w/2) else 0; let mut p2 := if sol % 2 == 1 then y * Float.sqrt u0 * Float.sqrt (w/2) else 0
      let mut t := t0
      while t < T do
        let dt := min (step * Float.sqrt (u t)) (T - t + 1e-12)
        let s := 2 / Float.exp (H*t); p1 := p1 - dt/2*2*s*(f1 - c*f2); p2 := p2 - dt/2*2*s*(f2 - c*f1)
        let tm := t + dt/2; let um := u tm; f1 := f1 + dt*p1/(Float.exp (H*tm) - um); f2 := f2 + dt*p2/um
        t := t + dt
        let s := 2 / Float.exp (H*t); p1 := p1 - dt/2*2*s*(f1 - c*f2); p2 := p2 - dt/2*2*s*(f2 - c*f1)
      en := en + p1*p1/2 + p2*p2/2 + (f1*f1 + f2*f2 - 2*c*f1*f2)
    let (w1, w2, _, _) := least 1 1 1
    sum := sum + en - (Float.sqrt w1 + Float.sqrt w2)/2
  return sum / ks.toFloat
def main : IO Unit := do
  for (x0, step) in [(0.05, 0.05), (0.01, 0.05), (0.002, 0.05), (0.0004, 0.05), (0.0004, 0.02)] do
    let mut line := ""
    for H in [0.4, 0.2, 0.1, 0.05, 0.025] do line := line ++ s!" H = {H}: {(run H x0 step) * 1e6};"
    IO.println s!"begins at {x0} of the time, step {step}, in millionths:{line}"
