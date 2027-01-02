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
/- names in stripes: the bit c depends only on u i + v j, with the period of the third argument. All stripes for each of six ways. Run: 8 8 8; 12 12 4; 12 12 6; 16 8 4; 16 16 4. -/
def main (args : List String) : IO Unit := do
  let n := args[0]!.toNat!; let m := args[1]!.toNat!; let per := args[2]!.toNat!
  let mut best := (0, 0, 0); let mut bestAll := (0, 0, 0); let mut how := ""; let mut howAll := ""
  for (u, v) in [(1,0),(0,1),(1,1),(1,per-1),(1,2),(2,1)] do for s in [0:2^per] do
    let r := run n m fun p => (s >>> ((u*(p/m) + v*(p%m)) % per)) % 2 == 1
    if r.2.1 > best.2.1 then best := r; how := s!"way ({u},{v}), stripe {s}"
    if r.2.2 > bestAll.2.2 then bestAll := r; howAll := s!"way ({u},{v}), stripe {s}"
  IO.println s!"{n} × {m}: most places told apart by x: {best} [{how}]; by all three: {bestAll} [{howAll}]"
