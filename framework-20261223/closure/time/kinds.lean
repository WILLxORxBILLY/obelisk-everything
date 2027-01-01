/- All kinds of news, one question. Long waves: news that changes little from place to place. A law of finite reach is then a sum of parts: order 0 (the news itself), order 1 (its first change), order 2, and so on. From afar the lowest order rules.
   kind 1: one number at each place.            To add the same to all tells nothing.
   kind 2: one number along each link, an arrow. To give a place another zero tells nothing (add to all links that leave it, take from all that come).
   kind 3: one number for each link, no arrow.   To move a place tells nothing. (Run 87)
   Two-way: what a reads of b is what b reads of a. So M(p) turned over is M(-p).
   kinds.bin laws          : how many laws of order 0, 1, 2 for each kind, in 2 to 5 directions. Exact, modulo 2^31 - 1: never too small
   kinds.bin travel        : take the law that a metric with one direction against the others makes. How many kinds of news travel?
   kinds.bin rank          : and if the metric does not see some direction? -/
def q : UInt64 := 2147483647
def ad (a b : UInt64) : UInt64 := (a + b) % q
def mu (a b : UInt64) : UInt64 := a * b % q
def ne (a : UInt64) : UInt64 := (q - a) % q
partial def pw (a : UInt64) (n : Nat) : UInt64 := if n == 0 then 1 else let h := pw (mu a a) (n/2); if n % 2 == 1 then mu h a else h
def iv (a : UInt64) : UInt64 := pw a (q.toNat - 2)
def im (x : Int) : UInt64 := (x % 2147483647).toNat.toUInt64
abbrev Row := Array UInt64
def nullity (rows : Array Row) (n : Nat) : Nat := Id.run do
  let mut piv : Array (Option Row) := Array.mkArray n none; let mut r := 0
  for row in rows do
    let mut x := row; let mut c := 0
    while c < n do
      let z := x[c]!
      if z == 0 then c := c + 1 else
      match piv[c]! with
      | some a => let m := ne z; for j in [c:n] do { let y := a[j]!; if y != 0 then x := x.set! j (ad x[j]! (mu m y)) }; c := c + 1
      | none => let w := iv z; piv := piv.set! c (some (x.map (mu w))); r := r + 1; c := n
  return n - r
def pairs (D : Nat) : Array (Nat × Nat) := ((List.range D).flatMap fun i => ((List.range D).filter (· ≥ i)).map fun j => (i, j)).toArray
/-- the parts of p of some order: 1, p_i, p_i p_j -/
def monos (D ord : Nat) : Array (List Nat) := if ord == 0 then #[[]] else if ord == 1 then (Array.range D).map ([·]) else (pairs D).map fun (i, j) => [i, j]
def sort2 (l : List Nat) : List Nat := (l.toArray.qsort (· < ·)).toList
/-- how many laws: unknown C(a, b, mono). Two-way: C(a, b) = C(b, a) at even order, = - C(b, a) at odd order -/
def laws (kind D ord : Nat) : Nat := Id.run do
  let comp : Array (List Nat) := if kind == 1 then #[[]] else if kind == 2 then (Array.range D).map ([·]) else (pairs D).map fun (i, j) => [i, j]
  let n := comp.size; let mo := monos D ord; let N := n * n * mo.size; let un := fun (a b m : Nat) => (a * n + b) * mo.size + m
  let zero : Row := Array.mkArray N 0; let mut rows : Array Row := #[]
  for a in [0:n] do for b in [0:n] do for m in [0:mo.size] do if a ≤ b then
    let r := (zero.modify (un a b m) (ad · 1)).modify (un b a m) (ad · (if ord % 2 == 0 then ne 1 else 1)); if r.any (· != 0) then rows := rows.push r
  -- what tells nothing. kind 1: the constant (only order 0 sees it). kind 2: p_b. kind 3: p_r x_s + p_s x_r
  if kind == 1 then { if ord == 0 then rows := rows.push (zero.set! 0 1) }
  else
    let up := monos D (ord+1)
    let hi : Array (List Nat) := if ord + 1 ≤ 2 then up else ((List.range D).flatMap fun i => (pairs D).toList.filterMap fun (j, k) => if i ≤ j then some [i, j, k] else none).toArray
    for a in [0:n] do for s in [0:(if kind == 2 then 1 else D)] do for h in hi do
      let mut r := zero
      for m in [0:mo.size] do for i in [0:D] do if sort2 (i :: mo[m]!) == h then
        let b := if kind == 2 then i else (comp.indexOf? (sort2 [i, s])).elim 0 (·.val)
        r := r.modify (un a b m) (ad · (if kind == 3 && i == s then 2 else 1))
      rows := rows.push r
  return nullity rows N
