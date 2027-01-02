/- Two directions, plain net. new = half the sum of the four neighbours, less the old. Where is the front along a row, and where along a diagonal? And how many walks of n steps end at a place? -/
def main : IO Unit := do
  let n := 440; let c := 220; let T := 180
  let mut old : FloatArray := FloatArray.mkEmpty (n*n)
  for i in [0:n] do for j in [0:n] do
    let x := i.toFloat - c.toFloat; let y := j.toFloat - c.toFloat; let r2 := x*x + y*y
    old := old.push (if r2 < 1600 then Float.exp (-r2 / 32) else 0)
  -- first tick: at rest (half a step)
  let half := fun (u v : FloatArray) (s : Float) => Id.run do
    let mut w := v
    for i in [1:n-1] do for j in [1:n-1] do let p := i*n+j; w := w.set! p (s * (0.5 * (u.get! (p-1) + u.get! (p+1) + u.get! (p-n) + u.get! (p+n))) - (if s == 1 then v.get! p else 0))
    return w
  let mut now := half old old 0.5; let mut o := old
  for _ in [1:T] do let nw := half now o 1; o := now; now := nw
  let mut a := 0.0; let mut ra := 0; let mut b := 0.0; let mut rb := 0
  for d in [60:200] do
    let u := (now.get! ((c+d)*n+c)).abs; if u > a then a := u; ra := d
    if d < 180 then let v := (now.get! ((c+d)*n+c+d)).abs; if v > b then b := v; rb := d
  IO.println s!"after {T} ticks: front along a row at {ra} (height {a}); along the diagonal at {rb.toFloat * Float.sqrt 2} (height {b}); speed 1/√2 gives {T.toFloat / Float.sqrt 2}. Reach: row {T}, diagonal {T.toFloat / Float.sqrt 2}; height at 160 on the row {(now.get! ((c+160)*n+c)).abs}"
  let lf := fun (m : Nat) => (List.range m).foldl (fun s i => s + Float.log (i.toFloat + 1)) 0
  let walks := fun (m : Nat) (x y : Nat) => lf m - lf ((m+x+y)/2) - lf ((m-x-y)/2) + (lf m - lf ((m+x-y)/2) - lf ((m+y-x)/2))
  for m in [100, 400, 1600] do
    let e := fun (x y : Nat) => walks m 0 0 - walks m x y
    IO.println s!"{m} steps: log of (walks to the start / walks to the place): place (50,0) {e 50 0}, (30,40) {e 30 40}; round would be alike, {2500 / m.toFloat}; by whole width 50 against 70"
