import Std.Data.HashSet
/- Two clocks in a crowd and two in an empty place, one act at a time, every ready act as likely as any other. Place A: u, y, and k more items that are other to u. Place B: u', y'. A way of two items joins u and u'. At each place: a clock that keeps to itself (its last thing with y, again and again) and an open line (its last thing with whoever comes). Prints how often each ticked, and the sum of the chances that `Crowd.lean` gives: 2 / R for the first kind, crowd / R for the second (R = the ready acts). -/
def main (args : List String) : IO Unit := do
  let v := args.toArray.map String.toNat!
  let k := v[0]!; let runs := v[1]!; let cap := v[2]!
  let mut g := mkStdGen v[3]!
  let M := 6 + k                     -- 0 = u, 1 = y, 2 = u', 3 = y', 4 and 5 = the way, then the crowd
  let links := [(0, 1), (2, 3), (0, 4), (4, 5), (5, 2)] ++ (List.range k).map fun i => (0, 6 + i)
  let nb := (Array.range M).map fun i => links.foldl (fun s p => if p.1 == i then s ||| (1 <<< p.2) else if p.2 == i then s ||| (1 <<< p.1) else s) 0
  let size := 1 <<< M
  let nbOf := (Array.range size).map fun m => (List.range M).foldl (fun s i => if m.testBit i then s ^^^ nb[i]! else s) 0
  let parity := (Array.range size).map fun m => (List.range M).foldl (fun s i => if m.testBit i then !s else s) false
  let mut tick := Array.mkArray 4 0; let mut want := Array.mkArray 4 (0 : Float); let mut late := 0; let mut never := 0
  let mut crowdA : Float := 0; let mut crowdB : Float := 0
  for _ in [0:runs] do
    let mut T : Array Nat := (Array.range M).map fun i => 1 <<< i
    let mut cnt := Array.mkArray size 0
    for m in T do cnt := cnt.set! m 1
    let mut done : Std.HashSet Nat := {}
    let others := fun (cnt : Array Nat) (m : Nat) => Id.run do
      let q := nbOf[m]!; let mut s := 0
      for x in [0:size] do if cnt[x]! != 0 then if parity[q &&& x]! then s := s + cnt[x]!
      return s
    let mut R := 2 * links.length
    let mut head := #[0, 2, 0, 2]     -- own clock A, own clock B, open line A, open line B
    let mut own := 0
    let mut oA := others cnt 1; let mut oB := others cnt 4
    while T.size < cap do
      let (i, g1) := randNat g 0 (T.size - 1)
      let (j, g2) := randNat g1 0 (T.size - 1); g := g2
      let x := T[i]!; let y := T[j]!
      if parity[nbOf[x]! &&& y]! then
        let key := i * 1048576 + j
        if !done.contains key then
          done := done.insert key
          let r := Float.ofNat R
          want := want.modify 0 (· + 2 / r); want := want.modify 1 (· + 2 / r)
          want := want.modify 2 (· + Float.ofNat (2 * oA) / r); want := want.modify 3 (· + Float.ofNat (2 * oB) / r)
          crowdA := crowdA + Float.ofNat oA / r; crowdB := crowdB + Float.ofNat oB / r
          let n := T.size; let m := x ^^^ y
          for c in [0:2] do
            let h := head[c]!; let p := 2 * c + 1
            if (i == h && j == p) || (i == p && j == h) then
              head := head.set! c n; tick := tick.modify c (· + 1); own := own + 1
              if n > 200 then late := late + 1
          T := T.push m
          let o := others cnt m
          cnt := cnt.modify m (· + 1)
          R := R - 1 + 2 * o
          let isA := i == head[2]! || j == head[2]!; let isB := i == head[3]! || j == head[3]!
          -- the crowd round the two open lines, with the new thing counted in
          if isA then head := head.set! 2 n; tick := tick.modify 2 (· + 1); oA := o
          else if parity[nbOf[T[head[2]!]!]! &&& m]! then oA := oA + 1
          if isB then head := head.set! 3 n; tick := tick.modify 3 (· + 1); oB := o
          else if parity[nbOf[T[head[3]!]!]! &&& m]! then oB := oB + 1
    if own == 0 then never := never + 1
  let f := fun (x : Nat) => Float.ofNat x / Float.ofNat runs
  let w := fun (x : Float) => x / Float.ofNat runs
  IO.println s!"{k} in the crowd, {runs} runs up to {cap} things. Ticks per run (counted, and by the chances). Clock that keeps to itself: in the crowd {f tick[0]!}, {w want[0]!}; in the empty place {f tick[1]!}, {w want[1]!}. After 200 things the two together tick {f late} times more; in {never} runs neither ever ticked. Open line: in the crowd {f tick[2]!}, {w want[2]!}; in the empty place {f tick[3]!}, {w want[3]!}."