/-- the law of a metric with g = diag, at the wave p, as a table: kind 1: g(p,p). kind 2: g(p,p) g(a,b) - p^a p^b. kind 3: the sum over the D - 3 directions left over of the double cross product (as Einstein's, by the rule of section 4 of run 87) -/
def table (kind D : Nat) (g : Array Int) (p : Array Int) : Array Row := Id.run do
  let pu := (Array.range D).map fun i => g[i]! * p[i]!; let pp := (Array.range D).foldl (fun s i => s + pu[i]! * p[i]!) 0
  if kind == 1 then return #[#[im pp]]
  if kind == 2 then return (Array.range D).map fun a => (Array.range D).map fun b => im ((if a == b then g[a]! * pp else 0) - pu[a]! * pu[b]!)
  -- kind 3: Einstein's law to first order with upper places: G^{ab} of h, h_{ab} news
  let P := pairs D; let e := fun (a b : Nat) => if a == b then g[a]! else 0
  return P.map fun (a, b) => P.map fun (r, s) => Id.run do
    let f := fun (r s : Nat) =>    -- twice the number before h_rs in G^{ab}
      pu[r]! * pu[a]! * e b s + pu[r]! * pu[b]! * e a s - pp * e a r * e b s - pu[a]! * pu[b]! * e r s - e a b * (pu[r]! * pu[s]! - pp * e r s)
    return im (if r == s then f r s else f r s + f s r)
def travel (kind D : Nat) (g p : Array Int) : Int :=
  let T := table kind D g p; let n := T.size; Int.ofNat (nullity T n) - (if kind == 1 then 0 else if kind == 2 then 1 else Int.ofNat D)
def main (args : List String) : IO Unit := do
  match args[0]! with
  | "laws" =>
    for D in [2, 3, 4, 5] do for kind in [1, 2, 3] do
      let l := [0, 1, 2].map fun o => laws kind D o
      IO.println s!"{D} directions, kind {kind}: laws of order 0, 1, 2: {l}; numbers of a metric {D*(D+1)/2}"; (← IO.getStdout).flush
  | "travel" =>
    -- one direction against the others; a wave on the cone (3,4,..;5) and one beside it
    for D in [2, 3, 4, 5] do
      let g := (Array.mkArray D (1:Int)).set! (D-1) (-1)
      let on := if D == 2 then #[1, 1] else ((Array.mkArray D (0:Int)).set! 0 3 |>.set! 1 4).set! (D-1) 5; let off := on.set! (D-1) 7
      IO.println s!"{D} directions, one against {D-1}: kinds of news that travel: place {travel 1 D g on}, arrow {travel 2 D g on}, length {travel 3 D g on}; on a wave beside the cone: {[1,2,3].map fun k => travel k D g off}"
  | _ =>
    let D := 4; let p := #[(3:Int), 5, 7, 11]
    for g in [#[(1:Int),1,1,-1], #[1,1,1,0], #[1,1,0,0], #[1,0,0,0]] do
      IO.println s!"metric {g}: free kinds of news on one and the same drawn wave: place {travel 1 D g p}, arrow {travel 2 D g p}, length {travel 3 D g p}"
