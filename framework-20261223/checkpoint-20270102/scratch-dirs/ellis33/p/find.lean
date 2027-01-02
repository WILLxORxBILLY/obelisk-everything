/- Row of five, counts. The turn of v by u adds bracket(u,v) times u. Find the first item linked with r1, r3 and r5. -/
def br (u v : Array Int) : Int := (List.range 4).foldl (fun s i => s + u[i]! * v[i+1]! - u[i+1]! * v[i]!) 0
def main : IO Unit := do
  let e := fun (k : Nat) => (Array.range 5).map fun i => if i == k then (1 : Int) else 0
  let mut w : Array (Array Int × String) := (Array.range 5).map fun k => (e k, s!"r{k+1}")
  for n in [1:4] do
    let mut new := w
    for u in w do for v in w do
      let b := br u.1 v.1
      if b != 0 then
        let t := (Array.range 5).map fun i => v.1[i]! + b * u.1[i]!
        if !new.any (fun (a : Array Int × String) => a.1 == t || a.1 == t.map (- ·)) then new := new.push (t, s!"[{u.2}, {v.2}]")
    w := new
    let hit := w.filter fun (a : Array Int × String) => a.1[1]! != 0 && a.1[3]! != 0 && a.1[1]! != a.1[3]!
    IO.println s!"depth {n}: {w.size} items up to sign; linked with r1, r3, r5: {hit.size}; first: {(hit.toList.take 2).map fun (h : Array Int × String) => (h.1.toList, h.2)}"
