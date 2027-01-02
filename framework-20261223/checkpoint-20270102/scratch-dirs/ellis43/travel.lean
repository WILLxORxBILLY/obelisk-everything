/- News of matter in a box of the net of three directions. F = 0 everywhere; at tick 0 one unit of matter appears in the middle and stays. Two rules: "wave": next = 2 * mean of the neighbours - before + matter / 3; "mean": next = mean of the neighbours + matter / 6. Both have the same F at rest (`FALL.md`). Prints, for places along a direction and along the diagonal, the tick at which F (the mean of two ticks that follow each other) first passes half of its value at rest, and F later on, against the value at rest. -/
def main (args : List String) : IO Unit := do
  let v := args.toArray.map String.toNat!
  let kind := v[0]!; let h := v[1]!; let ticks := v[2]!
  let s := 2 * h + 1; let n := s * s * s; let mid := h * (s * s + s + 1)
  let inside := (Array.range n).filter fun i => let x := i % s; let y := (i / s) % s; let z := i / (s * s); x > 0 && y > 0 && z > 0 && x + 1 < s && y + 1 < s && z + 1 < s
  let rest := fun (r : Float) => 1.0 / (4.0 * 3.141592653589793 * r)
  let probes : List (String × Nat × Float) := [("axis 4", mid + 4, 4), ("axis 8", mid + 8, 8), ("axis 12", mid + 12, 12), ("axis 16", mid + 16, 16),
    ("diagonal 3,3,3", mid + 3 * (s * s + s + 1), Float.sqrt 27), ("diagonal 6,6,6", mid + 6 * (s * s + s + 1), Float.sqrt 108), ("diagonal 9,9,9", mid + 9 * (s * s + s + 1), Float.sqrt 243)]
  let mut A : FloatArray := ⟨Array.mkArray n 0.0⟩; let mut B : FloatArray := ⟨Array.mkArray n 0.0⟩
  let mut half := probes.toArray.map fun _ => 0
  let mut first := probes.toArray.map fun _ => 0
  let mut late := probes.toArray.map fun _ => (0.0 : Float)
  for t in [1:ticks+1] do
    -- A = before, B = now; the new values go into A
    if kind == 0 then
      for i in inside do
        let m := (B.get! (i - 1) + B.get! (i + 1) + B.get! (i - s) + B.get! (i + s) + B.get! (i - s * s) + B.get! (i + s * s)) / 6.0
        A := A.set! i (2.0 * m - A.get! i + (if i == mid then 1.0 / 3.0 else 0.0))
    else
      for i in inside do
        let m := (B.get! (i - 1) + B.get! (i + 1) + B.get! (i - s) + B.get! (i + s) + B.get! (i - s * s) + B.get! (i + s * s)) / 6.0
        A := A.set! i (m + (if i == mid then 1.0 / 6.0 else 0.0))
    let C := A; A := B; B := C
    let mut j := 0
    for (_, i, r) in probes do
      let f := (A.get! i + B.get! i) / 2.0
      if first[j]! == 0 && B.get! i != 0.0 then first := first.set! j t
      if half[j]! == 0 && f > 0.5 * rest r then half := half.set! j t
      late := late.set! j (f / rest r)
      j := j + 1
  IO.println s!"{if kind == 0 then "wave" else "mean"}, half side {h}, {ticks} ticks"
  let mut j := 0
  for (name, _, r) in probes do
    IO.println s!"  {name} (distance {r}): first touched at tick {first[j]!}; half of the value at rest at tick {half[j]!} = {Float.ofNat half[j]! / r} per step of distance; at the end {late[j]!} of the value at rest"
    j := j + 1
