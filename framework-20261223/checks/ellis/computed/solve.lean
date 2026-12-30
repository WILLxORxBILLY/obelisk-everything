/- The rule of neighbours, solved on a box of the plain net of 1, 2 or 3 directions. One unit of matter sits in the middle, and F = 0 on the edge of the box. Each place is set to the mean of its neighbours, again and again (with over-relaxation), until nothing moves. Prints F, and the step F(d) - F(d + 1) along one direction. The step belongs to the middle, d + 1/2. Prints also step * (d + 1/2)^(k - 1), and the power with which the step falls between d and 2 d. -/
def main (args : List String) : IO Unit := do
  let v := args.toArray.map String.toNat!
  let k := v[0]!; let h := v[1]!; let rounds := v[2]!
  let s := 2 * h + 1; let n := s ^ k; let deg := Float.ofNat (2 * k)
  let mid := (List.range k).foldl (fun t d => t + h * s ^ d) 0
  let steps := (Array.range k).map fun d => s ^ d
  let inside := (Array.range n).filter fun i => (List.range k).all fun d => let c := (i / s ^ d) % s; c > 0 && c + 1 < s
  let mut F : FloatArray := ⟨Array.mkArray n 0.0⟩
  let w := 2.0 / (1.0 + Float.sin (3.141592653589793 / Float.ofNat (2 * h)))
  let mut moved : Float := 1; let mut r := 0
  while moved > 1e-10 && r < rounds do
    moved := 0; r := r + 1
    for i in inside do
      let mut t : Float := if i == mid then 1.0 else 0.0
      for d in steps do t := t + F.get! (i - d) + F.get! (i + d)
      let x := F.get! i; let y := x + w * (t / deg - x)
      moved := max moved (Float.abs (y - x)); F := F.set! i y
  let at' := fun (d : Nat) => F.get! (mid + d)
  let step := fun (d : Nat) => at' d - at' (d + 1)
  IO.println s!"{k} directions, half side {h}, {r} rounds, last move {moved}"
  for d in [1, 2, 4, 8, 16] do if 2 * d + 1 < h then
    let m := Float.ofNat d + 0.5; let m2 := Float.ofNat (2 * d) + 0.5
    IO.println s!"  d = {d}: F = {at' d}, step = {step d}, step * (d + 1/2)^{k - 1} = {step d * Float.pow m (Float.ofNat (k - 1))}; from {d} to {2 * d} the step falls with the power {Float.log (step d / step (2 * d)) / Float.log (m2 / m)}"
