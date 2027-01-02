/- Whole things on a square net. At each place and for each of the four directions there is one thing or none. Beat: each goes one link on. Then, if just two meet head on and nothing else is there, the pair turns by a quarter (rule 1). Rule 2 for comparison: any two that meet are turned into any of the six pairs by chance, so the number is kept and the direction is not. Start: every seat is taken by chance 1/2, and round the middle all are taken. Where is the front of the mean of many runs, along a row and along a diagonal? -/
def main (args : List String) : IO Unit := do
  let rule := args.head!.toNat!; let n := 320; let c := 160; let T := 170; let runs := 60
  let mut s : UInt64 := 88172645463325252 + 977 * args.head!.toNat!.toUInt64
  let mut sum : FloatArray := ⟨Array.mkArray (n*n) 0⟩
  for _ in [0:runs] do
    let mut g : ByteArray := ByteArray.mkEmpty (n*n)
    for i in [0:n] do for j in [0:n] do
      s := s ^^^ (s <<< 13); s := s ^^^ (s >>> 7); s := s ^^^ (s <<< 17)
      let dx := i.toFloat - c.toFloat; let dy := j.toFloat - c.toFloat
      g := g.push (if dx*dx + dy*dy < 144 then 15 else ((s >>> 20) &&& 15).toUInt8)
    for _ in [0:T] do
      let mut h : ByteArray := ByteArray.mkEmpty (n*n)
      for i in [0:n] do
        let up := ((i + n - 1) % n) * n; let dn := ((i + 1) % n) * n; let me := i * n
        for j in [0:n] do
          let l := if j == 0 then n - 1 else j - 1; let r := if j + 1 == n then 0 else j + 1
          -- bit 1 goes down, 2 goes up, 4 goes right, 8 goes left
          let mut b := (g.get! (up + j) &&& 1) ||| (g.get! (dn + j) &&& 2) ||| (g.get! (me + l) &&& 4) ||| (g.get! (me + r) &&& 8)
          let two := b == 3 || b == 12 || b == 5 || b == 9 || b == 6 || b == 10
          if rule == 1 then b := (if b == 3 then 12 else if b == 12 then 3 else b)
          else if two then
            s := s ^^^ (s <<< 13); s := s ^^^ (s >>> 7); s := s ^^^ (s <<< 17)
            b := (#[3, 12, 5, 9, 6, 10] : Array UInt8)[((s >>> 20) % 6).toNat]!
          h := h.push b
      g := h
    for p in [0:n*n] do
      let b := (g.get! p).toNat; let many := b % 2 + b / 2 % 2 + b / 4 % 2 + b / 8 % 2
      sum := sum.set! p (sum.get! p + many.toFloat - 2)
  -- mean height in rings 4 wide, within 15 degrees of the rows, and of the diagonals
  let ring := fun (diag : Bool) => Id.run do
    let mut a : Array Float := Array.mkArray 40 0; let mut m : Array Float := Array.mkArray 40 0
    for i in [0:n] do for j in [0:n] do
      let x := (i.toFloat - c.toFloat).abs; let y := (j.toFloat - c.toFloat).abs; let r := Float.sqrt (x*x + y*y); let t := Float.atan2 (min x y) (max x y) * 180 / 3.141592653589793
      if r < 156 && (if diag then t > 30 else t < 15) then let k := (r / 4).floor.toUInt64.toNat; a := a.modify k (· + sum.get! (i*n+j)); m := m.modify k (· + 1)
    return (Array.range 39).map fun k => a[k]! / m[k]! / runs.toFloat
  let show_ := fun (a : Array Float) => Id.run do
    let mut best := 0; for k in [10:39] do if a[k]! > a[best]! || best < 10 then best := k
    return s!"highest beyond 40 links at {best * 4 + 2} ({a[best]!}); middle {a[1]!}; at 146: {a[36]!}"
  IO.println s!"rule {rule}, after {T} beats (speed 1/√2 gives {T.toFloat / Float.sqrt 2}). Rows: {show_ (ring false)}. Diagonals: {show_ (ring true)}"
