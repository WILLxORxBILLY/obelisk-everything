/- Does the edge shine? News on a row of places that runs through the edge of a hole. h = 1: each swing of the empty row has the same least share, as in its state of rest.
Space flows inward at the speed V(x), and V = 1 at the edge x = 0, with slope - k there. The hole is made between the ticks 0 and 40.
A wave that arrives far out is followed back to the time before the hole. What it has of the wrong sign there is the number of quanta that it brings. -/
def pi : Float := 3.141592653589793
def switch (t : Float) : Float := if t ≤ 0 then 0 else if t ≥ 40 then 1 else let y := t / 40; y * y * y * (10 - 15 * y + 6 * y * y)
def v0 : Float := 0.3
def flow (k x t : Float) : Float := v0 + switch t * (1 - v0) * (1 - Float.tanh (k * x / (1 - v0)))      -- 1 at the edge
def step (k h t : Float) (x : FloatArray) : FloatArray := Id.run do
  let mut x := x
  for i in [0:x.size] do
    let y := x.get! i; let m := y - h / 2 * flow k y t
    x := x.set! i (y - h * flow k m (t + h / 2))
  return x
/-- a small push of the waves by their neighbours; w = one over the length of the link to the right -/
def kick (h : Float) (w f p : FloatArray) : FloatArray := Id.run do
  let mut p := p; let n := f.size; let mut left := w.get! n * f.get! 0
  for i in [0:n] do
    let right := if i + 1 < n then w.get! i * (f.get! (i+1) - f.get! i) else -(w.get! i * f.get! i)
    p := p.set! i (p.get! i + h * (right - left)); left := right
  return p
def drift (h : Float) (u p f : FloatArray) : FloatArray := Id.run do
  let mut f := f
  for i in [0:f.size] do f := f.set! i (f.get! i + h * u.get! i * p.get! i)
  return f
/-- links and cells for the falling row: w (one over link), u (one over cell); the last entry of w is the link at the left end -/
def fallW (x : FloatArray) : FloatArray × FloatArray := Id.run do
  let n := x.size; let mut w := FloatArray.mkEmpty (n+1); let mut u := FloatArray.mkEmpty n
  for i in [0:n] do
    let r := if i + 1 < n then x.get! (i+1) - x.get! i else 1
    let l := if i > 0 then x.get! i - x.get! (i-1) else r
    w := w.push (1 / r); u := u.push (2 / (r + l))
  return (w.push 1, u)
/-- the row at rest: place i at x = i + 1/2 -/
def restW (k t : Float) (n : Nat) : FloatArray × FloatArray := Id.run do
  let f := fun (x : Float) => let v := switch t * (1 - Float.tanh (k * x)); 1 - v * v
  let mut w := FloatArray.mkEmpty (n+1); let mut u := FloatArray.mkEmpty n
  for i in [0:n] do w := w.push (f (i.toFloat + 1)); u := u.push (f (i.toFloat + 0.5))
  return (w.push 0, u)
/-- follow waves back from the tick T to the tick 0 -/
def back (rest : Bool) (k T dt : Float) (x : FloatArray) (ws : Array (FloatArray × FloatArray)) : Array (FloatArray × FloatArray) := Id.run do
  let steps := (T / dt + 0.5).floor.toUInt64.toNat; let h := -dt; let n := x.size
  let mut x := x; let mut ws := ws; let mut c := if rest then restW k T n else fallW x
  for j in [0:steps] do
    let t := T - j.toFloat * dt
    ws := ws.map fun (f, p) => (f, kick (h/2) c.1 f p)
    if rest then c := restW k (t + h/2) n else x := step k (h/2) t x; c := fallW x
    ws := ws.map fun (f, p) => (drift h c.2 p f, p)
    if rest then c := restW k (t + h) n else x := step k (h/2) (t + h/2) x; c := fallW x
    ws := ws.map fun (f, p) => (f, kick (h/2) c.1 f p)
  return ws
/-- swings of the empty row: both ends held (or the left end free, at rest) -/
def swings (rest : Bool) (f : FloatArray) : FloatArray := Id.run do
  let n := f.size; let mut out := FloatArray.mkEmpty n
  for q in [0:n] do
    let a := if rest then pi * (q.toFloat + 0.5) / (n.toFloat + 0.5) else pi * (q.toFloat + 1) / (n.toFloat + 1)
    -- sums with a turning pair of numbers
    let c := Float.cos a; let s := Float.sin a; let mut co := if rest then Float.cos (a/2) else c; let mut si := if rest then Float.sin (a/2) else s; let mut sum := 0.0
    for i in [0:n] do
      sum := sum + f.get! i * (if rest then co else si)
      let co2 := co * c - si * s; si := si * c + co * s; co := co2
    out := out.push (sum * Float.sqrt (2 / (if rest then n.toFloat + 0.5 else n.toFloat + 1)))
  return out
