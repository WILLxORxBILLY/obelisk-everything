import Std.Data.HashSet
/- One act at a time, and every ready pair is as likely as any other (steps 132 and 146). A row of start items. Two clocks: one line starts at item a, the other at item b, d steps away. A line goes on with the first thing that is made from its last thing; each act on the line is one tick. The things of a's line are the signals: signal t is the thing on the line after t ticks. It has reached b when something that was made from it is other to b. Then b's clock is read. If signals arrived stretched, b's clock would show more than one tick between two signals that were sent one tick apart. -/
def par (x : Nat) : Bool := Id.run do
  let mut y := x; let mut c := false
  while y != 0 do
    if y % 2 == 1 then c := !c
    y := y / 2
  return c
def main (args : List String) : IO Unit := do
  let v := args.toArray.map String.toNat!
  let d := v[0]!; let sig := v[1]!; let runs := v[2]!; let cap := v[3]!
  let M := d + 7; let a := 3; let b := 3 + d
  let mut g := mkStdGen v[4]!
  let mut full := 0; let mut more := 0; let mut same := 0; let mut less := 0; let mut open' := 0
  let mut crowdA := 0; let mut crowdB := 0; let mut fastA := 0; let mut fastB := 0; let mut slowSender := 0
  for _ in [0:runs] do
    let mut T : Array (Nat × Nat × Nat) := (Array.range M).map fun i => (1 <<< i, (if i > 0 then 1 <<< (i - 1) else 0) ||| (if i + 1 < M then 1 <<< (i + 1) else 0), if i == a then 1 else 0)
    let mut done : Std.HashSet Nat := {}
    let mut ha := a; let mut ta := 0; let mut hb := b; let mut tb := 0
    let mut arr := Array.mkArray (sig + 1) 0; let mut got := 0
    while got ≤ sig && T.size < cap do
      let (i, g1) := randNat g 0 (T.size - 1)
      let (j, g2) := randNat g1 0 (T.size - 1); g := g2
      let x := T[i]!; let y := T[j]!
      if x.2.1 &&& y.1 != 0 then if par (x.2.1 &&& y.1) then
        let key := i * 1048576 + j
        if !done.contains key then
          done := done.insert key
          let n := T.size
          let mut fl := x.2.2 ||| y.2.2
          if i == ha || j == ha then
            ha := n; ta := ta + 1
            if ta ≤ sig then fl := fl ||| (1 <<< ta)
          if i == hb || j == hb then hb := n; tb := tb + 1
          let nb := x.2.1 ^^^ y.2.1
          T := T.push (x.1 ^^^ y.1, nb, fl)
          if nb.testBit b then
            for t in [0:sig+1] do if arr[t]! == 0 && fl.testBit t then arr := arr.set! t (tb + 1); got := got + 1
    if got > sig then full := full + 1
    -- ticks of b's clock between the arrivals of the first and the last signal; if the run is cut off, what b's clock shows then is a lower bound
    let at' := fun (t : Nat) => if arr[t]! == 0 then tb else arr[t]! - 1
    let q := at' sig - at' 0
    if q > sig then more := more + 1 else if got ≤ sig then open' := open' + 1 else if q == sig then same := same + 1 else less := less + 1
    -- which place is more crowded in the end, and whose clock shows more
    let na : Nat := T.foldl (fun s x => if x.2.1.testBit a then s + 1 else s) 0
    let nbb : Nat := T.foldl (fun s x => if x.2.1.testBit b then s + 1 else s) 0
    if decide (na > 2 * nbb) then
      crowdA := crowdA + 1
      if ta > tb then fastA := fastA + 1
    if decide (nbb > 2 * na) then
      crowdB := crowdB + 1
      if tb > ta then fastB := fastB + 1
    if q > sig && tb > ta then slowSender := slowSender + 1
  IO.println s!"d = {d}: {runs} runs, {runs - full} cut off at {cap} things. {sig + 1} signals, one tick apart. b's clock shows between the first and the last: less than {sig} ticks in {less} runs, just {sig} in {same}, more (stretched) in {more}, not known (cut off) in {open'}. In {slowSender} of the {more} stretched runs the sender's clock showed less than b's in the end. More than twice as many things at a than at b: {crowdA} runs, and a's clock ahead in {fastA} of them. The other way round: {crowdB} runs, and b's clock ahead in {fastB}."
