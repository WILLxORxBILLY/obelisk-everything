/- Rings that close up multiply to plus. Four rings, N pieces (sheets) each; in each sheet the four signs multiply to +. All ways, each once. Told: the first three counts are t each. What is the mean of the fourth? The least squares say 0. -/
def main : IO Unit := do
  for (N, t) in ([(3, 1), (6, 2), (12, 2), (12, 4), (18, 2), (18, 6)] : List (Nat × Nat)) do
    let W := 2*N+1; let ix := fun (a b c d : Nat) => ((a*W + b)*W + c)*W + d
    let mut A : FloatArray := ⟨Array.mkArray (W*W*W*W) 0⟩; A := A.set! (ix N N N N) 1
    for n in [0:N] do
      let mut B : FloatArray := ⟨Array.mkArray (W*W*W*W) 0⟩
      for a in [N-n:N+n+1] do for b in [N-n:N+n+1] do for c in [N-n:N+n+1] do for d in [N-n:N+n+1] do
        let z := A.get! (ix a b c d); if z != 0 then for s in [0:8] do
          let x := 2*(s%2); let y := 2*(s/2%2); let w := 2*(s/4%2); let v := if (s%2 + s/2%2 + s/4%2) % 2 == 1 then 2 else 0
          let k := ix (a+x-1) (b+y-1) (c+w-1) (d+v-1); B := B.set! k (B.get! k + z/8)
      A := B
    let mut Z := 0.0; let mut m := 0.0; for d in [0:W] do { let z := A.get! (ix (N+t) (N+t) (N+t) d); Z := Z + z; m := m + z * (d.toFloat - N.toFloat) }
    IO.println s!"{N} pieces, told {t}, {t}, {t}: mean of the fourth {Float.round (m/Z*1e5)/1e5}; N x (t/N)^3 = {Float.round (N.toFloat * (t.toFloat/N.toFloat)^3.0 * 1e5)/1e5}"