def pace (rest : Bool) (n q : Nat) : Float := 2 * Float.sin ((if rest then pi * (q.toFloat + 0.5) / (n.toFloat + 0.5) else pi * (q.toFloat + 1) / (n.toFloat + 1)) / 2)
def start (n left : Nat) : FloatArray := Id.run do
  let mut x := FloatArray.mkEmpty n
  for i in [0:n] do x := x.push (i.toFloat - left.toFloat)
  return x
def forward (k T dt : Float) (x : FloatArray) : FloatArray := Id.run do
  let mut x := x
  for j in [0:(T / dt + 0.5).floor.toUInt64.toNat] do x := step k dt (j.toFloat * dt) x
  return x
def zeros (n : Nat) : FloatArray := Id.run do
  let mut x := FloatArray.mkEmpty n
  for _ in [0:n] do x := x.push 0
  return x
/-- the number of quanta in a wave packet round the wave number q0 that is at xc at the tick T; and the number by Planck's law with the warmth k / 2π -/
def quanta (rest : Bool) (k q0 xc T dt : Float) : Float × Float := Id.run do
  let sg := q0 / 5; let left := if rest then 0 else 250; let n := left + (if rest then T + 5 / sg + 100 else 0.3 * T + xc + 5 / sg + 600).floor.toUInt64.toNat
  let x := if rest then start n 0 else forward k T dt (start n left)
  let mut m := 0
  for i in [0:n] do if (if rest then i.toFloat + 0.5 else x.get! i) < xc then m := i
  let v0 := if rest then 0 else v0; let mut fr := zeros n; let mut fi := zeros n; let mut pr := zeros n; let mut pi_ := zeros n; let mut pl := 0.0; let mut wt := 0.0
  for j in [0:81] do
    let q := q0 + (j.toFloat - 40) / 40 * 4 * sg; let g := Float.exp (-(q - q0) * (q - q0) / (4 * sg * sg)); let w := 2 * Float.sin (q / 2)
    let far := w - v0 * q; pl := pl + g * g * w / (Float.exp (2 * pi * far / k) - 1); wt := wt + g * g * w
    for i in [0:n] do
      let y := q * (i.toFloat - m.toFloat)
      if (i.toFloat - m.toFloat).abs < 5 / sg then
        let c := g * Float.cos y; let s := g * Float.sin y
        fr := fr.set! i (fr.get! i + c); fi := fi.set! i (fi.get! i + s); pr := pr.set! i (pr.get! i + w * s); pi_ := pi_.set! i (pi_.get! i - w * c)
  let r := back rest k T dt x #[(fr, pr), (fi, pi_)]
  let a := swings rest r[0]!.1; let b := swings rest r[0]!.2; let c := swings rest r[1]!.1; let d := swings rest r[1]!.2
  let mut good := 0.0; let mut wrong := 0.0
  for q in [0:n] do
    let w := pace rest n q      -- wave = a + i c, push = b + i d
    let g1 := w * a.get! q - d.get! q; let g2 := w * c.get! q + b.get! q; let w1 := w * a.get! q + d.get! q; let w2 := w * c.get! q - b.get! q
    good := good + (g1*g1 + g2*g2) / (2*w); wrong := wrong + (w1*w1 + w2*w2) / (2*w)
  return (wrong / (good - wrong), pl / wt)
/-- arguments: fall or rest, 1000 k, 10 × (pace beside k/2π), then ticks after the making of the hole at which the packet left the edge -/
def main (args : List String) : IO Unit := do
  let rest := args.head! == "rest"; let k := (args.get! 1).toNat!.toFloat / 1000; let z := (args.get! 2).toNat!.toFloat / 10; let v := if rest then 0 else v0
  let q0 := z * k / (2 * pi) / (1 - v); let xc := 5 * 5 / q0 + 60
  for a in args.drop 3 do
    let (n, p) := quanta rest k q0 xc (xc / (1 - v) + 40 + a.toNat!.toFloat) 0.2
    IO.println s!"{if rest then "places at rest" else "falling places"}, k = {k}, pace {z} × k/2π, left the edge {a} ticks after the hole was made: quanta {n}, by Planck {p}"
