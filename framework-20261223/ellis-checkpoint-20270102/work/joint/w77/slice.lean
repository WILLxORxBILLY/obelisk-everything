/- As solve.lean, but for waves fixed in two directions, so that the reach is only along x. Solved outright, not step by step.
   slice.bin DIR N Y SOURCE REACH.. : Y = the turn for each link along y, in hundredths; REACH in hundredths of a coarse link, along x -/
def rd (b : ByteArray) (i : Nat) : Float := Id.run do { let mut n : UInt64 := 0; for j in [0:8] do { n := n ||| ((b.get! (8*i+j)).toUInt64 <<< (8*j).toUInt64) }; return Float.ofBits n }
abbrev FA := FloatArray
def zeros (n : Nat) : FA := ⟨Array.mkArray n 0⟩
def main (args : List String) : IO Unit := do
  let dir := args[0]!; let N := args[1]!.toNat!; let pi := 3.141592653589793; let qy : Float := 2.0*pi*(args[2]!.toNat!).toFloat/100.0; let src := args[3]!.toNat!; let nr := 648; let nk := 104
  let mut bs : Array ByteArray := #[]; for n in [0:N] do bs := bs.push (← IO.FS.readBinFile s!"{dir}/w{n}")
  if bs.any (·.size != 8*(2*(8*nr + nk*nr + 192) + 672*3 + 8)) then IO.println "a wave has another size"; return
  let oH := 2*8*nr; let oO := oH + 2*nk*nr; let oP := oO + 2*192; let oS := oP + 672*3; let pos := fun (r c : Nat) => rd bs[0]! (oP + 3*r + c)
  let ph := fun (d n : Nat) => let a : Float := d.toFloat * (2.0*pi*(n.toFloat+0.5)/N.toFloat + qy); (Float.cos a, Float.sin a)   -- one step: (1, 1, 0)
  let dist := fun (r d : Nat) => let x := pos r 0 - pos (648+src) 0 + d.toFloat; (x - N.toFloat * Float.round (x / N.toFloat)).abs
  for reach in (args.drop 4).map fun s => s.toNat!.toFloat/100 do
    let rows : Array (Nat × Nat) := ((List.range (nr*N)).filter fun z => dist (z % nr) (z / nr) > reach + 1e-9).toArray.map fun z => (z % nr, z / nr); let R := rows.size
    -- the columns: each open number of each wave, as seen outside; and what was told, with the least gap
    let mut cr : Array FA := #[]; let mut ci : Array FA := #[]; let mut gr := zeros R; let mut gi := zeros R; let mut all := 0.0
    for n in [0:N] do
      let b := bs[n]!; let c := (Array.range N).map fun d => ph d n
      for k in [0:nk] do
        let h : Array (Float × Float) := (Array.range nr).map fun r => (rd b (oH + 2*(k*nr+r)), rd b (oH + 2*(k*nr+r) + 1)); let s := 1 / Float.sqrt N.toFloat
        cr := cr.push ⟨rows.map fun (r, d) => s * ((c[d]!).1 * (h[r]!).1 - (c[d]!).2 * (h[r]!).2)⟩; ci := ci.push ⟨rows.map fun (r, d) => s * ((c[d]!).1 * (h[r]!).2 + (c[d]!).2 * (h[r]!).1)⟩
      let mut g : Array (Float × Float) := Array.mkArray nr (0,0)
      for j in [0:8] do let s := rd b (oS + j); let ar := s * rd b (oO + 2*(src*8+j)); let ai := - s * rd b (oO + 2*(src*8+j) + 1); for r in [0:nr] do let x := rd b (2*(j*nr+r)); let y := rd b (2*(j*nr+r) + 1); g := g.modify r fun t => (t.1 + x*ar - y*ai, t.2 + x*ai + y*ar)
      all := all + g.foldl (fun t z => t + z.1*z.1 + z.2*z.2) 0 / N.toFloat
      for i in [0:R] do let (r, d) := rows[i]!; let (x, y) := c[d]!; let (u, v) := g[r]!; gr := gr.set! i (gr.get! i + (x*u - y*v)/N.toFloat); gi := gi.set! i (gi.get! i + (x*v + y*u)/N.toFloat)
    let nn := fun (a b : FA) => Id.run do { let mut s := 0.0; for i in [0:a.size] do { s := s + a.get! i * a.get! i + b.get! i * b.get! i }; return s }
    let C := cr.size; let mut norms := (cr.zip ci).map fun (a, b) => nn a b; let mut used := Array.mkArray C false; let start := nn gr gi; let mut line := s!"source {src}, reach {reach} along x: {R} gaps to be nothing, {C} open numbers. Outside with the least gap {Float.sqrt start} of {Float.sqrt all}. What is left outside when directions down to this size are used:"; let mut next := 1e-1; let mut cnt := 0; let mut Rr : Array FA := #[]; let mut Ri : Array FA := #[]; let mut fr : Array Float := #[]; let mut fi : Array Float := #[]
    for _ in [0:C] do
      let mut m := 0.0; let mut p := 0; for k in [0:C] do if !used[k]! && norms[k]! > m then m := norms[k]!; p := k
      let size := Float.sqrt m
      while size < next && next > 1e-9 do line := line ++ s!"\n   {cnt} directions, size {next*1e9}e-9: left {Float.sqrt (nn gr gi / start)*1e9}e-9"; next := next / 10
      if size < 1e-9 then break
      cnt := cnt + 1; used := used.set! p true; let s := 1/size; let u : FA := ⟨cr[p]!.data.map (· * s)⟩; let v : FA := ⟨ci[p]!.data.map (· * s)⟩; cr := cr.set! p ⟨#[]⟩; ci := ci.set! p ⟨#[]⟩
      let take := fun (a b : FA) => Id.run do
        let mut x := 0.0; let mut y := 0.0; for i in [0:R] do { let c := u.get! i; let d := v.get! i; let e := a.get! i; let f := b.get! i; x := x + c*e + d*f; y := y + c*f - d*e }
        let mut a := a; let mut b := b; let mut n := 0.0; for i in [0:R] do { let c := u.get! i; let d := v.get! i; let e := a.get! i - (x*c - y*d); let f := b.get! i - (x*d + y*c); a := a.set! i e; b := b.set! i f; n := n + e*e + f*f }
        return (a, b, n, x, y)
      let mut rr := zeros C; let mut ri := zeros C; rr := rr.set! p size
      for k in [0:C] do if !used[k]! then
        let a := cr[k]!; let b := ci[k]!; cr := cr.set! k ⟨#[]⟩; ci := ci.set! k ⟨#[]⟩
        let (a, b, n, x, y) := take a b; cr := cr.set! k a; ci := ci.set! k b; norms := norms.set! k n; rr := rr.set! k x; ri := ri.set! k y
      Rr := Rr.push rr; Ri := Ri.push ri; let (a, b, _, x, y) := take gr gi; gr := a; gi := b; fr := fr.push (-x); fi := fi.push (-y)
    -- the smallest set of open numbers that does it: rows of R made upright (row . y = f), the last first
    let mut y2 := 0.0
    for i0 in [0:cnt] do
      let i := i0; let m := nn Rr[i]! Ri[i]!; let s := 1/Float.sqrt m; let u : FA := ⟨Rr[i]!.data.map (· * s)⟩; let v : FA := ⟨Ri[i]!.data.map (· * s)⟩; let p := fr[i]! * s; let q := fi[i]! * s; y2 := y2 + p*p + q*q
      for j in [i+1:cnt] do
        let a := Rr[j]!; let b := Ri[j]!; Rr := Rr.set! j ⟨#[]⟩; Ri := Ri.set! j ⟨#[]⟩
        let mut x := 0.0; let mut y := 0.0; for c in [0:C] do { x := x + a.get! c * u.get! c + b.get! c * v.get! c; y := y + b.get! c * u.get! c - a.get! c * v.get! c }   -- row j . conj row i
        let mut a := a; let mut b := b; for c in [0:C] do { let e := u.get! c; let f := v.get! c; a := a.set! c (a.get! c - (x*e - y*f)); b := b.set! c (b.get! c - (x*f + y*e)) }
        Rr := Rr.set! j a; Ri := Ri.set! j b; fr := fr.set! j (fr[j]! - (x*p - y*q)); fi := fi.set! j (fi[j]! - (x*q + y*p))
    IO.println (line ++ s!"\n   in all {cnt} directions: left {Float.sqrt (nn gr gi / start)*1e9}e-9; all gaps beside the least {Float.sqrt (1 + y2/all)}"); (← IO.getStdout).flush
