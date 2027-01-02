# replace the least-square part by elimination and a row by row solve
s{  -- least of eps \* energy.*?  let sq := fun \(m : Nat\) => let i := Ni \+ m; c0\.get! i \* c0\.get! i \+ c1\.get! i \* c1\.get! i\n}{  -- first take out the lengths inside the cutting tick, greatest entry each time
  let mut X : FloatArray := ⟨A.map (·.1)⟩; let mut Y : FloatArray := ⟨A.map (·.2)⟩; let mut b := b
  let mut usedR : Array Bool := Array.mkArray R false; let mut usedC : Array Bool := Array.mkArray Ni false; let mut piv : Array Float := #[]
  for _ in [0:Ni] do
    let mut m := 0.0; let mut pr := 0; let mut pc := 0
    for r in [0:R] do if !usedR[r]! then for c in [0:Ni] do if !usedC[c]! then let u := X.get! (r*N+c); let v := Y.get! (r*N+c); let s := u*u + v*v; if s > m then m := s; pr := r; pc := c
    if Float.sqrt m < eps then break
    piv := piv.push (Float.sqrt m); usedR := usedR.set! pr true; usedC := usedC.set! pc true
    let d0 := X.get! (pr*N+pc); let d1 := Y.get! (pr*N+pc)
    let cols := (Array.range N).filter fun c => (X.get! (pr*N+c) != 0 || Y.get! (pr*N+c) != 0) && (c ≥ Ni || !usedC[c]!)
    for r in [0:R] do if !usedR[r]! then
      let x := X.get! (r*N+pc); let y := Y.get! (r*N+pc)
      if x != 0 || y != 0 then
        let fx := (x*d0 + y*d1)/m; let fy := (y*d0 - x*d1)/m
        for c in cols do let u := X.get! (pr*N+c); let v := Y.get! (pr*N+c); X := X.set! (r*N+c) (X.get! (r*N+c) - (fx*u - fy*v)); Y := Y.set! (r*N+c) (Y.get! (r*N+c) - (fx*v + fy*u))
        b := b.set! r (cs b[r]! (cm (fx, fy) b[pr]!))
  -- what is left binds the waves after the cut. Rows made square to each other, greatest first; the least energy is then read off
  let wt := md.map fun (_, w, _) => if weigh then 1 / Float.sqrt w.abs else 1
  let left := ((List.range R).filter fun r => !usedR[r]!).toArray
  let mut rs : Array (FloatArray × FloatArray × C) := left.map fun r => (⟨(Array.range nm).map fun m => X.get! (r*N+Ni+m) * wt[m]!⟩, ⟨(Array.range nm).map fun m => Y.get! (r*N+Ni+m) * wt[m]!⟩, b[r]!)
  let mut inner := 0.0   -- what is left of the inner lengths, should be nothing
  for r in left do for c in [0:Ni] do if !usedC[c]! then inner := max inner (Float.sqrt (X.get! (r*N+c) * X.get! (r*N+c) + Y.get! (r*N+c) * Y.get! (r*N+c)))
  let mut a0 : FloatArray := ⟨Array.mkArray nm 0⟩; let mut a1 : FloatArray := ⟨Array.mkArray nm 0⟩; let mut sizes : Array Float := #[]; let mut parts : Array Float := #[]
  let nrm := fun (z : FloatArray × FloatArray × C) => (List.range nm).foldl (fun s i => s + z.1.get! i * z.1.get! i + z.2.1.get! i * z.2.1.get! i) 0
  let mut done : Array Bool := Array.mkArray rs.size false; let mut miss := 0.0
  for _ in [0:rs.size] do
    let mut m := 0.0; let mut p := 0
    for r in [0:rs.size] do if !done[r]! then let s := nrm rs[r]!; if s > m then m := s; p := r
    if Float.sqrt m < eps then break
    let q := Float.sqrt m; done := done.set! p true; let (u, v, f) := rs[p]!; let u := FloatArray.mk (u.data.map (· / q)); let v := FloatArray.mk (v.data.map (· / q)); let f : C := (f.1/q, f.2/q)
    sizes := sizes.push q; parts := parts.push (f.1*f.1 + f.2*f.2)
    for i in [0:nm] do a0 := a0.set! i (a0.get! i + f.1 * u.get! i + f.2 * v.get! i); a1 := a1.set! i (a1.get! i + f.2 * u.get! i - f.1 * v.get! i)
    for r in [0:rs.size] do if !done[r]! then
      let mut (x, y, g) := rs[r]!; rs := rs.set! r (⟨#[]⟩, ⟨#[]⟩, g)
      for _ in [0:2] do
        let mut cx := 0.0; let mut cy := 0.0
        for i in [0:nm] do cx := cx + x.get! i * u.get! i + y.get! i * v.get! i; cy := cy + y.get! i * u.get! i - x.get! i * v.get! i
        for i in [0:nm] do x := x.set! i (x.get! i - (cx * u.get! i - cy * v.get! i)); y := y.set! i (y.get! i - (cx * v.get! i + cy * u.get! i))
        g := cs g (cm (cx, cy) f)
      rs := rs.set! r (x, y, g)
  for r in [0:rs.size] do if !done[r]! then let g := rs[r]!.2.2; miss := max miss (Float.sqrt (g.1*g.1 + g.2*g.2))
  let sq := fun (m : Nat) => (a0.get! m * a0.get! m + a1.get! m * a1.get! m) * wt[m]! * wt[m]!
  let show_ := fun (l : Array Float) => ((l.toList.reverse.take 14).map fun x => toString (Float.floor (100 * Float.log x / Float.log 10) / 100))
  let out := out ++ s!"\\n   inner: {piv.size} taken out, least {show_ piv}, rest {inner*1e9} e-9; bound: {sizes.size}, least sizes {show_ sizes}, what they ask {show_ parts}; not met {miss*1e9} e-9"
}s;
s{missed \{miss/bb\}; }{};
