s{\(k : Array Float\) \(eps : Float\) \(weigh : Bool\) : String := Id.run do}{(k : Array Float) (eps : Float) (weigh : Bool) : String × Float × Array (Array Float × Float) := Id.run do};
s{  return out \+\+ (s!"\\n   goes on .*?")\n}{  -- the mean over both shapes: all energy after beside before, and where it is (phase for each link of the net after)
  let e0 := ev w; let mean := (e0.1 + e0.2) / 2
  let share := (Array.range nm).map fun m => let e := ev fun n => if n == m then w n else 0; ((md[m]!).1.map (· * af), (e.1 + e.2) / 2)
  return (out ++ $1, mean, share)\n}s;
s{def main \(args.*\z}{/-- chance, the plain way -/
def next (s : UInt64) : UInt64 := let s := s ^^^ (s <<< 13); let s := s ^^^ (s >>> 7); s ^^^ (s <<< 17)
def toF (s : UInt64) : Float := (s >>> 11).toFloat / 9007199254740992.0
def main (args : List String) : IO Unit := do
  let pi := 3.141592653589793; let eps := Float.pow 10 (-(args[1]!.toNat!.toFloat)); let cutN := args[2]!.toNat!; let mvT := args[3]!.toInt!; let T := args[4]!.toNat!.toFloat / 100
  if args[0]! == "walk" then   -- many waves by chance; each goes through cut after cut, and what comes out is picked by its share of the energy
    let mut s : UInt64 := 88172645463325252 + 7919 * args[5]!.toNat!.toUInt64; for _ in [0:20] do s := next s
    for _ in [0:args[6]!.toNat!] do
      let mut th : Array Float := #[]; for _ in [0:3] do s := next s; th := th.push ((2 * toF s - 1) * pi)
      let mut line := ""; let mut weight := 1.0
      for _ in [0:args[7]!.toNat!] do
        let (_, g, sh) := moment cutN mvT T (th.map (· / 18)) eps true
        weight := weight * g; line := line ++ s!"{g} "
        s := next s; let mut r := toF s * (sh.foldl (fun a x => a + x.2) 0); let mut p := sh[0]!.1; let mut found := false
        for (q, e) in sh do if !found then r := r - e; if r ≤ 0 then p := q; found := true
        th := p.map fun x => x - 2*pi * Float.round (x / (2*pi))
      IO.println s!"{line}| {weight}"
  else
    let d := (args[0]!.splitOn ",").toArray.map fun s => (s.toInt!.natAbs.toFloat); let l := Float.sqrt (d[0]!*d[0]!+d[1]!*d[1]!+d[2]!*d[2]!)
    for s in args.drop 5 do let K := 2*pi/(s.toNat!.toFloat/10)/18; IO.println (moment cutN mvT T (d.map fun x => K*x/l + 1e-7) eps true).1
}s;
