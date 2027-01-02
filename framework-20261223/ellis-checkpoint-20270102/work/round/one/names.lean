/- On step 242, question (b): each place may name its seats for itself. By twos. Items at place p: x in the seat that goes on (X p), y so (Y p), and d p between the two seats. The z that goes on is X p + Y p, or X p + Y p + d p: a bit c p, free at each place. The going on G is one linear map:
     x goes by a, y by b, z by a + b; the ones in the other seat go back.
   Free meanings: 3 letters for each place, and only the relations that a linear G asks for, and what G makes of them. How many places are told apart by where an x is?  Nets: rings of n × m places. -/
abbrev Row := Array UInt64
def xor (r s : Row) : Row := Array.zipWith r s (· ^^^ ·)
def lead (r : Row) : Option Nat := Id.run do   -- the first letter in it
  for i in [0:r.size] do let w := r[i]!; if w != 0 then for j in [0:64] do if (w >>> j.toUInt64) &&& 1 == 1 then return some (i*64+j)
  return none
def one (size k : Nat) : Row := (Array.mkArray size 0).set! (k/64) (1 <<< (k%64).toUInt64)
def reduce (piv : Array (Option Row)) (r : Row) : Row := Id.run do
  let mut r := r
  for k in [0:piv.size] do if (r[k/64]! >>> (k%64).toUInt64) &&& 1 == 1 then if let some s := piv[k]! then r := xor r s
  return r
/-- (free items left, places told apart by x, by x and y and d together) -/
def run (n m : Nat) (c : Nat → Bool) : Nat × Nat × Nat := Id.run do
  let N := n*m; let size := (3*N + 63) / 64; let at_ := fun (i j di dj : Int) => (((i+di) % n).toNat) * m + ((j+dj) % m).toNat
  let X := fun p => one size p; let Y := fun p => one size (N+p); let D := fun p => one size (2*N+p)
  let zero : Row := Array.mkArray size 0; let Z := fun p => let z := xor (X p) (Y p); if c p then xor z (D p) else z
  let mut img : Array Row := Array.mkArray (3*N) zero; let mut rel : Array Row := #[]
  for i in [0:n] do for j in [0:m] do
    let p := i*m+j; let q := fun a b => at_ i j a b
    let gx := X (q 1 0); let gy := Y (q 0 1); let gd := xor gx (xor (X (q (-1) 0)) (D (q (-1) 0)))
    img := img.set! p gx; img := img.set! (N+p) gy; img := img.set! (2*N+p) gd
    rel := rel.push (xor gd (xor gy (xor (Y (q 0 (-1))) (D (q 0 (-1))))))
    let gz := xor (xor gx gy) (if c p then gd else zero)
    rel := rel.push (xor gz (Z (q 1 1))); rel := rel.push (xor gd (xor (Z (q 1 1)) (xor (Z (q (-1) (-1))) (D (q (-1) (-1))))))
  let mut piv : Array (Option Row) := Array.mkArray (3*N) none; let mut todo := rel; let mut rank := 0
  while todo.size > 0 do
    let r := reduce piv todo.back!; todo := todo.pop
    if let some k := lead r then
      piv := piv.set! k (some r); rank := rank + 1
      let mut g := zero; for t in [0:3*N] do if (r[t/64]! >>> (t%64).toUInt64) &&& 1 == 1 then g := xor g img[t]!
      todo := todo.push g
  let tell := fun (f : Nat → List Row) => ((List.range N).foldl (fun (l : List (List Row)) p => let k := f p; if l.contains k then l else k :: l) []).length
  return (3*N - rank, tell fun p => [reduce piv (X p)], tell fun p => [reduce piv (X p), reduce piv (Y p), reduce piv (D p)])
def main : IO Unit := do
  for (n, m) in [(2,2),(3,3),(4,4),(6,6),(12,4),(4,12),(12,12)] do IO.println s!"{n} × {m}, all places named alike: {run n m fun _ => false}; all the other way: {run n m fun _ => true}"
  let mut g := mkStdGen 11
  for (n, m) in [(2,2),(3,3)] do
    let mut best := (0, 0, 0); let mut hist : List ((Nat × Nat × Nat) × Nat) := []
    for s in [0:2^(n*m)] do
      let r := run n m fun p => (s >>> p) % 2 == 1; if r.2.1 > best.2.1 then best := r
      hist := if hist.any (·.1 == r) then hist.map fun (a, k) => if a == r then (a, k+1) else (a, k) else (r, 1) :: hist
    IO.println s!"{n} × {m}, every naming: {hist}"
  for (n, m) in [(4,4),(4,6),(6,6),(8,8),(12,12)] do
    let mut hist : List ((Nat × Nat × Nat) × Nat) := []
    for t in [0:(if n < 8 then 300 else 20)] do
      let (seed, g') := randNat g 0 (2^(n*m) - 1); g := g'
      -- by chance; or in stripes; or one place named otherwise
      let c := fun p => if t % 4 == 0 then p == 0 else if t % 4 == 1 then (seed >>> (p % m)) % 2 == 1 else (seed >>> p) % 2 == 1
      let r := run n m c; hist := if hist.any (·.1 == r) then hist.map fun (a, k) => if a == r then (a, k+1) else (a, k) else (r, 1) :: hist
    IO.println s!"{n} × {m}, namings by chance, in stripes, or one place otherwise: {hist}"
