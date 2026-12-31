/- What makes two bodies one kind? A body is a list of k things. A turn by p turns all of them. Two bodies are joined if turns lead from one to the other. The table of a body: which of its things are other to each other, and which sums of them are nothing.
   Is it so that two bodies are joined just when they have the same table? Things: all bit strings of 2m places, B(x, y) = x1 y2 + x2 y1 + ... (m pairs). All p may turn. -/
def par (n : Nat) : Nat := Id.run do let mut m := n; let mut p := 0; for _ in [0:12] do { p := p ^^^ (m &&& 1); m := m >>> 1 }; return p
def main (args : List String) : IO Unit := do
  for (m, k) in [(1,2),(1,3),(2,2),(2,3),(2,4),(3,2),(3,3)] do
    let N := 1 <<< (2*m); let sw := fun (x : Nat) => Id.run do let mut r := 0; for i in [0:m] do { let b := (x >>> (2*i)) &&& 3; r := r ||| ((((b &&& 1) <<< 1) ||| (b >>> 1)) <<< (2*i)) }; return r
    let S := (Array.range N).map sw; let B := (Array.range (N*N)).map fun q => par (S[q / N]! &&& (q % N))
    let T := N^k; let mut who := Array.mkArray T 0; let mut n := 0; let mut names : Array Nat := #[]; let mut clash := false
    for s in [0:T] do if who[s]! == 0 then
      n := n + 1; who := who.set! s n; let mut todo := #[s]
      while todo.size > 0 do
        let c := todo.back!; todo := todo.pop
        for p in [1:N] do
          let mut d := 0; let mut e := c; let mut f := 1
          for _ in [0:k] do let x := e % N; e := e / N; d := d + (if B[p*N+x]! == 1 then x ^^^ p else x) * f; f := f * N
          if who[d]! == 0 then who := who.set! d n; todo := todo.push d
    -- the table of each body, as a number
    let table := fun (c : Nat) => Id.run do
      let xs := (Array.range k).map fun i => (c / N^i) % N; let mut t := 1
      for i in [0:k] do for j in [0:i] do t := 2*t + B[xs[i]!*N+xs[j]!]!
      for u in [1:1 <<< k] do let mut z := 0; for i in [0:k] do { if (u >>> i) % 2 == 1 then z := z ^^^ xs[i]! }; t := 2*t + (if z == 0 then 1 else 0)
      return t
    let mut tab : Array Nat := Array.mkArray (n+1) 0
    for s in [0:T] do let t := table s; let w := who[s]!; if tab[w]! == 0 then tab := tab.set! w t else if tab[w]! != t then clash := true
    names := (tab.extract 1 (n+1)).qsort (· < ·); let mut kinds := if n > 0 then 1 else 0; for i in [1:n] do { if names[i]! != names[i-1]! then kinds := kinds + 1 }
    IO.println s!"{m} pairs, bodies of {k}: {T} bodies, {n} classes that turns join, {kinds} tables; a class with two tables: {clash}"
