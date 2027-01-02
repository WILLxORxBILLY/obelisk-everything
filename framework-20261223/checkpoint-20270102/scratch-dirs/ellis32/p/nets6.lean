/- All linked nets of six items: which ones make the test on three sides? Items = sums of start items, 6 bits. -/
def bit (n i : Nat) : Bool := n >>> i % 2 == 1
def par (n : Nat) : Bool := (List.range 6).foldl (fun p i => xor p (bit n i)) false
def edges : Array (Nat × Nat) := #[(0,1),(0,2),(0,3),(0,4),(0,5),(1,2),(1,3),(1,4),(1,5),(2,3),(2,4),(2,5),(3,4),(3,5),(4,5)]
/-- row i of the comparison -/
def rows (g : Nat) : Array Nat := (List.range 15).foldl (fun r k => if bit g k then let e := edges[k]!; (r.set! e.1 (r[e.1]! ||| 1 <<< e.2)).set! e.2 ((r.set! e.1 (r[e.1]! ||| 1 <<< e.2))[e.2]! ||| 1 <<< e.1) else r) #[0,0,0,0,0,0]
def prof (r : Array Nat) (u : Nat) : Nat := (List.range 6).foldl (fun p i => if bit u i then p ^^^ r[i]! else p) 0
def linkedNet (r : Array Nat) : Bool := (List.range 6).foldl (fun s _ => (List.range 6).foldl (fun s i => if bit s i then s ||| r[i]! else s) s) 1 == 63
/-- all that firing makes -/
def close (pr : Array Nat) : List Nat := Id.run do
  let mut made := [1,2,4,8,16,32]
  for _ in [0:8] do
    let new := made.flatMap fun u => (made.filter fun v => par (pr[u]! &&& v)).map (u ^^^ ·)
    made := (made ++ new).foldl (fun l x => if l.contains x then l else x :: l) []
  return made
/-- d other to j1 j2 j3; x_k other to j_k and to nothing else of these -/
def test (pr : Array Nat) (made : List Nat) : Bool :=
  let B := fun u v => par (pr[u]! &&& v)
  made.any fun d =>
    let js := made.filter (B d ·); let xs := made.filter (!B d ·)
    js.any fun a => js.any fun b => a < b && !B a b && js.any fun c => b < c && !B a c && !B b c &&
      (let x1 := xs.filter fun x => B x a && !B x b && !B x c; let x2 := xs.filter fun x => !B x a && B x b && !B x c; let x3 := xs.filter fun x => !B x a && !B x b && B x c
       x1.any fun u => x2.any fun v => !B u v && x3.any fun w => !B u w && !B v w)
def perms : List (List Nat) := (List.range 6).foldl (fun ps _ => ps.flatMap fun p => ((List.range 6).filter (!p.contains ·)).map (p ++ [·])) [[]]
def tabs : Array (Array Nat) := (perms.map fun p => edges.map fun e => let a := p[e.1]!; let b := p[e.2]!; (edges.findIdx? (· == (min a b, max a b))).get!).toArray
def rename (g : Nat) (t : Array Nat) : Nat := (List.range 15).foldl (fun h k => if bit g k then h ||| 1 <<< t[k]! else h) 0
def main : IO Unit := do
  let ts := tabs
  let mut seen : Array Bool := .mkArray 32768 false
  let mut res : Array (Nat × Nat × Bool × Nat) := #[]
  for g in [0:32768] do
    if !seen[g]! then
      let mut size := 0
      for t in ts do
        let h := rename g t
        if !seen[h]! then seen := seen.set! h true; size := size + 1
      let r := rows g
      if linkedNet r then
        let pr := ((List.range 64).map (prof r)).toArray
        let m := close pr
        res := res.push (g, size, test pr m, m.length)
  let c := res.filter (·.2.2.1); let o := res.filter (!·.2.2.1)
  let sum := fun (a : Array (Nat × Nat × Bool × Nat)) => a.foldl (fun s x => s + x.2.1) 0
  IO.println s!"linked nets of six items: {res.size} up to names, {sum res} with names"
  IO.println s!"they carry the test: {c.size} up to names, {sum c} with names; made items: {(c.map (·.2.2.2)).toList.eraseDups}"
  IO.println s!"the others: {o.size}; made items: {(o.map (·.2.2.2)).toList.eraseDups}"
