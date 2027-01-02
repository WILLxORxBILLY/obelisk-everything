/- One link between two places s and t is cut in three, N times, by a turn at each end of each link (Links.lean: thirds_by_turns).
   All things are written as sums of the places of the newest net, a row 0, 1, .., L. Two places of the row are other when they are next to each other.
   Before a cut a thing stood at place i; after it x'(i) stands there, and x(i) = x'(i) + the two new things next to it. So each old thing i becomes 3i-1, 3i, 3i+1.
   kept.bin N : how many acts bring news from the newest place next to t to the newest place next to s, if only the newest places act, and if all things that ever stood at a place act. -/
def other (a b : Nat) : Bool := Id.run do { let mut x := a &&& ((b <<< 1) ^^^ (b >>> 1)); let mut c := false; while x != 0 do { let w := (x % 18446744073709551616).toUInt64; let mut w := w; while w != 0 do { c := !c; w := w &&& (w - 1) }; x := x >>> 64 }; return c }
def main (args : List String) : IO Unit := do
  let N := args[0]!.toNat!; let mut L := 1; let mut old : Array (Nat × Nat × Nat) := #[]   -- (cut, place, sum)
  for n in [1:N+1] do
    -- what stood there stays as an old thing
    let now := (Array.range (L+1)).map fun i => (n-1, i, 1 <<< i)
    let up := fun (x : Nat) => Id.run do { let mut y := 0; for i in [0:L+1] do { if (x >>> i) % 2 == 1 then { y := y ^^^ (1 <<< (3*i)); if i < L then { y := y ^^^ (1 <<< (3*i+1)) }; if i > 0 then { y := y ^^^ (1 <<< (3*i-1)) } } }; return y }
    old := (old ++ now).map fun (c, i, x) => (c, i, up x); L := 3*L
    let all := old ++ (Array.range (L+1)).map fun i => (n, i, 1 <<< i); let m := all.size; let s := old.size + 1; let t := old.size + L - 1
    let mut dist := Array.mkArray m 1000000; let mut from_ := Array.mkArray m 0; dist := dist.set! t 0; let mut q := #[t]; let mut h := 0
    while h < q.size do
      let a := q[h]!; h := h + 1
      for b in [0:m] do if dist[b]! == 1000000 && other all[a]!.2.2 all[b]!.2.2 then dist := dist.set! b (dist[a]! + 1); from_ := from_.set! b a; q := q.push b
    let mut way := ""; let mut v := s; while v != t do { way := way ++ s!"{all[v]!.1}:{all[v]!.2.1} "; v := from_[v]! }
    -- check: the ends that stood there first are still other, and those that stand there now are not
    let e0 := old.find? (fun (c, i, _) => c == 0 && i == 0); let e1 := old.find? (fun (c, i, _) => c == 0 && i == 1)
    let first := other (e0.getD (0,0,0)).2.2 (e1.getD (0,0,0)).2.2
    let mut bad := 0; for c in [0:n] do { let g := old.filter (·.1 == c); for i in [0:g.size] do for j in [0:g.size] do { if other g[i]!.2.2 g[j]!.2.2 != (j == i+1 || i == j+1) then bad := bad + 1 } }
    -- what five_links takes for granted: what stands at the end now is next to its newest own new thing and to no older one
    let mut own := 0; for (c, i, x) in all do { if i == 1 && c > 0 && other (1 <<< 0) x != (c == n) then own := own + 1 }
    -- the farthest that k acts reach from the newest place next to t
    let mut far := Array.mkArray 14 0; for i in [0:L+1] do let d := dist[old.size + i]!; for k in [0:14] do if d ≤ k then far := far.modify k (max · ((L-1) - i))
    IO.println s!"cut {n}: {L} new links in a row; only the newest act: {L-2} acts; all that stood there act: {dist[s]!} acts, by {way}{n}:{L-1} (cut:place); first ends still other: {first}; old rows not as they were: {bad}; own new things not as said: {own}; reach of 1, 2, .. acts: {(far.toList.drop 1)}"; (← IO.getStdout).flush
