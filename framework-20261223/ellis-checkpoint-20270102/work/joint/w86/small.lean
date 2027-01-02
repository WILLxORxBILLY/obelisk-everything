import Std.Data.HashMap
/- The other kind of start: one start thing for each place of a grid without end, other to the places next to it. A thing means a set of places. How many of the things of depth k mean just one place? Exact, all sets up to where they are.
   small.bin D K -/
abbrev P := Int × Int × Int
abbrev Key := Array Int
def add (a b : P) : P := (a.1+b.1, a.2.1+b.2.1, a.2.2+b.2.2)
def sub (a b : P) : P := (a.1-b.1, a.2.1-b.2.1, a.2.2-b.2.2)
def less (a b : P) : Bool := a.1 < b.1 || (a.1 == b.1 && (a.2.1 < b.2.1 || (a.2.1 == b.2.1 && a.2.2 < b.2.2)))
def dirs (D : Nat) : Array P := (#[(1,0,0), (-1,0,0), (0,1,0), (0,-1,0), (0,0,1), (0,0,-1)] : Array P).extract 0 (2*D)
/-- the set moved so that its first place is 0, as a list of numbers -/
def key (s : Array P) : Key := if s.size == 0 then #[] else let t := s.qsort less; let o := t[0]!; t.foldl (fun k a => let d := sub a o; ((k.push d.1).push d.2.1).push d.2.2) #[]
def sum2 (p q : Array P) : Array P := (p.filter fun a => !q.contains a) ++ (q.filter fun a => !p.contains a)
def next_ (D : Nat) (a b : P) : Bool := let d := sub a b; d.1.natAbs + d.2.1.natAbs + d.2.2.natAbs == 1
def main (args : List String) : IO Unit := do
  let D := args[0]!.toNat!; let K := args[1]!.toNat!
  let mut T : Std.HashMap Key (Array P × Float) := ({} : Std.HashMap Key (Array P × Float)).insert (key #[(0,0,0)]) (#[(0,0,0)], 1)
  for k in [1:K+1] do
    let l := T.toArray.map (·.2)
    -- one place: p and p with the place u added or taken away, u next to an odd number of places of p
    let mut one := 1.0
    for (p, x) in l do
      let mut c : Std.HashMap P Nat := {}; for a in p do for d in dirs D do { let u := add a d; c := c.insert u ((c.get? u).getD 0 + 1) }
      for (u, n) in c.toList do if n % 2 == 1 then { let q := if p.contains u then p.filter (· != u) else p.push u; if q.size > 0 then one := one + x * (T.get? (key q)).elim 0 (·.2) }
    -- all of depth k: pairs and their shifts
    let mut all := 1.0; let mut U : Std.HashMap Key (Array P × Float) := ({} : Std.HashMap Key (Array P × Float)).insert (key #[(0,0,0)]) (#[(0,0,0)], 1)
    for (p, x) in l do for (q, y) in l do
      let mut c : Std.HashMap P Nat := {}; for a in p do for d in dirs D do for b in q do { let t := sub (add a d) b; c := c.insert t ((c.get? t).getD 0 + 1) }
      for (t, n) in c.toList do if n % 2 == 1 then
        all := all + x * y
        if k < K then { let r := sum2 p (q.map (add t)); let i := key r; U := U.insert i (r, (U.get? i).elim 0 (·.2) + x * y) }
    let a := Float.log2 all; let o := Float.log2 one
    IO.println s!"{D} directions, depth {k}: 2 ^ {Float.round (a*100)/100} things (each once, up to where it is), 2 ^ {Float.round (o*100)/100} of them mean one place. Over 2 ^ {k}: all {Float.round (1000*a/Float.exp2 k.toFloat)/1000}, one place {Float.round (1000*o/Float.exp2 k.toFloat)/1000}"
    (← IO.getStdout).flush
    T := U
