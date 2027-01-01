/- As kept.lean: one link is cut in three again and again, and all that ever stood at a place may act. Asked here: do old things meet anything new after a cut? And if no thing may act with what it was made from (its own past), how many acts bring news from end to end then?
   past.bin N. Thing (cut c, place i). If i is a multiple of 3 and c > 0, it was made from (c-1, i/3) and its own new things (c, i-1) and (c, i+1). All others are given. -/
/-- is (c, i) made from (d, j), at any depth -/
partial def madeFrom (c i d j : Nat) : Bool := if c == 0 || i % 3 != 0 then false else
  let L := 3^c; (c-1 == d && i/3 == j) || (c == d && ((i < L && j == i+1) || (i > 0 && j + 1 == i))) || madeFrom (c-1) (i/3) d j
def other (a b : Nat) : Bool := Id.run do { let mut x := a &&& ((b <<< 1) ^^^ (b >>> 1)); let mut c := false; while x != 0 do { let w := (x % 18446744073709551616).toUInt64; let mut w := w; while w != 0 do { c := !c; w := w &&& (w - 1) }; x := x >>> 64 }; return c }
def main (args : List String) : IO Unit := do
  let N := args[0]!.toNat!; let mut L := 1; let mut old : Array (Nat × Nat × Nat) := #[]   -- (cut, place, sum)
  for n in [1:N+1] do
    -- what stood there stays as an old thing
    let now := (Array.range (L+1)).map fun i => (n-1, i, 1 <<< i)
    let up := fun (x : Nat) => Id.run do { let mut y := 0; for i in [0:L+1] do { if (x >>> i) % 2 == 1 then { y := y ^^^ (1 <<< (3*i)); if i < L then { y := y ^^^ (1 <<< (3*i+1)) }; if i > 0 then { y := y ^^^ (1 <<< (3*i-1)) } } }; return y }
    old := (old ++ now).map fun (c, i, x) => (c, i, up x); L := 3*L
    let all := old ++ (Array.range (L+1)).map fun i => (n, i, 1 <<< i); let m := all.size; let s := old.size + 1; let t := old.size + L - 1
    let rel := fun (a b : Nat) => let (c, i, _) := all[a]!; let (d, j, _) := all[b]!; madeFrom c i d j || madeFrom d j c i
    let run := fun (own : Bool) => Id.run do
      let mut dist := Array.mkArray m 1000000; let mut from_ := Array.mkArray m 0; dist := dist.set! t 0; let mut q := #[t]; let mut h := 0
      while h < q.size do
        let a := q[h]!; h := h + 1
        for b in [0:m] do if dist[b]! == 1000000 && other all[a]!.2.2 all[b]!.2.2 && (own || !rel a b) then dist := dist.set! b (dist[a]! + 1); from_ := from_.set! b a; q := q.push b
      let mut way : List Nat := [s]; let mut v := s; if dist[s]! < 1000000 then while v != t do { v := from_[v]!; way := way ++ [v] }
      return (dist[s]!, way)
    let (d1, _) := run true; let (d2, w2) := run false
    -- along the second way: does a thing meet its own past, also if the whole way so far is taken together?
    let mut clash := 0; for x in [0:w2.length] do for y in [0:x] do if rel w2[x]! w2[y]! then clash := clash + 1
    -- new pairs: old things that are other to something that came with this cut
    let first := old.filter fun (c, _, _) => c == 0; let newest := (all.extract old.size all.size)
    let meets := newest.foldl (fun (k : Nat) (_, _, x) => if other (first[0]!).2.2 x then k+1 else k) 0; let meets2 := newest.foldl (fun (k : Nat) (c, i, x) => if other (first[0]!).2.2 x && !madeFrom c i 0 0 then k+1 else k) 0
    -- from any newest place: how far do two, three and four acts reach, if no thing acts with its own past?
    let nb := (Array.range m).map fun a => (Array.range m).filter fun b => other all[a]!.2.2 all[b]!.2.2 && !rel a b
    let mut far := #[0,0,0,0,0]
    for p in [old.size:m] do
      let mut d := Array.mkArray m 99; d := d.set! p 0; let mut q := #[p]; let mut h := 0
      while h < q.size do { let a := q[h]!; h := h + 1; if d[a]! < 4 then for b in nb[a]! do { if d[b]! == 99 then d := d.set! b (d[a]! + 1); q := q.push b } }
      for r in [old.size:m] do let k := d[r]!; if k ≤ 4 then { let w := if r > p then r - p else p - r; for j in [k:5] do if w > far[j]! then far := far.set! j w }
    IO.println s!"cut {n}: {L} new links; what stood first at the end is other to {meets} newest things, {meets2} of them not made from it; acts from end to end: all may act {d1}; none with its own past {d2}, by {w2.map fun v => (all[v]!.1, all[v]!.2.1)}, clashes along the way {clash}; farthest from any newest place, none with its own past: two acts {far[2]!}, three {far[3]!}, four {far[4]!}"; (← IO.getStdout).flush
