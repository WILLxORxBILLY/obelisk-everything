/- A new place in a row of places that are not still. h = 1. It is born in the middle of a link, with no content (weight u = 0.01), and grows to a full cell in the time T, while the two half links grow to full links. How much energy is left over, beside the least share of the longer row? One unit = h over a link. -/
def n : Nat := 41
def sw (s : Float) : Float := if s ≤ 0 then 0 else if s ≥ 1 then 1 else s*s*s*(10 - 15*s + 6*s*s)
/-- eigenvalues and vectors of a symmetric matrix, by turns of pairs -/
def eig (m : Array FloatArray) : FloatArray × Array FloatArray := Id.run do
  let mut a := m; let mut v : Array FloatArray := (Array.range n).map fun i => ⟨(Array.range n).map fun j => if i == j then 1.0 else 0.0⟩
  for _ in [0:12] do for p in [0:n] do for q in [p+1:n] do
    let x := a[p]!.get! q
    if x.abs > 1e-15 then
      let th := (a[q]!.get! q - a[p]!.get! p) / (2*x); let t := (if th ≥ 0 then 1.0 else -1.0) / (th.abs + Float.sqrt (th*th + 1)); let c := 1 / Float.sqrt (t*t + 1); let s := t*c
      for k in [0:n] do
        let y := a[k]!.get! p; let z := a[k]!.get! q; a := a.modify k fun r => (r.set! p (c*y - s*z)).set! q (s*y + c*z)
      for k in [0:n] do
        let y := a[p]!.get! k; let z := a[q]!.get! k; a := (a.modify p fun r => r.set! k (c*y - s*z)).modify q fun r => r.set! k (s*y + c*z)
      for k in [0:n] do
        let y := v[k]!.get! p; let z := v[k]!.get! q; v := v.modify k fun r => (r.set! p (c*y - s*z)).set! q (s*y + c*z)
  return (⟨(Array.range n).map fun i => a[i]!.get! i⟩, v)
def mid : Nat := 20
def weight (s : Float) (i : Nat) : Float := if i == mid then 0.01 + 0.99 * s else if i + 1 == mid || i == mid + 1 then 1 - 0.0 * s else 1
def spring (s : Float) (i : Nat) : Float := if i == mid || i == mid + 1 then 2 / (1 + s) else 1       -- link left of place i; i = n the last
def least (s : Float) : FloatArray × Array FloatArray := eig ((Array.range n).map fun i => ⟨(Array.range n).map fun j =>
  let k := if i == j then spring s i + spring s (i+1) else if i + 1 == j then -(spring s j) else if j + 1 == i then -(spring s i) else 0; k / Float.sqrt (weight s i * weight s j)⟩)
def main : IO Unit := do
  let (e0, v0) := least 0; let (e1, _) := least 1
  let low := (List.range n).foldl (fun x i => x + Float.sqrt (e1.get! i) / 2) 0
  let old := (List.range n).foldl (fun x i => x + Float.sqrt (e0.get! i) / 2) 0
  IO.println s!"least share: at birth {old} (of it the new swing {Float.sqrt ((List.range n).foldl (fun x i => max x (e0.get! i)) 0) / 2}), of the longer row {low}"
  for T in [0.0, 1, 2, 4, 8, 16, 32, 64] do
    let dt := 0.01; let mut left := 0.0
    let steps := (T / dt + 0.5).floor.toUInt64.toNat
    for q in [0:n] do
      let w := Float.sqrt (e0.get! q)
      for kind in [0, 1] do
        let mut f : FloatArray := ⟨(Array.range n).map fun i => if kind == 0 then v0[i]!.get! q / Float.sqrt (weight 0 i) / Float.sqrt (2*w) else 0⟩
        let mut p : FloatArray := ⟨(Array.range n).map fun i => if kind == 1 then v0[i]!.get! q * Float.sqrt (weight 0 i) * Float.sqrt (w/2) else 0⟩
        for k in [0:steps] do
          for half in [0, 1] do
            let s := sw ((k.toFloat + half.toFloat) * dt / T)
            for i in [0:n] do
              let l := if i > 0 then f.get! (i-1) else 0; let r := if i + 1 < n then f.get! (i+1) else 0
              p := p.set! i (p.get! i + dt/2 * (spring s i * (l - f.get! i) + spring s (i+1) * (r - f.get! i)))
            if half == 0 then
              let s := sw ((k.toFloat + 0.5) * dt / T)
              for i in [0:n] do f := f.set! i (f.get! i + dt * p.get! i / weight s i)
        for i in [0:n+1] do
          if i < n then left := left + p.get! i * p.get! i / 2
          let l := if i > 0 then f.get! (i-1) else 0; let r := if i < n then f.get! i else 0; left := left + (r - l) * (r - l) / 2
    IO.println s!"born in {T} ticks: energy left over {left - low}"
