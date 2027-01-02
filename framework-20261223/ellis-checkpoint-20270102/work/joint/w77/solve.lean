/- Is there a choice of the open numbers that leaves no gap beyond a reach?
   solve.bin DIR N SOURCE REACH STEPS : one thing is told anew before the cut (the move that goes with the coarse gap number SOURCE: 0 to 11 at the moment 0, 12 to 23 one tick before). All gaps after the cut that lie further than REACH coarse links from it are to be nothing. Least squares by conjugate gradients over what the law leaves open at every wave. -/
def rd (b : ByteArray) (i : Nat) : Float := Id.run do { let mut n : UInt64 := 0; for j in [0:8] do { n := n ||| ((b.get! (8*i+j)).toUInt64 <<< (8*j).toUInt64) }; return Float.ofBits n }
abbrev FA := FloatArray
def zeros (n : Nat) : FA := ⟨Array.mkArray n 0⟩
def main (args : List String) : IO Unit := do
  let dir := args[0]!; let N := args[1]!.toNat!; let src := args[2]!.toNat!; let reach := args[3]!.toNat!.toFloat / 100; let steps := args[4]!.toNat!; let pi := 3.141592653589793
  let nq := N/2*N*N; let nr := 648; let nk := 104
  let mut Hr : Array FA := #[]; let mut Hi : Array FA := #[]; let mut gr := zeros (nq*nr); let mut gi := zeros (nq*nr); let mut pos := zeros (672*3); let mut kq : Array (Float × Float × Float) := #[]; let mut olr := zeros (nq*24); let mut oli := zeros (nq*24)
  for n in [0:nq] do
    let b ← IO.FS.readBinFile s!"{dir}/w{n}"
    if b.size != 8*(2*(8*nr + nk*nr + 192) + 672*3 + 8) then IO.println s!"wave {n} has another size: {b.size}"; return
    let oG := 0; let oH := 2*8*nr; let oO := oH + 2*nk*nr; let oP := oO + 2*192; let oS := oP + 672*3
    Hr := Hr.push ⟨(Array.range (nk*nr)).map fun i => rd b (oH + 2*i)⟩; Hi := Hi.push ⟨(Array.range (nk*nr)).map fun i => rd b (oH + 2*i + 1)⟩
    if n == 0 then pos := ⟨(Array.range (672*3)).map fun i => rd b (oP + i)⟩
    -- the move that goes with the old gap src: each old wave by its conjugate share, with its sign
    for j in [0:8] do
      let s := rd b (oS + j); let ar := s * rd b (oO + 2*(src*8+j)); let ai := - s * rd b (oO + 2*(src*8+j) + 1)
      for r in [0:nr] do let x := rd b (oG + 2*(j*nr+r)); let y := rd b (oG + 2*(j*nr+r) + 1); gr := gr.set! (n*nr+r) (gr.get! (n*nr+r) + x*ar - y*ai); gi := gi.set! (n*nr+r) (gi.get! (n*nr+r) + x*ai + y*ar)
      for r in [0:24] do let x := rd b (oO + 2*(r*8+j)); let y := rd b (oO + 2*(r*8+j) + 1); olr := olr.set! (n*24+r) (olr.get! (n*24+r) + x*ar - y*ai); oli := oli.set! (n*24+r) (oli.get! (n*24+r) + x*ai + y*ar)
    kq := kq.push (2*pi*((n/(N*N)).toFloat + 0.5)/N.toFloat, 2*pi*((n/N%N).toFloat + 0.31)/N.toFloat, 2*pi*((n%N).toFloat + 0.17)/N.toFloat)
  -- the even steps of the coarse net
  let mut Sx : Array (Nat × Nat × Nat) := #[]; for i in [0:N] do for j in [0:N] do for l in [0:N] do if (i+j+l) % 2 == 0 then Sx := Sx.push (i, j, l)
  let nd := Sx.size
  let Wr : FA := ⟨(Array.range (nd*nq)).map fun z => let (i, j, l) := Sx[z/nq]!; let (a, b, c) := kq[z%nq]!; Float.cos (a*i.toFloat + b*j.toFloat + c*l.toFloat)⟩; let Wi : FA := ⟨(Array.range (nd*nq)).map fun z => let (i, j, l) := Sx[z/nq]!; let (a, b, c) := kq[z%nq]!; Float.sin (a*i.toFloat + b*j.toFloat + c*l.toFloat)⟩
  let near := fun (x : Float) => let y := x - N.toFloat * Float.round (x / N.toFloat); y
  let dist := fun (r d : Nat) => let (i, j, l) := Sx[d]!; let p := fun (c : Nat) => pos.get! (3*(648+src)+c)
    let x := near (pos.get! (3*r) + i.toFloat - p 0); let y := near (pos.get! (3*r+1) + j.toFloat - p 1); let z := near (pos.get! (3*r+2) + l.toFloat - p 2); Float.sqrt (x*x + y*y + z*z)
  -- first: is what was told itself near? old gaps by distance
  let mut far := Array.mkArray 8 0.0
  for r in [0:24] do for d in [0:nd] do
    let mut x := 0.0; let mut y := 0.0; for q in [0:nq] do let c := Wr.get! (d*nq+q); let s := Wi.get! (d*nq+q); let u := olr.get! (q*24+r); let v := oli.get! (q*24+r); x := x + c*u - s*v; y := y + c*v + s*u
    let D := dist (648+r) d; let b := (Float.floor (2*D)).toUInt64.toNat; far := far.modify (min b 7) fun m => max m (Float.sqrt (x*x + y*y) / nq.toFloat)
  IO.println s!"told: greatest old gap by distance, in halves of a link: {far}"
  let out : Array Bool := (Array.range (nd*nr)).map fun z => dist (z % nr) (z / nr) > reach
  IO.println s!"source {src}, reach {reach}: {(out.filter (!·)).size} gaps may be there, {(out.filter id).size} are to be nothing; open numbers {nq*nk*2}"
  -- waves -> places, keep what is outside (or inside), places -> waves
  let side := fun (keep : Bool) (ar ai : FA) => Id.run do
    let mut br := zeros (nq*nr); let mut bi := zeros (nq*nr); let mut tot := 0.0
    for d in [0:nd] do
      let mut ur := zeros nr; let mut ui := zeros nr
      for q in [0:nq] do let c := Wr.get! (d*nq+q); let s := Wi.get! (d*nq+q); for r in [0:nr] do let u := ar.get! (q*nr+r); let v := ai.get! (q*nr+r); ur := ur.set! r (ur.get! r + c*u - s*v); ui := ui.set! r (ui.get! r + c*v + s*u)
      for r in [0:nr] do if out[d*nr+r]! != keep then { ur := ur.set! r 0; ui := ui.set! r 0 } else tot := tot + ur.get! r * ur.get! r + ui.get! r * ui.get! r
      for q in [0:nq] do let c := Wr.get! (d*nq+q) / nq.toFloat; let s := -(Wi.get! (d*nq+q)) / nq.toFloat; for r in [0:nr] do let u := ur.get! r; let v := ui.get! r; br := br.set! (q*nr+r) (br.get! (q*nr+r) + c*u - s*v); bi := bi.set! (q*nr+r) (bi.get! (q*nr+r) + c*v + s*u)
    return (br, bi, tot / (nq*nq).toFloat)
  let mulH := fun (yr yi : FA) => Id.run do
    let mut ar := zeros (nq*nr); let mut ai := zeros (nq*nr)
    for q in [0:nq] do let hr := Hr[q]!; let hi := Hi[q]!; for k in [0:nk] do let c := yr.get! (q*nk+k); let s := yi.get! (q*nk+k); for r in [0:nr] do let u := hr.get! (k*nr+r); let v := hi.get! (k*nr+r); ar := ar.set! (q*nr+r) (ar.get! (q*nr+r) + c*u - s*v); ai := ai.set! (q*nr+r) (ai.get! (q*nr+r) + c*v + s*u)
    return (ar, ai)
  let mulHt := fun (ar ai : FA) => Id.run do
    let mut yr := zeros (nq*nk); let mut yi := zeros (nq*nk)
    for q in [0:nq] do let hr := Hr[q]!; let hi := Hi[q]!; for k in [0:nk] do
      let mut x := 0.0; let mut y := 0.0; for r in [0:nr] do let u := hr.get! (k*nr+r); let v := hi.get! (k*nr+r); let c := ar.get! (q*nr+r); let s := ai.get! (q*nr+r); x := x + u*c + v*s; y := y + u*s - v*c
      yr := yr.set! (q*nk+k) x; yi := yi.set! (q*nk+k) y
    return (yr, yi)
  let dot := fun (a b c d : FA) => Id.run do { let mut s := 0.0; for i in [0:a.size] do { s := s + a.get! i * c.get! i + b.get! i * d.get! i }; return s }
  let comb := fun (a : FA) (x : Float) (b : FA) => Id.run do { let mut a := a; for i in [0:a.size] do { a := a.set! i (a.get! i + x * b.get! i) }; return a }
  let all := (side true gr gi).2.2 + (side false gr gi).2.2
  let (r0, r1, t0) := side true gr gi; IO.println s!"with the least gap: all {Float.sqrt all}, outside {Float.sqrt t0}"
  let mut yr := zeros (nq*nk); let mut yi := zeros (nq*nk); let (a0, a1) := mulHt r0 r1; let mut rr := comb (zeros (nq*nk)) (-1) a0; let mut ri := comb (zeros (nq*nk)) (-1) a1
  let mut pr := rr; let mut pi_ := ri; let mut rho := dot rr ri rr ri; let mut left := t0
  for it in [1:steps+1] do
    let (hr, hi) := mulH pr pi_; let (or_, oi, den) := side true hr hi; let (qr, qi) := mulHt or_ oi
    let pq := den * nq.toFloat; let _ := pq; let d := dot pr pi_ qr qi; if d ≤ 0 then break
    let a := rho / d; yr := comb yr a pr; yi := comb yi a pi_; rr := comb rr (-a) qr; ri := comb ri (-a) qi
    let n := dot rr ri rr ri; left := left - a * rho / nq.toFloat
    if it % 10 == 0 || it == steps then
      let (h0, h1) := mulH yr yi; let tr := comb gr 1 h0; let ti := comb gi 1 h1; let o := (side true tr ti).2.2; let i := (side false tr ti).2.2
      IO.println s!"step {it}: outside {Float.sqrt o} of all {Float.sqrt (o+i)}; share {Float.sqrt (o/(o+i))*1e9} e-9; all beside the least gap {Float.sqrt ((o+i)/all)}"; (← IO.getStdout).flush
      if Float.sqrt (o/(o+i)) < 1e-9 then break
    let be := n / rho; rho := n; pr := comb rr be pr; pi_ := comb ri be pi_
