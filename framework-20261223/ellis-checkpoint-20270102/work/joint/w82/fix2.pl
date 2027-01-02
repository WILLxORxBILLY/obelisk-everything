s{  let row := fun \(e : Nat\) \(k : Rat\) => G\[e\]!\.map fun \(f, x\) => \(f, x \* toM k % pm\)}{  let row : Nat → Int → Array (Nat × Nat) := fun e k => G[e]!.map fun (f, x) => (f, x * (k % (pm : Int)).toNat % pm)};
s{if !zero \(row a .*?\) then badG}{let r : Array (Nat × Nat) := row a 1 ++ row b (-1); if !zero r then badG};
s{let across := #\[(.*?)\]\.map fun \(\(a,b,c\) : P\) => \(a, at_ p \(u a b c\)\)}{let ds : List P := [$1]; let across : List (Int × Nat) := ds.map fun d => (d.1, at_ p (u d.1 d.2.1 d.2.2))};
s{if !evenly \(across\.foldl.*?\) then badS := badS \+ 1}{let mut rs : Array Nat := #[]; for (_, e) in across do rs := rs ++ ring[e]!
        if !evenly rs then badS := badS + 1};
s{if !zero \(across\.foldl.*?\) then badG := badG \+ 1}{let mut r : Array (Nat × Nat) := row (at_ p (u 1 0 0)) 2 ++ row (at_ p (u (-1) 0 0)) (-2); for (a, e) in across do r := r ++ row e a
        if !zero r then badG := badG + 1};
