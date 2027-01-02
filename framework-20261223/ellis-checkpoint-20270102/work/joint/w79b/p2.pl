s{(    IO\.println s!"cut \{n\}: .*?)("; \(← IO\.getStdout\)\.flush\n)}{    -- from any newest place: how far do two, three and four acts reach, if no thing acts with its own past?
    let nb := (Array.range m).map fun a => (Array.range m).filter fun b => other all[a]!.2.2 all[b]!.2.2 && !rel a b
    let mut far := #[0,0,0,0,0]
    for p in [old.size:m] do
      let mut d := Array.mkArray m 99; d := d.set! p 0; let mut q := #[p]; let mut h := 0
      while h < q.size do { let a := q[h]!; h := h + 1; if d[a]! < 4 then for b in nb[a]! do { if d[b]! == 99 then d := d.set! b (d[a]! + 1); q := q.push b } }
      for r in [old.size:m] do let k := d[r]!; if k ≤ 4 then { let w := if r > p then r - p else p - r; for j in [k:5] do if w > far[j]! then far := far.set! j w }
$1; farthest from any newest place, none with its own past: two acts \{far[2]!\}, three \{far[3]!\}, four \{far[4]!\}$2}s;
