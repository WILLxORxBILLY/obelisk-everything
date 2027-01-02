/- A row of 257 items: 256 steps. A made thing of a row is a pair of points (a, b), and two are other when they share just one point. All things of each round are made. Prints the links between the two ends, the links of a kept ruler (its ends are 32 steps apart, in the middle), and the two readings. The fresh ruler always has 32 links. -/
def main : IO Unit := do
  let N := 257; let P := N + 1
  let mut made := Array.mkArray (P * P) false
  for i in [0:N] do made := made.set! (i * P + i + 1) true
  for n in [0:7] do
    let links := fun (made : Array Bool) (from' to' : Nat) => Id.run do
      let mut d := Array.mkArray (P * P) 0
      let mut front := #[from' * P + from' + 1]; let mut l := 0
      let goal := to' * P + to' + 1
      while !front.isEmpty && d[goal]! == 0 do
        let mut nx := #[]; l := l + 1
        for t in front do
          let a := t / P; let b := t % P
          for c in [0:P] do for q in [a, b] do
            let u := min q c * P + max q c
            if made[u]! && u != t && d[u]! == 0 then d := d.set! u l; nx := nx.push u
        front := nx
      return d[goal]!
    let L := links made 0 256; let r := links made 112 144
    IO.println s!"round {n}: ends {L} links, kept ruler {r} links; kept reads {Float.ofNat L / Float.ofNat r}, fresh reads {Float.ofNat L / 32.0}"
    let mut nm := made
    for a in [0:P] do for b in [a+1:P] do if made[a * P + b]! then
      for c in [b+1:P] do if made[b * P + c]! then nm := nm.set! (a * P + c) true
    for a in [0:P] do for b in [a+1:P] do if made[a * P + b]! then
      for c in [b+1:P] do if made[a * P + c]! then nm := nm.set! (b * P + c) true
    for c in [0:P] do for b in [0:c] do if made[b * P + c]! then
      for a in [0:b] do if made[a * P + c]! then nm := nm.set! (a * P + b) true
    made := nm
