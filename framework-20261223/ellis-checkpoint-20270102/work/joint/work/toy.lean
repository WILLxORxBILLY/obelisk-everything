/- Told values at places of a net in c directions across (c = 1, 2, 3); each cut makes three places of one in each direction. The rule: least sum of acts x beat^n. A told wave th (per coarse place) gives the waves (th + 2 pi l)/3.
   1. price: how little cost is needed to shift one told value by one after J cuts (all finer values free), beside that after no cut.
   2. growth: acts in new short waves for each act in a short wave, from cut to cut (the greatest own value). -/
def pi : Float := 3.14159265358979323846
def s2 (x : Float) : Float := Float.sin (x/2) * Float.sin (x/2)
def main (args : List String) : IO Unit := do
  let c := args[0]!.toNat!; let n := args[1]!.toNat!.toFloat; let M := args[2]!.toNat!
  -- 1. price: 1 / mean over the net of 1/beat^(n+1), net of 3^J x R places on a side; the wave 0 is left out
  let R := args[3]!.toNat!; let mut first := 0.0; let mut line := ""
  for J in [0:args[4]!.toNat!] do
    let L := R * 3^J; let t := (Array.range L).map fun i => s2 (2*pi*i.toFloat/L.toFloat); let u := 4 * (9.0^J.toFloat); let mut sum := 0.0
    let e := -(n+1)/2
    if c == 1 then for i in [1:L] do sum := sum + Float.pow (u * t[i]!) e
    else if c == 2 then for i in [0:L] do { for j in [0:L] do { if i + j > 0 then sum := sum + Float.pow (u * (t[i]! + t[j]!)) e } }
    else for i in [0:L] do { for j in [0:L] do { for k in [0:L] do { if i + j + k > 0 then sum := sum + Float.pow (u * (t[i]! + t[j]! + t[k]!)) e } } }
    let p := 1 / sum; if J == 0 then first := p
    line := line ++ s!" {(p/first*10000).round/10000}"
  IO.println s!"across {c}, acts x beat^{n}: price of shifting a told value after 0, 1, 2 .. cuts:{line}"
  -- 2. growth, for c = 2 on a grid M x M of waves
  if c == 2 && M > 0 then
    let g := fun (i : Nat) => -pi + 2*pi*(i.toFloat+0.5)/M.toFloat; let ix := fun (x : Float) => (((x + pi) / (2*pi) * M.toFloat).floor.toUInt64.toNat) % M
    let mut f := Array.mkArray (M*M) 1.0; let mut gr := 0.0
    for it in [0:14] do
      let mut h := Array.mkArray (M*M) 0.0; let mut top := 0.0
      for i in [0:M] do for j in [0:M] do
        let a := g i; let b := g j; let wc := Float.sqrt (4*(s2 a + s2 b)); let mut all := 0.0; let mut w : Array (Float × Nat × Bool) := #[]
        for p in [0:3] do for q in [0:3] do
          let x := (a + 2*pi*(p.toFloat-1))/3; let y := (b + 2*pi*(q.toFloat-1))/3; let o := Float.sqrt (36*(s2 x + s2 y)); let v := Float.pow o (-(n+1)); all := all + v; w := w.push (o*v*v/wc, ix x * M + ix y, p == 1 && q == 1)
        let mut r := 0.0
        for (z, k, own) in w do if !own then r := r + z/(all*all)*f[k]!
        h := h.set! (i*M+j) r; if r > top then top := r
      gr := top; f := h.map (· / top); let _ := it
    IO.println s!"   growth of short waves from cut to cut: {gr}"
