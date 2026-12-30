/- Two ways for a law to read a crowd. A closed net of two directions, 17 around. 60 more items are linked at random with one to three items of one corner, 5 by 5: that is the crowd. The clocks: all linked pairs of net items. For each clock: how many crowd items touch it (are other to one of its two things), and how many items lie within L links of it. Prints both for the clocks in the corner, and for those far away. -/
def main (args : List String) : IO Unit := do
  let v := args.toArray.map String.toNat!
  let runs := v[0]!; let L := v[1]!
  let mut g := mkStdGen v[2]!
  let s := 17; let N := s * s; let K := 60; let M := N + K
  let mut tab : Array (Array Float) := #[#[], #[], #[], #[]]
  for _ in [0:runs] do
    let mut adj : Array (Array Nat) := (Array.range M).map fun i => if i < N then #[(i / s) * s + (i % s + 1) % s, (i / s) * s + (i % s + s - 1) % s, ((i / s + 1) % s) * s + i % s, ((i / s + s - 1) % s) * s + i % s] else #[]
    for c in [N:M] do
      let (n, g') := randNat g 1 3; g := g'
      for _ in [0:n] do
        let (a, g') := randNat g 0 4; g := g'
        let (b, g') := randNat g 0 4; g := g'
        let i := a * s + b
        if !adj[c]!.contains i then adj := adj.set! c (adj[c]!.push i); adj := adj.set! i (adj[i]!.push c)
    let ball := fun (u w : Nat) => Id.run do
      let mut d := Array.mkArray M 999
      d := (d.set! u 0).set! w 0
      let mut front := #[u, w]; let mut n := 2
      for l in [1:L+1] do
        let mut nx := #[]
        for f in front do for x in adj[f]! do if d[x]! == 999 then d := d.set! x l; nx := nx.push x; n := n + 1
        front := nx
      return n
    for (r0, place) in [(0, 0), (9, 1)] do
      for a in [0:5] do for b in [0:4] do
        let u := (r0 + a) * s + (r0 + b); let w := u + 1
        let touch := (List.range K).foldl (fun n c => if adj[N + c]!.contains u || adj[N + c]!.contains w then n + 1 else n) 0
        tab := tab.modify (2 * place) (·.push (Float.ofNat touch)); tab := tab.modify (2 * place + 1) (·.push (Float.ofNat (ball u w)))
  let say := fun (a : Array Float) => Id.run do
    let n := Float.ofNat a.size; let m := a.foldl (· + ·) 0 / n
    let sd := Float.sqrt (a.foldl (fun t x => t + (x - m) * (x - m)) 0 / n)
    return s!"mean {m}, spread {sd}, least {a.foldl min 1e9}, most {a.foldl max 0}"
  IO.println s!"{runs} nets, L = {L}. In the crowd: touched by {say tab[0]!}; items within L links {say tab[1]!}. Far away: touched by {say tab[2]!}; items within L links {say tab[3]!}."
