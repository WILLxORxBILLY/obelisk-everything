s/let mut own := 0/let mut tied := Array.mkArray L false/ or die 1;
s/if sorted\[a\]! != sorted\[b\]! then badS := badS \+ 1/if sorted[a]! != sorted[b]! then badS := badS + 1 else tied := (tied.set! a true).set! b true/ or die 2;
s/if !evenly rs then badS := badS \+ 1/if !evenly rs then badS := badS + 1 else for d in ([(0,1,1),(0,1,-1),(0,-1,1),(0,-1,-1),(1,0,0),(-1,0,0)] : List P) do tied := tied.set! (at_ p (u d.1 d.2.1 d.2.2)) true/ or die 3;
s/  let _ := own\n/  IO.println s!"  links that are in a closed set of rings, and so can not be turned alone: {(tied.filter (· == true)).size} of {L}. To change one thing to its twin turns {(ring.foldl (fun m r => min m r.size) 99)} to {(ring.foldl (fun m r => max m r.size) 0)} links"\n/ or die 4;
