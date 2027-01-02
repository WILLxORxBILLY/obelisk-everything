s{(  let \(am, sizes, miss\) := least nt \(rows1 \+\+ rows2\) wt eps\n)}{$1  -- the weakest directions: which waves do they hold?
  let all_ := rows1 ++ rows2; let mut G : FloatArray := ⟨Array.mkArray (nt*nt) 0⟩; let mut H : FloatArray := ⟨Array.mkArray (nt*nt) 0⟩
  for (x, y, _, _) in all_ do for i in [0:nt] do let a := x.get! i; let b := y.get! i; if a != 0 || b != 0 then for j in [0:i+1] do let c := x.get! j; let d := y.get! j; G := G.set! (i*nt+j) (G.get! (i*nt+j) + a*c + b*d); H := H.set! (i*nt+j) (H.get! (i*nt+j) + a*d - b*c)
  let mut found : Array (FloatArray × FloatArray) := #[]; let mut rep := ""
  for r in [0:4] do
    let mut x : FloatArray := ⟨(Array.range nt).map fun i => Float.sin (1.0 + 7.3 * i.toFloat * (r.toFloat + 1))⟩; let mut y : FloatArray := ⟨(Array.range nt).map fun i => Float.cos (2.0 + 5.1 * i.toFloat)⟩; let mut s := 0.0
    for _ in [0:6] do
      for (p, q) in found do
        let mut c := 0.0; let mut d := 0.0
        for i in [0:nt] do c := c + p.get! i * x.get! i + q.get! i * y.get! i; d := d + p.get! i * y.get! i - q.get! i * x.get! i
        for i in [0:nt] do x := x.set! i (x.get! i - (c * p.get! i - d * q.get! i)); y := y.set! i (y.get! i - (c * q.get! i + d * p.get! i))
      let n := Float.sqrt ((List.range nt).foldl (fun s i => s + x.get! i * x.get! i + y.get! i * y.get! i) 0); s := 1 / Float.sqrt n
      x := ⟨x.data.map (· / n)⟩; y := ⟨y.data.map (· / n)⟩
      let (u, v) := spd nt G H x y; x := u; y := v
    let n := Float.sqrt ((List.range nt).foldl (fun s i => s + x.get! i * x.get! i + y.get! i * y.get! i) 0); x := ⟨x.data.map (· / n)⟩; y := ⟨y.data.map (· / n)⟩; found := found.push (x, y)
    let part := fun (lo hi : Float) => (List.range nm).foldl (fun s i => let b := (md[i]!).2.1.abs; if b ≥ lo && b < hi then s + x.get! i * x.get! i + y.get! i * y.get! i else s) 0
    let co := (List.range 8).foldl (fun s i => s + x.get! (nm+i) * x.get! (nm+i) + y.get! (nm+i) * y.get! (nm+i)) 0
    rep := rep ++ s!"\\n   WEAK size {1 / Float.sqrt n}: old wave {part 0 0.5}, beats under 1.5 {part 0.5 1.5}, 1.5 to 2.2 {part 1.5 2.2}, over 2.2 {part 2.2 9}; coarse after {co}"
  let cnt := fun (lo hi : Float) => (List.range nm).foldl (fun s i => let b := (md[i]!).2.1.abs; if b ≥ lo && b < hi then s + 1 else s) 0
  rep := rep ++ s!"\\n   of all waves: old {cnt 0 0.5}, under 1.5 {cnt 0.5 1.5}, 1.5 to 2.2 {cnt 1.5 2.2}, over 2.2 {cnt 2.2 9}"\n};
s{\+\+ took}{++ took ++ rep};
s{(/-- the smallest solution of the rows)}{SPD\n$1};
s{moment way 3 mvT}{moment way (args[5]!.toNat!) mvT}; s{args\.drop 5}{args.drop 6};
