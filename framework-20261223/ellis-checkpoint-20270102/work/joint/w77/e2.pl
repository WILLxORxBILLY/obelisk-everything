s{let mut next := 1e-1; let mut cnt := 0}{let mut next := 1e-1; let mut cnt := 0; let mut Rr : Array FA := #[]; let mut Ri : Array FA := #[]; let mut fr : Array Float := #[]; let mut fi : Array Float := #[]};
s{return \(a, b, n\)\n}{return (a, b, n, x, y)\n};
s{let \(a, b, n\) := take a b; cr := cr\.set! k a; ci := ci\.set! k b; norms := norms\.set! k n}{let (a, b, n, x, y) := take a b; cr := cr.set! k a; ci := ci.set! k b; norms := norms.set! k n; rr := rr.set! k x; ri := ri.set! k y};
s{      for k in \[0:C\] do if !used\[k\]! then\n        let a := cr}{      let mut rr := zeros C; let mut ri := zeros C; rr := rr.set! p size\n      for k in [0:C] do if !used[k]! then\n        let a := cr};
s{let \(a, b, _\) := take gr gi; gr := a; gi := b}{Rr := Rr.push rr; Ri := Ri.push ri; let (a, b, _, x, y) := take gr gi; gr := a; gi := b; fr := fr.push (-x); fi := fi.push (-y)};
s{    IO\.println \(line \+\+ s!"\\n   in all \{cnt\} directions: left \{Float\.sqrt \(nn gr gi / start\)\*1e9\}e-9"\)}{    -- the smallest set of open numbers that does it: rows of R made upright (row . y = f), the last first
    let mut y2 := 0.0
    for i0 in [0:cnt] do
      let i := i0; let m := nn Rr[i]! Ri[i]!; let s := 1/Float.sqrt m; let u : FA := ⟨Rr[i]!.data.map (· * s)⟩; let v : FA := ⟨Ri[i]!.data.map (· * s)⟩; let p := fr[i]! * s; let q := fi[i]! * s; y2 := y2 + p*p + q*q
      for j in [i+1:cnt] do
        let a := Rr[j]!; let b := Ri[j]!; Rr := Rr.set! j ⟨#[]⟩; Ri := Ri.set! j ⟨#[]⟩
        let mut x := 0.0; let mut y := 0.0; for c in [0:C] do { x := x + a.get! c * u.get! c + b.get! c * v.get! c; y := y + b.get! c * u.get! c - a.get! c * v.get! c }   -- row j . conj row i
        let mut a := a; let mut b := b; for c in [0:C] do { let e := u.get! c; let f := v.get! c; a := a.set! c (a.get! c - (x*e - y*f)); b := b.set! c (b.get! c - (x*f + y*e)) }
        Rr := Rr.set! j a; Ri := Ri.set! j b; fr := fr.set! j (fr[j]! - (x*p - y*q)); fi := fi.set! j (fi[j]! - (x*q + y*p))
    IO.println (line ++ s!"\\n   in all {cnt} directions: left {Float.sqrt (nn gr gi / start)*1e9}e-9; all gaps beside the least {Float.sqrt (1 + y2/all)}")};
