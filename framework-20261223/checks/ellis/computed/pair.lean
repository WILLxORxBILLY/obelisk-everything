/- Two bodies of one line each, d links apart, on a net of three directions. F at each place is the mean of its six neighbours', but for matter: 6 F - (sum of the neighbours) = m. F = 0 at the edge of a cube of (2 r + 1)³ places. What do both hold together, less what each holds by itself? Beside: - 1 / (4 pi d), and the same less what the edge does. -/
def main (args : List String) : IO Unit := do
  let r := args.head!.toNat!; let n := 2 * r + 1; let n2 := n * n
  let at_ := fun (x y z : Nat) => x * n2 + y * n + z
  let solve := fun (src : List (Nat × Float)) => Id.run do
    let mut f : FloatArray := FloatArray.mk (Array.mkArray (n * n * n) 0.0)
    let w := 2.0 / (1.0 + Float.sin (3.141592653589793 / Float.ofNat (n - 1)))
    for _ in [0:4 * n] do
      for x in [1:n-1] do for y in [1:n-1] do for z in [1:n-1] do
        let i := at_ x y z
        let mut m := 0.0
        if y == r && z == r then for (j, v) in src do if j == i then m := v
        let s := f.get! (i + 1) + f.get! (i - 1) + f.get! (i + n) + f.get! (i - n) + f.get! (i + n2) + f.get! (i - n2) + m
        f := f.set! i (f.get! i + w * (s / 6 - f.get! i))
    return f
  -- what all holds: sum m (1 - F) + 1/2 sum of (differences over the links)²
  let holds := fun (src : List (Nat × Float)) (f : FloatArray) => Id.run do
    let mut e := 0.0
    for (j, v) in src do e := e + v * (1 - f.get! j)
    for x in [0:n-1] do for y in [0:n-1] do for z in [0:n-1] do
      let i := at_ x y z; let a := f.get! i
      let p := f.get! (i + 1) - a; let q := f.get! (i + n) - a; let s := f.get! (i + n2) - a
      e := e + (p * p + q * q + s * s) / 2
    return e
  for d in [1, 2, 4, 6, 8] do
    let a := at_ (r - d / 2) r r; let b := at_ (r - d / 2 + d) r r
    let fa := solve [(a, 1)]; let fb := solve [(b, 1)]; let fab := solve [(a, 1), (b, 1)]
    let ea := holds [(a, 1)] fa; let eb := holds [(b, 1)] fb; let eab := holds [(a, 1), (b, 1)] fab
    let pi := 3.141592653589793
    IO.println s!"d = {d}: each alone {ea}, {eb}; both {eab}; less by {ea + eb - eab}; F of the one at the other {fa.get! b}; 1/(4 pi d) = {1 / (4 * pi * Float.ofNat d)}; each alone less than its line by {1 - ea} = half its own F {fa.get! a / 2}"
