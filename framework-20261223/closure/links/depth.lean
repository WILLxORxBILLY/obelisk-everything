/- "Now" as depth. One link is cut in three, n times, by a turn at each end of each link (kept.lean). The rule: a thing of depth d acts only with things of depth d or d - 1.
   Given at the cut: the new things of cut c have depth c, like the things that are turned then. So at the newest cut only what stands there now and what stood there one cut before can act.
   depth.bin N : how far, in new links, do 1, 2, .. 5 comparing links lead from any newest place, if only the cuts n and n - 1 take part. (A bound from above: the depth of what is made on the way is not looked at.) And which cut is the last, if the new things are start things and so have depth 0. -/
def other (a b : Nat) : Bool := Id.run do { let mut x := a &&& ((b <<< 1) ^^^ (b >>> 1)); let mut c := false; while x != 0 do { c := !c; x := x &&& (x - 1) }; return c }
def main (args : List String) : IO Unit := do
  let N := args[0]!.toNat!; let mut L := 1
  for n in [1:N+1] do
    -- what stood there one cut before, in the newest places: i becomes 3i-1, 3i, 3i+1
    let before := (Array.range (L+1)).map fun i => (1 <<< (3*i)) ^^^ (if i < L then 1 <<< (3*i+1) else 0) ^^^ (if i > 0 then 1 <<< (3*i-1) else 0)
    let old := L + 1; L := 3*L; let all := before ++ (Array.range (L+1)).map fun i => 1 <<< i; let m := all.size
    let nb := (Array.range m).map fun a => (Array.range m).filter fun b => other all[a]! all[b]!
    let mut far := Array.mkArray 6 0
    for p in [old:m] do
      let mut d := Array.mkArray m 99; d := d.set! p 0; let mut q := #[p]; let mut h := 0
      while h < q.size do { let a := q[h]!; h := h + 1; if d[a]! < 5 then for b in nb[a]! do { if d[b]! == 99 then d := d.set! b (d[a]! + 1); q := q.push b } }
      for r in [old:m] do let k := d[r]!; if k ≤ 5 then { let w := if r > p then r - p else p - r; for j in [k:6] do if w > far[j]! then far := far.set! j w }
    IO.println s!"cut {n}: {L} new links; farthest in 1, 2, 3, 4, 5 links: {far.toList.drop 1}"
  -- if the new things are start things: depth 0. What stands at a place after c cuts has depth c at least (it is turned at each cut)
  let mut c := 0; while c ≤ 1 do c := c + 1
  IO.println s!"new things of depth 0: what stands at a place after {c} cuts has depth {c}, and may act with depth {c} or {c-1} only: no further cut"
