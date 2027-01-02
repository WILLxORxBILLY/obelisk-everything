s{  let rk2 := rank 2}{  -- the three identities at a place. Odd place: the two links in line have one ring, and one gap. Even place, for each of the three directions: twice (one link in line less the other) plus the eight links across, each with its sign = 0 in length x gap; and for the signs: the eight rings across close up.
  let at_ := fun (p d : P) => (ix.get? (name p (add p d))).getD 99999; let mut badS := 0; let mut badG := 0; let mut looked := 0; let mut own := 0
  let row := fun (e : Nat) (k : Rat) => G[e]!.map fun (f, x) => (f, x * toM k % pm)
  let zero := fun (rs : Array (Nat × Nat)) => Id.run do { let mut v := Array.mkArray L 0; for (f, x) in rs do { v := v.modify f fun y => (y + x) % pm }; return v.all (· == 0) }
  let evenly := fun (rs : Array Nat) => Id.run do { let mut v := Array.mkArray L 0; for f in rs do { v := v.modify f (· + 1) }; return v.all (· % 2 == 0) }
  for i in [0:N.1.toNat] do for j in [0:N.2.1.toNat] do for k in [0:N.2.2.toNat] do
    let p : P := (Int.ofNat i, Int.ofNat j, Int.ofNat k)
    for ax in [0,1,2] do
      let u := fun (a b c : Int) => if ax == 0 then ((a,b,c) : P) else if ax == 1 then (b,a,c) else (b,c,a); looked := looked + 1
      if !even p then
        let a := at_ p (u 1 0 0); let b := at_ p (u (-1) 0 0)
        if sorted[a]! != sorted[b]! then badS := badS + 1
        if !zero (row a 1 ++ row b (-1)) then badG := badG + 1
      else
        let across := #[(1,1,0),(1,-1,0),(1,0,1),(1,0,-1),(-1,1,0),(-1,-1,0),(-1,0,1),(-1,0,-1)].map fun ((a,b,c) : P) => (a, at_ p (u a b c))
        if !evenly (across.foldl (fun (s : Array Nat) (_, e) => s ++ ring[e]!) #[]) then badS := badS + 1
        if !zero (across.foldl (fun s (a, e) => s ++ row e ((a : Int) : Rat)) (row (at_ p (u 1 0 0)) 2 ++ row (at_ p (u (-1) 0 0)) (-2))) then badG := badG + 1
  let _ := own
  let rk2 := rank 2};
s{(  IO\.println s!"  free ring signs)}{  IO.println s!"  the three identities at each place, \{looked\} in all: not so for the signs \{badS\}, not so for length x gap \{badG\}"\n$1};
